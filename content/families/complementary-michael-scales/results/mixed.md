---
name: 'The mixed product is not Lindelöf'
order: 4
status: lean
lean: TopologyByExample.MichaelScale.Pair.mixed
---
## Statement

$M_0\times M_1$ is not Lindelöf.

## Proof

The set of pairs $(a,b)$ with $b=\mathbb N\setminus a$ is closed.
The maps to Cantor space forgetting the isolated-point refinements
are continuous, and complementation is continuous there. Neither
coordinate can be finite since its complement would be cofinite.
Projection onto the second coordinate therefore gives precisely $A_1$,
an uncountable discrete space. If the product were Lindelöf, so
would be this continuous image of a closed subspace. $\blacksquare$
