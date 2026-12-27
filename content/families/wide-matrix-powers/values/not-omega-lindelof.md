---
property: omega-lindelof
value: false
when: [nonempty, variations]
status: lean
lean: TopologyByExample.PowerRows.variation_not_omega
lean_proof: "TopologyByExample.PowerRows.variation_not_omega m A h_variations"
---
Fix a [column $x$ indistinguishable from another by each finite
sample](../results/column.md). For $y\ne x$ put
$$U_y=\{v\in X_M:v(x)=v(y)\}.$$
These are clopen and proper by [density](../results/density.md).
Every finite set of rows lies in one of them.

For any countable set of the indices $y$, [two rows](../results/flip.md)
agree on those columns and differ at $x$. No indexed $U_y$ in that
subfamily contains both. Pull the cover back by a projection to one
factor of the nonempty power. The constant tuples of the two rows
witness the same failure there. $\blacksquare$
