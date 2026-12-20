---
name: Compact bounds for sequences from two k-cover properties
kind: general
concerns:
  properties: [strategically-k-menger, k-rothberger]
status: lean
lean: TopologyByExample.CoverGames.compact_of_tall_traces
---
## Statement

Suppose $X$ is [strategically $k$-Menger](../properties/strategically-k-menger.md)
and [$k$-Rothberger](../properties/k-rothberger.md). Let $f:\mathbb N\to X$
be a sequence such that every infinite set of indices contains an
infinite subset whose image lies in a compact set. Then the range of
$f$ lies in a single compact set.

## Proof

Call $s\subseteq\mathbb N$ small if $f[s]$ lies in a compact set,
and positive otherwise. Small sets include all finite sets
and are closed under subsets and finite unions. For positive $s$,
$$
\mathcal U_s=\{X\setminus\overline{\{f(i)\}}:i\in s\}
$$
is a $k$-cover. Indeed the saturation of a compact $K$, the intersection
of its open neighbourhoods, is compact. Finitely many open sets
covering $K$ cover its saturation too. Some $f(i)$ with $i\in s$ lies
outside this saturation, so its singleton closure misses $K$.

For a sequence of positive sets apply the $k$-Rothberger property to
these covers. The selected indices have positive range, since a compact
set containing their images would lie in none of the chosen opens.

Fix a winning strategy for finite selections. Restrict the moves to the
covers $\mathcal U_s$ for positive $s$. At any history there are only
countably many possible responses, all finite families from a countable
collection of opens. Keep one move giving each response and continue
recursively from the retained moves. This gives a countable tree of
histories.

At each node let $D$ consist of the sets $t$ such that for every
possible move there, some member of the response contains $f[t]$.
The family $D$ is hereditary and contains only small sets, since a
positive $t$ fails on the move $\mathcal U_t$. Failure has a finite
witness, obtained by taking one index missed by each member of a
failing response. Every small $t$ belongs to at least one such
family. Otherwise we could follow retained moves forever with no
selected open containing $f[t]$, contradicting victory for a compact
set containing $f[t]$.

The [positive selection lemma](tall-ideal-positive-selections.md) now
shows that all of $\mathbb N$ is small. $\blacksquare$
