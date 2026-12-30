---
name: 'A partition principle at the continuum'
lean: TopologyByExample.ContinuumPartition
consistency: 'Consistent relative to the existence of a weakly compact cardinal.'
references:
- source: dow-juhasz-2025
  locator: 'Proposition 3.3, Definition 4.2 and Theorem 4.5'
  note: 'consistency relative to a weakly compact cardinal, by the pseudo-product of Cohen forcings'
---
## Statement

There is a well-ordered set $I$ of cardinality $\mathfrak c$ such that
each proper initial segment has at most $\mathfrak c$ subsets, and the
following holds for every colouring of the pairs from $I$ in two colours.

* Either there is an uncountable subset of $I$ all of whose pairs have
  colour zero,
* or there is a set $S\subseteq I$ with a member strictly above each
  element of $I$, such that every countable $A\subseteq S$ has a strict
  upper bound $j\in I$ for which every pair $\{i,j\}$ with $i\in A$ has
  colour one.

The property $(*)$ of Dow and Juhász on the initial ordinal of
$\mathfrak c$ gives these alternatives with both large sets of size
$\mathfrak c$. The arithmetic $2^{<\mathfrak c}=\mathfrak c$ in the same
model gives the bound on the number of subsets of each initial segment.
