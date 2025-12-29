#import "config.typ": weight, font, size, datetime, place, title, name, class, birthDate, department, major, studentID, recipient
#import "elements.typ": header, Dateline, Title, StudentInformation, Signatories, Recipient
#set text(
  size: size,
  font: font,
  weight: weight,

)

#header
#Dateline(place, datetime)
#v(4cm)
#Title(title)
#Recipient(recipient)
#StudentInformation(name, studentID, birthDate, department, class,
[     Thời gian đề nghị xét tốt nghiệp: Đợt 01, tháng 1 năm 2026.\
      Lí do đề nghị xét tốt nghiệp sớm: Do đã hoàn thành toàn bộ chương trình học và đáp ứng đầy đủ các điều kiện tốt nghiệp theo quy định, em xin xét tốt nghiệp sớm trong đợt 01, tháng 1 năm 2026.\
      Kính đề nghị Nhà trường xem xét nguyện vọng trên.\
      Em xin trân thành cảm ơn.
]
)
#Signatories()
