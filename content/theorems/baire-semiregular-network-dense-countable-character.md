---
name: A dense set of points of countable character in a semiregular Baire space
kind: general
concerns:
  properties: [baire, semiregular, sigma-locally-finite-network, first-countable]
status: lean
lean: TopologyByExample.NetworkPiCharacter.dense
---
## Statement

In a [semiregular](../properties/semiregular.md)
[Baire space](../properties/baire.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md),
the points admitting a [countable neighbourhood base](../properties/first-countable.md)
form a dense set.

## Proof

Write the network as $\bigcup_n\mathcal N_n$, where each $\mathcal N_n$
is locally finite. For each $n$, put
$$
F_n=\bigcup_{N\in\mathcal N_n}
  \bigl(\overline N\setminus\operatorname{int}\overline N\bigr).
$$
These boundaries are closed and nowhere dense. They form a locally
finite family since an open set meeting $\overline N$ meets $N$.
Thus $F_n$ is closed and nowhere dense, as it agrees near each point
with a finite union of closed nowhere dense sets.

By the Baire property, the points outside $\bigcup_n F_n$ are dense.
Fix such a point $x$. Only countably many network members $N$ contain
$x$, since each $\mathcal N_n$ contributes finitely many. For each of
them, $\operatorname{int}\overline N$ is a neighbourhood of $x$.

Given a neighbourhood $U$ of $x$, choose a regular open $V$ with
$x\in V\subseteq U$, then a network member $N$ with $x\in N\subseteq V$.
Now
$$
x\in\operatorname{int}\overline N
  \subseteq\operatorname{int}\overline V=V\subseteq U,
$$
so these neighbourhoods form a countable base at $x$. $\blacksquare$
