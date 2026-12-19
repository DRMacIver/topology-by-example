---
name: Cardinality of quasi-sober hereditarily Lindelöf $T_D$ spaces
kind: implication
hypotheses: [quasi-sober, hereditarily-lindelof, t-d]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.GenericCovers.cardinality
lean_proof: "@TopologyByExample.GenericCovers.cardinality X t h1 h2 h3"
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md)
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[$T_D$](../properties/t-d.md) space has
[cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Since singletons are locally closed, for each $x$ there is an open
neighbourhood $U_x$ with $U_x\cap\overline{\{x\}}=\{x\}$. By the
[point closure cover](quasi-sober-hereditarily-lindelof-point-closures.md),
at most $\mathfrak c$ of these singletons cover $X$. $\blacksquare$
