---
name: The irrational numbers form a copy of Baire space
status: lean
lean: TopologyByExample.BoxNormality.irrationals
---
## Statement

The space $P=\mathbb{R}\setminus\mathbb{Q}$ of irrational numbers is
homeomorphic to $\mathbb{N}^{\mathbb{N}}$.

## Proof

Intervals with rational endpoints cut out a countable clopen base on $P$.
No nonempty clopen set in $P$ is compact. It contains all the irrational
points of some nonempty open interval, so its closure in $\mathbb R$
contains rational points. Also $P$ is a $G_\delta$ subset of the real
line, since the rationals are countable. Fix a compatible complete metric
on $P$.

For every nonempty clopen set $U$ and every $\varepsilon>0$, partition
$U$ into countably infinitely many nonempty clopen sets of diameter
less than $\varepsilon$. Indeed, start with an open cover of $U$ with
no finite subcover. Refine it by basic clopen sets contained in $U$ and
of diameter less than $\varepsilon$. Enumerate these sets and subtract
from each the union of its predecessors. After discarding empty differences
there must still be infinitely many pieces, since a finite partition
would give a finite subcover.

Starting with $P$, make such a partition inside each piece at every
stage, numbering the children by $\mathbb N$ and bounding their diameters
at stage $n$ by $2^{-n}$. Every infinite sequence of choices determines
a unique point by completeness and the diameter bounds. Every point lies
on exactly one such branch. The finite initial choices correspond to
clopen pieces that form a base, so the bijection is a homeomorphism.
$\blacksquare$
