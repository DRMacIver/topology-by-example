---
value: true
status: lean
lean: TopologyByExample.KTopology.instSigmaCompactSpace
---
## Proof

For $m, n \in \mathbb{N}$ let
$$C_{m,n} = \{x : 1/(m + 1) \le |x| \le n\}.$$
Each $C_{m,n}$ is closed and bounded, hence compact in the Euclidean topology, and
it does not contain $0$. So it is compact in the K-topology, since
[Euclidean compact sets not containing $0$ are compact in the K-topology](results/compact-sets-avoiding-zero.md).
Every $x \ne 0$ satisfies $1/(m + 1) \le |x| \le n$ for some $m$ and $n$, so the
countably many compact sets $\{0\}$ and $C_{m,n}$ cover the space. $\blacksquare$

The K-topology is [Hausdorff](t2.md) and [second countable](second-countable.md)
but [not regular](regular.md), so it is not weakly locally compact, since
[weakly locally compact Hausdorff spaces are regular](../../theorems/t2-weakly-locally-compact-implies-regular.md).
Hence it is not compact either, since
[compact spaces are weakly locally compact](../../theorems/compact-implies-weakly-locally-compact.md).
