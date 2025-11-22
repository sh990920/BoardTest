package com.board.controller;

import com.board.domain.Board;
import com.board.dto.BoardResponseDTO;
import com.board.mapper.BoardMapper;
import com.board.service.BoardService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import java.util.List;

@Controller
public class BoardController {
    private final BoardService boardService;

    public BoardController(BoardService boardService) {
        this.boardService = boardService;
    }

    @GetMapping("/board/list")
    public String list(Model model) {
        List<BoardResponseDTO> list = boardService.findAll();
        model.addAttribute("list", list);
        // /WEB-INF/views/BoardList.jsp 로 이동
        return "boardList";
    }

    @GetMapping("/board/write")
    public String write(Model model) {
        return "boardWrite";
    }

    @PostMapping("/board/write")
    public String write(Board board) {
        boardService.createBoard(board);
        return "redirect:/board/list";
    }

    @GetMapping("/board/detail")
    public String detail(Integer id, Model model) {
        BoardResponseDTO dto = boardService.findOne(id);
        model.addAttribute("dto", dto);
        return "boardDetail";
    }

    @GetMapping("/board/delete")
    public String delete(Integer id, Model model) {
        boardService.deleteBoard(id);
        return "redirect:/board/list";
    }

    @GetMapping("/board/edit")
    public String edit(Integer id, Model model) {
        BoardResponseDTO dto = boardService.findOne(id);
        model.addAttribute("dto", dto);
        return "boardEdit";
    }

    @PostMapping("/board/edit")
    public String edit(Board board) {
        boardService.updateBoard(board);
        return "redirect:/board/list";
    }
}
