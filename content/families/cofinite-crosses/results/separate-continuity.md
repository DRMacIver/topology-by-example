---
name: Continuous maps out of the grid
order: 1
status: lean
lean: TopologyByExample.CrossTopology.continuous_iff
references:
  - source: karlova-mykhaylyuk-2016-cross
    locator: '§2, definition of the cross topology'
---
## Statement

For a space $Z$, a map $f\colon G(A,B)\to Z$ is continuous if and only
if it is continuous along each row and each column.

## Proof

*Continuity on the lines gives continuity on the grid.*
If $O$ is open in $Z$, continuity along the lines says that every section of
$f^{-1}(O)$ is open. This is the condition for $f^{-1}(O)$ to be open.

*Continuity on the grid gives continuity on the lines.*
Every line is parametrised continuously by the corresponding factor, so
composing $f$ with the parametrisation preserves continuity.
$\blacksquare$
