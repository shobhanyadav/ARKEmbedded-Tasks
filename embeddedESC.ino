
int pin_in = A1; // potentiometer wiper (speed input)

int pin_out = 9;  // PWM output to the MOSFET

int val1,val2,current=0;

float currentduty=0,previousduty=-1; // duty in %; -1 forces the first serial print

unsigned long int previous = 0; // time of the last ramp step (ms)


void setup() {

pinMode(pin_in,INPUT);

pinMode(pin_out,OUTPUT);

Serial.begin(9600);  // serial monitor at 9600 baud


}

void loop(){

val1 = analogRead(pin_in); // read the potentiometer

val2 = (255.0/1023.0)*val1; // scale 0-1023 to the PWM range 0-255

if(millis()-previous > 20){ // non-blocking timer

previous = millis();

if(current<val2){  // below target: speed up by one step (soft start)
  current = current+1;
}
else if(current>val2){  // above target: slow down by one step (soft stop)
  current = current-1;
}

analogWrite(pin_out,current);   // apply the new PWM value

 currentduty = (current*100)/255.0;  // convert PWM value to duty cycle in %
if(currentduty != previousduty){      // print only when the duty changes
  previousduty = currentduty;
  Serial.print("Duty: ");
  Serial.print(currentduty);
  Serial.println("%");
}
}
}