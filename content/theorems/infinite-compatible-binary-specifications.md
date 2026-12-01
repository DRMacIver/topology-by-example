---
name: Infinitely many bounded finite binary specifications have a common extension
kind: general
status: lean
lean: TopologyByExample.BingExampleG.compatible_of_bounded
---
## Statement

Let $I$ be an infinite set of indices and $A$ a set of coordinates. For each
$i\in I$, prescribe a value in $\{0,1\}$ on a finite subset $F_i\subseteq A$.
If the sizes $|F_i|$ have a common finite upper bound, there is a function
$A\to\{0,1\}$ satisfying the prescriptions for infinitely many indices.

## Proof

Induct on the upper bound $n$. When $n=0$ every specification is empty.
Suppose the result holds for $n$ and the sizes are at most $n+1$.

If some coordinate occurs in infinitely many specifications, restrict to an
infinite subfamily prescribing the same value at that coordinate. Remove the
coordinate from each of their domains and apply the inductive hypothesis.
Set the removed coordinate to the common prescribed value. This satisfies
infinitely many of the original specifications.

Otherwise each coordinate occurs in only finitely many specifications. Choose
a sequence of distinct indices with pairwise disjoint domains. At each stage,
only finitely many indices are excluded by the finitely many previously chosen
coordinates and indices. On the union of the chosen domains use their prescribed
values, which are consistent by disjointness; assign zero elsewhere. This
satisfies every specification in the sequence. $\blacksquare$
