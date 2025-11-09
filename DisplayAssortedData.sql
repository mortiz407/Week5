--Manuel Ortiz
select a.userid
from userbase a
left join orders b
on a.userid = b.userid
where b.userid is null;

commit;

select a.productcode
from productlist a 
left join reviews b
on a.productcode = b.productcode
where b.productcode is null;

commit;

select userid,
firstname,
lastname,
username,
password,
email,
birthday,
walletfunds,
'Adult' as AgeGroup
from userbase
where birthday <= add_months(sysdate, -12*18)
union all
select userid,
firstname,
lastname,
username,
password,
email,
birthday,
walletfunds,
'Minor' as AgeGroup
from userbase
where birthday > add_months(sysdate, -12*18);

commit;

select productcode,
productname,
publisher,
genre,
releasedate,
price,
description,
'On Sale' as Pricestatus
from productlist
where price <= 20
union all
select productcode,
productname,
publisher,
genre,
releasedate,
price,
description,
'Great Price' as Pricestatus
from productlist
where price > 20;

commit;

select a.userid
from userprofile a 
join userlibrary b
on a.userid = b.userid
where b.productcode = 'GAME6'
and a.imagefile is not null;

commit;

select productcode
from wishlist
where position in (1, 2)
intersect 
select productcode
from reviews
where rating >= 3;

commit;

select a.username as user_name_1,
b.username as user_name_2,
a.birthday
from userbase a 
join userbase b
on a.birthday = b.birthday
and a.userid <> b.userid
order by a.birthday;

commit;

select *
from userlibrary
cross join wishlist;

commit;

select to_char(userid) as id,
username as name,
email as contact,
'User' as type
from userbase
union all
select to_char(productcode) as id,
productname as name,
publisher as contact,
'Product' as type
from productlist;

commit;

select to_char(senderid) as id,
content as message,
datesent as messagedate,
'Chat Message' as type
from chatlog
union all
select to_char(userid) as id,
description as message,
sysdate as messagedate,
'Profile Update' as type
from userprofile;

commit;

select a.username
from userbase a
left join infractions b
on a.userid = b.userid
where b.userid is null;

commit;

select a.title,
a.description
from communityrules a
left join infractions b
on a.rulenum = b.rulenum
where b.rulenum is null;

commit;

select a.username,
a.email
from userbase a 
join infractions b
on a.userid = b.userid 
where b.penalty is not null;

commit;

select a.dateassigned
from infractions a
join usersupport b
on trunc(a.dateassigned) = trunc(b.datesubmitted)
order by a.dateassigned;

commit;

select a.title,
b.penalty
from communityrules a
left join infractions b
on a.rulenum = b.rulenum
order by a.title;

commit;

select rulenum,
title,
description,
severitypoint,
'Banable' as status
from communityrules
where severitypoint >= 10
union all
select rulenum,
title,
description,
severitypoint,
'Appealable' as status
from communityrules
where severitypoint < 10;

commit;

select ticketid,
email,
issue,
datesubmitted,
dateupdated,
status,
'High Priority' as type
from usersupport
where status <> 'Closed'
and dateupdated <= sysdate - 7
union all
select ticketid,
email,
issue,
datesubmitted,
dateupdated,
status,
'Normal' as type
from usersupport
where status <> 'Closed'
and dateupdated > sysdate - 7;

commit;

select *
from usersupport
cross join infractions;

commit;

select a.ticketid as ticket_1,
b.ticketid as ticket_2,
trunc(a.dateupdated)
from usersupport a
join usersupport b
on trunc(a.dateupdated) = trunc(b.dateupdated)
and a.ticketid < b.ticketid
where a.status = 'Closed'
and b.status = 'Closed'
order by trunc(a.dateupdated);

commit;

select to_char(userid) as id,
username as name,
email as contact,
'User Account' as type
from userbase
union all
select to_char(userid) as id,
'Infraction: ' || rulenum as name,
to_char(penalty) as contact,
'infraction' as type
from infractions;

commit;