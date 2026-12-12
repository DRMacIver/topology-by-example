---
name: Hyperconnected spaces with an isolated point are contractible
kind: implication
hypotheses: [hyperconnected, has-isolated-point]
conclusion: contractible
status: lean
lean: TopologyByExample.SpecializationContractions.hyperconnected_isolated_contractible
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md) space with an
[isolated point](../properties/has-isolated-point.md) is
[contractible](../properties/contractible.md).

## Proof

If $p$ is isolated, every nonempty open set meets $\{p\}$ and thus
contains $p$. Define $H(0,x)=x$ and $H(t,x)=p$ for $0<t\leq 1$.
Each nonempty open set $U$ has preimage
$([0,1]\times U)\cup((0,1]\times X)$, open in $[0,1]\times X$.
This gives a contraction to $p$. $\blacksquare$
