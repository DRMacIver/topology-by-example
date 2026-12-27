---
property: compact
value: true
status: lean
lean: TopologyByExample.SplitPower.SplitSet.compact
lean_proof: 'TopologyByExample.SplitPower.SplitSet.compact A I'
---
Represent a point by its base digits and its bits $s_y$, for
$y\in Y$. With the topology from the binary cube the set of such
points is closed. Indeed, an invalid assignment has $s_y=1$ with
base strictly below $y$, or $s_y=0$ with base strictly above $y$.
The cut bit and the digits through the first difference witness
the error on an open set.

This topology agrees with the order topology. If $p<q$ have
different bases, the first differing digit gives cylinders about
them in the same order. If the bases coincide, the split bit
there gives such neighbourhoods. Thus both order rays at every
point are open in the compact cube subspace. The continuous
identity onto the Hausdorff ordered space is a homeomorphism.
Apply the Tychonoff product theorem. $\blacksquare$
