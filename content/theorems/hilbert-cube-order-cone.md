---
name: Cubical cones on finite orders are Hilbert cube factors
kind: general
concerns:
  spaces: [hilbert-cube]
  properties: [compact, metrizable]
status: lean
lean: TopologyByExample.ConeSquare.orderCone_factor
---
## Statement

Let $S$ be a finite partially ordered set and $I=[0,1]$. The *cubical cone*
on $S$ is the subspace
$$
P(S)=\{x\in I^S:\{i:x_i>0\}\text{ is a chain}\}.
$$
Then $P(S)\times Q$ is homeomorphic to the
[Hilbert cube](../spaces/hilbert-cube/index.md) $Q$. That is, $P(S)$ is a
*Hilbert cube factor*.

## Proof

For each pair of incomparable vertices $i,j$ the condition is
$x_i=0$ or $x_j=0$. Thus $P(S)$ is closed in a finite cube, hence
compact metrizable.

Induct on the size of $S$. For the empty order the cone is a point.
Otherwise choose $a\in S$, let $R=S\setminus\{a\}$ and let $L\subseteq R$
consist of the vertices comparable with $a$. Extending by zero outside
$L$ identifies $P(L)$ with a closed subspace of $P(R)$.
A point of $P(R)$ admits a positive $a$ coordinate exactly when it lies
in $P(L)$, and then any value in $I$ is possible. Splitting off coordinate
$a$ thus identifies $P(S)$ with
$$
(P(R)\times\{0\})\cup(P(L)\times I).
$$
By induction both smaller cones are Hilbert cube factors. The
[cylinder attachment theorem](hilbert-cube-factor-cylinder.md) gives
the result. $\blacksquare$
