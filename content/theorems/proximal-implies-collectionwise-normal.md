---
name: Proximal spaces are collectionwise normal
kind: implication
hypotheses: [proximal]
conclusion: collectionwise-normal
status: lean
lean: TopologyByExample.ProximalSpace.collectionwiseNormal
references:
  - {source: qagt-v32n2-p79-nyikos, locator: "Introduction, p. 79, reporting Bell's theorem"}
---
## Statement

Every [proximal](../properties/proximal.md) space is
[collectionwise normal](../properties/collectionwise-normal.md).

## Proof

Let $(H_i)$ be a discrete family of closed sets. Fix a winning entourage
strategy. We construct a tree of open sets, starting with $X$ and the
empty history of point moves.

At a node with open set $U$, let $D$ be the entourage prescribed for
the history there. Intersect $U$ with each member of a
[locally finite open cover with small closures](entourage-locally-finite-cover.md)
for $D$. For each resulting set $V$ stop if $\overline V$ meets at most
one $H_i$. Otherwise choose a point of $\overline V$ in some $H_i$
different from the one containing the preceding point, with no restriction
on the first choice. Continue at $V$ with this point appended to the history.

The terminal sets cover $X$ and are locally finite. To see this, suppose
one of these conclusions fails at $z$. A failure to cover $z$ passes to
a nonterminal child containing $z$, since the children cover their parent.
A failure of local finiteness at $z$ passes to a nonterminal child whose
closure contains $z$. Indeed, a neighbourhood of $z$ meets only finitely
many children. If each of their terminal families were locally finite at
$z$, intersecting finitely many neighbourhoods would give local finiteness
for the parent as well.

Either failure gives an infinite branch with $z$ in the closure of every
set along it. At each step the chosen point, the next point and $z$ all
lie in the closure of the same child. Thus the moves are legal and $z$
belongs to every entourage ball in the winning condition. The points must
converge. This contradicts discreteness, since consecutive points belong
to different members of the family.

For each $i$ remove from $X$ all closures of terminal sets which miss
$H_i$, where it is the closure itself that must miss $H_i$. The remainder
is open by local finiteness and contains $H_i$. A point common to two
remainders would lie in a terminal set whose closure met both members.
Hence the remainders are pairwise disjoint. $\blacksquare$
