---
value: true
status: lean
lean: TopologyByExample.DeletedSequenceOfIntervals.instSigmaCompactSpace
---
For $m, n \ge 1$ let $K_{m,n} = \{x : 1/m \le |x| \le n\}$. It is Euclidean compact and does not
contain $0$. Since [away from $0$ the topology agrees with the Euclidean topology](results/euclidean-away-from-zero.md),
the identity map from $K_{m,n}$ with the Euclidean subspace topology to $K_{m,n}$ with the
subspace topology of the deleted sequence of intervals topology is continuous, so $K_{m,n}$ is
compact, as [continuous images of compact spaces are compact](../../theorems/continuous-image-compact.md).
The countably many compact sets $K_{m,n}$ and $\{0\}$ cover $\mathbb{R}$. $\blacksquare$
