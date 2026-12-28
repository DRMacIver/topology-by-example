---
name: Locally Lindelöf $G_\delta$ spaces satisfy the local countable chain condition
kind: implication
hypotheses: [gdelta-space, locally-lindelof]
conclusion: locally-ccc
status: lean
lean: TopologyByExample.GDeltaSpace.locallyCCC
---
## Statement

Every [locally Lindelöf](../properties/locally-lindelof.md)
[$G_\delta$ space](../properties/gdelta-space.md) is
[locally ccc](../properties/locally-ccc.md).

## Proof

Choose a Lindelöf neighbourhood $N$ of a given point.
Every relatively closed subset of $N$ is the trace of a closed set,
so is $G_\delta$ in $N$. Hence $N$ is
[hereditarily Lindelöf](gdelta-space-lindelof-implies-hereditarily-lindelof.md).
It therefore has [countable spread](hereditarily-lindelof-implies-countable-spread.md)
and satisfies the [countable chain condition](countable-spread-implies-countable-chain-condition.md).
$\blacksquare$
