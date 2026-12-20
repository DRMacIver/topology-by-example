---
name: A sequence of topologies with no common infinite Toronto subspace
kind: general
concerns:
  properties: [countable, finite, toronto, indiscrete]
status: lean
lean: TopologyByExample.TorontoStudy.no_common_toronto
---
## Statement

There is a sequence of topologies on $\mathbb N$ for which no
infinite subset is [Toronto](../properties/toronto.md) in all
of them.

## Proof

Let the $n$th topology consist of all unions of the two sets
$\{n\}$ and $\mathbb N\setminus\{n\}$. Given an infinite $S$, take
$n\in S$. In the $n$th topology $S$ is not indiscrete, since
$\{n\}$ is a nonempty proper open subset. Yet $S\setminus\{n\}$
is [indiscrete](../properties/indiscrete.md) and has the same
cardinality as $S$. Thus $S$ fails to be Toronto in this topology. $\blacksquare$
