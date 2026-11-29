---
name: Every bounded subset of a well-ordered set has a least upper bound
kind: general
status: lean
lean: TopologyByExample.exists_isLUB_and_exists_isGLB_of_wellFoundedLT
concerns:
  properties: [linearly-orderable]
---
## Statement

Let $<$ be a well order on a set $L$. Then every nonempty subset of $L$ with an
upper bound has a least upper bound, and every nonempty subset of $L$ has a
greatest lower bound.

## Proof

Let $A \subseteq L$ be nonempty. Its least element is a lower bound of $A$ that
lies in $A$, so it is the greatest lower bound. If $A$ has an upper bound, the set
of its upper bounds is nonempty, and its least element is the least upper bound of
$A$. $\blacksquare$
