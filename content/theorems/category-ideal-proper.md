---
name: 'Properness of the category forcing on Cantor space'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.IdealForcing.category_proper
---
## Statement

The [forcing](../glossary/forcing.md) $P$ of nonmeagre Borel subsets
of $2^{\mathbb N}$, preordered by $p\le q$ when $p\setminus q$ is
[meagre](../glossary/meagre-and-nowhere-dense.md), is
[proper in the countable closure formulation](countable-section-proper.md).

## Proof

The nonempty basic cylinders are conditions by the
[Baire category theorem](completely-metrizable-implies-baire.md).
They are dense in $P$. Indeed, a nonmeagre Borel set differs
from a nonempty open set by a meagre set by the
[Baire property](../glossary/analytic-and-projective-sets.md).
Any cylinder in that open set refines the condition modulo meagre sets.

Enumerate these cylinders as $(p_n)$. Given a family $\mathcal D$ of
dense open sets of conditions, choose $d(D,n)\in D$ with
$d(D,n)\le p_n$ for $D\in\mathcal D$ and each $n$. On a list in
$P\sqcup\mathcal P(P)$ beginning with such a $D$ and having $n$
further entries let the closure operation return $d(D,n)$. On all
other lists let it return the empty subset of $P$.

Whenever a countable set $M$ is closed under this operation and
$D\in M\cap\mathcal D$, repeating $D$ shows that every $d(D,n)$
belongs to $M$. Given $p\in M\cap P$, take $q=p$. For any $r\le q$
choose $p_n\le r$. Then $d(D,n)\in M\cap D$ is itself a refinement
of $r$, as required. $\blacksquare$
