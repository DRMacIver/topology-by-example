---
name: Dimension of a space with ultraconnected branches
kind: general
concerns: {properties: [ultraconnected, dim-at-most-one]}
status: lean
lean: TopologyByExample.Branches.dimension_iff
---
## Statement

Form the [branch attachment](artinian-branches.md) $E$ over $X$
using finitely many marks and a nonempty
[ultraconnected](../properties/ultraconnected.md) space $T$.
Suppose the closures of the marks are ultraconnected and pairwise
disjoint. No other assumptions on $X$ or $T$ are needed.
For each integer $d\ge 1$, the [covering dimension](../properties/dim-at-most-one.md)
of $E$ is at most $d$ exactly when that of $X$ is at most $d$.

## Proof

Any shrinking of a cover pulled back along the retraction restricts
to a shrinking on $X$ of no greater multiplicity.

Conversely, take a finite open cover of $E$. On $X$ shrink the
restricted cover to multiplicity at most $d+1$. Each marked closure
lies in a single member of this shrinking, since otherwise the
complements would give finitely many nonempty closed subsets of
that closure with empty intersection. Choose such a member and
delete this closure from every other member. This works simultaneously
for all marks since their closures are disjoint, and the sets remain
open since there are only finitely many marks.

Similarly choose one original cover member containing $T_i$ for
each $i$. Add $T_i$ to that member of the shrinking. Include $c_i$
in this member and in the member retained at $a_i$. The original
members contain $c_i$ by openness, and the resulting shrinking
is open. Each $c_i$ lies in at most two members, as required.
