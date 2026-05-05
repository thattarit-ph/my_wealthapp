import 'package:flutter/material.dart';

class CreateAccount extends StatefulWidget {
  const CreateAccount({super.key});

  @override
  State<CreateAccount> createState() => _CreateAccountState();
}

class _CreateAccountState extends State<CreateAccount> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        toolbarHeight: 200,
        title: Padding(padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.account_balance,size: 30,),
            const Text("Wealth Ledger",style: TextStyle(fontSize: 29,fontWeight: FontWeight.bold)),
          ],),
        SizedBox(height: 45,),
        const Text("Create Account",style: TextStyle(fontSize: 45,fontWeight: FontWeight.bold),),SizedBox(height: 1,),

        const Text("Establish your secure client portal to begin precise asset tracking.",softWrap: true,overflow: TextOverflow.visible,style: TextStyle(fontSize: 20),)
      ],
        ),),),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Full name",style: TextStyle(fontWeight: FontWeight.w600,fontSize: 16),),SizedBox(height: 0.5,),
                TextField(keyboardType: TextInputType.name,
                  decoration: InputDecoration(hintText: "thattarit phonset",hintStyle: TextStyle(fontSize: 16,fontWeight: FontWeight.w100),border: OutlineInputBorder(),
                      enabledBorder: OutlineInputBorder(),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20,vertical: 15)),),

                SizedBox(height: 10,),
                const Text("Professional Email",style: TextStyle(fontWeight: FontWeight.w600,fontSize: 16),),SizedBox(height: 0.5,),
                TextField(keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(hintText: "sattawat@hotmail.com",hintStyle: TextStyle(fontSize: 16,fontWeight: FontWeight.w100),border: OutlineInputBorder(),
                      enabledBorder: OutlineInputBorder(),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20,vertical: 15)),),

                SizedBox(height: 10,),
                const Text("Secure Password",style: TextStyle(fontWeight: FontWeight.w600,fontSize: 16),),SizedBox(height: 0.5,),
                TextField(obscureText: true,
                  decoration: InputDecoration(hintText: "**********",hintStyle: TextStyle(fontSize: 16,fontWeight: FontWeight.w100),border: OutlineInputBorder(),
                      enabledBorder: OutlineInputBorder(),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20,vertical: 15)),),

                SizedBox(height: 35),
                ElevatedButton(onPressed: (){},style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown[900],foregroundColor: Colors.white,
                  shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero),
                  fixedSize: Size.fromHeight(60),
                ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Create Account",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600),),
                        SizedBox(width: 10,),
                        Icon(Icons.arrow_forward,size: 20,)],
                    )),

                const SizedBox(height: 1),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const Text("Already manage an account?",style: TextStyle(color: Colors.brown,fontSize: 17),),

                    TextButton(onPressed: (){}, child: const Text("Sing in",style: TextStyle(fontSize: 17,fontWeight: FontWeight.w600,color: Colors.green),))],),
                  ]
                )
          ),
        ],
      ),
      bottomNavigationBar: Container(height: 130,alignment: Alignment.topRight,padding: EdgeInsets.symmetric(horizontal: 25),
      child: Row(
        children: [
          Icon(Icons.lock,size: 25,),Text("Bank-Grade Security",style: TextStyle(fontWeight: FontWeight.bold),),SizedBox(width: 30),
          Icon(Icons.verified,size: 25,),Text("Trusted Platform"),
        ],
      ),
      ),
      );
  }
}
