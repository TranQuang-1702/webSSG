package dal;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import model.Choice;
import model.Situation;

public class gameDAO extends DBContext {
    
    // SQL Queries
    private final String GET_SITUATION_BY_ID = "SELECT * FROM situations WHERE id = ?";
    
    //
    private final String GET_CHOICE_BY_SITUATION = "SELECT * FROM choices WHERE current_situation_id = ?";
    
    // 
    private final String GET_ENDINGS_BY_STORY = "SELECT * FROM situations WHERE is_ending = 1 AND story_id = ?";
    
    // Lấy tình huống đầu tiên của một Story (ID nhỏ nhất trong story đó)
    private final String GET_FIRST_SITUATION = "SELECT TOP 1 * FROM situations WHERE story_id = ? ORDER BY id ASC";

    public Situation getSituationById(int id) {
        try (PreparedStatement ps = c.prepareStatement(GET_SITUATION_BY_ID)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new Situation(
                    rs.getInt("id"),
                    rs.getNString("content"),
                    rs.getString("image_url"),
                    rs.getInt("is_ending"),
                    rs.getInt("health_score"),
                        rs.getInt("story_id")
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    // SỬA TÊN HÀM và THÊM tham số storyId
    public ArrayList<Situation> getAllEndings(int storyId) {
        ArrayList<Situation> list = new ArrayList<>();
        try (PreparedStatement ps = c.prepareStatement(GET_ENDINGS_BY_STORY)) {
            ps.setInt(1, storyId); // Chỉ lấy ending của truyện này
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Situation(
                    rs.getInt("id"), 
                    rs.getNString("content"),
                    rs.getString("image_url"),
                    rs.getInt("is_ending"),
                    rs.getInt("health_score"),
                        rs.getInt("story_id")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // THÊM HÀM MỚI QUAN TRỌNG: Để bắt đầu game
    public Situation getFirstSituationByStory(int storyId) {
        try (PreparedStatement ps = c.prepareStatement(GET_FIRST_SITUATION)) {
            ps.setInt(1, storyId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new Situation(
                    rs.getInt("id"),
                    rs.getNString("content"),
                    rs.getString("image_url"),
                    rs.getInt("is_ending"),
                    rs.getInt("health_score"),
                        rs.getInt("story_id")
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public ArrayList<Choice> getChoicesBySituationId(int situationId) {
        ArrayList<Choice> list = new ArrayList<>();
        // Bảng choices không đổi cấu trúc nên giữ nguyên logic, chỉ cần check connection
        try (PreparedStatement ps = c.prepareStatement(GET_CHOICE_BY_SITUATION)) {
            ps.setInt(1, situationId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Choice(
                    rs.getInt("id"),
                    rs.getInt("current_situation_id"),
                    rs.getNString("choice_text"),
                    rs.getInt("next_situation_id")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}