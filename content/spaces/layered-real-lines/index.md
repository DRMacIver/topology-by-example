---
name: Layered real lines
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨⟨⟨0, 0⟩⟩⟩"}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "(TopologyByExample.Spaces.LayeredLines.embedding_row 0).injective.nontrivial"}
lean:
  type: TopologyByExample.Spaces.LayeredLines.Point
  module: TopologyByExample.Spaces.LayeredLines
forms:
  subject: the space of layered real lines
---
## Definition

Use the order $\leq$ on $\mathbb Z\times\mathbb R$ of the
[real layered space](../real-layered-space/index.md).
Put $s(n,t)=(n+1,t)$. Declare a set $U$ open if each section
$\{t:(n,t)\in U\}$ is open in $\mathbb R$ and
$$
x\in U,\quad s(x)\leq y \quad\Longrightarrow\quad y\in U.
$$

## Description

Each horizontal line [has its usual topology](results/lines.md).
The set of points that must accompany $x$ in every neighbourhood of
$x$ still [determines the original order](results/order.md).
This makes the space [uniquely homogeneous](uniquely-homogeneous.md)
even though it [contains a Cantor set](contains-cantor-set.md).
