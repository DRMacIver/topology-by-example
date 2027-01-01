---
name: 'An $F_\sigma$ criterion for second countable $T_1$ topologies'
kind: general
concerns:
  properties: [second-countable, t1]
status: lean
lean: TopologyByExample.Alpha.sigmaCompact_openCodes_iff_no_layers
---
## Statement

Suppose $X$ is [second countable](../properties/second-countable.md)
and [$T_1$](../properties/t1.md), and $f:\mathbb N\to X$ is surjective.
Write $\mathcal O_f=\{f^{-1}(U):U\text{ open in }X\}$, coded by
characteristic functions in $2^{\mathbb N}$.

Then $\mathcal O_f$ is
[$\sigma$-compact](../properties/sigma-compact.md) if and only if
there is no sequence of open sets $W_n$ for which the subspace
$$
 W_n\setminus\bigcup_{i<n}W_i
$$
is nondiscrete for every $n$. In Cantor space this compactness
condition is equivalent to being
[$F_\sigma$](../glossary/g-delta-and-f-sigma-sets.md), since the
compact sets are exactly the closed sets.

## Proof

*Without such a sequence.* Fix a countable base $\mathcal B$.
We claim that every open $U$ contains a finite union $V$ of members
of $\mathcal B$ such that $V\cup\{x\}$ is open for every $x\in U$.

Otherwise start with $V=\varnothing$. At step $n$ choose
$x\in U$ with $V\cup\{x\}$ not open and take $W_n\in\mathcal B$
with $x\in W_n\subseteq U$. Then $x$ is nonisolated in
$W_n\setminus V$. Indeed, if $O$ were open with
$O\cap(W_n\setminus V)=\{x\}$, then
$V\cup\{x\}=V\cup(O\cap W_n)$ would be open. Replace $V$ by
$V\cup W_n$ and continue. This constructs a forbidden sequence.

For a fixed finite union $V$, let $H_V$ consist of the points $x$
for which $V\cup\{x\}$ is open. Every $U$ with $V\subseteq U\subseteq H_V$
is open, since each point of $U$ lies in an open subset of $U$
of the form $V\cup\{x\}$. This interval of subsets is closed in
$2^X$ by its coordinate conditions. Its image under the continuous
map $U\mapsto f^{-1}(U)$ is compact, hence closed. The countably
many choices of $V$ therefore give an $F_\sigma$ representation
of $\mathcal O_f$.

*With such a sequence.* A countable local base at a point gives a
winning Markov strategy in the [finite fan game](alpha-finite-markov-open-codes.md).
List the base neighbourhoods with repetitions if the base is finite.
At inning $n$ choose a single point in the intersection of the
$n$th neighbourhood with the current move. The
[reduction by finite blocks](alpha-finite-markov-open-codes.md) applies
to the sets $W_n$ and uses only $T_1$ once they are given. It makes
$\mathcal O_f$ $F_{\sigma\delta}$-hard, excluding $F_\sigma$.
$\blacksquare$

## The complementary case

In the presence of such layers, the
[local conditions](alpha-finite-markov-open-codes.md) also give
the $F_{\sigma\delta}$ upper bound. Indeed the Markov strategies
give an $F_\sigma$ condition at each point, and $X$ is countable.
Thus $\mathcal O_f$ is [$F_{\sigma\delta}$-complete](alpha-finite-row-codes.md).
$\blacksquare$
