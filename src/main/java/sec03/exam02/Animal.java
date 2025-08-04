package sec03.exam02;

public interface Animal {
//	public static final String kind = ""; ////상수랑 변수랑 기계어에서 전혀 다르게 처리함
//	public void breathe() { //default: 메소드 선언을 해 준다
//		
//	}
	
	public abstract void sound(); //추상 메소드 선언 = void sound(); 인터페이스에서는 항상 public abstract void 형식임
}
