import 'package:drawer/consts/colors.dart';
import 'package:drawer/consts/styles.dart';
import 'package:drawer/screens/users/orders_screen/components/orders_status.dart';
import 'package:drawer/screens/users/orders_screen/orders_screen.dart';
import 'package:drawer/screens/users/user_widget/beveled_button.dart';
import 'package:drawer/screens/users/user_widget/order_placed_widget.dart';
import 'package:drawer/services/adminproduct_services.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;

class OrderDetails extends StatelessWidget {
  final dynamic data;
  const OrderDetails({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    var controller = AdminproductServices();

    return Scaffold(
      backgroundColor: Colors.white, // ✅ entire screen white
      appBar: AppBar(
        backgroundColor: Colors.white, // ✅ app bar also white
        elevation: 0,
        iconTheme: const IconThemeData(color: darkFontGrey),
        title: const Text(
          'Orders Details',
          style: TextStyle(
            color: darkFontGrey,
            fontFamily: semibold,
          ),
        ),
      ),
      body: Container(
        color: Colors.white, // ✅ ensures body area is white
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                ordersStatus(
                  color: redColor,
                  icons: Icons.done,
                  title: "Placed",
                  showDone: data?['order_placed'] ?? false,
                ),
                ordersStatus(
                  color: Colors.blue,
                  icons: Icons.thumb_up,
                  title: "Confirmed",
                  showDone: data?['order_confirmed'] ?? false,
                ),
                ordersStatus(
                  color: Colors.yellow,
                  icons: Icons.car_crash,
                  title: "On Delivery",
                  showDone: data?['order_on_delivery'] ?? false,
                ),
                ordersStatus(
                  color: Colors.purple,
                  icons: Icons.done_all_rounded,
                  title: "Delivered",
                  showDone: data?['order_delivered'] ?? false,
                ),
                const Divider(),
                const SizedBox(height: 10),
                Container(
                  color: Colors.white, // ✅ container also white
                  child: Column(
                    children: [
                      orderPlaceDetails(
                        title1: 'Order Code',
                        d1: data?['order_code'] ?? '',
                        title2: 'Shipping Method',
                        d2: data?['shipping_method'] ?? '',
                      ),
                      orderPlaceDetails(
                        title1: 'Order Date',
                        d1: data?['order_date'] != null
                            ? intl.DateFormat()
                                .add_yMd()
                                .format(data!['order_date'].toDate())
                            : '',
                        title2: 'Payment Method',
                        d2: data?['payment_method'] ?? '',
                      ),
                      orderPlaceDetails(
                        title1: 'Payment Status',
                        d1: 'Unpaid',
                        title2: 'Delivery Status',
                        d2: 'Order Placed',
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Shipping Address',
                                    style: TextStyle(fontFamily: semibold),
                                  ),
                                  Text(
                                    '${data?['order_name'] ?? ''}',
                                    softWrap: true,
                                  ),
                                  Text(
                                    '${data?['order_by_email'] ?? ''}',
                                    softWrap: true,
                                  ),
                                  Text(
                                    '${data?['order_by_address'] ?? ''}',
                                    softWrap: true,
                                  ),
                                  Text(
                                    '${data?['order_by_city'] ?? ''}',
                                    softWrap: true,
                                  ),
                                  Text(
                                    '${data?['order_by_phone'] ?? ''}',
                                    softWrap: true,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 120,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Total Amount',
                                    style: TextStyle(fontFamily: semibold),
                                  ),
                                  Text(
                                    'Rs: ${data?['total_amount'] ?? ''}',
                                    style: const TextStyle(
                                        color: redColor, fontFamily: bold),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(),
                const SizedBox(height: 10),
                const Center(
                  child: Text(
                    'Ordered Product',
                    style: TextStyle(
                      fontFamily: semibold,
                      fontSize: 16,
                      color: darkFontGrey,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  color: Colors.white, // ✅ white background here too
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: data?['order']?.length ?? 0,
                    itemBuilder: (context, index) {
                      final orderItem = data!['order'][index];
                      return orderPlaceDetails(
                        title1: orderItem['title'] ?? 'N/A',
                        d1: "${orderItem['qty'] ?? 0}x",
                        title2: 'Price',
                        d2: "Rs: ${orderItem['tprice']}",
                      );
                    },
                  ),
                ),
                const Divider(),
                SizedBox(
                  height: 40,
                  child: BeveledButton(
                    title: 'Cancel Order',
                    onTap: () {
                      controller.removeOrders(data!.id);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const OrdersScreem(),
                        ),
                      );
                    },
                    width: MediaQuery.of(context).size.width,
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
