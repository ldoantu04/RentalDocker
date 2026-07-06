package com.example.rental.repository;

import com.example.rental.domain.ChatConversationStatus;
import com.example.rental.model.ChatConversation;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

//Dùng spring jpa để tương tác với database
public interface ChatConversationRepository extends JpaRepository<ChatConversation, Long> {
    List<ChatConversation> findByNguoiDungIdAndTrangThaiOrderByNgaySuaDesc(Long nguoiDungId, ChatConversationStatus trangThai); // Select * from chat_conversation where nguoi_dung_id = ? and trang_thai = ? order by ngay_sua desc
    List<ChatConversation> findByNguoiDungIdOrderByNgaySuaDesc(Long nguoiDungId);
}
