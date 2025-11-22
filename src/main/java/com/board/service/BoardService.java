package com.board.service;

import com.board.domain.Board;
import com.board.dto.BoardResponseDTO;
import com.board.mapper.BoardMapper;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class BoardService {
    private final BoardMapper boardMapper;

    public BoardService(BoardMapper boardMapper) {
        this.boardMapper = boardMapper;
    }

    public List<BoardResponseDTO> findAll() {
        List<Board> boards = boardMapper.findAll();
        List<BoardResponseDTO> list = new ArrayList<>();
        for (Board board : boards) {
            list.add(new BoardResponseDTO(board));
        }
        return list;
    }

    public BoardResponseDTO findOne(int id) {
        Board board = boardMapper.findOne(id);
        System.out.println(board.toString());
        return new BoardResponseDTO(board);
    }

    public void createBoard(Board board) {
        boardMapper.create(board);
    }

    public void updateBoard(Board board) {
        boardMapper.update(board);
    }

    public void deleteBoard(int id) {
        boardMapper.delete(id);
    }
}
