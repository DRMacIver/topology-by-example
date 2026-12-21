---
value: true
status: lean
lean: TopologyByExample.AnchoredPairs.aspherical
---
For every continuous map $f$ from a sequential space to $Y$,
the composite $r f$ is continuous. To see this, take any closed
$K\subseteq X$. Consider a convergent sequence in $Y$ whose
projections lie in $K$. At an original limit they converge in $X$
since $X$ is open. At a new limit we must have $o\in K$. Otherwise
the sequence lies in $K$ and has a subsequence contained in a
countable closed subset of $K$. Indeed, take a convergent
subsequence together with its limit if possible. In the remaining
case the range is closed by metrizability. Deleting this countable
closed set gives a neighbourhood of the new limit missing the
subsequence. Thus $(r f)^{-1}(K)$ is sequentially closed and
hence closed.

Project two based $n$-cubes with the same basepoint to $X$, for
$n\ge 2$. They are homotopic relative to the boundary by
[asphericity of $X$](../hilbert-cube-pairs/aspherical.md).
View this homotopy in $Y$, restoring the original maps on the end
faces and their common basepoint along the boundary. This is
continuous. On the closed set where values are restored the new
prescription is continuous by pasting, and every open set containing
a restored value contains its projection. Thus the original cubes
represent the same element. $\blacksquare$
