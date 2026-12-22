---
property: homogeneous
value: false
status: lean
lean: TopologyByExample.CWPerfect.nonhomogeneous
lean_proof: "TopologyByExample.CWPerfect.nonhomogeneous odd torsion o hf"
---
With any attachments a gluing point disconnects the space on
deletion. A [compact homogeneous space has no cut point](../../../theorems/compact-homogeneous-implies-no-cut-point.md),
so [compactness](compact.md) rules out homogeneity in these cases.

For the prism alone take a point $p$ in the interior of a top-dimensional
simplex of a finite triangulation of $Y$. Let its dimension be $n$.
The local homology $H_{n+1}(P,P\setminus\{z\};\mathbb Z)$ is preserved
by homeomorphisms carrying $z$ to another point. At $z=(p,1/2)$,
excision computes it in an open ball of dimension $n+1$, whose punctured
ball retracts onto an $n$-sphere, giving $\mathbb Z$. At $z=(p,0)$ the
corresponding neighbourhood is a half-ball. It and its complement of
the boundary centre are contractible by contraction to an interior point.
The local group there is zero. $\blacksquare$
