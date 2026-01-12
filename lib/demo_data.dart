import 'models/ticket.dart';
import 'models/trip.dart';

class DemoData {
  static const trips = <Trip>[
    Trip(
      id: 'T1',
      from: 'Hà Nội',
      to: 'Ninh Bình',
      departTime: '07:30',
      duration: '1h45',
      priceVnd: 120000,
      rating: 4.8,
      operatorName: 'VexEdu Premium',
      onTimePercent: 96,
      verified: true,
      occupiedSeats: ['A1', 'A2', 'B5'], // Ghế đã có người
    ),
    Trip(
      id: 'T2',
      from: 'TP.HCM',
      to: 'Vũng Tàu',
      departTime: '09:00',
      duration: '2h00',
      priceVnd: 150000,
      rating: 4.7,
      operatorName: 'VexEdu Express',
      onTimePercent: 94,
      verified: true,
      occupiedSeats: ['C1', 'C2'],
    ),
    Trip(
      id: 'T3',
      from: 'Đà Nẵng',
      to: 'Huế',
      departTime: '13:30',
      duration: '2h30',
      priceVnd: 110000,
      rating: 4.6,
      operatorName: 'VexEdu Coach',
      onTimePercent: 92,
      verified: false,
      occupiedSeats: ['A10', 'B10'],
    ),
    Trip(
      id: 'T4',
      from: 'Cần Thơ',
      to: 'Châu Đốc',
      departTime: '06:45',
      duration: '3h10',
      priceVnd: 165000,
      rating: 4.5,
      operatorName: 'VexEdu Shuttle',
      onTimePercent: 90,
      verified: true,
      occupiedSeats: [],
    ),
  ];

  static const tickets = <Ticket>[
    Ticket(
      code: 'VE-2025-001',
      passengerName: 'Sunny Cao',
      operatorName: 'VexEdu Premium',
      route: 'Hà Nội → Ninh Bình',
      date: '18/12/2025 • 07:30',
      seat: '12A',
      boardingPoint: 'Bến Mỹ Đình',
      status: 'Paid',
    ),
    Ticket(
      code: 'VE-2025-002',
      passengerName: 'Sunny Cao',
      operatorName: 'VexEdu Express',
      route: 'TP.HCM → Vũng Tàu',
      date: '20/12/2025 • 09:00',
      seat: '08B',
      boardingPoint: 'Bến Miền Đông',
      status: 'Upcoming',
    ),
    Ticket(
      code: 'VE-2025-003',
      passengerName: 'Sunny Cao',
      operatorName: 'VexEdu Coach',
      route: 'Đà Nẵng → Huế',
      date: '25/12/2025 • 13:30',
      seat: '05C',
      boardingPoint: 'Bến Trung tâm',
      status: 'Pending',
    ),
  ];
}