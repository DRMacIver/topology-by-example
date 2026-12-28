---
name: Finite sets of signed labels with ranks
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SignedRanks.Space
  module: TopologyByExample.Spaces.SignedRanks
forms:
  subject: the space of finite sets of signed labels with ranks
---
## Definition

A point $x$ consists of two finite subsets $A_x,B_x$ of
$\mathbb N\times\mathbb R$. Call the first coordinate of an entry
its rank and the second its label. Write $P(x)$ for the labels in
$A_x$ and $N(x)$ for those in $B_x$, called positive and negative
respectively. Require $P(x)\cap N(x)=\varnothing$.

For $n\in\mathbb N$ let $C_n(x)$ consist of those $y$ with
$A_x\subseteq A_y$ and $B_x\subseteq B_y$ for which every entry
added on either side has rank greater than $n$. At $x$ take as
basic neighbourhoods
$$
U(x,n,E)=\{y\in C_n(x): P(y)\cap E=\varnothing\}
$$
for finite $E\subseteq\mathbb R$ disjoint from $P(x)$. Intersections
at $x$ use the larger rank bound and the union of the forbidden
sets. For $y\in U(x,n,E)$ we have $U(y,n,E)\subseteq U(x,n,E)$,
so these sets are open.

## Description

The space is [σ-closed-discrete](sigma-closed-discrete.md)
and [strictly Fréchet–Urysohn](strictly-frechet-urysohn.md).
The sets $C_n(x)$ supply a [σ-locally finite $\pi$-base](sigma-locally-finite-pi-base.md).
At the empty pair there is [no countable local $\pi$-base](countable-pi-character.md).
