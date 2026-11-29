---
name: Nonempty compact linearly orderable spaces are completely linearly orderable
kind: implication
hypotheses: [compact, linearly-orderable]
conditions: [nonempty]
conclusion: complete-linearly-orderable
axioms: []
status: lean
lean: TopologyByExample.exists_completeLinearOrder_of_compactSpace
---
## Statement

If a nonempty compact space $X$ carries the order topology of a linear order
$<$, then $<$ is complete; in particular $X$ is
[completely linearly orderable](../properties/complete-linearly-orderable.md).

## Proof

We show that every subset $A \subseteq X$ has a least upper bound. Greatest
lower bounds follow by applying this to the reversed order, which has the same
order topology.

Suppose that $A$ has no least upper bound, and let $B$ be the set of upper
bounds of $A$. Then $A$ has no greatest element and $B$ has no least element,
since either would be a least upper bound of $A$. The open rays
$\{x : x < a\}$, $a \in A$, and $\{x : x > b\}$, $b \in B$, cover $X$: a point
$x \notin B$ lies below some $a \in A$, and a point $x \in B$ lies above some
$b \in B$, because $x$ is not the least element of $B$.

No finite subfamily covers $X$. Let $a_1, \dots, a_m \in A$ and
$b_1, \dots, b_n \in B$ index a finite subfamily.

- If $m \ge 1$, let $a$ be the largest of the $a_i$. Then $a$ lies in no ray
  $\{x : x < a_i\}$, and in no ray $\{x : x > b_j\}$, since $a \le b_j$.
- If $m = 0$ and $n \ge 1$, let $b$ be the least of the $b_j$. Then $b$ lies in
  no ray $\{x : x > b_j\}$.
- If $m = n = 0$, the subfamily is empty and misses every point of the nonempty
  space $X$.

This contradicts compactness, so $A$ has a least upper bound. $\blacksquare$

The empty space is compact and linearly orderable, but the empty order is not
complete, so the hypothesis that $X$ is nonempty cannot be dropped.
