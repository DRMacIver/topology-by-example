---
name: First-countable well-filtered coherent T₁ spaces are KC
kind: implication
hypotheses: [t1, well-filtered, coherent, first-countable]
conclusion: kc-space
status: lean
lean: TopologyByExample.HarvestedImplications.kc_of_t1_wellFiltered_coherent_firstCountable
---
## Statement

Every [first-countable](../properties/first-countable.md)
[well-filtered](../properties/well-filtered.md) [coherent](../properties/coherent.md)
[T₁](../properties/t1.md) space is a [KC-space](../properties/kc-space.md).

## Proof

If a compact set $K$ were not closed, first countability would give a sequence
$(x_n)$ in $K$ converging to a point $x\notin K$. Let $L_n=\{x_m:m\ge n\}$.
Each $L_n$ is the intersection of $K$ with the compact set $L_n\cup\{x\}$.
Every set is saturated in a T₁ space, so coherence makes $L_n$ compact.

The decreasing family of nonempty compact saturated sets $L_n$ has empty
intersection, since each $y\ne x$ is eventually avoided by convergence to $x$
and the T₁ property. Well-filteredness applied to the open set $\emptyset$
would force one $L_n$ to be empty, a contradiction. $\blacksquare$
