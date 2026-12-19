---
name: Open regions with dense selections in strongly Choquet spaces
kind: general
concerns:
  properties: [strongly-choquet, menger, rothberger]
status: lean
lean: TopologyByExample.SatE.exists_open_dense_of_choquet
---
## Statement

Let $X$ be [strongly Choquet](../properties/strongly-choquet.md).
If $X$ is [Menger](../properties/menger.md), every nonempty open
set $O$ contains a nonempty open subset $W$ such that each open
cover of $X$ has a finite subfamily whose union is dense in $W$
after restriction to $W$.

If $X$ is [Rothberger](../properties/rothberger.md), one can take
$W$ so that a single member of each open cover suffices.

## Proof

In either case $X$ is [Menger](rothberger-implies-menger.md), hence
[Lindelöf](menger-implies-lindelof.md). Suppose the conclusion fails
for $O$. For each nonempty open $V\subseteq O$ take an open cover
of $X$ for which no selection of the indicated size is dense on $V$.
Thin it to a countable subcover. In the Menger case replace this
subcover by the increasing cover of its finite initial unions.
Now each member $U$ of the resulting countable cover satisfies
$V\setminus\overline U\ne\varnothing$.

Fix a winning strategy for the second player in the strong Choquet
game. Apply [adaptive selection](adaptive-open-cover-selection.md)
with the game history as state. Start with $V=O$. Upon selecting a
member $U$ of the current countable cover, play $V\setminus\overline U$
with a fixed point of it marked. Take the response as the next $V$.
There is a play in which the selected members cover $X$, but the
strategy guarantees a point in the intersection of the marked open
sets, outside every selected member. $\blacksquare$
