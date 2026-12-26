---
name: Meeting a positive region infinitely often
order: 13
status: lean
lean: TopologyByExample.ColumnGap.exists_infinite_inter_region
---
## Statement

Suppose [the bounding number is $\aleph_1$](../../../axioms/bounding-number-aleph-one.md).
Every infinite subset $D$ of the array with finite column sections meets
some $R_\alpha$ with $\alpha>0$ in infinitely many points.

## Proof

The occupied columns of $D$ are unbounded. For each $n$ choose
$(k(n),r(n))\in D$ with $k(n)\geq n$.

Suppose $D\cap R_\alpha$ is finite for every positive $\alpha$. Fix
$\beta<\omega_1$ and choose $\alpha>\beta$. Eventually $k(n)$ exceeds
all column indices in $D\cap R_\alpha$, so $f_\alpha(k(n))<r(n)$.
By the [scale properties](../../../theorems/bounding-scales.md),
for all sufficiently large $n$ we have
$$
f_\beta(n)<f_\alpha(n)\leq f_\alpha(k(n))<r(n).
$$
Thus $r$ eventually bounds each $f_\beta$ for $\beta<\omega_1$. Since
$\mathfrak b=\aleph_1$, these functions form the whole unbounded scale,
a contradiction. $\blacksquare$
