---
value: false
status: lean
lean: TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
---
Suppose that $K$ is locally path connected. Then so is $Z = L \times [0, 1)$, which
is open in $K$, by the theorem that
[if a one-point compactification is locally path connected, so is the space](../../theorems/one-point-compactification-locally-path-connected.md).
We show that $L$ is then locally path connected. Let $p \in L$ and let $N$ be a
neighbourhood of $p$. Then $N \times [0, 1)$ is a neighbourhood of $(p, 0)$ in $Z$,
so it contains a path connected neighbourhood $W$ of $(p, 0)$. The projection
$\pi : Z \to L$ is continuous, so $\pi(W)$ is path connected, and $\pi(W) \subseteq N$.
It is a neighbourhood of $p$: since $\pi$ is open, the image of an open set
containing $(p, 0)$ and contained in $W$ is an open set containing $p$ and
contained in $\pi(W)$.

But the square is [connected](../lexicographic-square/connected.md), and
[connected, locally path connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md),
while the square is [not path connected](../lexicographic-square/path-connected.md).
This contradiction shows that $K$ is not locally path connected. $\blacksquare$
