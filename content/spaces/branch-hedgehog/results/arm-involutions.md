---
name: 'The identity is a limit of involutions each passing only finitely many of continuum many compact tests'
status: lean
lean: TopologyByExample.BranchHedgehog.Binary.involution_tests
---
## Statement

Let $X$ be the [hedgehog with branch-dependent neighbourhoods](../index.md). There are an
open set $U\subseteq X$ and compact sets $K_r\subseteq U$, indexed by
$r\in 2^{\mathbb N}$, with the following property. In the compact-open topology on the
homeomorphism group of $X$, the identity lies in the closure of the set of involutions $f$
such that $f[K_r]\subseteq U$ for only finitely many $r$.

## Proof

**Choosing branches.** Recall the [injection](../index.md)
$e$ from words to natural numbers. The positions $j_k=e([3,k])$
are never read in the formula for $q_h$ on a binary branch $h$.
Let $b_r$ be the binary sequence taking value one at $j_0$,
value $r(k)$ at $j_{k+1}$, and zero elsewhere. The map
$r\mapsto b_r$ is continuous and injective. On every arm
along $b_r$, the coordinate $q_{b_r}$ reads the full height.
This is also true for $q_d$ along the constant zero branch $d$.

Take $K_r$ to consist of the root and the tips of the
[first departures](large-k-cover.md) from $b_r$ at positions
strictly after $j_0$. These form a convergent sequence with
its limit. The departing words retain the one at $j_0$, so
$K_r$ lies in $U=\{q_d<1\}$.

**Allowed moves.** Fix a basic compact-open neighbourhood of
the identity given by finitely many tests
$f[L_i]\subseteq U_i$, with $L_i$ compact and $U_i$ open.
Put $L=\bigcup_i L_i$. There is a $\delta>0$ such that
any homeomorphism permuting arms without changing heights
passes the tests if every moved arm meets $L$ only at
heights below $\delta$.

Indeed, every root neighbourhood contains all sufficiently
small heights on all arms, since each coordinate lies between
zero and the height. If $U_i$ contains the root, choose small
heights inside $U_i$. Otherwise choose them in $X\setminus L_i$.
A single positive bound works for all tests.

**Selecting the moved arms.** Along each branch $b_r$, all
sufficiently late arms meet $L$ only below $\delta$. The
compact set $L\cap\{q_{b_r}\geq\delta\}$ misses the root
and is therefore covered by finitely many punctured arms.
The same argument works for $d$.

For each $r$ take such a tail of arms along $b_r$, starting
past the marker at $j_0$. For all $s\ne r$ in some neighbourhood
of $r$, the set $K_s$ contains a tip on this tail. Indeed,
$b_s$ and $b_r$ agree on an arbitrarily long initial segment
when $s$ is sufficiently close to $r$, and their first
difference supplies the required departure.

Take a finite subcover of Cantor space by these neighbourhoods.
The union $D$ of the corresponding tails contains a tip
from every $K_s$ except possibly at the finitely many selected
indices. It is disjoint from the arms along $d$.

**The involution.** Inject the countable family $D$ into the
chosen tail along $d$. Exchange each arm with its image,
preserving height, and fix all remaining arms. This is a
homeomorphism. Continuity away from the root follows on the
open punctured arms. At the root, requiring the finitely many
selected branch coordinates and $q_d$ to be small bounds the
heights of all moved points. The others are fixed.

The involution meets the given compact-open tests, yet sends
a tip of every $K_s$ except for finitely many indices outside
$U$, since the tips along $d$ have $q_d=1$. $\blacksquare$
