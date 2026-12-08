class Person {
name: string;
constructor(name: string) {
this.name = name;
}
display(): void {

console.log("Name: " + this.name);
}
}
class Student extends Person {
mark: number;
constructor(name: string, mark: number) {
super(name);
this.mark = mark;
}
show(): void {
console.log("Mark: " + this.mark);
}
}
let s = new Student("Thiru", 90);
s.display();
s.show();