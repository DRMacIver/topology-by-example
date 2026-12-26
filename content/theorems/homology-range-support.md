---
name: Supporting homology classes on images of compact metrizable spaces
kind: general
concerns: {properties: [compact, metrizable, acyclic, rationally-acyclic]}
status: lean
lean: TopologyByExample.HomologySupportTest.support
---
## Statement

Let $\mathcal Q$ be any collection of subsets of $X$ containing
the image of every continuous map to $X$ from a
[compact](../properties/compact.md)
[metrizable](../properties/metrizable.md) space.
For $n\geq0$ and any commutative ring $R$, every
[singular homology](../glossary/singular-homology.md) class
$v\in H_n(X;R)$ lies in the image of
$H_n(S;R)\to H_n(X;R)$ for some $S\in\mathcal Q$.

## Proof

Apply the [compact metrizable representation of a class and
its image](compact-metrizable-homology-diagram.md) to $v$
and the identity on $X$. This gives a compact metrizable space
$A$, a map $i:A\to X$ and a class $w$ with $i_*w=v$.
Take $S=i(A)$ and factor $i$ through $S$. The image of $w$
in $H_n(S;R)$ maps to $v$. $\blacksquare$
