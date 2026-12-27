---
name: Detecting homology relations by adjoining one compact metrizable image
kind: general
concerns: {properties: [compact, metrizable, acyclic, rationally-acyclic]}
status: lean
lean: TopologyByExample.HomologySupportTest.equal_iff
---
## Statement

Let $\mathcal Q$ be any collection of subsets of $X$ containing
the image of every continuous map to $X$ from a
[compact](../properties/compact.md)
[metrizable](../properties/metrizable.md) space. Let $S\subseteq X$,
$n\geq0$ and let $R$ be a commutative ring.

Two [singular homology](../glossary/singular-homology.md) classes
in $H_n(S;R)$ have equal images in $H_n(X;R)$ if and only if
they have equal images in $H_n(S\cup D;R)$ for some $D\in\mathcal Q$.
All maps are induced by inclusions.

## Proof

*From equality in $X$.* Apply the
[compact metrizable representation](compact-metrizable-homology-diagram.md)
to the inclusion $f:S\to X$ and the difference $v$ of the
two classes. It gives compact metrizable spaces $A,B$, maps
$i:A\to S$, $j:B\to X$, $r:A\to B$ and a class $w\in H_n(A;R)$
with $jr=fi$, $i_*w=v$ and $r_*w=0$.

Take $D=j(B)$. Regarding $j$ as a map $k:B\to S\cup D$ gives
$kr=ei$, where $e:S\to S\cup D$ is inclusion. Hence
$e_*v=k_*r_*w=0$, as required.

*From equality in $S\cup D$.* Apply the homomorphism induced by
the inclusion $S\cup D\to X$. $\blacksquare$
