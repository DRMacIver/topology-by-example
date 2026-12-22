---
name: Paths and the failure of semiregularity in a connector extension
kind: transfer
operator: connector-extension
conditions: [arg1.nonempty]
clauses:
  - [result.path-connected]
  - [~result.t1]
  - [~result.semiregular]
status: lean
lean: TopologyByExample.ConnectorExtension.paths
lean_proof: >-
  ⟨TopologyByExample.ConnectorExtension.paths,
   TopologyByExample.ConnectorExtension.not_t1,
   TopologyByExample.ConnectorExtension.not_semiregular⟩
---
## Statement

The [connector extension](../operators/connector-extension.md) of a
nonempty space is [path connected](../properties/path-connected.md),
is not [$T_1$](../properties/t1.md), and is not
[semiregular](../properties/semiregular.md).

## Proof

Whenever every neighbourhood of $a$ contains $b$, the path equal to
$a$ at time zero and $b$ thereafter is continuous. Thus $g$ can be
joined to every original point and to every connector. The connectors
in turn can be joined to $w$ and their own tips.

The closure of $\{g\}$ contains $X\cup\{g\}$, an open set strictly
larger than $\{g\}$. Hence $\{g\}$ is neither closed nor regular
open. Since the singleton is open, a regular open base is impossible.
$\blacksquare$
