package com.library.config;

import com.library.entity.Author;
import com.library.entity.Book;
import com.library.repository.AuthorRepository;
import com.library.repository.BookRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.util.List;

@Component
public class DataLoader implements CommandLineRunner {

    private final AuthorRepository authorRepository;
    private final BookRepository bookRepository;

    @Autowired
    public DataLoader(AuthorRepository authorRepository, BookRepository bookRepository) {
        this.authorRepository = authorRepository;
        this.bookRepository = bookRepository;
    }

    @Override
    public void run(String... args) {
        if (authorRepository.count() > 0) return;

        Author a1  = authorRepository.save(new Author("R.K. Narayan",        "rk.narayan@booknest.in",       1906, "Indian"));
        Author a2  = authorRepository.save(new Author("Vikram Seth",         "vikram.seth@booknest.in",      1952, "Indian"));
        Author a3  = authorRepository.save(new Author("Arundhati Roy",       "arundhati.roy@booknest.in",    1961, "Indian"));
        Author a4  = authorRepository.save(new Author("Salman Rushdie",      "salman.rushdie@booknest.in",   1947, "British-Indian"));
        Author a5  = authorRepository.save(new Author("Khaled Hosseini",     "khaled.hosseini@booknest.in",  1965, "Afghan-American"));
        Author a6  = authorRepository.save(new Author("Paulo Coelho",        "paulo.coelho@booknest.in",     1947, "Brazilian"));
        Author a7  = authorRepository.save(new Author("Yuval Noah Harari",   "y.harari@booknest.in",         1976, "Israeli"));
        Author a8  = authorRepository.save(new Author("Margaret Atwood",     "m.atwood@booknest.in",         1939, "Canadian"));
        Author a9  = authorRepository.save(new Author("Chimamanda Adichie",  "c.adichie@booknest.in",        1977, "Nigerian"));
        Author a10 = authorRepository.save(new Author("Kazuo Ishiguro",      "k.ishiguro@booknest.in",       1954, "British"));

        bookRepository.saveAll(List.of(
            new Book("Malgudi Days",                "9780140185430", 1943, "Short Stories",      a1),
            new Book("A Suitable Boy",              "9780571171392", 1993, "Literary Fiction",   a2),
            new Book("The God of Small Things",     "9780679457312", 1997, "Literary Fiction",   a3),
            new Book("Midnight's Children",         "9780099578512", 1981, "Magical Realism",    a4),
            new Book("The Kite Runner",             "9781594631931", 2003, "Historical Fiction", a5),
            new Book("The Alchemist",               "9780062315007", 1988, "Allegorical",        a6),
            new Book("Sapiens: A Brief History",    "9780062316097", 2011, "Non-Fiction",        a7),
            new Book("The Handmaid's Tale",         "9780385490818", 1985, "Dystopian Fiction",  a8),
            new Book("Half of a Yellow Sun",        "9781400095209", 2006, "Historical Fiction", a9),
            new Book("Never Let Me Go",             "9781400078776", 2005, "Speculative Fiction", a10)
        ));
    }
}
