---
name: 'Extending connectedness across disconnected fibres'
kind: general
concerns: {properties: [connected]}
status: lean
lean: TopologyByExample.isPreconnected_of_open_closed_extension
---
## Statement

Let $G\subseteq H\subseteq Y$ and $f:Y\to X$. Suppose $f$ maps
relatively open subsets of $G$ to open subsets of $X$ and relatively
closed subsets of $H$ to closed subsets of $X$.
Let $A\subseteq X$ and $a\in A\cap\overline{X\setminus A}$. Assume

* $G\cap f^{-1}(A)$ and $X\setminus A$ are connected, allowing the empty set,
* the fibres of $G$ and $H$ agree over $(X\setminus A)\cup\{a\}$.

Then $G$ is connected, allowing the empty set.

## Proof

In a separation of $G$, one side $C$ misses $f^{-1}(A)$.
Its image is open, nonempty and contained in $X\setminus A$.
Write $C=G\cap D$ with $D$ closed in $Y$. Then $f(H\cap D)$ is closed,
agrees with $f(C)$ off $A$ and misses $a$. In particular $f(C)$ is
relatively closed in $X\setminus A$, so it is all of $X\setminus A$.
The closed superset $f(H\cap D)$ must then contain $a$, a contradiction.

An example is the [quadratic Julia graph](../spaces/quadratic-julia-graph/connected.md),
where the added fibres are Cantor sets. $\blacksquare$
