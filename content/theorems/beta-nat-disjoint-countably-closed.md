---
name: 'Hausdorff spaces containing $\beta\mathbb N$ have disjoint countably closed sets with a common adherent point'
kind: general
concerns: {properties: [contains-beta-nat, t2]}
status: lean
lean: TopologyByExample.SpreadClosure.rows_of_beta
---
## Statement

Every [Hausdorff](../properties/t2.md) space containing a
[copy of $\beta\mathbb N$](../properties/contains-beta-nat.md)
has a sequence of pairwise disjoint countably closed sets whose
closures have a point in common. Here a set is countably closed
if it contains the ambient closure of each of its countable subsets.

## Proof

Let $Q=2^{\mathbb N\times\mathbb R}$ and let $D_i$ consist of
all functions differing from the characteristic function of
$\{i\}\times\mathbb R$ on at most countably many coordinates.
These sets are disjoint because any two of the prescribed
patterns differ on uncountably many coordinates. Each $D_i$ is
dense since finite changes suffice to enter a prescribed basic
open set. It is countably closed since for a countable family
the union of the exceptional coordinate sets is countable, and
each fixed-coordinate condition is closed.

The cube has a countable dense subset. To see this, assign distinct
binary sequences to the coordinates. For each finite length take
all functions of the binary prefix of that length with values in
$\{0,1\}$. Their union is countable and realises every prescribed
finite pattern, since a sufficiently long prefix distinguishes any
finitely many coordinates.

Extend a dense sequence in $Q$ to a continuous map from
$\beta\mathbb N$. Its compact image contains a dense set, so it is
onto. The inverse images of the $D_i$ are countably closed by
continuity and have a [common adherent point](common-adherence-dense-pullbacks.md).
They retain these properties in the ambient space since the
embedded copy of $\beta\mathbb N$ is closed. $\blacksquare$
