package com.example.pgmanagement.controller;

import com.example.pgmanagement.entity.PgComment;
import com.example.pgmanagement.entity.PgDetails;
import com.example.pgmanagement.repository.CommentRepository;
import com.example.pgmanagement.service.PgService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/pg")
@RequiredArgsConstructor
@CrossOrigin("*")
public class PgController {

    private final PgService pgService;
    private final CommentRepository commentRepository;

    @PostMapping
    public PgDetails createPg(@RequestBody PgDetails pgDetails) {
        return pgService.save(pgDetails);
    }

    @GetMapping
    public List<PgDetails> getAllPg() {
        return pgService.getAll();
    }

    @GetMapping("/{id}")
    public PgDetails getById(@PathVariable Long id) {
        return pgService.getById(id);
    }

    @GetMapping("/filter")
    public List<PgDetails> filter(
            @RequestParam(required = false) String location,
            @RequestParam(required = false) String sharingType,
            @RequestParam(required = false) Double price) {

        return pgService.filter(location, sharingType, price);
    }

    @DeleteMapping("/{id}")
    public String delete(@PathVariable Long id) {
        pgService.delete(id);
        return "PG deleted successfully";
    }

    @PostMapping("/{pgId}/comments")
    public PgComment addComment(@PathVariable Long pgId,
                                @RequestBody PgComment comment) {

        PgDetails pg = pgService.getById(pgId);
        comment.setPgDetails(pg);

        return commentRepository.save(comment);
    }

    @GetMapping("/{pgId}/comments")
    public List<PgComment> getComments(@PathVariable Long pgId) {
        return commentRepository.findByPgDetailsId(pgId);
    }
}
