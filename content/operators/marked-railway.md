---
name: Marked railway tree
arity: 1
lean: TopologyByExample.MarkedRailway {arg1}
notation: '\mathcal{W}({arg1})'
phrase: the marked railway tree over {arg1}
---
## Definition

Let $Z$ be an infinite [Polish space](../properties/polish.md). Use
the [marked tree construction](../spaces/marker-tree-nat-rigid/index.md)
with $Z$ in place of the discrete natural numbers. Stop at the
railway tree $W$, before adjoining the point at infinity.

More explicitly, embed $Z$ as a $G_\delta$ subset of the open unit
ball of $\ell^\infty$ and use its image as the root piece. Choose
distinct attachment points dense in this piece. At every other node
$\mu$ use the piece $P_{m(\mu)}$ described in that construction, with
distinct integers $m(\mu)\geq 2$. Attach its children at distinct
points outside the marker, with every tail of the sequence dense.
The **marked railway tree** $\mathcal W(Z)$ consists of the summable
families of piece coordinates in which a nonzero child coordinate
requires the parent coordinate to be the corresponding attachment
point. Use the $\ell^1$ metric on families.

If $Z$ is finite or is not Polish, take $\mathcal W(Z)$ to be a singleton.

## Description

Over an infinite [totally separated](../properties/totally-separated.md)
Polish space, $\mathcal W(Z)$ is
[rigid and totally disconnected](../theorems/marked-railway-markers.md),
although the points of any one marker cannot be separated by clopen
sets. The closed copy of $Z$ at the root controls the
[dimension](../theorems/marked-railway-dimension.md) above one.
