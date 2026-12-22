---
name: 'Sharpness of the compact cofinality bound for groupability'
kind: general
concerns:
  properties: [k1-space, k-lindelof, k-menger, omega-choose-groupable]
status: lean
lean: TopologyByExample.LabelledLadders.exists_sharp
---
## Statement

Assume either [diamond](../axioms/diamond.md) or
[stationary escape](stationary-escape-bounding.md).
There is a [compactly coherent](../properties/k1-space.md)
[$k$-Lindelöf](../properties/k-lindelof.md) space with an open
[$\omega$-cover having no groupable subcover](../properties/omega-choose-groupable.md)
and a cofinal family of compact subsets indexed by a set of size
$\mathfrak b$. If $\mathfrak b<\mathfrak d$, where $\mathfrak d$ is the
[dominating number](../axioms/dominating-number-aleph-one.md), the space is
[$k$-Menger](../properties/k-menger.md).

## Proof

Use the [labelled ladder space](../spaces/labelled-ladders/index.md)
under diamond and the
[construction with finite approximations](stationary-escape-k-menger.md)
under stationary escape. In the latter argument the construction, the
countable subcover argument and failure of groupability are independent
of the bound on $\mathfrak d$. In the former case the space is
[$k$-Rothberger](../spaces/labelled-ladders/k-rothberger.md), hence
[$k$-Menger](k-rothberger-implies-k-menger.md) and
[$k$-Lindelöf](k-menger-implies-k-lindelof.md).

In both cases the finite unions of the compact ladder pieces are
cofinal and there are at most $\aleph_1$ of them. Since
[$\aleph_1\le\mathfrak b$](bounding-number-bounds.md), the
[lower bound](compact-cofinality-groupable.md) forces the least
size of a cofinal family to equal $\mathfrak b$. When $\mathfrak b<\mathfrak d$, the
[cofinality criterion for finite selections](k-menger-small-compact-cofinality.md)
applies. $\blacksquare$
