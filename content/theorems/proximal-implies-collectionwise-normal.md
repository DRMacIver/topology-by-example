---
name: 'Discrete families in proximal spaces'
kind: implication
hypotheses: [proximal]
conclusion: collectionwise-normal
status: lean
lean: TopologyByExample.ProximalSpace.collectionwise
cross_ids:
  pi-base: [T000707]
---
## Statement

Every [proximal space](../properties/proximal.md) is collectionwise normal.

## Proof

Fix a winning strategy and a discrete family of closed sets $F_i$.
For each entourage $D$ there is a locally finite closed cover by sets
$C$ with $C\times C\subseteq D$. Indeed, take a symmetric entourage
inside $D$ and successively choose symmetric entourages whose squares
lie in their predecessors. These generate a coarser pseudometrizable
uniformity still containing $D$. In its topology take a locally finite
open refinement of a cover by sufficiently small balls, then a closed
shrinking. Closedness and local finiteness persist in the finer topology.

For each finite history let $D$ be the strategy’s move and choose a
symmetric entourage $E$ with $E\circ E\subseteq D$. Fix a locally
finite closed cover as above for the intersection of $E$ and the
previous such entourage, omitting the latter at the start.

Each point $z$ determines a play as follows. At each step take a
member of the current cover containing $z$. Choose a point in this
member belonging to some $F_i$ with label different from the last
one used. At the first step any label is allowed. Stop if no such
choice exists. Fix all choices in advance, with the label and point
depending only on the history and the chosen cover member.

Group points according to the last label before stopping, ignoring
plays which never stop or have no labels. The interiors of these
disjoint sets give the desired expansion. To see this, take $x\in F_i$
and an ultrafilter converging to $x$. At the first step, local finiteness
ensures that one cover member is chosen on a set in the ultrafilter.
It contains $x$ by closedness. Repeat at each step, since any finite
history so obtained is followed on a set in the ultrafilter.

If this procedure continues forever, each chosen point is close to
$x$ in both the current and the preceding symmetric entourages. Thus
consecutive points satisfy the strategy’s rule, and $x$ belongs to
every prescribed ball. The sequence must converge, impossible because
consecutive labels differ and a neighbourhood of the limit meets at
most one $F_i$. Hence the procedure stops. The last label must be $i$,
since otherwise $x$ itself is available. Thus every ultrafilter
converging to $x$ contains the group labelled $i$, so this group
is a neighbourhood of $x$.
$\blacksquare$
