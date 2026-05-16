package com.example.pgmanagement.repository;

import com.example.pgmanagement.entity.PgComment;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface CommentRepository extends JpaRepository<PgComment, Long> {
    List<PgComment> findByPgDetailsId(Long pgId);
}
