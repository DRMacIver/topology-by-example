---
name: 'Closed sets meeting a disjoint family of open sets'
kind: general
concerns:
  properties: [sigma-locally-finite-network, countable-chain-condition]
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.closed_sets_meeting
---
## Statement

Let $X$ have a [σ-locally finite network](../properties/sigma-locally-finite-network.md),
and let $\mathcal B$ be a pairwise disjoint family of open sets, each
containing the closure of a point. There are closed sets $F_n$,
$n\in\mathbb N$, contained in $\bigcup\mathcal B$ such that every
member of $\mathcal B$ meets some $F_n$.

## Proof

For each $U\in\mathcal B$ choose $p_U$ with
$\overline{\{p_U\}}\subseteq U$ and a network member $M_U$ with
$p_U\in M_U\subseteq U$. These members are distinct by disjointness.

Write the network as a union of locally finite families $\mathcal N_n$
and take
$$
F_n=\bigcup_{M_U\in\mathcal N_n}\overline{\{p_U\}}.
$$
For fixed $n$ the corresponding singletons form a locally finite
family, since they lie in distinct members of $\mathcal N_n$. Their
closures still form a locally finite family, as any open set meeting
a closure meets the original set. Hence $F_n$ is closed. Each $U$
contains $p_U\in F_n$ for some $n$. $\blacksquare$
