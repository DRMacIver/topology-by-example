---
name: A bound on closed discrete sets in weakly Lindelöf normal spaces
kind: implication
hypotheses: [weakly-lindelof, normal, weight-at-most-c]
conclusion: ~closed-discrete-continuum
status: lean
lean: TopologyByExample.WeaklyLindelofSpace.no_large_discrete
---
## Statement

A [weakly Lindelöf](../properties/weakly-lindelof.md) normal space of
[weight at most $\mathfrak c$](../properties/weight-at-most-c.md) has
[no closed discrete subset of cardinality $\mathfrak c$](../properties/closed-discrete-continuum.md).

## Proof

Fix a base $\mathcal B$ of size at most $\mathfrak c$ and a closed discrete
set $D$. Each subset $S$ of $D$ is closed, as is $D\setminus S$. By normality
choose open $U,V$ with
$$
S\subseteq V\subseteq\overline V\subseteq U\subseteq\overline U
\subseteq X\setminus(D\setminus S).
$$
The basic sets contained in $U$ or in $X\setminus\overline V$ cover $X$.
Choose a countable subfamily with dense union and let $\mathcal C$ consist of
its members contained in $U$. Every neighbourhood of a point of $S$ meets
$\bigcup\mathcal C$, since its intersection with $V$ meets the dense union.
Consequently $D\cap\overline{\bigcup\mathcal C}=S$.
There are at most $\mathfrak c^{\aleph_0}=\mathfrak c$ countable subfamilies
of $\mathcal B$, so $2^{|D|}\leq\mathfrak c$ and $|D|<\mathfrak c$. $\blacksquare$
