package com.board.mapper;

import com.board.domain.Board;

import java.util.List;

public interface BoardMapper {
    List<Board> findAll();
    Board findOne(int id);
    void create(Board board);
    void update(Board board);
    void delete(int id);


}
