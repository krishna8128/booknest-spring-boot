<div align="center">

# 📚 BookNest

### *A Spring Boot reading-list manager with One-to-Many JPA relationships, JPQL inner-join reporting, and a JSP UI.*

[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-2.7.18-6DB33F?logo=springboot&logoColor=white)](https://spring.io/projects/spring-boot)
[![Java](https://img.shields.io/badge/Java-17-007396?logo=openjdk&logoColor=white)](https://openjdk.org/projects/jdk/17/)
[![Maven](https://img.shields.io/badge/Maven-3.9-C71A36?logo=apachemaven&logoColor=white)](https://maven.apache.org/)
[![JPA](https://img.shields.io/badge/Spring%20Data%20JPA-Hibernate-59666C?logo=hibernate&logoColor=white)](https://spring.io/projects/spring-data-jpa)
[![H2](https://img.shields.io/badge/H2%20Database-In--Memory-1e88e5)](https://www.h2database.com/)
[![JSP](https://img.shields.io/badge/View-JSP%20%2B%20JSTL-fb8c00)](#)
[![Tests](https://img.shields.io/badge/Tests-37%20passing-2e8b57)](#section-4--testing)

</div>

> **Course:** SGA Assignment 2 &middot; Database and Application Development
> **Student:** Krishna Faujdar &middot; **Roll No.:** 2024eb02241
> **Submitted:** May 2026

---

## ✨ At a glance

BookNest is a small reading-list manager that ties two related entities together — **Writers** and **Titles** — with a clean MVC layering (controller → service → repository), Bean Validation, global exception handling, and a styled JSP front end. The H2 in-memory database is auto-seeded with 10 writers and 10 catalogue entries on first run, so the app is interactive the moment it boots.

```bash
git clone <your-repo-url>
cd <repo>/library-management
mvn spring-boot:run        # → http://localhost:8082/
mvn test                   # 37 tests, all passing
```

---

## 🧭 Table of contents

1. [Project overview](#section-1--project-overview)
2. [Entity-relationship design](#section-2--entity-relationship-design)
3. [Implementation details](#section-3--implementation-details)
4. [Testing](#section-4--testing)
5. [Challenges & solutions](#section-5--challenges--solutions)
6. [Dashboard](#section-6--dashboard)
7. [GitHub repository](#section-7--github-repository)

---

## SECTION 1 — Project overview

This project implements a **reading-list manager** named *BookNest* using Spring Boot, Spring Data JPA, and JSP. The system manages two core entities — **Author** (writer) and **Book** (title) — linked via a One-to-Many relationship.

The application supports full **CRUD** (Create, Read, Update) operations through a web interface and uses an **H2 in-memory database** pre-loaded with sample records for immediate testing.

### Technology stack

| Layer        | Choice                              |
| ------------ | ----------------------------------- |
| Backend      | Spring Boot 2.7.18                  |
| Persistence  | Spring Data JPA (Hibernate)         |
| Database     | H2 In-Memory                        |
| Frontend     | Spring MVC + JSP / JSTL             |
| Validation   | Bean Validation (`javax.validation`) |
| Testing      | JUnit 5 + Mockito                   |
| Build tool   | Maven                               |

**Access URL:** `http://localhost:8082/`

---

## SECTION 2 — Entity-relationship design

### 2.1 Entities chosen

- **Author** — represents a writer registered in the catalogue.
- **Book** — represents a title belonging to a specific writer.

### 2.2 Attributes

| Entity     | Attribute         | Type          | Constraints                |
| ---------- | ----------------- | ------------- | -------------------------- |
| **Author** | `id`              | BIGINT        | Primary Key (Auto)         |
|            | `name`            | VARCHAR(100)  | Not Null                   |
|            | `email`           | VARCHAR(150)  | Not Null, Unique           |
|            | `birthYear`       | INTEGER       |                            |
|            | `nationality`     | VARCHAR(50)   | Not Null                   |
| **Book**   | `id`              | BIGINT        | Primary Key (Auto)         |
|            | `title`           | VARCHAR(200)  | Not Null                   |
|            | `isbn`            | VARCHAR(20)   | Not Null, Unique           |
|            | `publicationYear` | INTEGER       | Not Null                   |
|            | `genre`           | VARCHAR(50)   | Not Null                   |
|            | `author_id`       | BIGINT        | Foreign Key → authors(id)  |

### 2.3 Relationship

**Author ──< Book (One-to-Many)**

- One writer can produce many titles.
- Each title belongs to exactly one writer.

**JPA Implementation:**

- **Author side:** `@OneToMany(mappedBy = "author", cascade = CascadeType.ALL, fetch = FetchType.LAZY)`
- **Book side:** `@ManyToOne(fetch = FetchType.EAGER)` and `@JoinColumn(name = "author_id", nullable = false)`

#### 📷 Screenshot 1 — ER Diagram

![ER Diagram](screenshots/01-er-diagram.png)

---

## SECTION 3 — Implementation details

### 3.1 Project structure

```
src/
├── main/
│   ├── java/com/library/
│   │   ├── LibraryManagementApplication.java   ← Entry Point
│   │   ├── config/DataLoader.java              ← Seeds 10 rows/table
│   │   ├── entity/ (Author.java, Book.java)
│   │   ├── dto/BookWithAuthorDTO.java          ← Join Projection
│   │   ├── repository/ (AuthorRepository.java, BookRepository.java)
│   │   ├── service/ (Interfaces & Implementations)
│   │   ├── controller/ (Home, Author, Book Controllers)
│   │   └── exception/ (Global Error Handling)
│   ├── resources/application.properties
│   └── webapp/
│       ├── css/style.css
│       └── WEB-INF/views/
│           ├── authors/ (list, add, edit.jsp)
│           └── books/ (list, add, edit, report.jsp)
└── test/ (Unit & Service Layer Tests)
```

### 3.2 Database population

The `DataLoader` class implements `CommandLineRunner` to automatically seed 10 writers and 10 titles upon startup if the database is empty.

```java
@Component
public class DataLoader implements CommandLineRunner {
    @Override
    public void run(String... args) {
        if (authorRepository.count() > 0) return;

        Author a1 = authorRepository.save(new Author("R.K. Narayan", "rk.narayan@booknest.in", 1906, "Indian"));
        // ... (Seeding continues)

        bookRepository.saveAll(List.of(
            new Book("Malgudi Days", "9780140185430", 1943, "Short Stories", a1)
        ));
    }
}
```

#### 📷 Screenshot 2 — H2 Console (`SELECT * FROM AUTHORS;` and `SELECT * FROM BOOKS;`)

![H2 Authors](screenshots/02a-h2-authors.png)
![H2 Books](screenshots/02b-h2-books.png)

### 3.3 Create operation

The system uses JSP forms with Spring tag libraries. Validation is enforced using `@Valid` and `BindingResult`.

#### 📷 Screenshot 3 — Blank "Register a Writer" form (`/authors/new`)

![Register Writer Blank](screenshots/03-add-author-blank.png)

#### 📷 Screenshot 4 — Writers list with success message after registering "Ruskin Bond"

*Email `ruskin.bond@booknest.in`, Year of birth 1934, Origin Indian.*

![Writer Added Success](screenshots/04-author-created-success.png)

#### 📷 Screenshot 5 — Duplicate-email error

*"An author with email 'ruskin.bond@booknest.in' already exists."*

![Duplicate Email Error](screenshots/05-author-duplicate-email.png)

#### 📷 Screenshot 6 — "Catalogue a Title" form (`/books/new`) including the Writer dropdown

![Catalogue Title Blank](screenshots/06-add-book-blank.png)

---

### 3.4 Read operation & JPQL join

The system fetches records into tabular views. A custom **inner join** is used for the comprehensive Catalogue Report.

```java
@Query("SELECT new com.library.dto.BookWithAuthorDTO(b.id, b.title, b.isbn, b.publicationYear, b.genre, a.name, a.nationality) " +
       "FROM Book b INNER JOIN b.author a ORDER BY a.name, b.title")
List<BookWithAuthorDTO> findAllBooksWithAuthors();
```

#### 📷 Screenshot 7 — Writers Directory (`/authors`)

![Writers Directory](screenshots/07-authors-list.png)

#### 📷 Screenshot 8 — Title Catalogue (`/books`)

![Title Catalogue](screenshots/08-books-list.png)

#### 📷 Screenshot 9 — Catalogue Report (`/books/report`) with the JPQL query displayed at the bottom

![Catalogue Report](screenshots/09-join-report.png)

### 3.5 Update operation

Updating involves pre-filling a form via `@PathVariable` ID lookup and persisting changes through the Service layer.

#### 📷 Screenshot 10 — Edit Writer form pre-filled

![Edit Writer Form](screenshots/10-edit-author-form.png)

#### 📷 Screenshot 11 — Writers Directory after update (success message + updated value)

![Writer Updated Success](screenshots/11-author-updated-success.png)

#### 📷 Screenshot 12 — Edit Title form pre-filled (Writer dropdown pre-selected)

![Edit Title Form](screenshots/12-edit-book-form.png)

---

## SECTION 4 — Testing

Unit tests cover the Repository layer (using `@DataJpaTest`) and the Service layer (using Mockito).

- **Total tests:** 37
- **Result:** All passing ✅

| Suite                                  | Tests |
| -------------------------------------- | ----- |
| `com.library.repository.AuthorRepositoryTest` | 10    |
| `com.library.repository.BookRepositoryTest`   | 10    |
| `com.library.service.BookServiceTest`         | 9     |
| `com.library.service.AuthorServiceTest`       | 8     |
| **Total**                                     | **37** |

#### 📷 Screenshot 13 — `mvn test` output

![mvn test](screenshots/13-mvn-test-output.png)

---

## SECTION 5 — Challenges & solutions

1. **JSP Rendering (404 Error)**
   - *Challenge:* Embedded Tomcat couldn't find the `webapp` folder when run as a WAR in the IDE.
   - *Solution:* Switched packaging to `JAR` and ensured `tomcat-embed-jasper` was in the default scope. The project is launched with `mvn spring-boot:run` for reliable JSP rendering.
2. **DTO Constructor Mismatch**
   - *Challenge:* JPQL "new" expressions require exact parameter matching.
   - *Solution:* Aligned the `BookWithAuthorDTO` constructor precisely with the JPQL `SELECT` order.
3. **Dropdown Binding**
   - *Challenge:* Binding a plain ID from the UI to a nested Author object.
   - *Solution:* Used `@RequestParam` to capture the ID, then manually fetched and set the Author entity before saving the Book.

---

## SECTION 6 — Dashboard

#### 📷 Screenshot 14 — BookNest Library Overview at `http://localhost:8082/`

The dashboard shows:
- The "BookNest" header with navigation links
- Two stat cards (Registered Writers | Catalogued Titles) side by side
- A Shortcuts grid (3 cards on row 1, 2 on row 2)

![Dashboard](screenshots/14-dashboard.png)

---

## SECTION 7 — GitHub repository

**URL:** <https://github.com/krishna8128/booknest-spring-boot>

### Run locally

```bash
git clone <your-repo-url>
cd <repo>/library-management
mvn spring-boot:run
```

Open <http://localhost:8082/>.

The H2 console is at <http://localhost:8082/h2-console> &middot; JDBC URL `jdbc:h2:mem:booknestdb` &middot; user `sa` &middot; no password.

### Run the tests

```bash
cd library-management
mvn test
```

---

<div align="center">
<sub>BookNest &middot; Built with ☕ Java 17, 🌿 Spring Boot 2.7, and 🛢️ H2.</sub>
</div>
