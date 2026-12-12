---
name: Clopen separation by a level cut
kind: general
concerns: {properties: [strongly-zero-dimensional, countable]}
status: lean
lean: TopologyByExample.strong_of_countable_nonisolated_image
---
## Statement

Suppose every continuous real-valued function on $X$ takes only
countably many values on the nonisolated points. Then $X$ is
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

Let $f$ and $g$ be continuous real-valued functions with disjoint zero
sets. Then $h=|f|/(|f|+|g|)$ is continuous and takes the values $0$ and
$1$ on the respective zero sets. Choose $r\in(0,1)$ outside the countable
set of values taken by $h$ on nonisolated points. The set $\{h<r\}$ is
open, and its complement is the union of the open set $\{h>r\}$ and
the isolated points where $h=r$. Thus it is a clopen separator. $\blacksquare$
