---
value: true
status: lean
lean: TopologyByExample.LongLexicographicProduct.omegaBounded
---
## Proof

Let $A$ be a countable subset of $L\times L^*$. The ordinal coordinates of the first coordinates of its points are countably many countable ordinals, so they have an upper bound $\gamma<\omega_1$. The first coordinates of the points of $A$ therefore lie in the closed interval $[(0,m),(\gamma+1,m)]$ of $L$. This interval is compact, since $L$ is [conditionally complete](results/conditionally-complete.md) and [closed intervals of a conditionally complete linear order are compact](../../theorems/conditionally-complete-order-compact-intervals.md); a nonempty subset of $L$ with a lower bound has a greatest lower bound, namely the least upper bound of its set of lower bounds. The space $L^*$ is compact by the same theorem, since every subset of $L^*$ has a least upper bound and a greatest lower bound. Consequently $A$ lies in the compact set $[(0,m),(\gamma+1,m)]\times L^*$, which is closed because $L\times L^*$ is Hausdorff, and the closure of $A$ is a closed subset of it, hence compact. $\blacksquare$

Since [ω-bounded spaces are countably compact](../../theorems/omega-bounded-implies-countably-compact.md), the product is countably compact.
