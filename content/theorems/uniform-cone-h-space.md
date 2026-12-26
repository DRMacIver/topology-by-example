---
name: "A homotopy unit at the apex of a uniform cone"
kind: transfer
operator: uniform-cone
clauses:
  - [result.h-space]
status: lean
lean: TopologyByExample.UniformCone.admitsHSpace
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$
admits an [H-space structure](../properties/h-space.md).

## Proof

Take the apex $v$ for the unit and put $p\cdot q=v$ for every
$p,q$. At time $s\in[0,1]$ multiply each height by $s$, keeping the
apex fixed. Where the resulting height is positive this is continuous
in the product coordinates. At all other points continuity follows
from continuity of the resulting height and the uniform strips
forming a neighbourhood base at $v$. This homotopy from the constant
map to the identity works for both unit laws. $\blacksquare$
