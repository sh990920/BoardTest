package com.board.domain;

import java.time.LocalDateTime;

public class Board {
    private Integer id;
    private String title;
    private String content;
    private String writer;
    private LocalDateTime createdAt;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public String getWriter() {
        return writer;
    }

    public void setWriter(String writer) {
        this.writer = writer;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }

    @Override
    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append("Board [id=").append(id)
                .append(", title=").append(title)
                .append(", content=").append(content)
                .append(", writer=").append(writer)
                .append(", createdAt=").append(createdAt)
                .append("]");
        return sb.toString();
    }
}
