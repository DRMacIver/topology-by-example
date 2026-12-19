---
name: "Each alternating level of an ordinal sum is the sum of the levels"
kind: general
status: lean
lean: TopologyByExample.Miller.alt_ordinalSum
---
## Statement

For a family $D$ of subsets of a set let $A_0(D)=D$.
Define $A_{n+1}(D)$ to consist of all countable unions of members
of $A_n(D)$ for even $n$ and all countable intersections for odd $n$.
In each case take sequences indexed by $\mathbb N$, starting at zero.

Let $S(F)$ be the [ordinal sum of families](ordinal-sum-families.md)
over a linear order $I$, with $\varnothing,X_i\in F_i$ at every $i$.
Then for every $n\in\mathbb N$,
$$A_n(S(F))=S\big((A_n(F_i))_{i\in I}\big).$$

## Proof

At zero this is the definition. Constant sequences show that each
level contains the previous level, so the extreme sets persist.
For the induction step apply commutation of the sum with
[unions](ordinal-sum-unions.md) at even $n$ and with
[intersections](ordinal-sum-intersections.md) at odd $n$, taking
$\mathbb N$ for the index set in both cases. $\blacksquare$
