package com.example.pgmanagement.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class PgDetails {

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "pg_details_seq")
    @SequenceGenerator(name = "pg_details_seq", sequenceName = "pg_details_seq", allocationSize = 1)
    private Long id;

    private String pgName;
    private String location;
    private String sharingType;
    private Double price;

    private String ownerName;
    private String ownerEmail;
    private String ownerPhone;

    private String description;
}
