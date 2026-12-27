---
name: Coordinate projections meeting open sets densely on fibres
kind: general
concerns: {properties: [second-countable]}
status: lean
lean: TopologyByExample.ProductCoordinates.exists_dense_sections
---
## Statement

Let $X$ be [second countable](../properties/second-countable.md)
and $J$ any set. For each $i\in J$ let $W_{i,n}$, $n\in\mathbb N$,
be open sets in $X^J$. Given a countable $S\subseteq J$, there is
a countable $M$ with $S\subseteq M\subseteq J$ such that, whenever
$i\in M$, each $W_{i,n}$ meets every fibre of $X^J\to X^M$ densely
or misses that fibre.

## Proof

For each finite $s\subseteq J$ fix a countable base of $X^s$.
Consider a choice of $i\in s$, $n\in\mathbb N$ and a basic open
set $V\subseteq X^s$. A finite prescription of coordinate values
is sufficient if every point satisfying it and having restriction
to $s$ in $V$ belongs to $W_{i,n}$.

If there is a countable set of indices meeting the domain of
every sufficient prescription, choose one. Starting from $S$, add
all such chosen sets for finite subsets $s$ of the current set.
Each step adds only countably many coordinates. After countably
many steps their union $M$ contains all the chosen sets for every
finite $s\subseteq M$.

Suppose $i\in M$ and $x\in W_{i,n}$. Take a basic cylinder about $x$
inside $W_{i,n}$ using a finite set $t$ of coordinates. Put
$s=(t\cap M)\cup\{i\}$. Take a basic neighbourhood $V$ of $x|_s$
that enforces all conditions on $t\cap M$. The values of $x$ on
$t\setminus M$ now form a sufficient prescription avoiding $M$.
Hence no countable set of indices can meet every sufficient
prescription for this choice of $s,i,n,V$.

In particular, a sufficient prescription can avoid both $M$ and
the coordinates of any given basic open set meeting the fibre through
$x$. It can be imposed while keeping the coordinates in $M$ fixed
and staying in that open set. This proves density in the fibre.
$\blacksquare$
