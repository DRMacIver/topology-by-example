---
value: false
status: lean
lean: TopologyByExample.DuncanSpace.not_not_isMeagre_univ
---
Put
$$F_N=\left\{x:\left|\frac{N(m,x)}m-\delta(x)\right|\leq\frac14
\text{ for every }m\geq N\right\}.$$
The sets $F_N$ cover $X$ by convergence of the density ratios. Each is
closed: for fixed $m$, the counting function depends on finitely many
sequence coordinates and is continuous, as is $\delta$.

Fix $x$ and any prescribed initial segment. If $\delta(x)>1/2$, delete a
sufficiently long finite block after that segment. At a sufficiently large
cutoff before the resumed tail, the ratio of the number of retained values
to the cutoff is less than $1/4$. If $\delta(x)\leq1/2$, insert a sufficiently
long block of consecutive integers after the segment and then resume a
sufficiently late original tail. The ratio at the end of the inserted block
can be made greater than $3/4$. In either case, choose the cutoff at least
$N$. The resulting point lies outside $F_N$.

These alterations [preserve density](results/finite-changes.md). Making the
preserved initial segments longer therefore gives points outside $F_N$
converging to $x$. Hence $F_N$ has empty interior and is nowhere dense.
Thus $X$ is meagre in itself. $\blacksquare$
