---
name: A set meeting every residue class is connected
status: lean
lean: TopologyByExample.ArithProgSpace.isPreconnected_of_meets_progressions
order: 5
---
## Statement

Suppose $S$ meets every residue class modulo every positive integer. Then $S$
is connected in the Golomb space.

## Proof

Since $S$ meets every basic open set, it is dense. For any open $U$, the set
$S\cap U$ is dense in $U$, so the closure of $S\cap U$ in the whole space
contains the closure of $U$.

Consider two nonempty relatively open subsets of $S$, written $S\cap U$ and
$S\cap V$ for open $U,V$. Choose basic progressions in $U$ and $V$ with
moduli $a$ and $b$. There is a multiple $z$ of $ab$ in $S$. Since the closure
of each progression [contains every multiple of its modulus](multiples-in-closure.md),
$z$ belongs to the closures of $U$ and $V$, hence to the relative closures of
$S\cap U$ and $S\cap V$ in $S$. A separation of $S$ would give disjoint
nonempty open sets that are both closed in $S$, contradicting this intersection.
$\blacksquare$
