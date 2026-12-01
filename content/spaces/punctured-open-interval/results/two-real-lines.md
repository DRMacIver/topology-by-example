---
name: The punctured interval is the sum of two real lines
status: lean
lean: TopologyByExample.PuncturedInterval.homeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 5, p. 61'}
---
## Statement

The subspace $(0,\tfrac12)\cup(\tfrac12,1)$ is homeomorphic to $\mathbb R\sqcup\mathbb R$.

## Proof

The two intervals are disjoint open subsets whose union is the whole space,
so their union is homeomorphic to their topological sum. Each nonempty bounded
open real interval is homeomorphic to $\mathbb R$: first rescale it affinely
to $(-1,1)$, then apply the inverse of the homeomorphism
$x\mapsto x/(1+|x|)$ from $\mathbb R$ onto $(-1,1)$. Taking the sum of these
two homeomorphisms gives the claimed identification. $\blacksquare$
