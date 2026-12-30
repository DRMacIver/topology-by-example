---
name: An obstruction to open orbits on graphs
kind: general
concerns: {properties: [open-orbits, second-countable, baire, p-space]}
status: lean
lean: TopologyByExample.ColourGraph.GraphMap.Full.open_invariant
---
## Statement

Let $D$ be a nonempty [Baire](../properties/baire.md)
[P-space](../properties/p-space.md) and $Y$ a
[regular](../properties/regular.md)
[second-countable](../properties/second-countable.md)
[$T_0$](../properties/t0.md) space. Let $X\subseteq D\times Y$ be a subspace on which the first projection is
injective. We call the second coordinate of a point its *colour*.
Assume that every colour in $Y$ occurs above every nonempty open subset of $D$.

If $X$ has [open homeomorphism orbits](../properties/open-orbits.md),
then any closed subset $S$ of $Y$ carried into itself by all
continuous open self-maps of $Y$ is open.

## Proof

Write $q:X\to Y$ for the second projection. It is open because
$q(X\cap(H\times K))=K$ for every open rectangle with $H$
nonempty.

For any continuous open $f:X\to Y$ we have $f(q^{-1}(S))\subseteq S$.
Otherwise take an open rectangle $H\times K$ around a counterexample,
with all graph points in it sent outside $S$. By [local
factorization](dense-colour-graph-local-factor.md), on a smaller
nonempty open part of $H$ we have $f=F\circ q$ for a continuous
open $F:Y\to Y$. The colour of the counterexample occurs there,
contradicting $F(S)\subseteq S$.

Apply this to $f=q\circ e$ for each homeomorphism $e$ of $X$.
Then $q^{-1}(S)$ is a union of orbits, hence is open. Its
projection is $S$. $\blacksquare$
