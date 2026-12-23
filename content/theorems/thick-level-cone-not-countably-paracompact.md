---
name: Thick level cones are not countably paracompact
kind: transfer
operator: thick-level-cone
clauses:
  - [~arg1.t1, ~result.countably-paracompact]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.LevelCone.not_countablyParacompactSpace
lean_proof: "fun _ ↦ TopologyByExample.LevelCone.not_countablyParacompactSpace (L := TopologyByExample.ThickLevels) (X := X)"
---
## Statement

The [thick level cone](../operators/thick-level-cone.md) over a nonempty [$T_1$](../properties/t1.md) space is not [countably paracompact](../properties/countably-paracompact.md).

## Proof

Let $x$ be a point of the space $X$, and let $\infty$ be the apex of $\Lambda^+(X)$. The complement of $\{\infty\}\cup(\{x\}\times S)$ is the set $(X\setminus\{x\})\times S$, which is open because $X$ is $T_1$. So $\Lambda^+(X)$ contains the cone $\Lambda^+(\{x\})$ as a closed subspace. This subspace is [Hausdorff](thick-level-cone-separation.md) and [first countable](thick-level-cone-bases.md), but [not regular](thick-level-cone-not-regular.md). As [first-countable countably paracompact Hausdorff spaces are regular](r1-first-countable-countably-paracompact-implies-regular.md), it is not countably paracompact. [Closed subspaces of countably paracompact spaces are countably paracompact](closed-subspace-countably-paracompact.md), so $\Lambda^+(X)$ is not countably paracompact. $\blacksquare$
