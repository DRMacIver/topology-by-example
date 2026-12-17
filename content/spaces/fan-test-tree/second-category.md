---
value: false
status: lean
lean: TopologyByExample.FanTests.Tree.meagre
lean_proof: "fun h ↦ h TopologyByExample.FanTests.Tree.meagre"
---
## Proof

Give apexes height zero, and children and new fan points height one
greater than that of their parent. Each fan has constant height, and the
limit of any test has height at most that of its feet. Hence points of
height at most $n$ form a closed set. Every neighbourhood of a vertex
contains feet one level higher by a [test at the centre](cardinality-at-most-2-to-c.md).
Every nonempty open set thus meets arbitrarily high levels, proving that
these countably many closed sets covering the space have empty interiors. $\blacksquare$
