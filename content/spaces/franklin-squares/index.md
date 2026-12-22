---
name: Lexicographic squares over Franklin's compactum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "↥TopologyByExample.FranklinSquares.K"
  module: TopologyByExample.Spaces.FranklinSquares
forms:
  subject: the union of lexicographic squares over Franklin's compactum
---
## Definition

Write $F$ for [Franklin's compactum](../franklin-compact/index.md),
$\mathcal A$ for its maximal almost disjoint family and
$D=\mathcal A\cup\{\infty\}$ for its closed remainder.
Let $H$ be the [lexicographic Hilbert cube](../lexicographic-hilbert-cube/index.md),
with minimum $0$ and maximum $1$.

For each $x\in F$, specify a set of active coordinates in
$J=\mathbb N\sqcup\mathcal A$ by
$$
S(n)=\{n\}\cup\{A\in\mathcal A:n\in A\},\qquad
S(A)=\{A\},\qquad S(\infty)=\varnothing.
$$
For $m\in D$ and $t,b\in H$, let $q(x,m,t,b)\in H^J$ have value
$0$ off $S(x)$ and value $t$ on $S(x)$, except that an active
coordinate equal to $m$ takes the value $b$. The space is the range
of $q$ with the subspace topology.

## Description

Each fixed pair $(x,m)$ gives a continuous image of $H^2$.
When $x=n\in A=m$ it is a copy of $H^2$, with the coordinates $n,A$
recovering the two parameters. These squares give room for
[local connectedness](locally-connected.md) while
[every path is constant](totally-path-disconnected.md).
