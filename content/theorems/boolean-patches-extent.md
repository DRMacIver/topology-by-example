---
name: 'Uncountable closed discrete sets throughout products of translated refinements'
kind: general
concerns:
  properties: [countable-extent, lindelof, normal, countably-paracompact]
  operators: [product]
status: lean
lean: TopologyByExample.NodecOrbit.Good.extent
---
## Statement

Suppose that $S$ is a subgroup of Baire space under bitwise
exclusive or as in the
[Luzin subgroup construction](luzin-boolean-pair-subgroup.md).
For every pair of [translated refinements](translated-nodec-traces.md)
$X_r(S),X_s(S)$, each nonempty open subspace $W$ of their product
contains an uncountable relatively closed discrete set. It suffices
that $S$ contain the eventually zero subgroup $H$ and that
$G=\{x\in S:Tx\in S\}$ be uncountable, where $T$ is the left shift.

## Proof

Choose $d\in\{0,1\}$ giving
[closed discrete tail relations](translated-shell-graphs.md)
$R_{d,k}$ for all $k$. As in the
[open rectangle argument](boolean-patches-onto-baire.md), there is a
fixed $k$ such that any pair from $S$ can be moved into $W$ by
changing only the first $k$ entries of each coordinate.

For $x\in G$, apply this to $(x,T^d x)$. The modified pair belongs
to $D=W\cap R_{d,k}$, and its first coordinate differs from $x$
by an element of $H$. Thus $G$ lies in the union of the translates
of the first projection of $D$ by elements of $H$. Countability of
$H$ forces $D$ to be uncountable. $\blacksquare$
