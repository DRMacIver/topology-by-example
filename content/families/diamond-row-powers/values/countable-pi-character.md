---
property: countable-pi-character
value: false
status: lean
lean: TopologyByExample.DiamondRows.Construction.not_pi
lean_proof: 'TopologyByExample.DiamondRows.Construction.not_pi C J'
---
The union of the countable open subsets of $X_C$ is countable,
by [hereditary Lindelöfness](hereditarily-lindelof.md) in one
factor. Its [closure](../results/closures.md) is countable too.
Let $W$ be the complement of that closure and choose $x\in W$.

Suppose there is a countable local $\pi$-base at the constant
tuple with value $x$. Fix a factor and retain the members lying
over $W$. Their projections to that factor are nonempty open sets
in $W$, hence uncountable. Some column [splits all these
projections](../results/columns.md). Requiring the coordinate to
belong to $W$ and to agree with $x$ in that column now gives a
neighbourhood containing no member of the proposed $\pi$-base. $\blacksquare$
