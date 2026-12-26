---
name: 'Normality of the graph of branch tips'
kind: general
concerns:
  properties: [normal]
status: lean
lean: TopologyByExample.MooreGraphs.Branches.normal_iff
---
## Statement

For $T\subseteq 2^\mathbb N$ form the
[branch space](small-normal-extent.md) with isolated finite
binary strings and tips $t\in T$, each approached by the
successive prefixes of $t$. At the tips take decreasing
local bases as in the [recording construction](moore-graph-recording.md).
The resulting graph is normal if and only if $T$ is a $Q$-set,
meaning that every subset of $T$ is a relative $F_\sigma$.

## Proof

*Sufficiency.* The branch space over a $Q$-set is
[normal](small-normal-extent.md) and its tips form a closed
discrete set. Thus every two disjoint sets of tips have
disjoint open neighbourhoods. By [recording this separation](moore-graph-recorded-pairs.md)
the graph satisfies the [normality criterion](../families/moore-graphs/results/normality.md).

*Necessity.* Given $S\subseteq T$, use the same two criteria
to obtain disjoint open sets $U,W$ in the branch space
containing the tips in $S,T\setminus S$, respectively.
For each $m$ the set
$$
K_m=\{q\in 2^\mathbb N:q\mathbin{\upharpoonright}m\in U\}
$$
is clopen, since the test depends on just the first $m$
digits. A branch in $S$ has all sufficiently long prefixes
in $U$, while a branch in $T\setminus S$ eventually has
all its prefixes in $W$. Hence
$S=T\cap\bigcup_n\bigcap_{m\ge n}K_m$. $\blacksquare$
