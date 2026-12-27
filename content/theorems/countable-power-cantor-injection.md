---
name: "A continuous injection of Cantor space into a power"
kind: general
concerns: {properties: [subsingleton, contains-cantor-set]}
status: lean
lean: TopologyByExample.exists_cantor_injection_power
---
## Statement

If $X$ has at least two points, there is a continuous injection
from the Cantor set into the [countable power](../operators/countable-power.md)
$X^{\mathbb N}$.

## Proof

Choose an injection $\{0,1\}\to X$. It is continuous since the
domain is discrete. Applying it to each coordinate gives the
required map from $\{0,1\}^{\mathbb N}$. $\blacksquare$
