package sec01.exam01;

public class Exception3 {
	public static void method() throws ClassNotFoundException {
		Class.forName("dskfjdskfjs");
	}
	
	public static void main(String[] args) {
		// TODO Auto-generated method stub
		try {
			method();
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
}
