---
name: "Density and network weight of the space of oscillating supports"
kind: general
concerns:
  spaces: [oscillating-supports]
  properties: [countable-network, separable]
status: lean
lean: TopologyByExample.OscillatingSupports.density_networkWeight
---
## Statement

The [space of oscillating supports](../spaces/oscillating-supports/index.md)
has density and network weight $\aleph_1$.

## Proof

For each countable rank $\beta$, each basic clopen set $B$ of codes
and each bit $i$ take the set of rows satisfying
$$
x(\beta,t)=i\quad\text{for every admitted }(\beta,t)\text{ with }t\in B.
$$
There are at most $\aleph_1$ such tests and as many finite conjunctions.
These conjunctions give a [network](../properties/countable-network.md).
Indeed a basic neighbourhood prescribes values at finitely many
admitted labels. For a particular row in this neighbourhood the bit
at each rank is locally constant in the code on the admitted labels.
Choose a test at each prescribed label that the given row satisfies.
Their conjunction refines the neighbourhood.

Selecting one point from each nonempty network member gives a dense
set. Since the space is [nonseparable](../spaces/oscillating-supports/separable.md),
both bounds are attained. $\blacksquare$
