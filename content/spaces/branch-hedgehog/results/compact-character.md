---
name: 'Every outer base of a compact set containing the root has size $\mathfrak c$'
status: lean
lean: TopologyByExample.BranchHedgehog.compact_character
---
## Statement

Let $K$ be a compact subset of [the hedgehog](../index.md) containing
the root. Let $\mathcal B$ be an outer base for $K$, a family of open
sets containing $K$ such that every open set containing $K$ contains
a member of $\mathcal B$. Then $|\mathcal B|=\mathfrak c$.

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
