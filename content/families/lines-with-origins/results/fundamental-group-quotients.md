---
name: Labelling the origins gives fundamental group quotients
status: lean
lean: TopologyByExample.LineWithOrigins.quotient_group
order: 8
---
## Statement

Let $G$ be a group and suppose there is a surjection $k\colon I\to G$.
Then the fundamental group of the [line with origins](../index.md)
indexed by $I$ maps onto $G$.

## Proof

Use the [two-level covering](../../../theorems/two-level-group-cover.md)
$E_G\to X_G$. Map the negative ray to $a$, the positive ray to $b$,
and each origin $0_i$ to $p_{k(i)}$. This is continuous on each sheet,
since every open set containing $p_{k(i)}$ also contains $a,b$.
Thus it is continuous by the quotient topology.

Compose the induced homomorphism at $-1$ with the
[monodromy homomorphism](../../../theorems/two-level-group-quotient.md)
obtained by lifting loops from $a_1$. Given $g\in G$, go from $-1$ to
$1$ through an origin labelled $g$ and return through an origin labelled
by the identity. The image loop lifts along
$$a_1,\ p_{g,1},\ b_g,\ p_{1,g},\ a_g.$$
Indeed, stay at each upper point while traversing the corresponding
open ray and take the indicated lower value at each crossing. The two
adjacent upper points are in every neighbourhood of that lower point,
so this is a continuous lift. Thus every sheet index occurs, giving
surjectivity also if the index is inverted to match the convention for
multiplication. $\blacksquare$
