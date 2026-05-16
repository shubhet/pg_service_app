package com.example.pgmanagement.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class PgComment {

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "pg_comment_seq")
    @SequenceGenerator(name = "pg_comment_seq", sequenceName = "pg_comment_seq", allocationSize = 1)
    private Long id;

    private String userName;
    private String comment;

    @ManyToOne
    @JoinColumn(name = "pg_id")
    private PgDetails pgDetails;
}
