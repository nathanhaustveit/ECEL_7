# Number Theory: Subtraction

In this lab you've learned the basics of number theory as it relates to subtraction.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Lab Questions

### 1 - Explain the differences between our Half Adder from last lab and the Half Subtractor from this lab.
The half adder accounts for carry and the half subtractor accounts for borrowing. The half subtractor borrow is true when A is 0 and B is 1, while the adder carry is true when A is 1 one and B is 1.

### 2 - What about the end around carry of One’s Complement makes it hard to use and implement?
The end around carry of the One's complement makes it hard to use and implement because it involves the last carry to essentially be re-added to the result which means that it has to be added from the msb to the lsb.

### 3 - What is the edge case and problem with Two’s Complement number representation?
If the msb is a 0, then it stays the same. Otherwise it gets inverted and 1 gets added to it.
