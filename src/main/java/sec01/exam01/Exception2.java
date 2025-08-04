package sec01.exam01;

public class Exception2 {
	
	public static void check() throws ArithmeticException {
		System.out.println("내부 메소드");
		int div = 5 / 0;
	}

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		try {
			check();
		} catch(ArithmeticException e) {
			System.out.println("아");
		}
		
	}

}
