timer++;

if timer >= 90
{
	trigger = true;
}


if trigger == false
{
	x = Oplayer.x - 32;
	y = Oplayer.y - 48;
} 

if timer >= 120
{
	instance_destroy();
}