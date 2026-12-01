---
name: Countability of spaces of continuous maps
kind: general
status: lean
lean: TopologyByExample.continuousMap_secondCountable_separable
concerns:
  properties: [second-countable, separable, locally-compact]
---
## Statement

Let $X$ be [locally compact](../properties/locally-compact.md) and second countable, and let $Y$ be second countable.
Then $C(X,Y)$, the space of continuous functions from $X$ to $Y$ with the
compact-open topology, is second countable and separable.

## Proof

Fix countable bases $\mathcal U$ and $\mathcal V$ for $X$ and $Y$.
For each $U\in\mathcal U$, choose a compact exhaustion of $U$.
The resulting countable family $\mathcal K$ of compact subsets of $X$ has this
property: whenever $x\in W$ and $W$ is open, some $K\in\mathcal K$ is contained
in $W$ and is a neighbourhood of $x$.

For $K\in\mathcal K$ and a finite union $V$ of members of $\mathcal V$, let
$[K,V]=\{f\in C(X,Y):f(K)\subseteq V\}$. These sets form a countable subbasis
for the compact-open topology. To see that they generate it, suppose
$f(L)\subseteq O$, where $L$ is compact and $O$ is open. Cover $f(L)$ by finitely
many basis elements contained in $O$, and let $V$ be their union. Cover $L$ by
finitely many compact neighbourhoods $K_1,\ldots,K_n$ from $\mathcal K$,
each contained in $f^{-1}(V)$. Then
$f\in\bigcap_i[K_i,V]\subseteq[L,O]$.

Finite intersections of this countable subbasis give a countable basis.
Choosing one point from each nonempty basic open set gives a countable dense
set, so $C(X,Y)$ is separable. $\blacksquare$
