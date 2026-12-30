---
name: 'Clopen traces of open sets over a dense subset'
kind: general
concerns:
  properties: [extremally-disconnected, zero-dimensional, baire]
status: lean
lean: TopologyByExample.BooleanLuzin.extremallyDisconnected
---
## Statement

Let $S$ be dense in a space $A$. For each $s\in S$ suppose that
$p_s$ is an ultrafilter on $A$ converging to $s$ and containing every
residual set. A set is *residual* if its complement is meagre.
Such ultrafilters exist whenever $A$ is [Baire](../properties/baire.md).

Give $S$ the topology with basic sets
$$
U^*=\{s\in S:U\in p_s\}, \qquad U\text{ open in }A.
$$
This topology has a clopen base and is
[extremally disconnected](../properties/extremally-disconnected.md).
For every family $\mathcal U$ of open subsets of $A$,
$$
\overline{\bigcup_{U\in\mathcal U} U^*}
=\left(\bigcup_{U\in\mathcal U}U\right)^*,
$$
where the closure is in the new topology. If $A$ is regular, the new
topology refines the original subspace topology.

## Proof

In a Baire space every residual set is dense. The neighbourhoods of a
point together with all residual sets therefore have the finite
intersection property and extend to an ultrafilter.

The full set passes every test, and $(U\cap V)^*=U^*\cap V^*$.
The exterior $A\setminus\overline U$ has trace $S\setminus U^*$,
since the boundary of an open set is nowhere dense and the
ultrafilters avoid it. This proves the assertion about clopens.

Set $W=\bigcup\mathcal U$. The clopen $W^*$ contains every $U^*$
in the union. If $s\in W^*$ and $s\in V^*$, then
$W\cap V\in p_s$. This nonempty open set meets $S$, say at $t$.
For some $U\in\mathcal U$ we have $t\in U\cap V$. Convergence of
$p_t$ gives $t\in U^*\cap V^*$. This proves the closure formula.

Convergence also gives
$$
S\cap U\subseteq U^*\subseteq S\cap\overline U.
$$
Indeed, each set in $p_s$ meets every neighbourhood of $s$. In a
regular ambient space, shrink any ordinary open neighbourhood to one
whose closure lies inside it. Its trace is a basic neighbourhood
inside the original one. $\blacksquare$
