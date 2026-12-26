---
name: 'Property $\alpha_{1.5}$ in a closed extension'
kind: transfer
operator: closed-extension
rule: iff-all
property: alpha-1-5
status: lean
lean: TopologyByExample.Alpha.closedExtension_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$
has [property $\alpha_{1.5}$](../properties/alpha-1-5.md) if and only
if $X$ does.

## Proof

*From $X$ to $X^+$.* Suppose pairwise disjoint countably infinite sets
$S_n$ converge to $x$. The new point $p$ is isolated, so $x\in X$.
Each open neighbourhood $U$ of $x$ in $X$ gives an open neighbourhood
$U\cup\{p\}$ in $X^+$. Thus the traces $S_n\cap X$ converge to $x$
in $X$ and remain pairwise disjoint and countably infinite.

By $\alpha_{1.5}$ in $X$, some countably infinite set in the union of
the traces converges to $x$ and contains all but finitely many points
of $S_n\cap X$ for infinitely many $n$. This set also converges in
$X^+$ and for the same indices misses at most one further point of
$S_n$, namely $p$.

*From $X^+$ to $X$.* Property $\alpha_{1.5}$
[passes to subspaces](alpha-properties-hereditary.md). $\blacksquare$
