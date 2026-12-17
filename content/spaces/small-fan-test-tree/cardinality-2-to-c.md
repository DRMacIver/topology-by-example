---
value: true
status: lean
lean: TopologyByExample.SmallFanTree.size
---
## Proof

There are at most $2^{\aleph_1}$ generators. Closing under complements
and countable unions through the countable ordinals therefore gives
at most $2^{\aleph_1}$ sets, since $(2^{\aleph_1})^{\aleph_0}=2^{\aleph_1}$.
Thus $|M|\le 2^{\mathfrak c}$. The same bound holds for sequences in
$M$, tokens, points in a fan, and finite lists of these data specifying
paths from the roots.

For the reverse inequality fix an apex and take the test approaching
$p$ by setting each of a sequence of distinct complementary pairs to
one in turn, leaving all other coordinates unchanged. Finite changes
preserve measurable support. Varying the token gives $2^{\mathfrak c}$
distinct first feet. $\blacksquare$
