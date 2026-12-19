---
name: A compact bound for sequences from a winning $k$-Menger strategy
kind: general
concerns:
  properties: [strategically-k-menger, compact]
status: lean
lean: TopologyByExample.CoverGames.compact_of_tall_traces_menger
---
## Statement

Let $X$ be [strategically $k$-Menger](../properties/strategically-k-menger.md)
and $f\colon\mathbb N\to X$ a sequence. Suppose every infinite set of
indices contains an infinite subset whose image lies in a compact set.
Then the range of $f$ lies in a single compact set.

## Proof

Call an index set $s$ small when $f[s]$ lies in a compact set, and
positive otherwise. The small sets form an ideal containing the finite
sets. The [positive selection property](compact-traces-select-k-menger.md)
holds for this ideal since the strategy gives the
[$k$-Menger property](strategically-k-menger-implies-k-menger.md).

It remains to cover the ideal by countably many hereditary families
of finite character. For each positive $s$ use the $k$-cover
$$\mathcal U_s=\{X\setminus\overline{\{f(i)\}}:i\in s\}.$$
Indeed, each compact set misses some $f(i)$ even after saturation.
At each finite history there are only countably many possible finite
responses to these covers. Retain one move producing each response and
continue from the resulting histories. This gives a countable tree.

At each node take the family of all $t$ such that for every possible
next move $\mathcal U_s$ some member of the reply contains $f[t]$.
It is hereditary, and a positive $t$ fails this test on $\mathcal U_t$.
Any failure has a finite witness, obtained by taking one missed index
in $t$ per member of the failing reply. Every small $t$ passes the
test at some node. Otherwise we could follow retained moves forever
without any selected set containing $f[t]$, defeating the strategy on
a compact set containing $f[t]$.

The [ideal selection lemma](tall-ideal-positive-selections.md) now
gives that $\mathbb N$ is small, as required. $\blacksquare$
