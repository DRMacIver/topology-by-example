---
value: true
status: lean
lean: TopologyByExample.BlockAlternating.aspherical
---
The orbit projection $E\to X$ is a covering. Indeed each point passes
a single-label test, and the corresponding open set is disjoint from
all its nonidentity translates. The projection is [open](second-countable.md).

We show that every compact subset $K$ of $E$ contracts in $E$.
The sequences with nonempty block $M$ are precisely those of level
at most $M$. These sets form an increasing open cover, so some $M$
bounds all levels in $K$. Put $r=M+2$. Erasing the blocks before $r$
gives a continuous map to level $r$ with at most $M$ exceptional pairs.
It is homotopic to the inclusion by performing the erasure at time one,
since each test passed after erasure was passed before it.

Join a constant map to this erasure map as follows. Leave the blocks
before $r$ empty. For each $n\ge r$, the entries in block $n$ at
time $t\in[0,1]$ are precisely those prescribed by these rules.

* Include the input entries when $t>1/(4n+2)$.
* Include $1$ in position $M+1$ when $1/(4n+4)<t<1/(4n+1)$.
* Include $1$ in position zero when $t<1/(4n+3)$.

The spare position $M+1$ is never used by an input. The other two
rules have disjoint time intervals. The block is always nonempty,
and the strict inequalities make the preimage of each test open.

At time zero every retained block is $c(1)$. At positive time let
$j$ be the least nonnegative integer with $1/(4j+1)\le t$. Retained
blocks from $j$ onwards are unchanged, and those with $n+1<j$ are
$c(1)$. Only pairs starting at $j-2$ or $j-1$ can be newly
exceptional. The bound $M+2$ holds throughout. At time one all
retained blocks agree with the input.

Every map from a sphere of dimension at least two lifts to $E$,
where its compact image contracts. Project this homotopy to $X$.
Change of basepoint along the trace of the basepoint is an isomorphism
and carries the original class to zero. $\blacksquare$
