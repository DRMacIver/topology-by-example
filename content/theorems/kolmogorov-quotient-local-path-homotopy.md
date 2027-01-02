---
name: Local homotopy of parallel paths and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: local-path-homotopy
status: lean
lean: TopologyByExample.CWComplexes.SemilocallySimple.quotient_iff
---
## Statement

A space has [local homotopy of parallel paths](../properties/local-path-homotopy.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) does.

## Proof

The two spaces are [homotopy equivalent](kolmogorov-quotient-homotopy-equivalence.md).
Let $f:X\to Y$ be either direction of the equivalence. For each $x\in X$
pull back an open neighbourhood of $f(x)$ witnessing the property in $Y$.
Given parallel paths $p,q$ in this preimage, follow $p$ by the reverse of
$q$. The resulting loop maps to a null-homotopic loop in $Y$. Since $f$
induces an injection on the fundamental group at the initial point of
$p$, the loop is null-homotopic in $X$. Thus $p$ and $q$ are homotopic
in $X$ with endpoints fixed. $\blacksquare$
