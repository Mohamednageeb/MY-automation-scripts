#! /bin/bash
echo " Hi my Dear Admin chose what you want\n"
echo "1) ADD USER"
echo "2) DELETE USER"

read choice
case $choice in
	1)

echo "hi mr sexy ples enter the username you want add\n"
read username
grep -w "^$username" /etc/passwd



while [[ $? -eq 0 || -z "$username" ]] ; do

	if [[ -z "$username" ]] ; then
		echo "you lil monky why you did nott write the damn name , try again monky!!"
		read username
		grep -w "^$username" /etc/passwd


	 else

	echo "this user is aready exisets ples try anthor bitch"
	read username
	grep -w "^$username" /etc/passwd

fi

done
	echo " perfect name,please enter ur damn passwd bitch"
	read passwd
	encript=$(echo $passwd |openssl passwd -1 -stdin)
	useradd -m -d /home/$username $username -p $encript
	echo "congratalution my sexy bich you have add a sexy user as you "
	;;

	2)
		echo "please enter the username that you want to kill!"
		read username
		grep -w "^$username" /etc/passwd

while [[ $? !=  0  ]] ; do

	if [[ -z "$username" ]] ; then
		echo " Are you stuiped??how can i delet something i dont have?? ,you got lost one life , gave me a name!!" \ 
			read username
			grep -w "^$username" /etc/passwd
else 
	echo "i know it from the start , it ganna be a hard time with you!!!!\ monkyyyyy this user are aready not exit \right a viald one!"
	read username
	grep -w "^$username" /etc/passwd
		
fi
done
	userdel -r "$username"

	echo "DELETED SUCSISFIULY" 
	echo "see you soon!"


esac
