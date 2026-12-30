---
name: 'Maps to a space all of whose rows of marks are dense are constant or have dense image'
kind: general
concerns:
  properties: [strongly-connected, closed-retracts]
status: lean
lean: TopologyByExample.LineBridges.Rows.constant_or_dense
---
## Statement

Let $X$ and $Z$ be formed from Hausdorff spaces by adding
[line bridges](line-bridges-constant.md). Suppose one row of
marks is dense in the old part of $X$ and every row of marks is
dense in the old part of $Z$. Every continuous map $X\to Z$ is
constant or has dense image.

## Proof

The image of a nonconstant map
[contains a tail of a target row](line-bridges-walk.md).
The marks are distinct and dense in the old part. None is isolated,
since each lies in an open real chart, so discarding finitely many
of them preserves density. The old part is dense in $Z$.
$\blacksquare$
