#import "config.typ": *

#let header ={
   std.place(
    top+left,
    align(center , [ĐẠI HỌC QUỐC GIA HÀ NỘI\
    *TRƯỜNG ĐẠI HỌC CÔNG NGHỆ* \
    *---------------------------*]) 
      
)
    std.place(
    top+right,
    align(center , [*CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM* \
    #text(size: 12pt, "Độc lập - Tự do - Hạnh phúc", weight: "bold") \
    *--------------------------*\
  ]))
}

#let Dateline(place, datetime) = {
  std.place(
  right,
  dy: +2cm,
  [
    _#place, ngày #datetime.day() tháng #datetime.month() năm #datetime.year() _
  ]
)
}

#let Title(title, size:13pt) = {
  text(size: size, align(center, [#title]), weight: "bold")
}

#let Signatories(dx1:+1cm, dx2:+12cm, dy1:+14cm, dy2:+14cm, ) = {
  std.place(left + top,
      dy: dy1,
      dx: dx1,
      [*XÁC NHẬN CỦA PHÒNG ĐÀO TẠO*]
  )
  std.place(left + top,
      dy: dy2,
      dx: dx2,
      [
      *SINH VIÊN *
      ]
  )
}
#let StudentInformation(dx1:0cm, dy1: +7cm, dx2:+9cm, dy2:+7cm, name, studentID, birthDate, department, class, content) = {
  std.place(left + top,
    dy: dy1,
    dx: dx1,
    [
      
      Họ và tên: #name\
      Mã số sinh viên: #studentID\
      Lớp khóa học: #class\
      #content
    ]
)
  std.place(left + top,
      dy: dy2,
      dx: dx2,
      [
        Ngày sinh: #birthDate.day()/#birthDate.month()/#birthDate.year()\
        Viện: #department\
        Ngành học: #major
        
      ]
)
}

#let Recipient(dx1:0cm, dy1: +5cm, dx2:+3cm, dy2:+5cm,recipient) = {
  std.place(left + top,
    dy: dy1,
    dx: dx1,
    text(weight: "bold", "Kính gửi: ")
  )
  std.place(left + top,
      dy: dy2,
      dx: dx2,
      [-~#recipient.join(",", last: "\n- ")]
      
  )
}

