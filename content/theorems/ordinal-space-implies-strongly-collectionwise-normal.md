---
name: 'Ordinal spaces are strongly collectionwise normal'
kind: implication
hypotheses: [ordinal-space]
conclusion: strongly-collectionwise-normal
status: lean
lean: TopologyByExample.OrdinalTopologySpace.stronglyCollectionwise
---
## Statement

Ordinal spaces are strongly collectionwise normal.

## Proof

A Lindelöf ordinal space is
[normal](linearly-orderable-implies-completely-normal.md) and
[paracompact](regular-lindelof-implies-paracompact.md), hence
[fully $T_4$](normal-paracompact-implies-fully-t4.md) and
[strongly collectionwise normal](fully-t4-implies-strongly-collectionwise-normal.md).

Suppose instead that $X$ is not Lindelöf. Let $R$ be a neighbourhood
of the diagonal and cover $X$ by open sets $U$ with $U\times U\subseteq R$.
The [tail lemma](ordinal-space-tail-cover.md) gives $c$ such that each
$(c,y]$ lies in a member of the cover. Any two
points above $c$ lie in a common member, so $R$ contains the square
of the clopen tail $(c,\rightarrow)$. By the [compact open basis](ordinal-space-implies-compact-open-basis.md),
cover $[0,c]$ by finitely many
clopen sets each inside a member of the cover. Declare two points
equivalent if they agree on membership in these finitely many sets and
in the tail. The classes are open, so this equivalence relation is a
neighbourhood of the diagonal. Its relational square is itself and
lies in $R$. $\blacksquare$
