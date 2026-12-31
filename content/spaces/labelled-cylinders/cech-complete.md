---
value: true
status: lean
lean: TopologyByExample.LabelledCylinders.cechCompleteSpace
---
The space is [Hausdorff](t2.md) and [zero-dimensional](zero-dimensional.md),
hence [completely regular](../../theorems/zero-dimensional-implies-completely-regular.md).
We use the [cover criterion for Čech completeness](../../theorems/cech-complete-cover-criterion.md).

At stage $n$ use the enlarged cylinders of length $n$ and the enlarged
tails of cutoff $n$. Suppose an [ultrafilter](../../glossary/filter-and-ultrafilter.md)
$\mathcal F$ contains a member at every stage.

*Convergence to a word.* If $\mathcal F$ contains enlarged cylinders of
every length, their prefixes agree wherever they overlap, since disjoint
cylinders have disjoint enlargements. Together these prefixes give a word
$d$, and $\mathcal F$ converges to $d$ since it contains all the
$\widehat{[d]_m}$.

*Finitely many cells.* Otherwise some length $k$ is missing, as are all
greater lengths. If $\widehat{C_{r,j}}\in\mathcal F$, its marking position
$m_j$ must be less than $k$. No two such cells can have the same marking
position. Their labels would have to agree because the cells intersect,
so the rows are the same, and the cells of one row are pairwise disjoint.
Only finitely many enlarged cells can therefore belong to $\mathcal F$.

*Convergence to an added point.* Take $n\ge k$ exceeding every index
$j$ of these finitely many cells. At this stage $\mathcal F$ contains
some $\widehat{V_{r,n}}$. For each $j$,
$$
\widehat{V_{r,j}}=\widehat{C_{r,j}}\cup\widehat{V_{r,j+1}},
$$
since the two sides are [clopen](zero-dimensional.md) and have the same
trace on the [dense set of words](results/dense-product.md). For $j\ge n$
the cell term is excluded. Induction using the ultrafilter property
therefore puts every later enlarged tail in $\mathcal F$, giving
convergence to $p_r$. $\blacksquare$

It follows that $X$ is
[completely Baire](../../theorems/cech-complete-implies-completely-baire.md).
