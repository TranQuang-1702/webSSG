/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dal;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import model.Evidence;

/**
 *
 * @author ASUS
 */
public class evidenceDAO extends DBContext{
    private final String GET_EVIDENCE_BY_SITUATION  = "SELECT id, situation_id, evidence_name, description, evidence_image " +
                       "FROM evidences WHERE situation_id = ?";
    
    
    public Evidence getEvidenceBySituationId(int situationId) {
        
        
        try ( PreparedStatement ps = c.prepareStatement(GET_EVIDENCE_BY_SITUATION)) {
            
            ps.setInt(1, situationId);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                // Tạo đối tượng Evidence và gán giá trị từ DB
                Evidence ev = new Evidence();
                ev.setId(rs.getInt("id"));
                ev.setSituationId(rs.getInt("situation_id"));
                ev.setEvidenceName(rs.getNString("evidence_name")); 
                ev.setDescription(rs.getNString("description"));
                ev.setEvidenceImage(rs.getString("evidence_image"));
                
                return ev;
            }
        } catch (Exception e) {
            System.out.println("Lỗi tại EvidenceDao: " + e.getMessage());
            e.printStackTrace();
        }
        return null; 
    }

}
