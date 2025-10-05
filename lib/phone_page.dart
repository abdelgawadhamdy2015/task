import 'package:flutter/material.dart';

class PhonePage extends StatefulWidget {
  const PhonePage({super.key});

  @override
  State<PhonePage> createState() => _PhonePageState();
}

class _PhonePageState extends State<PhonePage> {
  LayerLink countryLayerLink = LayerLink();
  FocusNode countryFocusNode = FocusNode();
  Map<String, String>? selectedCountry;
  bool isChecked = false;

  String countryCodeToEmoji(String countryCode) {
    return countryCode.toUpperCase().replaceAllMapped(RegExp(r'[A-Z]'), (
      match,
    ) {
      int flagOffset = 0x1F1E6 - 'A'.codeUnitAt(0);
      return String.fromCharCode(match.group(0)!.codeUnitAt(0) + flagOffset);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              _buildHeader(),
              const SizedBox(height: 20),

              _buildPhoneInput(),

              const SizedBox(height: 20),
              _buildChecbox(),
              _buildContinueButton(),
            ],
          ),
        ),
      ),
    );
  }

  _buildHeader() {
    return RichText(
      text: TextSpan(
        style: Theme.of(context).textTheme.headlineMedium,
        children: [
          const TextSpan(text: 'One last step\n'),
          TextSpan(
            text: 'Please login or signup for a \n',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          TextSpan(
            text: 'free',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          TextSpan(
            text: ' account to continue',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  _buildPhoneInput() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(20),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(20),
              ),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 15,
                horizontal: 10,
              ),
              prefixIcon: _buildCountryPicker(),
              hintText: 'xxxxxxxxxx',
              border: const OutlineInputBorder(),
            ),
          ),
          Text(
            'We will use this to verify your account',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 10),
          ),
        ],
      ),
    );
  }

  _buildContinueButton() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(25)),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          backgroundColor: Colors.blue.shade600,
        ),
        onPressed: () {},
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Continue', style: TextStyle(color: Colors.white)),
            Icon(
              Icons.arrow_forward,
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ],
        ),
      ),
    );
  }

  _buildChecbox() {
    return Row(
      children: [
        Checkbox(
          activeColor: Colors.blue.shade600,
          value: isChecked,
          onChanged: (value) {
            setState(() {
              isChecked = value ?? false;
            });
          },
        ),
        Expanded(
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'I agree and comply to the ',
                  style: TextStyle(color: Colors.black, fontSize: 12),
                ),
                TextSpan(
                  text: 'community guidelines',
                  style: TextStyle(
                    color: Colors.blue,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  _buildCountryPicker() {
    return GestureDetector(
      onTap: () async {
        final country = await showModalBottomSheet<Map<String, String>>(
          context: context,
          builder: (context) {
            final countries = [
              {
                'name': 'Egypt',
                'code': '+20',
                'flag': countryCodeToEmoji('EG'),
              },
              {
                'name': 'United States',
                'code': '+1',
                'flag': countryCodeToEmoji('US'),
              },
              {
                'name': 'Germany',
                'code': '+49',
                'flag': countryCodeToEmoji('DE'),
              },
              {
                'name': 'France',
                'code': '+33',
                'flag': countryCodeToEmoji('FR'),
              },
              {
                'name': 'Australia',
                'code': '+61',
                'flag': countryCodeToEmoji('AU'),
              },
              {
                'name': 'Nigeria',
                'code': '+234',
                'flag': countryCodeToEmoji('NG'),
              },

              {
                'name': 'Canada',
                'code': '+1',
                'flag': countryCodeToEmoji('CA'),
              },
              {
                'name': 'Australia',
                'code': '+61',
                'flag': countryCodeToEmoji('AU'),
              },
              {
                'name': 'Japan',
                'code': '+81',
                'flag': countryCodeToEmoji('JP'),
              },
            ];
            return ListView(
              children: countries
                  .map(
                    (c) => ListTile(
                      leading: Text(c['flag']!),
                      title: Text(c['name']!),
                      trailing: Text(c['code']!),
                      onTap: () => Navigator.pop(context, c),
                    ),
                  )
                  .toList(),
            );
          },
        );
        if (country != null) {
          setState(() {
            selectedCountry = country;
          });
        }
      },
      child: Container(
        width: 100,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),

        child: Row(
          children: [
            Text(selectedCountry?['flag'] ?? countryCodeToEmoji('EG')),
            const Icon(Icons.arrow_drop_down),
            const SizedBox(width: 8),
            Text(selectedCountry?['code'] ?? '+20'),
          ],
        ),
      ),
    );
  }
}
