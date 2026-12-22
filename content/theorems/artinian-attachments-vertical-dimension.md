---
name: Covering dimension with several marks on each closed vertical line
kind: general
concerns:
  properties: [finite, has-closed-point, has-isolated-point, ultraconnected, dim-at-most-one]
status: lean
lean: TopologyByExample.MultiMarks.dimension_tests
---
## Statement

Let $F$ be [finite](../properties/finite.md) and $Y$ nonempty
and [ultraconnected](../properties/ultraconnected.md).
Mark the points $(c,b)$ of $W=F\times Y$ for which $c$ is closed
and $b$ is isolated. Make either of the following attachments at
all marks, using the descriptions by open sets.

* Attach [finite chains](artinian-chain-attachments.md) with common
  parameters $0\le m\le n$.
* Attach [branches](artinian-branches.md) with the same nonempty
  ultraconnected space $T$ on each branch.

For every integer $d\ge 1$, the resulting space has
[covering dimension](../properties/dim-at-most-one.md) at most $d$
if and only if $W$ does.

## Proof

A finite cover of $W$ can be pulled back along the retraction
collapsing each attachment to its mark. A shrinking of this cover
restricts to a shrinking on $W$ without increasing multiplicity.

Conversely take a finite open cover of the extension. Shrink the
restrictions to $W$ to multiplicity at most $d+1$. For each closed
point $c$ of $F$, one member of this shrinking contains the entire
vertical line $\{c\}\times Y$. Otherwise its intersections with the
complements of all members would form a finite family of nonempty
closed subsets of that line with empty intersection, contrary to
ultraconnectedness. Choose one such member for the line and delete
the line from all the other members. These changes preserve openness
and coverage because the lines are closed, disjoint and finite in
number. Each mark now belongs to precisely one member, even when
the closures of two marks on the same line meet.

For each chain, add the entire chain to the shrinking of a cover
member containing its last point. Also include the segment through
$q_m$ in the member retained at the mark. For a branch choose a
cover member containing the entire copy of $T$, again by
ultraconnectedness. Add that copy and its joining point to the
corresponding member of the shrinking, and include the joining
point in the member retained at the mark.

These additions give an open shrinking by the definitions of the
two topologies. Every new point belongs to at most two members,
so the bound $d+1$ holds everywhere.
