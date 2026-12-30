---
name: 'Every nonempty open part of a product of two translated refinements of the Luzin subgroup contains an uncountable closed discrete set'
kind: general
concerns:
  properties: [countable-extent, lindelof, normal, countably-paracompact]
  operators: [product]
status: lean
lean: TopologyByExample.NodecOrbit.Good.extent
---
## Statement

Let $S$ be a subgroup of [Baire space](../spaces/baire-space/index.md) under
coordinatewise bitwise exclusive or with the four properties listed in the
[Luzin subgroup construction](luzin-boolean-pair-subgroup.md). Let $r,s$ be free
ultrafilters on $\mathbb N$ and take the
[translated refinements](translated-nodec-traces.md) $X_r(S)$ and $X_s(S)$.
Every nonempty open subspace $W$ of $X_r(S)\times X_s(S)$ contains an
uncountable relatively closed discrete set.

## Proof

Let $H\subseteq S$ be the subgroup of eventually zero sequences, let $T$ be the
left shift and put $G=\{x\in S:Tx\in S\}$, which is uncountable.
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

The argument uses only that $S$ is a subgroup containing $H$ and that $G$ is
uncountable.
