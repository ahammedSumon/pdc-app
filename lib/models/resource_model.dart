class Resource {
  final String id;
  final String title;
  final String description;
  final String type;
  final String size;
  final String category;
  final String downloadUrl;

  Resource({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.size,
    required this.category,
    required this.downloadUrl,
  });
}

// Sample resources data
List<Resource> sampleResources = [
  Resource(
    id: '1',
    title: 'CA Foundation Study Notes',
    description: 'Comprehensive study notes covering all subjects of CA Foundation course.',
    type: 'PDF',
    size: '25 MB',
    category: 'Study Material',
    downloadUrl: 'https://example.com/ca-foundation-notes.pdf',
  ),
  Resource(
    id: '2',
    title: 'Taxation Practice Questions',
    description: 'Collection of 500+ practice questions on Direct and Indirect Taxation.',
    type: 'PDF',
    size: '15 MB',
    category: 'Practice Questions',
    downloadUrl: 'https://example.com/taxation-questions.pdf',
  ),
  Resource(
    id: '3',
    title: 'Audit Checklist Template',
    description: 'Professional audit checklist template for practical use.',
    type: 'XLSX',
    size: '2 MB',
    category: 'Templates',
    downloadUrl: 'https://example.com/audit-checklist.xlsx',
  ),
  Resource(
    id: '4',
    title: 'Financial Ratios Formula Sheet',
    description: 'Quick reference sheet with all important financial ratios and formulas.',
    type: 'PDF',
    size: '5 MB',
    category: 'Formula Sheets',
    downloadUrl: 'https://example.com/financial-ratios.pdf',
  ),
  Resource(
    id: '5',
    title: 'CA Intermediate Mock Test Papers',
    description: 'Previous year mock test papers with solutions for CA Intermediate.',
    type: 'PDF',
    size: '30 MB',
    category: 'Mock Tests',
    downloadUrl: 'https://example.com/intermediate-mock-tests.pdf',
  ),
  Resource(
    id: '6',
    title: 'GST Return Filing Guide',
    description: 'Step-by-step guide for GST return filing with practical examples.',
    type: 'PDF',
    size: '12 MB',
    category: 'Guides',
    downloadUrl: 'https://example.com/gst-filing-guide.pdf',
  ),
];