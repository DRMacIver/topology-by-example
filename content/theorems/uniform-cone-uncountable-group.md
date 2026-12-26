---
name: "Height changes on a uniform-height cone"
kind: transfer
operator: uniform-cone
clauses:
  - [~result.countable-homeomorphism-group]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.UniformCone.uncountable_group
---
## Statement

Over a nonempty base, the [uniform-height cone](../operators/uniform-cone.md)
has [uncountably many homeomorphisms](../properties/countable-homeomorphism-group.md).

## Proof

For $0<r\leq1$ put
$$
f_r(t)=\min\{t,\max\{t/2,2t-r\}\}.
$$
This is an increasing homeomorphism of $[0,1]$ which lowers every
positive height below $r$ and fixes every height from $r$ upwards.
Apply it on every ray. The map and its inverse are continuous at the
apex since both carry uniform strips to uniform strips. Distinct
thresholds give distinct maps, as one sees at the smaller threshold. $\blacksquare$
