---
name: Every countable closed set is empty
order: 1
status: lean
lean: TopologyByExample.SequenceBridges.eq_empty_of_countable_closed
---
## Statement

The only countable closed subset of the
[space of branching bridges](../index.md) is the empty set.

## Proof

Let $C$ be nonempty and closed. If $p_{s,n}\in C$, then
$v_{s,n,\varepsilon}\in C$ because every neighbourhood of that vertex
contains $p_{s,n}$. If $d_x\in C$, take the constant sequence $s$
with value $x$. Every neighbourhood of $v_{s,\infty,\varepsilon}$
contains $d_x$, so that vertex belongs to $C$.

Thus $C$ contains some vertex $v_{s,j,w}$. For every real $r$ the word
$w$ is a suffix of the word $rw$ obtained by putting $r$ first.
Every neighbourhood of $v_{s,j,rw}$ contains $v_{s,j,w}$, so all the
distinct vertices $v_{s,j,rw}$ lie in $C$. This makes $C$
uncountable. $\blacksquare$
