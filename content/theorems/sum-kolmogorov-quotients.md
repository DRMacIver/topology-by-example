---
name: Kolmogorov quotients of topological sums
kind: general
concerns: {properties: [t0], operators: [sum, kolmogorov-quotient]}
status: lean
lean: TopologyByExample.HomeoGroups.sum_quotient
---
## Statement

Write $QX$ for the [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
of a space $X$. For any spaces $X,Y$ the quotient of their
[topological sum](../operators/sum.md) satisfies
$$
Q(X\sqcup Y)\cong QX\sqcup QY.
$$

## Proof

The summands are disjoint open sets, so points in different summands
are distinguishable. Within each summand two points are indistinguishable
exactly when they were so in the original space. This identifies the
underlying sets. An open set on either side is determined by its two
open inverse images in $X$ and $Y$, and every pair of open sets arises
in this way. $\blacksquare$
