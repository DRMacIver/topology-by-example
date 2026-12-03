---
value: true
status: lean
lean: instance
---
Making a dense set open
[preserves the clopen sets](../../theorems/dense-open-refinement-clopen.md). The
original space $X$ is connected (as $p$ is a
[dispersion point](../complete-erdos-dispersion-space/has-dispersion-point.md)
of $X$), so its only clopen sets in the original topology are $\emptyset$ and
$X$. The same holds in the refined topology, which is therefore connected, and
$X$ has at least two points (since $K \subseteq X \setminus \{p\}$ has
$p \in \overline{K}$, so $K$ is nonempty).

The identity maps $X \setminus \{p\}$ with the refined subspace topology
continuously and injectively to $X \setminus \{p\}$ with the original subspace
topology, which is
[totally disconnected](../complete-erdos-dispersion-space/has-dispersion-point.md).
The image of any connected subset of $X \setminus \{p\}$ in the refined
topology is connected in the original subspace topology, hence has at most one
point, and injectivity gives the same conclusion in the refined topology. Thus
$p$ is a dispersion point of the refined space. $\blacksquare$
