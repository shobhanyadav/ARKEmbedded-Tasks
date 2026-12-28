
// This is for the bonus task

int pin_in = A1; // potentiometer wiper (speed input)

int pin_out = 9;  // PWM output to the MOSFET 

int pin_cutoff = A0; // battery voltage sense (through a voltage divider)

int cutoff = 9;// low-battery threshold in volts

int val1,val2,val3,current=0;

float currentduty=0,previousduty=-1;// duty in %; -1 forces the first serial print

unsigned long int previous = 0;// time of the last ramp step (ms)

void setup() {

pinMode(pin_in,INPUT);

pinMode(pin_out,OUTPUT);

Serial.begin(9600);// serial monitor at 9600 baud


}

void loop(){

val1 = analogRead(pin_in);// read the potentiometer

val2 = (255.0/1023.0)*val1;  // scale 0-1023 to the PWM range 0-255

val3 = (15.0/1023.0)*(analogRead(pin_cutoff)); // calculating current battery voltage


if(millis()-previous > 20){ // non-blocking timer

previous = millis();

if(val3<cutoff){ // battery below the cutoff

  val2=0;   // force target speed to zero
  Serial.print("Battery Low  ");

}

if(current<val2){   // below target: speed up by one step (soft start)
  current = current+1;
}
else if(current>val2){ // above target: slow down by one step (soft stop)
  current = current-1;
}

analogWrite(pin_out,current);  // apply the new PWM value

 currentduty = (current*100)/255.0;  // convert PWM value to duty cycle in %
if(currentduty != previousduty){    // print only when the duty changes
  previousduty = currentduty;
  Serial.print("Duty: ");
  Serial.print(currentduty);
  Serial.println("%");
}
}
}