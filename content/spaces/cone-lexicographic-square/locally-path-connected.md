---
value: false
status: lean
lean: TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
---
Suppose that $K$ is locally path connected. Then so is $Z = L \times [0, 1)$, by
the theorem that
[if a one-point compactification is locally path connected, so is the space](../../theorems/one-point-compactification-locally-path-connected.md).
We show that then $L$ is locally path connected. Let $p \in L$ and let $N$ be a
neighbourhood of $p$. The point $(p, 0)$ has a path connected neighbourhood
$W \subseteq N \times [0, 1)$. The projection $\pi : Z \to L$ is continuous and
open, so $\pi(W)$ is path connected, and it is a neighbourhood of $p$ contained in
$N$, since it contains the image of an open set containing $(p, 0)$.

But the square is [connected](../lexicographic-square/connected.md), and
[connected, locally path connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md),
while the square is [not path connected](../lexicographic-square/path-connected.md).
This contradiction shows that $K$ is not locally path connected. $\blacksquare$
