---
name: 'Finite blocks detect nonmeagreness of hereditary families'
kind: general
status: lean
lean: TopologyByExample.Alpha.coversBlocks_iff
---
## Statement

A family $\mathcal J\subseteq\mathcal P(\mathbb N)$ is *hereditary*
if it contains every subset of each of its members. Identify each
set with its characteristic function in Cantor space
$\{0,1\}^{\mathbb N}$, with the product of the discrete topologies.

A hereditary family $\mathcal J$ is
[nonmeagre](../glossary/meagre-and-nowhere-dense.md) if and only if
for every sequence $(F_n)$ of pairwise disjoint nonempty finite
subsets of $\mathbb N$ some $I\in\mathcal J$ contains $F_n$ for
infinitely many $n$.

## Proof

*Nonmeagreness gives whole blocks.* For each $m$ the sets containing
at least one $F_n$ with $n\ge m$ form a dense open subset of Cantor
space. Indeed, containment of $F_n$ fixes only finitely many bits.
Any finite prescription of bits leaves some such $F_n$ untouched,
by disjointness. The complement of the intersection of these dense
open sets is meagre, so $\mathcal J$ meets the intersection.

*Whole blocks give nonmeagreness.* Assume the block condition and
suppose $\mathcal J$ is meagre. Cover it by an increasing
sequence $(K_n)$ of closed
nowhere dense sets, taking closures and finite initial unions of a
nowhere dense cover. We construct successive nonempty finite intervals
$F_n$ partitioning $\mathbb N$ and a binary word on each $F_n$
such that every sequence agreeing with that word avoids $K_n$.

Use the [interval argument for hereditary families](alpha-triple-examples.md).
Start the first interval at $0$ and each later one immediately
after the previous one. For an interval starting at $a$, begin
with an empty word and run through the finitely many binary
prefixes of length $a$.
For each prefix, append the word built so far to that prefix.
Extend the resulting string until the set of sequences starting
with it misses $K_n$, using nowhere density. Add the new bits to
the word. Further extensions preserve the exclusions already
obtained. Append one more bit if necessary to make the word
nonempty, and use the positions occupied by the word as $F_n$.

Choose $I\in\mathcal J$ containing infinitely many of these
intervals. Follow the prescribed words on the intervals contained
in $I$ and put zero elsewhere. The resulting sequence represents
a subset of $I$, hence belongs to $\mathcal J$ by heredity.
It avoids $K_n$ for arbitrarily large $n$, so lies outside their
increasing union, a contradiction. $\blacksquare$
