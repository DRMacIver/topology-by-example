---
name: 'An $F_\sigma$ topology on a countable Hausdorff space via the finite fan game'
kind: general
concerns:
  properties: [t2, countable, countable-fan-tightness]
status: lean
lean: TopologyByExample.Alpha.sigmaCompact_openCodes_iff
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md) and let
$f:\mathbb N\to X$ be surjective, allowing repetitions. Code the
topology as
$$
 \mathcal O_f=\{f^{-1}(U):U\text{ open in }X\}\subseteq 2^{\mathbb N},
$$
using characteristic functions.

In the *finite fan game* at $x$, at inning $n$ player I chooses
$A_n\subseteq X$ with $x\in\overline{A_n}$ and player II chooses a
finite $F_n\subseteq A_n$. Player II wins if
$x\in\overline{\bigcup_n F_n}$. A *Markov strategy* for II uses
only $n$ and $A_n$.

In Cantor space [$\sigma$-compactness](../properties/sigma-compact.md)
is equivalent to being [$F_\sigma$](../glossary/g-delta-and-f-sigma-sets.md),
since the compact sets are exactly the closed sets.
Then $\mathcal O_f$ is $\sigma$-compact if and only if both of the
following hold.

* Only finitely many points of $X$ are nonisolated.
* At each point II has a winning Markov strategy in the finite fan game.

## Proof

*The local condition.* Regard subsets of $X$ as points of $2^X$.
The [Markov criterion for neighbourhood filters](alpha-fan-markov-filter.md)
says that the neighbourhood family $\mathcal N_x$ is $F_\sigma$
precisely when II has a winning Markov strategy at $x$.

For use below, if $\sigma_n(A)$ is such a strategy then
$\mathcal N_x=\bigcup_n K_n$, where $K_n$ consists of the sets
meeting $\sigma_n(A)$ for every legal $A$. Indeed $K_n$ is closed
since each response is finite. Every member $U$ of $K_n$ is a
neighbourhood of $x$, since otherwise $X\setminus U$ would be
a legal move. If a neighbourhood belonged to none of the $K_n$, I could
choose a move at each inning whose response avoided that neighbourhood.

*The strategies and finitely many nonisolated points give an
$F_\sigma$ topology.* For a subset $U$ to be open it suffices that
at each nonisolated $x$ either $x\notin U$ or $U\in\mathcal N_x$.
Each condition is $F_\sigma$, so their finite intersection is
$F_\sigma$. To read these conditions on an input in $2^{\mathbb N}$,
fix one representative for each value of $f$. Reading those bits is
continuous. Impose also the closed condition that indices with the
same image have equal bits.

*An $F_\sigma$ topology gives the strategies.* For each closed piece
$K$ of $\mathcal O_f$, consider all pairs
$(I,U)\in K\times 2^X$ with $x\in f(I)\subseteq U$. This is closed,
since the first membership can be read at a fixed index representing
$x$, and failure of the inclusion has a one-coordinate witness.
Projecting onto $2^X$ gives a compact family. The union of these
projections is $\mathcal N_x$, so the local condition applies.

*Infinitely many nonisolated points prevent $F_\sigma$.*
First construct open sets $W_i$ such that each new part
$$
 D_i=W_i\setminus\bigcup_{j<i}W_j
$$
is nondiscrete. Start with $R=X$. At each step $R$ is the closed
remainder and has infinitely many nonisolated points in its subspace
topology. Take two of them and disjoint ambient open neighbourhoods
$U,V$. At least one of $R\setminus U$ and $R\setminus V$ still has
infinitely many nonisolated points. Indeed these two closed sets
cover $R$, and any point nonisolated in $R$ is nonisolated in at
least one of them. Otherwise intersect the isolating open sets for
the parts containing the point with the complements of the parts
missing it. This isolates the point in $R$.

Choose $W_i$ from $U,V$ so that $R\setminus W_i$ still has infinitely
many nonisolated points. The point from which $W_i$ was chosen is
nonisolated in $D_i=W_i\cap R$. Continue with $R\setminus W_i$.

We show that any such sequence of open sets in a
[$T_1$](../properties/t1.md) space with the strategies makes
$\mathcal O_f$ [$F_{\sigma\delta}$-hard](alpha-finite-row-codes.md).
Choose $x_i$ nonisolated in $D_i$. Inside $D_i\setminus\{x_i\}$
construct disjoint finite blocks $B_{ij}$ so that each neighbourhood
of $x_i$ meets all sufficiently late blocks in row $i$.
At step $j$ take $A$ to be the part of $D_i\setminus\{x_i\}$ outside
the earlier blocks. This is a legal move by $T_1$. Take $B_{ij}$ to
be the union of the responses at $x_i$ to $A$ for innings $0$ through
$j$. Every neighbourhood belongs to one of the families $K_n$ above,
so is met at every step $j\ge n$.

Given $M\subseteq\mathbb N^2$, put
$$
 U_M=\left(\bigcup_i W_i\right)\setminus
       \bigcup_{(i,j)\in M}B_{ij}.
$$
The map $M\mapsto f^{-1}(U_M)$ is continuous, since each point belongs
to at most one block. If each row of $M$ is finite, $W_i$ meets only
finitely many deleted points. Indeed $W_i$ misses each later layer
$D_j$ by construction, even if it meets $W_j$. Thus $U_M\cap W_i$
is open for every $i$, making $U_M$ open. If row $i$
is infinite, the retained point $x_i$ has no neighbourhood contained
in $U_M$. Surjectivity ensures that $f^{-1}(U_M)$ is an open code
precisely when $U_M$ is open. By
[completeness for sets finite in each row](alpha-finite-row-codes.md),
$\mathcal O_f$ cannot be $F_\sigma$. $\blacksquare$

## Exact ranks with winning strategies

The strategies imply [countable fan tightness](../properties/countable-fan-tightness.md)
by playing against any prescribed sequence of legal moves.

With the strategies at all points, countably many local conditions
make $\mathcal O_f$ $F_{\sigma\delta}$. Thus infinitely many nonisolated
points give $F_{\sigma\delta}$-completeness. Finitely many, at least
one, give $F_\sigma$-completeness. For the lower bound perform the
block construction at just one nonisolated point with $D_0=X$.
Removing the marked blocks gives an open set exactly for finite
markings, and [finite support is $F_\sigma$-complete](alpha-finite-row-codes.md).
If every point is isolated, the sole constraint is equality of the
bits on each fibre of $f$, a closed condition. $\blacksquare$

For [second countable $T_1$ spaces](alpha-open-code-layers.md)
the existence of the successive nondiscrete layers itself characterises
the $F_{\sigma\delta}$-complete case.
