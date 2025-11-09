module tip_jar::tip_jar;

//importarea structurilor pe care le folosim
use sui::sui::SUI;
use sui::coin::Coin;

//definesc tipul de data tip_jar
public struct TipJar has key {
    id: UID,
    amount: u64,
    no_of_tips: u64,
    owner: address,

}

//am creat obiectul
fun init(ctx: &mut TxContext){
    let tip_jar= TipJar {
        id: object::new(ctx),
        amount: 0,
        no_of_tips: 0,
        owner: ctx.sender(),
    };
    //fac obiectul de tip shared
    sui::transfer::share_object( tip_jar);
}


public fun tip(tip_jar: &mut TipJar, payment: Coin<SUI>){
    tip_jar.no_of_tips = tip_jar.no_of_tips + 1;
    tip_jar.amount = tip_jar.amount + payment.balance().value();

    sui::transfer::public_transfer(payment,  tip_jar.owner);

}