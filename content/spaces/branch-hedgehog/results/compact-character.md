---
name: Outer bases of compact sets containing the root
status: lean
lean: TopologyByExample.BranchHedgehog.compact_character
---
## Statement

Every outer base of open sets for a compact subset containing
the root has cardinality exactly $\mathfrak c$.

## Proof

Use the [outer base bound](../../../theorems/escaping-sequences-outer-character.md)
with one sequence per branch $h$. Its $n$th term is the
tip of the arm indexed by the first $n$ entries of $h$.

Each of these sequences eventually misses a neighbourhood
of every point. At the root use $\{q_h<1\}$, since all its
terms have $q_h=1$. Off the root use the punctured arm,
which contains at most one term.

Now fix a neighbourhood of the root. It contains a basic
neighbourhood testing only finitely many coordinates.
Each arm coordinate eventually vanishes along the sequence
for any branch. Each tested branch coordinate $q_g$ eventually
vanishes for every branch other than $g$, since different
branches have only finitely many common initial segments.
Thus only finitely many branches can fail to have their
sequences eventually inside the neighbourhood.

There are $\mathfrak c$ branches, giving the lower bound.
Every open set is a union of members of a
[countable network](../cosmic.md), so there are at most
$\mathfrak c$ open sets in total. $\blacksquare$
