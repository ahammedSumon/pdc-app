class Course {
  final String id;
  final String title;
  final String description;
  final String price;
  final String duration;
  final String level;
  final String image;

  Course({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.duration,
    required this.level,
    required this.image,
  });
}

// Sample courses data
List<Course> sampleCourses = [
  Course(
    id: '1',
    title: 'CA Foundation',
    description: 'Complete preparation for CA Foundation exam with comprehensive study materials and practice tests.',
    price: '৳18,000',
    duration: '6 Months',
    level: 'Beginner',
    image: 'foundation',
  ),
  Course(
    id: '2',
    title: 'CA Intermediate',
    description: 'Advanced preparation for CA Intermediate with expert guidance and mock tests.',
    price: '৳30,000',
    duration: '12 Months',
    level: 'Intermediate',
    image: 'intermediate',
  ),
  Course(
    id: '3',
    title: 'CA Final',
    description: 'Complete CA Final preparation with industry expert mentors and real-world case studies.',
    price: '৳42,000',
    duration: '18 Months',
    level: 'Advanced',
    image: 'final',
  ),
  Course(
    id: '4',
    title: 'Taxation Mastery',
    description: 'Specialized course on Direct and Indirect Taxation for practical knowledge.',
    price: '৳24,000',
    duration: '8 Months',
    level: 'Intermediate',
    image: 'taxation',
  ),
  Course(
    id: '5',
    title: 'Audit & Assurance',
    description: 'Comprehensive training on Audit and Assurance standards and practices.',
    price: '৳21,000',
    duration: '6 Months',
    level: 'Intermediate',
    image: 'audit',
  ),
  Course(
    id: '6',
    title: 'Financial Management',
    description: 'Master financial management concepts with practical applications and case studies.',
    price: '৳25,000',
    duration: '10 Months',
    level: 'Advanced',
    image: 'finance',
  ),
];