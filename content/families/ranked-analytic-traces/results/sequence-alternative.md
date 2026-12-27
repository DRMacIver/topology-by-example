---
name: 'A sequence or accumulation in a single copy'
order: 47
status: lean
lean: TopologyByExample.RankedTrace.seq_alternative
---
## Statement

If $x$ belongs to the closure of $A$ in $L(r)$, then either a sequence
from $A$ converges to $x$ in $L(r)$, or $x$ belongs to the closure
in $L(r)$ of $A\cap g[K]$ for some $g$.

## Proof

Suppose $x\notin A$ and the second alternative fails. Let $F$ consist
of the motions for which $x$ is in the ordinary closure of $A\cap g[K]$.
If $F$ is infinite, take a [sequence avoiding each copy](escape.md).

If $F$ is finite, intersect finitely many neighbourhoods in $L(r)$
of $x$ missing the respective traces $A\cap g[K]$ for $g\in F$.
Thus $x$ still belongs to the closure of
$A\setminus\bigcup_{g\in F}g[K]$, in particular in the ordinary line.
Take an ordinary sequence from this remainder converging to $x$.
It misses the copies for $g\in F$ and eventually avoids every other
copy by the definition of $F$.

In either case the sequence converges in $L(r)$, since a
[basic neighbourhood](../index.md) deletes subsets of only finitely
many copies. If $x\in A$ the constant sequence suffices. $\blacksquare$
