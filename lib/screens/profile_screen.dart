import 'package:flutter/material.dart';
import 'package:wisata_candi/widgets/profile_info_item.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isSignedIn = false;
  String username = '';
  String fullName = '';
  int favoriteCandiCount = 0;

  void signIn() {
    setState(() {
      isSignedIn = !isSignedIn;
    });
  }
  void signOut() {
    setState(() {
      isSignedIn = !isSignedIn;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: 200,
            width: double.infinity,
            color: Colors.deepPurple,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child:
                    Padding(
                      padding: const EdgeInsets.only(top: 200-50),
                      child:
                        Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.deepPurple, width: 2.0),
                                shape: BoxShape.circle,
                              ),
                              child: CircleAvatar(
                                radius: 50,
                                backgroundImage: AssetImage('assets/images/placeholder_image.png'),
                              ),
                            ),
                            if (isSignedIn)
                              IconButton(
                                onPressed: () {},
                                icon: Icon(Icons.camera_alt, color: Colors.deepPurple[50]),
                              ),
                          ],
                        ),
                    ),
                ),

                SizedBox(height: 20.0),
                Divider(color: Colors.deepPurple[100]),
                SizedBox(height: 4.0),
                ProfileInfoItem(
                  icon: Icons.lock,
                  label: 'pengguna',
                  value: username,
                  iconColor: Colors.amber,
                ),
                SizedBox(height: 4.0),
                Divider(color: Colors.deepPurple[100]),
                SizedBox(height: 4.0),
                ProfileInfoItem(
                  icon: Icons.person,
                  label: 'nama',
                  value: fullName,
                  iconColor: Colors.blue,
                  showEditIcon: isSignedIn,
                  onEditPressed: (){debugPrint('icon edit ditekan');},
                ),
                SizedBox(height: 4.0),
                Divider(color: Colors.deepPurple[100]),
                SizedBox(height: 4.0),
                ProfileInfoItem(
                  icon: Icons.favorite,
                  label: 'favorit',
                  value: favoriteCandiCount>0?'$favoriteCandiCount':'',
                  iconColor: Colors.red,
                ),
                SizedBox(height: 4.0),
                Divider(color: Colors.deepPurple[100]),
                SizedBox(height: 20.0),
                isSignedIn? TextButton(onPressed: signOut,child: Text('Sign Out'),):
                TextButton(onPressed: signIn,child: Text('Sign in'),),
              ],
            ),
          )
        ],
      ),
    );
  }
}