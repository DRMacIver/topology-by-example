---
name: 'Representing finite patterns while meeting every infinite set'
kind: general
axioms: [ch]
status: lean
lean: TopologyByExample.CompactTraces.assignment
---
## Statement

Assume [CH](../axioms/ch.md). Let $(B_i)_{i\in I}$ be a family of
subsets of a set $X$, with $|I|\le\aleph_1$. Suppose each countable
subfamily misses some nonempty $B_j$.

There are [integer traces](../families/moore-trace-extensions/index.md)
$A_i$ representing every finite membership pattern such that every
infinite subset of $\mathbb N$ meets some $A_i$ infinitely often.

## Proof

Enumerate both the indices and the infinite subsets of $\mathbb N$
in $\omega_1$ stages. At each stage maintain a representation on
a countable set of indices. For every finite list of assigned
indices, each sufficiently late integer must match some point
of $X$ on the list, and each pattern realized in $X$ must occur
arbitrarily late. These conditions imply the trace rules by the
[finite pattern argument](ordinal-trace-even.md).

First assign the next index if necessary by the
[one-coordinate extension argument](moore-trace-representation.md).
Let $T$ be the next infinite set. If an assigned trace meets it
infinitely often, this stage is complete.

Otherwise take a nonempty $B_j$ disjoint from all assigned sets.
Split $T$ into two infinite sets $D,E$ and set $A_j=D$.
For a finite list of old indices, all sufficiently late elements
of $T$ have zeroes throughout the list. On $D$ this gives
exactly the pattern of a point of $B_j$ with the new bit set.

Outside $D$ any old pattern with a positive bit still occurs
arbitrarily late, since the corresponding old trace meets $D$
only finitely. Its realizing points lie outside $B_j$.
The all-zero pattern with the new bit zero occurs arbitrarily
late on $E$. It is realized by a point of a further nonempty
member disjoint from the enlarged countable family.
Thus both requirements persist.

At each limit take the union of the assignments.
Every finite list has appeared at an earlier stage.
This also proves the requirements at the final union. $\blacksquare$
