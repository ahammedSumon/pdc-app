class Mentor {
  final String id;
  final String name;
  final String designation;
  final String experience;
  final String specialization;
  final String qualification;
  final String image;
  final String bio;
  final String email;
  final String phone;

  Mentor({
    required this.id,
    required this.name,
    required this.designation,
    required this.experience,
    required this.specialization,
    required this.qualification,
    required this.image,
    required this.bio,
    required this.email,
    required this.phone,
  });
}

// Sample mentors data
List<Mentor> sampleMentors = [
  Mentor(
    id: '1',
    name: 'CA Abdullah Al Mamun',
    designation: 'Senior Faculty & Director',
    experience: '15+ Years',
    specialization: 'Financial Management & Costing',
    qualification: 'CA, CMA, MBA Finance',
    image: 'mentor1',
    bio: 'CA Abdullah Al Mamun is a distinguished chartered accountant with over 15 years of experience in teaching and corporate finance. He has guided thousands of students to success in their CA journey.',
    email: 'Mamun@example.com',
    phone: '123-456-7890',
  ),
  Mentor(
    id: '2',
    name: 'CA Nazmul Hasan',
    designation: 'Tax Consultant & Faculty',
    experience: '12+ Years',
    specialization: 'Direct & Indirect Taxation',
    qualification: 'CA, LLB',
    image: 'mentor2',
    bio: 'CA Nazmul Hasan specializes in taxation and has extensive experience in both teaching and practical tax consultancy. She is known for her simplified approach to complex tax concepts.',
    email: 'NazmulHasan@example.com',
    phone: '098-765-4321',
  ),
  Mentor(
    id: '3',
    name: 'CA Md Al Mamun',
    designation: 'Audit & Assurance Expert',
    experience: '18+ Years',
    specialization: 'Audit, Assurance & Ethics',
    qualification: 'CA, DISA',
    image: 'mentor3',
    bio: 'CA Al Mamun brings rich experience from Big 4 audit firms and has been instrumental in shaping the careers of numerous CA students with his practical insights.',
    email: 'AlMamun@example.com',
    phone: '456-789-0123',
  ),
  Mentor(
    id: '4',
    name: 'CA Sneha Gupta',
    designation: 'Corporate Law Faculty',
    experience: '10+ Years',
    specialization: 'Corporate & Commercial Law',
    qualification: 'CA, CS, LLB',
    image: 'mentor4',
    bio: 'CA Sneha Gupta is a triple qualified professional with expertise in corporate law. Her teaching methodology focuses on real-world applications of legal concepts.',
    email: 'sneha.gupta@example.com',
    phone: '321-654-0987',
  ),
];