---
name: Images of exteriors of cozero sets under closed maps to P-spaces
kind: general
concerns: {properties: [cozero-complemented, p-space]}
status: lean
lean: TopologyByExample.CozeroComplementedSpace.closed_exterior
---
## Statement

Suppose $q:X\to Y$ is a continuous closed map, $X$ is
[cozero complemented](../properties/cozero-complemented.md) and
$Y$ is a [P-space](../properties/p-space.md). For every cozero set
$U\subseteq X$ the set $q(X\setminus\overline U)$ is closed in $Y$.

## Proof

Take a cozero set $V$ disjoint from $U$ with $U\cup V$ dense.
Then
$$
V\subseteq X\setminus\overline U\subseteq\overline V,
$$
the first inclusion by openness and the second by density.
Now $V$ is a countable union of closed sets, as is $q(V)$ since
$q$ is closed. In a P-space such a union is closed.
Continuity therefore gives
$$
q(V)\subseteq q(X\setminus\overline U)
\subseteq q(\overline V)\subseteq\overline{q(V)}=q(V).
$$
$\blacksquare$
