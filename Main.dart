import 'package:flutter/material.dart';

void main() {
  runApp(QuoteApp());
}

class Quote {
  final String text;
  bool isFavorite;

  Quote({required this.text, this.isFavorite = false});
}

class QuoteApp extends StatefulWidget {
  @override
  _QuoteAppState createState() => _QuoteAppState();
}

class _QuoteAppState extends State<QuoteApp> {
  List<Quote> quotes = [
    Quote(text: "Believe you can and you're halfway there."),
    Quote(text: "Do what you can, with what you have, where you are."),
    Quote(text: "Keep your face always toward the sunshine—and shadows will fall behind you."),
    Quote(text: "The best way to predict the future is to create it."),
    Quote(text: "You miss 100% of the shots you don't take."),
    Quote(text: "Success is not final, failure is not fatal: It is the courage to continue that counts."),
    Quote(text: "Hardships often prepare ordinary people for an extraordinary destiny."),
    Quote(text: "Don't watch the clock; do what it does. Keep going."),
    Quote(text: "Everything you’ve ever wanted is on the other side of fear."),
    Quote(text: "Act as if what you do makes a difference. It does."),
    Quote(text: "Quality is not an act, it is a habit."),
    Quote(text: "You are never too old to set another goal or to dream a new dream."),
    Quote(text: "It always seems impossible until it is done."),
    Quote(text: "Try to be a rainbow in someone else's cloud."),
    Quote(text: "The only way to do great work is to love what you do."),
    Quote(text: "Great minds discuss ideas; average minds discuss events; small minds discuss people."),
    Quote(text: "You only live once, but if you do it right, once is enough."),
    Quote(text: "To live is the rarest thing in the world. Most people exist, that is all."),
    Quote(text: "Be the change that you wish to see in the world."),
    Quote(text: "In three words I can sum up everything I've learned about life: it goes on."),
    Quote(text: "No one can make you feel inferior without your consent."),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quotes App',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: Text("Quotes"),
            bottom: TabBar(
              tabs: [
                Tab(text: "All Quotes"),
                Tab(text: "Favorites"),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              buildQuoteList(quotes),
              buildQuoteList(quotes.where((q) => q.isFavorite).toList()),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildQuoteList(List<Quote> quoteList) {
    if (quoteList.isEmpty) {
      return Center(child: Text("No quotes here yet."));
    }
    return ListView.builder(
      itemCount: quoteList.length,
      itemBuilder: (context, index) {
        final quote = quoteList[index];
        return ListTile(
          title: Text(
            quote.text,
            style: TextStyle(fontSize: 16),
          ),
          trailing: IconButton(
            icon: Icon(
              quote.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: quote.isFavorite ? Colors.red : null,
            ),
            onPressed: () {
              setState(() {
                quote.isFavorite = !quote.isFavorite;
              });
            },
          ),
        );
      },
    );
  }
}