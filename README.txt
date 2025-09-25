# foodapp-lab7-jndi (Tomcat 10.1 / Jakarta Servlet 6)

โครงการนี้ไม่ hardcode user/password ในโค้ด Java
- กำหนดผ่าน JNDI ในไฟล์: src/main/webapp/META-INF/context.xml
- DBConnector จะ lookup ที่ชื่อ java:comp/env/jdbc/foodDS

วิธีใช้ (NetBeans)
1) File → Open Project… → เลือกโฟลเดอร์ `foodapp-lab7-jndi`
2) ปรับ username/password/url ใน `src/main/webapp/META-INF/context.xml`
3) รันโปรเจกต์บน Apache Tomcat 10.1
4) เปิด http://localhost:8084/foodapp-lab7-jndi/

หมายเหตุ:
- `mysql-connector-j` ถูกแนบใน WAR แล้ว
- ถ้า resource lookup fail ตรวจ Log: ชื่อ JNDI ต้อง `jdbc/foodDS`
