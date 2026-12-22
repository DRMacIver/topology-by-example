---
name: Cut points descend to the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: all-implies
property: has-cut-point
status: lean
lean: TopologyByExample.KolmogorovQuotient.hasCutPoint_of
---
## Statement

If a space $X$ has a [cut point](../properties/has-cut-point.md), then
its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) has a
cut point.

## Proof

Let $q:X\to Q$ be the projection and let $p$ be a cut point.
The space $Q$ is [connected](kolmogorov-quotient-connected.md).
Write a separation of $X\setminus\{p\}$ as the traces of two open
sets $U,V$ of $X$. If they cover $X$, they must meet by connectedness.
Then $U\cap V=\{p\}$. Otherwise $X\setminus(U\cup V)=\{p\}$.
In either case $\{p\}$ is a union of fibres of $q$.

Thus $X\setminus\{p\}=q^{-1}(Q\setminus\{q(p)\})$. The images of
$U,V$ are open and have inverse images $U,V$. Their traces on the
punctured quotient therefore form a separation, so $q(p)$ is a cut
point. $\blacksquare$
