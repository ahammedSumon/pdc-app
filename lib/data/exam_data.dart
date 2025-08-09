import '../models/exam_model.dart';

final List<MCQQuestion> questionPool = [
  MCQQuestion(
    question: 'What is double entry bookkeeping?',
    options: ['A system', 'A report', 'A law', 'A tax'],
    correctIndex: 0,
  ),
  MCQQuestion(
    question: 'Which financial statement shows assets and liabilities?',
    options: ['Cash Flow Statement', 'Income Statement', 'Balance Sheet', 'Trial Balance'],
    correctIndex: 2,
  ),
  MCQQuestion(
    question: 'What is depreciation?',
    options: ['Increase in asset value', 'Asset disposal', 'Reduction in asset value', 'Audit process'],
    correctIndex: 2,
  ),
  MCQQuestion(
    question: 'Which tax is levied on income of individuals?',
    options: ['GST', 'Service Tax', 'Income Tax', 'Excise Duty'],
    correctIndex: 2,
  ),
  MCQQuestion(
    question: 'What is the full form of GST?',
    options: ['Goods Service Tax', 'Goods and Services Tax', 'General Sales Tax', 'Government Sales Tax'],
    correctIndex: 1,
  ),
  MCQQuestion(
    question: 'Who is responsible for auditing a company’s accounts?',
    options: ['Accountant', 'Manager', 'Auditor', 'Shareholder'],
    correctIndex: 2,
  ),
  MCQQuestion(
    question: 'Which of the following is a current asset?',
    options: ['Land', 'Plant', 'Debtors', 'Furniture'],
    correctIndex: 2,
  ),
  MCQQuestion(
    question: 'Which concept assumes business will continue in the future?',
    options: ['Matching Concept', 'Accrual Concept', 'Going Concern', 'Consistency'],
    correctIndex: 2,
  ),
  MCQQuestion(
    question: 'What does TDS stand for?',
    options: ['Tax Division Source', 'Tax Deducted at Source', 'Total Direct Sales', 'Transfer Due Sheet'],
    correctIndex: 1,
  ),
  MCQQuestion(
    question: 'Which accounting standard deals with revenue recognition?',
    options: ['AS 9', 'AS 10', 'AS 6', 'AS 3'],
    correctIndex: 0,
  ),
  MCQQuestion(
    question: 'What is an audit trail?',
    options: ['Legal agreement', 'Sequence of records', 'Loan record', 'Sales invoice'],
    correctIndex: 1,
  ),
  MCQQuestion(
    question: 'Which of these is an intangible asset?',
    options: ['Building', 'Trademark', 'Machinery', 'Inventory'],
    correctIndex: 1,
  ),
  MCQQuestion(
    question: 'Which is a direct tax?',
    options: ['GST', 'Excise Duty', 'Customs Duty', 'Income Tax'],
    correctIndex: 3,
  ),
  MCQQuestion(
    question: 'What is the function of a ledger?',
    options: ['Primary entry', 'Secondary entry', 'Final account', 'Summary of transactions'],
    correctIndex: 3,
  ),
  MCQQuestion(
    question: 'Which book is used to record day-to-day transactions?',
    options: ['Ledger', 'Journal', 'Balance Sheet', 'Trial Balance'],
    correctIndex: 1,
  ),
  MCQQuestion(
    question: 'Which of the following is not a financial statement?',
    options: ['Cash Flow Statement', 'Profit and Loss Account', 'Balance Sheet', 'Stock Register'],
    correctIndex: 3,
  ),
  MCQQuestion(
    question: 'Who prepares audit reports?',
    options: ['Accountant', 'Auditor', 'Company Secretary', 'CFO'],
    correctIndex: 1,
  ),
  MCQQuestion(
    question: 'Which act governs companies in India?',
    options: ['Partnership Act', 'Companies Act, 2013', 'Income Tax Act', 'Audit Act'],
    correctIndex: 1,
  ),
  MCQQuestion(
    question: 'What is a trial balance used for?',
    options: ['Paying taxes', 'Checking arithmetical accuracy', 'Declaring profits', 'Auditing'],
    correctIndex: 1,
  ),
  MCQQuestion(
    question: 'Which of these is a liability?',
    options: ['Cash', 'Furniture', 'Loan', 'Inventory'],
    correctIndex: 2,
  ),
];

final List<String> subjects = [
  'Accounting',
  'Taxation',
  'Law',
  'Audit',
  'Corporate Finance',
  'Costing',
  'Business Management',
  'Economics',
];