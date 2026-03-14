import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/feed_provider.dart';
import '../widgets/post_card.dart';
import '../widgets/post_shimmer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final ScrollController controller = ScrollController();

  var arrContent = [
    {
      "img":"https://i.pravatar.cc/150?img=1",
      "name":"Your Story"
    },
    {
      "img":"https://i.pravatar.cc/150?img=2",
      "name":"karennne"
    },
    {
      "img":"https://i.pravatar.cc/150?img=3",
      "name":"zackjohn"
    },
    {
      "img":"https://i.pravatar.cc/150?img=4",
      "name":"kieron_d"
    },
    {
      "img":"https://i.pravatar.cc/150?img=5",
      "name":"craig"
    },
  ];

  @override
  void initState() {
    super.initState();

    controller.addListener(() {

      final provider = context.read<FeedProvider>();

      if(controller.position.pixels >
          controller.position.maxScrollExtent - 400){

        provider.loadPosts();

      }

    });
  }

  @override
  Widget build(BuildContext context) {

    final provider = context.watch<FeedProvider>();

    /// Loading state
    if(provider.loading){
      return ListView.builder(
        itemCount:4,
        itemBuilder:(_,__) => PostShimmer(),
      );
    }

    return ListView.builder(

      controller: controller,
      itemCount: provider.posts.length + 1,

      itemBuilder:(context,index){

        /// STORIES SECTION
        if(index==0){

          return Column(
            children: [

              SizedBox(
                height:100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: arrContent.length,
                  itemBuilder:(context,i){

                    return Padding(
                      padding: EdgeInsets.only(left: i==0?20:15),
                      child: Column(
                        children: [

                          Stack(
                            children: [

                              /// Gradient Ring
                              Container(
                                padding: const EdgeInsets.all(2),
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xFFF58529),
                                      Color(0xFFDD2A7B),
                                      Color(0xFF8134AF),
                                      Color(0xFF515BD4),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                child: CircleAvatar(
                                  radius: 28,
                                  backgroundImage:
                                  NetworkImage(arrContent[i]["img"].toString()),
                                ),
                              ),

                              /// Blue + icon for Your Story
                              if(i == 0)
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: Container(
                                    height: 20,
                                    width: 20,
                                    decoration: BoxDecoration(
                                      color: Colors.blue,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: Colors.black,
                                        width: 2,
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.add,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                  ),
                                ),

                            ],
                          ),

                          const SizedBox(height:5),

                          SizedBox(
                            width:70,
                            child: Text(
                              arrContent[i]["name"].toString(),
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize:12),
                            ),
                          )

                        ],
                      ),
                    );

                  },
                ),
              ),

              const SizedBox(height:10)

            ],
          );

        }

        /// POSTS
        return PostCard(post: provider.posts[index-1]);

      },

    );
  }
}
