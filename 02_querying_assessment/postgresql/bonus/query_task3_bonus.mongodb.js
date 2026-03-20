// Task 3 Bonus: Staff Performance Review
// At the end of the month, the owner wants to reward the hardest-working cashiers.
// To decide fairly, they want to see how many orders each staff member has processed,
// with the busiest staff member appearing at the top of the list.
//
// The dataset is identical in MongoDB — the same business insight can be retrieved.
//
// Hint: Write an aggregation query on the orders collection to count the number of orders
// per staff member. Each order embeds the staff member's first and last name directly.
// The result should show each staff member's full name and their total order count,
// ordered by the count in descending order.

// ---------------------------------------------------------------
// Your thinking process (required)
// ---------------------------------------------------------------
// Before writing your query, explain in your own words how you
// interpreted the task, what data you need, which collection(s)
// are involved, and what MongoDB concepts you plan to use.
// Write in English or Thai. Do not skip this step.
//
// Your thinking:
//use orders collection and group by staff_id and use aggregate function to count the number of order use $first to get first_name and last name and projection without _id

use("chrome-burger-db");

db.orders.aggregate([
  {
    $group: {
      _id: "$staff.staff_id",
      first_name: { $first: "$staff.first_name" },
      last_name: { $first: "$staff.last_name" },
      count: { $sum: 1 },
    },
  },
  {
    $sort: { count: -1 },
  },
  {
    $project: {
      _id: 0,
      first_name: 1,
      last_name: 1,
      count: 1,
    },
  }
]);
