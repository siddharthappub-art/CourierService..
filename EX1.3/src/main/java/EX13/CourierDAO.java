package EX13;

import java.sql.*;
import java.util.*;

public class CourierDAO {

    public void addCourier(Courier c) throws Exception {

        Connection con = DBUtil.getConnection();

        String sql = "INSERT INTO courier "
                + "(sender, weight, destination, charge) "
                + "VALUES (?, ?, ?, ?)";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, c.getSender());
        ps.setDouble(2, c.getWeight());
        ps.setString(3, c.getDestination());
        ps.setDouble(4, c.getCharge());

        ps.executeUpdate();

        ps.close();
        con.close();
    }

    public List<Courier> getAllCouriers() throws Exception {

        List<Courier> list = new ArrayList<>();

        Connection con = DBUtil.getConnection();

        Statement st = con.createStatement();

        ResultSet rs = st.executeQuery(
            "SELECT * FROM courier ORDER BY id"
        );

        while (rs.next()) {

            Courier c = new Courier(
                rs.getInt("id"),
                rs.getString("sender"),
                rs.getDouble("weight"),
                rs.getString("destination"),
                rs.getDouble("charge")
            );

            list.add(c);
        }

        rs.close();
        st.close();
        con.close();

        return list;
    }
}