---
name: Closed points in connected pseudonormal Alexandrov spaces are focal
kind: implication
hypotheses: [alexandrov, connected, pseudonormal, has-closed-point]
conclusion: has-focal-point
status: lean
lean: TopologyByExample.hasFocalPoint_of_alexandrov_pseudonormal
---
## Statement

Every connected [pseudonormal](../properties/pseudonormal.md)
[Alexandrov](../properties/alexandrov.md) space with a
[closed point](../properties/has-closed-point.md) has a
[focal point](../properties/has-focal-point.md).

## Proof

Let $x$ be a closed point and $U$ its least open neighbourhood.
Pseudonormality gives disjoint open neighbourhoods of $\{x\}$ and
$X\setminus U$. The first contains $U$, so the second is exactly
$X\setminus U$. Hence $U$ is both open and closed. By connectedness
$U=X$, making $x$ focal. $\blacksquare$
