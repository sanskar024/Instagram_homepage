import 'dart:math';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:pinch_zoom_release_unzoom/pinch_zoom_release_unzoom.dart';
import '../models/post_model.dart';

class PostCard extends StatefulWidget {
  final Post post;

  const PostCard({super.key, required this.post});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {

  int pageIndex = 0;

  bool liked = false;
  bool saved = false;
  bool showHeart = false;

  int likes = 0;
  int comments = 0;

  final Random random = Random();
  final PageController controller = PageController();

  @override
  void initState() {
    super.initState();

    likes = random.nextInt(5000) + 100;
    comments = random.nextInt(500) + 10;
  }

  /// DOUBLE TAP LIKE
  void handleDoubleTap() {

    setState(() {
      if (!liked) {
        liked = true;
        likes++;
      }
      showHeart = true;
    });

    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) {
        setState(() {
          showHeart = false;
        });
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return RepaintBoundary(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// POST HEADER
          ListTile(
            leading: CircleAvatar(
              backgroundImage:
              CachedNetworkImageProvider(widget.post.profileImage),
            ),
            title: Text(widget.post.username),
            subtitle: Text(widget.post.location),
            trailing: const Icon(Icons.more_horiz),
          ),

          /// IMAGE CAROUSEL
          SizedBox(
            height: 350,
            child: PageView.builder(
              controller: controller,
              itemCount: widget.post.images.length,
              onPageChanged: (i) {
                setState(() {
                  pageIndex = i;
                });
              },
              itemBuilder: (context, index) {

                return GestureDetector(
                  onDoubleTap: handleDoubleTap,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [

                      /// PINCH ZOOM
                      PinchZoomReleaseUnzoomWidget(
                        child: CachedNetworkImage(
                          imageUrl: widget.post.images[index],
                          fit: BoxFit.cover,
                          width: double.infinity,

                          /// PERFORMANCE OPTIMIZATION
                          memCacheHeight: 600,
                          memCacheWidth: 600,
                          filterQuality: FilterQuality.medium,
                          fadeInDuration:
                          const Duration(milliseconds: 120),
                        ),
                      ),

                      /// HEART ANIMATION
                      AnimatedOpacity(
                        duration: const Duration(milliseconds: 200),
                        opacity: showHeart ? 1 : 0,
                        child: const Icon(
                          Icons.favorite,
                          color: Colors.white,
                          size: 100,
                        ),
                      ),

                    ],
                  ),
                );

              },
            ),
          ),

          /// DOT INDICATOR
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(widget.post.images.length, (i) {

              return Container(
                margin: const EdgeInsets.all(3),
                height: 6,
                width: 6,
                decoration: BoxDecoration(
                  color: pageIndex == i
                      ? Colors.blue
                      : Colors.grey,
                  shape: BoxShape.circle,
                ),
              );

            }),
          ),

          /// ACTION BUTTONS
          Row(
            children: [

              /// LIKE
              InkWell(
                onTap: () {
                  setState(() {
                    liked = !liked;
                    liked ? likes++ : likes--;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [

                      Icon(
                        liked
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: liked
                            ? Colors.red
                            : Colors.white,
                      ),

                      const SizedBox(width: 4),

                      Text(
                        likes.toString(),
                        style: const TextStyle(
                            color: Colors.white),
                      ),

                    ],
                  ),
                ),
              ),

              /// COMMENT
              InkWell(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      duration: Duration(seconds: 3),
                      content: Text(
                          "Comments not implemented"),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [

                      Image.asset(
                        "assets/image/Comment.png",
                        height: 19,
                      ),

                      const SizedBox(width: 6),

                      Text(
                        comments.toString(),
                        style: const TextStyle(
                            color: Colors.white),
                      ),

                    ],
                  ),
                ),
              ),

              /// SHARE
              InkWell(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      duration: Duration(seconds: 3),
                      content:
                      Text("Share not implemented"),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [

                      Image.asset(
                        "assets/image/Messanger.png",
                        height: 19,
                      ),

                      const SizedBox(width: 4),

                      Text(
                        comments.toString(),
                        style: const TextStyle(
                            color: Colors.white),
                      ),

                    ],
                  ),
                ),
              ),

              const Spacer(),

              /// SAVE
              IconButton(
                icon: Icon(
                  saved
                      ? Icons.bookmark
                      : Icons.bookmark_border,
                  color: Colors.white,
                ),
                onPressed: () {
                  setState(() {
                    saved = !saved;
                  });
                },
              ),

            ],
          ),

          /// CAPTION
          Padding(
            padding:
            const EdgeInsets.symmetric(horizontal: 12),
            child: Text(widget.post.caption),
          ),

          const SizedBox(height: 20),

        ],
      ),
    );
  }
}