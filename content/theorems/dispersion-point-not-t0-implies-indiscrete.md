---
name: A space with a dispersion point that is not T₀ is indiscrete
kind: implication
hypotheses: [has-dispersion-point, ~t0]
conclusion: indiscrete
status: lean
lean: TopologyByExample.indiscreteTopology_of_hasDispersionPoint_not_t0
references:
  - {source: patrickr-dispersion-t0, locator: "answer of 9 April 2024"}
---
## Statement

If $X$ has a [dispersion point](../properties/has-dispersion-point.md) and
is not [T₀](../properties/t0.md), then $X$ is
[indiscrete](../properties/indiscrete.md).

## Proof

Let $p$ be a dispersion point. Since the space is not T₀, there are distinct
points $a,b$ belonging to exactly the same open sets. Their pair is connected.
They cannot both lie outside $p$, since $X\setminus\{p\}$ is totally disconnected.
Thus $p$ is one of them; call the other point $q$.

Replace $p$ by $q$ and fix every other point. The inverse image of each open
set is that set itself, so this map is continuous. Its image
$X\setminus\{p\}$ is connected, since $X$ is connected. Being also totally
disconnected, this image has at most one point. It contains $q$, so
$X=\{p,q\}$. The two points belong to the same open sets, and consequently
only the empty set and the whole space are open. $\blacksquare$
