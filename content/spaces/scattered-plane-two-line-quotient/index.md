---
name: Scattered plane with two lines collapsed
construction: base
requires: [ch]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
  - condition: nontrivial
    status: lean
    lean: instance
lean:
  type: TopologyByExample.CHScattered.Double required_pos_ch
  module: TopologyByExample.Spaces.SetTheoretic.Bundle05
forms:
  subject: the scattered plane with two lines collapsed
references:
  - source: juhasz-kunen-rudin-1976
    locator: §1, pp. 998–1001
    note: construction of the underlying refined topology
---
## Definition

Give $X=\mathbb R^2$ the [scattered refinement of the plane](../scattered-plane-line-quotient/index.md) under the continuum hypothesis. Write $A=\{0\}\times\mathbb R$ and $B=\{1\}\times\mathbb R$. If $H$ is clopen in the refinement, applying the closure condition to $H$ and its complement shows that its Euclidean boundary is countable. Outside that boundary, $H$ and its complement are relatively open. The plane minus a countable set is path connected, and each of the two vertical lines still has a point there. Thus no clopen set contains $A$ and misses $B$.

Give $Y'$ the quotient topology obtained by collapsing $A$ to $p_A$ and $B$ to a different point $p_B$. Denote the quotient map by $q'$.
