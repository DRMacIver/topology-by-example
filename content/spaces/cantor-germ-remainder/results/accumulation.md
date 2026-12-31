---
name: 'Every uncountable subset contains a countable set with continuum many accumulation points'
status: lean
lean: TopologyByExample.BoundaryGerms.Assignment.accumulation
---
## Statement

Every uncountable subset of [the space](../index.md) contains a countable set
with at least $\mathfrak c$ accumulation points in the space.

## Proof

Take an uncountable set $A$. In the original Cantor topology
choose a countable $T\subseteq A$ dense in $A$. Write $T$ as
the range of a sequence $s$. Its ordinary closure contains
$A$ and is uncountable. Choose a countable ordinal $\alpha$
strictly above the ranks of all points of $T$.

For every $t\in C$, let $x=a(s,\alpha,t)$ as in the
[construction](../index.md). The point $x$ is outside $T$
but in its ordinary closure. Thus $T$ meets $B_n(x)$ for
arbitrarily large $n$. For each such $n$, the patch $P_x$
contains a point of $T\cap B_n(x)$, since every candidate
has lower rank than $x$ and belongs to its own patch.

Every neighbourhood of $x$ contains the trace on $P_x$ of an
ordinary Cantor neighbourhood of $x$, hence meets $T$ away
from $x$. This gives a different accumulation point for each
$t\in C$. $\blacksquare$
