---
value: true
status: lean
lean: TopologyByExample.LexicographicHilbertCube.instConnectedSpace
lean_proof: "TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace"
---
The lexicographic order on $K$ is [complete](complete-linearly-orderable.md) and dense: if $a < b$ first differ at index $n$, then $a_n < b_n$, so choosing $t \in (a_n, b_n)$ and forming any sequence $c \in K$ that agrees with $a$ on indices $k < n$ and satisfies $c_n = t$ yields $a < c < b$. Because [a densely ordered conditionally complete linear order is connected](../../theorems/dense-complete-order-connected.md), $K$ is connected. $\blacksquare$
