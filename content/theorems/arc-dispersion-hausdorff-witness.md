---
name: "Hausdorff arc-connected witnesses with closed discrete subsets of full size"
kind: general
concerns:
  properties: [arc-connected, t2, totally-disconnected, closed-discrete-continuum]
status: lean
lean: TopologyByExample.ArcSize.exists_hausdorff
---
## Statement

Let $\lambda$ be infinite and $\mathfrak c\le\kappa\le\lambda^{\aleph_0}$.
There is a Hausdorff arc-connected space of size $\kappa$ with a closed
discrete subset of size $\kappa$ and a dispersion set of size at most
$\lambda$. A dispersion set is a set with totally disconnected complement.

## Proof

For an alphabet of size $\lambda$ use the
[tree construction](arc-dispersion-tree.md) with one label per infinite
word. Each label permits just its own word, giving a Hausdorff space.
The closed discrete set of labels has size $\lambda^{\aleph_0}$.
Choose $\kappa$ of them and take an
[arc-connected subspace of size $\kappa$](arc-connected-closed-hull.md)
containing them. This preserves the closed discrete copy and
Hausdorffness. The dispersion set [restricts to the subspace](dispersion-injection-pullback.md). $\blacksquare$
