//make sure we at default look fly
image_index = 0;
// doesnt matter cutscene for another time
// if cutsceneStarted == true
// {
//	image_index = 1;
// }
 
 /*/debu messages for extra info
show_debug_message(bossState);
show_debug_message(activateFighting);
show_debug_message(maxAttacks);
show_debug_message(chosen);
show_debug_message(randomNumber);
 /*/
 //dwas
 


 
 
  //if fight started
  if room == LavaTip
  {

if bossFightStarted == true
{
	// set up some variables
	var target = Oplayer;
	var targetX = Oplayer.x;
	var targetY = Oplayer.y;
	var doer = Oboss;
	if HP == 3
	{
	var spdY = 4;
	var spdX = 4;
	}
	else if HP == 2
	{
	var spdY = 6;
	var spdX = 6;	
	}
	else if HP == 1
	{
	var spdY = 8;
	var spdX = 8;
	}
	
	
//if there are not 3 attacks and the timer is not going up, add an attack	
if bossState == state.main
{
	if maxAttacks != 3
		{
		AttackGoUpTimer++;
		
		if AttackGoUpTimer == 120
		{
			maxAttacks += 1;
			if maxAttacks != 3
			{
				AttackGoUpTimer = 0;
			}
		}
	}
}






//if we have 5 attacks, ignore al previous instructions and do a special attack.
if attacks == 3
{
	//do punishable burger stomp
	//move_towards_point()
	
	attacks = 0;
	bossState = state.specialAttack;
}//penis









//if we have  move than 1 attack, start attacking
if maxAttacks >= 1 && activateFighting == true
{
	activateFighting = false;
	bossState = state.specialAttack;
}




 

 
 
 //if there is a bossstate we shoudl switch between them
 
 switch (bossState)
 {
	case state.main:
	
		//boss patrols
		timer++;
		
		//wait a sec before the boss can attack again
		if timer >= 60
		{
			activateFighting = true;
		}
		
		
		
		//variable for how fast the boss goes in the main attack face
			x += theWay;
		
		//if we dont mee the wall we chill one way
		if (place_meeting(x + theWay, y, oWall))
		{
			//if we bump a wall we move 
			if theWay == -1
			{
				theWay = 1;
			}
			else if theWay == 1
			{
			theWay = -1;
			}
		}
		//do the x of the burger plus this speed, might change later
		
		//chosen = false;
		break;
		
		
		
		
		
		
		
		
		
	case state.attack:
	//if we have more than 1 attacks choose rng for the rest of the effect
	
	
	
	
	
	
	
	 
	if maxAttacks >= 1
	{
	 
	 if rngChosen == false
	 {
	 	randomNumber = random(5);
		
		rngChosen = true;
	}
		
		
		//set a little timer for when we can look at these variuables??
		timer++;
		if timer >= 30 
		{
	//var randomAttack = random(5);
		//if randomAttack == 1
		if chosen == false
		{
			timer = 0;
			chosen = true;
			locationX = Oplayer.x - 32;
			locationY = Oplayer.y - 32;
		}
		
		
		
		
		
		
		//
		
		// 
		//dash attack
		if randomNumber < 1.7
		{
			// give a little bit of time bofre the dash
			timer++;
			if timer >= 30
			{
		//do the burger dash
		//varible for distance
		var gotopointX = locationX - x;
		var gotopointY = locationY - y;
		
		//if we arent meeting the players target cords we change ( wanne change this to a single line of cord at one moment that saves, but will do that layer)
		if (abs(gotopointX) > spdX)
			{
				x += sign(gotopointX) * spdX;

			}
			else
			{
			x = locationX;
			//if we are at the right x palce, set that to true
			rightXPlace = true;
			}


			//exactly the same as the last one but for y
			if (abs(gotopointY) > spdY)
			{
				y += sign(gotopointY) * spdY;

			}
			else
			{
			y = locationY;	
			//if we are at the rgiht y palce, set that to true
			rightYPlace = true;
			//bossState = state.returning;
			}
		}
	}
	
	
	
	
	
	
	
	//
			//do multiple slams
			if randomNumber > 3.4
			{
				//set location like last example
				var gotopointX = locationX - x;
				var gotopointY = locationY - y;
				
				//do exactly the same
				if (abs(gotopointX) > spdX)
			{
				x += sign(gotopointX) * spdX;

			}
			else
			{
				x = locationX;
				rightXPlace = true;
				downSlam = true;
			}
					
					
			if downSlam == true
			{
			if (abs(gotopointY) > spdY)
			{
				y += sign(gotopointY) * spdY;

			}
			else
			{
			y = locationY;	
			rightYPlace = true;
			//downslam = false;
			//bossState = state.returning;
			}
		}
	}
			//
			
			
			
			
			//do multiple dashes
			if randomNumber > 1.7 && randomNumber < 3.4
			//do i ahve to say it again?
			{
				var gotopointX = locationX - x;
				var gotopointY = locationY - y;
				
			
			//if the dash is active do the same as last time
			if dashActive == true
			{	
			if (abs(gotopointX) > spdX)
			{
				x += sign(gotopointX) * spdX

			}
			else
			{
				x = locationX;
				rightXPlace = true;
				dashActive = false;
				//do dash again
				attackAgain += 1;
			}
			}
					
			
			if (abs(gotopointY) > spdY)
			{
				y += sign(gotopointY) * spdY

			}
			else
			{
			y = locationY;	
			rightYPlace = true;
			dashActive = true;
			//bossState = state.returning;
			}
			
			
			
		
	}
			
		//	if attackAgain < 5
		//	{
		//		bossState == state.attack;
		//	}
			//
			
			//if we are at the right x and y place, reset all variables, go to the return state, and dock an attack
			if rightXPlace == true && rightYPlace == true
			{
				rightYPlace = false;
				rightXPlace = false;
				bossState = state.returning;
				chosen = false;
				timer = 0;
				maxAttacks -= 1;
				rngChosen = false;
				attacks += 1;
				downSlam = false;
				dashActive = false;
			}
			
		} 
	}
	 
		break;
		
		
		
		
		
		
	 
	 //if the burger want to return to its main phase
	case state.returning:
	timer++;
		if timer >= 60
		{
			//go to original place
			var GoBackToStartBossY = homeY - y;
			
			//return to the start spot. and if you are there go back to the main phase
			if (abs(GoBackToStartBossY) > 2)
			{
				y += sign(GoBackToStartBossY) * 2
			}
			else
			{
			y = homeY;
			//activateFighting = true;
			timer = 0;
			maxAttacks -= 1;
			bossState = state.main;
			} 
		}	
		
		break;
		
		
		
		
		
		
		
		
		
		
	  //if we are doing a special attack
	  case state.specialAttack:
	  {
		  
		  if specialPhase == phase.goToMiddle
		  {
		  //go to the middle of the arena slowly
		  var midX = Oplayer.x;
		  var midY = 1228;
		  
		  
		  //go to middle of stage, make an energy ball//and some particles and then slam down creating a wave attack, after which youc an attack the boss
		  var dX = midX - x;
		  var dY = midY - y;
		  
		  if (abs(dX) > 1) 
		  {
		  x += sign(dX) * 1; 
		  }else{
		  x = midX;
		  }
		  
		  if (abs(dY) > 1) 
		  {
		  y += sign(dY) * 1; 
		  }else{
		  y = midY;
		  }
		  
		if x == midX && y == midY
		{
			specialPhase = phase.slam;
			specialTimer = 0;
		}
	}
		  
		  //give some time for the player to jump on the boss and make him able to be hurt by it
		  //damage, and return to the main state :)
		  
		 if specialPhase == phase.slam
		 {
			 specialTimer++;
			 if specialTimer >= 60
			 {
			 if !place_meeting(x,y + 1, oWall)
			 {
				 y += 7;
			 } else
			 {
				 //y = oWall;
				 //instead of this create them when touching the groun in the objects self
				 instance_create_layer(Oboss.x + 15, Oboss.y - 31,"Instances",oWaveLeft);
				 instance_create_layer(Oboss.x - 15, Oboss.y - 31,"Instances",oWaveRight);
				 specialTimer = 0;
				 specialPhase = phase.recover;
			 }
		}	  
	}
		  
		  
		  if specialPhase == phase.recover
		  {
			  
			  specialTimer++;  
			  
			  if place_meeting(x, y - 10,Oplayer) && triggerd == false
			  {
				  Oplayer.cutsceneRunning = true;
				  triggerd = true;
				  Oplayer.yspd -= 10;
				  HP -= 3;
				  specialTimer = 0;
			  }
			  
			  
			
			  if specialTimer == 180
			  {
				 triggerd = true;
				  specialTimer = 0;
				  specialPhase = phase.goToMiddle;
				  Oplayer.cutsceneRunning = false;
				  bossState = state.returning;
			  }
		  }  
	  }
	  break;
	  
	  
	  
	  
	  case state.dead:
	  {
		 bossFightStarted = false;
		 oButton.bossDefeated = true;
		 // sprite_index = deadBurger;
	  }
	  
	  break;
	  
	}
 
}











if triggerd == false
{
	sprite_index = sLevelEnd;
	
} else
{
	sprite_index = sBurgerHurt;
} 
if HP == 0
{
	sprite_index = sBossDead;
}
if HP == 0 && global.player_did_the_secret_thing[0] == true
{
	sprite_index = sRubble;
}



 
if HP == 0
	{
		timer++;
		//bossState = state.dead;
		bossFightStarted = false;
		oButton.bossDefeated = true;
		//specialTimer = 0;
		//instance_destroy();
		//Oplayer.cutsceneRunning = false;
		specialTimer ++;
		
		
		Oplayer.cutsceneRunning = true;
		
		
		if timer >= 1000
		{
			Oplayer.cutsceneRunning = false;
			instance_destroy();
		}
		
		if place_meeting( x, y, Oplayer) && global.player_did_the_secret_thing[0] == true
		{
			room_goto(Secret_Bossfight);
		}
	}
	
  }
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	if room == Secret_Bossfight
	{
		//give him lassers and rockets and shit idk man
		if bossFightStarted == true
{
	// set up some variables
	var target = Oplayer;
	var targetX = Oplayer.x;
	var targetY = Oplayer.y;
	var doer = Oboss;
	if HP == 3
	{
	var spdY = 10;
	var spdX = 10;
	}
	else if HP == 2
	{
	var spdY = 15;
	var spdX = 15;	
	}
	else if HP == 1
	{
	var spdY = 20;
	var spdX = 20;
	}
	
	
//if there are not 3 attacks and the timer is not going up, add an attack	
if bossState == state.main
{
	if maxAttacks != 3
		{
		AttackGoUpTimer++;
		
		if AttackGoUpTimer == 120
		{
			maxAttacks += 1;
			if maxAttacks != 3
			{
				AttackGoUpTimer = 0;
			}
		}
	}
}






//if we have 5 attacks, ignore al previous instructions and do a special attack.
if attacks == 3
{
	//do punishable burger stomp
	//move_towards_point()
	
	attacks = 0;
	bossState = state.specialAttack;
}//penis









//if we have  move than 1 attack, start attacking
if maxAttacks >= 1 && activateFighting == true
{
	activateFighting = false;
	bossState = state.attack;
}




 

 
 
 //if there is a bossstate we shoudl switch between them
 
 switch (bossState)
 {
	case state.main:
	
		//boss patrols
		timer++;
		
		//wait a sec before the boss can attack again
		if timer >= 60
		{
			activateFighting = true;
		}
		
		
		
		//variable for how fast the boss goes in the main attack face
			x += theWay;
		
		//if we dont mee the wall we chill one way
		if (place_meeting(x + theWay, y, oWall))
		{
			//if we bump a wall we move 
			if theWay == -1
			{
				theWay = 1;
			}
			else if theWay == 1
			{
			theWay = -1;
			}
		}
		//do the x of the burger plus this speed, might change later
		
		//chosen = false;
		break;
		
		
		
		
		
		
		
		
		
	case state.attack:
	//if we have more than 1 attacks choose rng for the rest of the effect
	
	
	
	
	
	
	
	 
	if maxAttacks >= 1
	{
	 
	 if rngChosen == false
	 {
	 	randomNumber = random(5);
		
		rngChosen = true;
	}
		
		
		//set a little timer for when we can look at these variuables??
		timer++;
		if timer >= 30 
		{
	//var randomAttack = random(5);
		//if randomAttack == 1
		if chosen == false
		{
			timer = 0;
			chosen = true;
			locationX = Oplayer.x - 32;
			locationY = Oplayer.y - 32;
		}
		
		
		
		
		
		
		//
		
	/*/	// 
		//dash attack
		if randomNumber < 5
		{
			// give a little bit of time bofre the dash
			timer++;
			if timer >= 30
			{
		//do the burger dash
		//varible for distance
		var gotopointX = locationX - x;
		var gotopointY = locationY - y;
		
		//if we arent meeting the players target cords we change ( wanne change this to a single line of cord at one moment that saves, but will do that layer)
		if (abs(gotopointX) > spdX)
			{
			instance_create_layer( Oplayer.x - 36, y - 250, "Instances" , oRocket);
			//if we are at the right x palce, set that to true
			rightXPlace = true;
			}


			//exactly the same as the last one but for y
			if (abs(gotopointY) > spdY)
			{
				oRocket.y += sign(gotopointY) * spdY;
			}
			else
			{
			//if we are at the rgiht y palce, set that to true
			rightYPlace = true;
			//bossState = state.returning;
			}
		}
	}
	
	
	
	/*/
	
	
	
	//
			//lasers
			if randomNumber < 5
			{
				//set location like last example
				var gotopointX = locationX;
				var gotopointY = locationY;	
				
				//do exactly the same
				if (abs(gotopointX) > spdX)
			{
				otherTimer++;
				
				if triggerd == false
				{
					triggerd = true;
					instance_create_layer(Oplayer.x-32, Oplayer.y-48, "Instances" , oTarget);
				}
					
				if otherTimer == 90
				{
					letsGo1 = oTarget.x;
					letsgo2 = oTarget.y; 
				}
				
				if otherTimer == 123 && triggerd == true
				{
					//instance_destroy(oTarget);
					triggerd = false;
					otherTimer = 0;
					instance_create_layer(letsGo1, letsgo2, "Instances" , oLaser);
					triggerd2 = true;
				}	
			}
			
			if triggerd2 == true && otherTimer == 30
			{
				instance_destroy(oLaser);
			}
			
			
					
			if downSlam == true
			{
			if (abs(gotopointY) > spdY)
			{
				y += sign(gotopointY) * spdY;

			}
			else
			{
			y = locationY;	
			rightYPlace = true;
			//downslam = false;
			//bossState = state.returning;
			}
		}
	}
			//i also want laser that show lil marker and then goes booooom and the laser beam goes there
			//plus lil sword swing that does damage
/*/			
			
			
			//do multiple dashes
			if randomNumber > 1.7 && randomNumber < 3.4
			//do i ahve to say it again?
			{
				var gotopointX = locationX - x;
				var gotopointY = locationY - y;
				
			
			//if the dash is active do the same as last time
			if dashActive == true
			{	
			if (abs(gotopointX) > spdX)
			{
				x += sign(gotopointX) * spdX

			}
			else
			{
				x = locationX;
				rightXPlace = true;
				dashActive = false;
				//do dash again
				attackAgain += 1;
			}
			}
					
			
			if (abs(gotopointY) > spdY)
			{
				y += sign(gotopointY) * spdY

			}
			else
			{
			y = locationY;	
			rightYPlace = true;
			dashActive = true;
			//bossState = state.returning;
			}
			
			
			
		
	}
	/*/		
		//	if attackAgain < 5
		//	{
		//		bossState == state.attack;
		//	}
			//
			
			//if we are at the right x and y place, reset all variables, go to the return state, and dock an attack
			if rightXPlace == true && rightYPlace == true
			{
				rightYPlace = false;
				rightXPlace = false;
				bossState = state.returning;
				chosen = false;
				timer = 0;
				maxAttacks -= 1;
				rngChosen = false;
				attacks += 1;
				downSlam = false;
				dashActive = false;
			}
			
		} 
	}
	 
		break;
		
		
		
		
		
		
	 
	 //if the burger want to return to its main phase
	case state.returning:
	timer++;
		if timer >= 60
		{
			//go to original place
			var GoBackToStartBossY = homeY - y;
			
			//return to the start spot. and if you are there go back to the main phase
			if (abs(GoBackToStartBossY) > 2)
			{
				y += sign(GoBackToStartBossY) * 2
			}
			else
			{
			y = homeY;
			//activateFighting = true;
			timer = 0;
			maxAttacks -= 1;
			bossState = state.main;
			} 
		}	
		
		break;
		
		
		
		
		
		
		
		
		
		
	  //if we are doing a special attack
	  case state.specialAttack:
	  {
		  
		  if specialPhase == phase.goToMiddle
		  {
		  //go to the middle of the arena slowly
		  var midX = Oplayer.x;
		  var midY = 1228;
		  
		  
		  //go to middle of stage, make an energy ball//and some particles and then slam down creating a wave attack, after which youc an attack the boss
		  var dX = midX - x;
		  var dY = midY - y;
		  
		  if (abs(dX) > 1) 
		  {
		  x += sign(dX) * 1; 
		  }else{
		  x = midX;
		  }
		  
		  if (abs(dY) > 1) 
		  {
		  y += sign(dY) * 1; 
		  }else{
		  y = midY;
		  }
		  
		if x == midX && y == midY
		{
			specialPhase = phase.slam;
			specialTimer = 0;
		}
	}
		  
		  //give some time for the player to jump on the boss and make him able to be hurt by it
		  //damage, and return to the main state :)
		  
		 if specialPhase == phase.slam
		 {
			 specialTimer++;
			 if specialTimer >= 60
			 {
			 if !place_meeting(x,y + 1, oWall)
			 {
				 y += 7;
			 } else
			 {
				 //y = oWall;
				 //instead of this create them when touching the groun in the objects self
				 instance_create_layer(Oboss.x + 15, Oboss.y - 31,"Instances",oWaveLeft);
				 instance_create_layer(Oboss.x - 15, Oboss.y - 31,"Instances",oWaveRight);
				 specialTimer = 0;
				 specialPhase = phase.recover;
			 }
		}	  
	}
		  
		  
		  if specialPhase == phase.recover
		  {
			  
			  specialTimer++;  
			  
			  if place_meeting(x, y - 10,Oplayer) && triggerd == false
			  {
				  Oplayer.cutsceneRunning = true;
				  triggerd = true;
				  Oplayer.yspd -= 10;
				  HP -= 3;
				  specialTimer = 0;
			  }
			  
			  
			
			  if specialTimer == 180
			  {
				 triggerd = true;
				  specialTimer = 0;
				  specialPhase = phase.goToMiddle;
				  Oplayer.cutsceneRunning = false;
				  bossState = state.returning;
			  }
		  }  
	  }
	  break;
	  
	  
	  
	  
	  case state.dead:
	  {
		 bossFightStarted = false;
		 oButton.bossDefeated = true;
		 // sprite_index = deadBurger;
	  }
	  
	  break;
	  
	}
 
}











if triggerd == false
{
	sprite_index = sLevelEnd;
	
} else
{
	sprite_index = sBurgerHurt;
} 
if HP == 0
{
	sprite_index = sBossDead;
}
if HP == 0 && global.player_did_the_secret_thing[0] == true
{
	sprite_index = sRubble;
}



 
if HP == 0
	{
		timer++;
		//bossState = state.dead;
		bossFightStarted = false;
		oButton.bossDefeated = true;
		//specialTimer = 0;
		//instance_destroy();
		//Oplayer.cutsceneRunning = false;
		specialTimer ++;
		
		
		Oplayer.cutsceneRunning = true;
		
		
		if timer >= 1000
		{
			Oplayer.cutsceneRunning = false;
			instance_destroy();
		}
		
		if place_meeting( x, y, Oplayer) && global.player_did_the_secret_thing[0] == true
		{
			room_goto(Secret_Bossfight);
		}
	}
		
		
		
		
		
		
	}

