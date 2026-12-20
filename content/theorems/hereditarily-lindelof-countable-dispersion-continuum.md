---
name: A continuum bound for hereditarily Lindelöf spaces with countable dispersion sets
kind: implication
hypotheses: [hereditarily-lindelof, has-countable-dispersion-set]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.DispersionCardinality.cardinality
lean_proof: "@TopologyByExample.DispersionCardinality.cardinality X t h1 h2"
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
space with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Choose a countable $D\subseteq X$ such that $Y=X\setminus D$ is
totally disconnected. The subspace $Y$ is hereditarily Lindelöf,
so its [points are $G_\delta$](hereditarily-lindelof-totally-disconnected-gdelta-points.md)
and it has [countable spread](hereditarily-lindelof-implies-countable-spread.md).
Together these give
[$|Y|\le\mathfrak c$](gdelta-points-countable-spread-implies-cardinality-at-most-c.md).
Adding back the countably many points of $D$ preserves this bound.
$\blacksquare$
