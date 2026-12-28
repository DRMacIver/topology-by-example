---
name: 'Compact sets of characters involve only finitely many rows'
order: 3
status: lean
lean: TopologyByExample.Leptin.active_compact
---
## Statement

Let $K$ be compact in the [character group](signs.md) $\widehat Y$.
Call a row active for $\chi$ if $\chi$ is nontrivial on the subgroup
supported on that row. The union of the sets of active rows
of the members of $K$ is finite.

## Proof

Each character has values in $\{1,-1\}$, since every element squares
to the identity. Its kernel is open, so contains a basic neighbourhood
of the identity testing only finitely many rows. Hence the character
depends only on these rows, and among them only on the active ones,
by splitting off one row at a time.

For each row $j$ active for some member of $K$, choose an array $x^j$
supported on that row and detected by such a member. The $x^j$
together with the zero array form a compact set $D$, since every
neighbourhood of zero contains all but finitely many $x^j$.

Agreement with a given character on $D$ is an open condition.
Indeed, the two sign fibres in $D$ are compact, and one may prescribe
disjoint open arcs about their values. Thus $K$ has only finitely
many distinct restrictions to $D$. Take representatives. Every $x^j$
is detected by at least one representative, so the desired rows lie
in the union of their finite sets of active rows. $\blacksquare$
