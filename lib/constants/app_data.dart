import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../models/action_model.dart';

const categories = [
  "Tudo",
  "Moda",
  "Beleza",
  "Celulares",
  "Veículos",
  "Lar",
  "Computação",
];

const quickActions = [
  QuickAction(Icons.credit_card, "Pedir Cartão", "GRÁTIS", Colors.black),
  QuickAction(Icons.percent, "Ofertas", "", Colors.orange),
  QuickAction(Icons.link, "Afiliados", "GANHE \$", Colors.grey),
  QuickAction(Icons.fastfood, "Mercado Play", "GRÁTIS", Colors.red),
  QuickAction(Icons.confirmation_number_outlined, "Cupons", "", Colors.blue),
];

const flashProductsSet1 = [
  FlashProduct(
    "lib/img/aspirador de pó wap.webp",
    "R\$ 619,90",
    "349",
    "90",
    "43% OFF",
  ),
  FlashProduct(
    "lib/img/bolsa tiracolo.webp",
    "R\$ 79,90",
    "69",
    "65",
    "11% OFF",
  ),
  FlashProduct("lib/img/pneu scorpion.jpg", "R\$ 29,99", "23", "46", "21% OFF"),
];

const flashProductsSet2 = [
  FlashProduct(
    "lib/img/bolsa tiracolo.webp",
    "R\$ 499,00",
    "399",
    "00",
    "20% OFF",
  ),
  FlashProduct(
    "lib/img/pneu scorpion.jpg",
    "R\$ 1.249,90",
    "999",
    "90",
    "25% OFF",
  ),
  FlashProduct(
    "lib/img/aspirador de pó wap.webp",
    "R\$ 289,90",
    "199",
    "90",
    "30% OFF",
  ),
];

const moreProducts = [
  Product(
    image: "lib/img/pneu scorpion.jpg",
    title: "Pneu Scorpion Rally Str 120/70 R 19 60v",
    price: "1.249",
    decimal: "90",
    discount: "15% OFF",
    full: true,
  ),
  Product(
    image: "lib/img/aspirador de pó wap.webp",
    title: "Aspirador De Pó Robô WAP Robot W100 Bivolt",
    price: "499",
    decimal: "00",
    discount: "20% OFF",
    full: true,
  ),
  Product(
    image: "lib/img/camera ip ic3.jpg",
    title: "Câmera Ip Ic3 Intelbras Wi-fi Hd 360",
    price: "289",
    decimal: "90",
    discount: "10% OFF",
  ),
  Product(
    image: "lib/img/Smart TV 50",
    title: "Smart TV 50\" 4K UHD Samsung Crystal Uhd",
    price: "2.199",
    decimal: "00",
    discount: "5% OFF",
    full: true,
  ),
];
