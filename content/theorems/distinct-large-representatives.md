---
name: Distinct representatives of large sets
kind: general
concerns: {spaces: [ultra-heights]}
status: lean
lean: TopologyByExample.UltraHeights.representatives
---
## Statement

Let $(A_i)_{i\in I}$ be a family of sets with $|A_i|\ge |I|$ for
every $i$. Then there are pairwise distinct $x_i\in A_i$.

## Proof

Well-order $I$ in the order type of the initial ordinal of its
cardinality. Choose $x_i$ by recursion, avoiding the points already
chosen. At each stage fewer than $|I|$ points have been used,
so a choice remains. $\blacksquare$
