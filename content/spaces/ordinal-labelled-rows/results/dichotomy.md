---
name: 'Sequentially closed sets are closed or contain every node'
status: lean
lean: TopologyByExample.Alpha.NoethTower.dichotomy
---
## Statement

Every sequentially closed subset of $X$ is closed or contains $D$.

## Proof

Let $S$ be sequentially closed. Every block met infinitely by $S$
lies in $S$, since its [cofinite topology](../noetherian.md) makes
an injective sequence in the intersection converge to every point of
that block.

If there are only finitely many such blocks, remove them and
$\infty$ from $S$. The remainder is finite by
[maximality](maximal.md), so $S$ is closed.

Otherwise $S\cap D$ is [positive at some stage](concentration.md).
At any positive stage $p$, the
[labelling](../../../theorems/countable-slicing-of-mad-family.md)
gives infinitely many infinite traces with each prescribed name.
Indeed each name is greater than $2$, so all members bearing it are
unreserved. Since $S$ contains the corresponding blocks, $P_p\subseteq S$.

It follows by transfinite induction that $S$ contains every row.
Any positive stage gives row zero. Once a row is present,
[positivity at its rank](rows.md) gives the following row.
At a nonzero countable limit ordinal $\lambda$, choose an increasing
sequence $\delta_n$ of earlier ordinals tending to $\lambda$.
Each graph point $g(\delta_n,\{n\})$ is an accumulation point of
$g[S\cap D]$ by the bit changes in its row. A subsequence converges
in $E$ to a stage with ordinal coordinate $\lambda$ by compactness
and metrizability of $K$. The [shell argument](shells.md) gives
positivity there, forcing row $\lambda$ into $S$.
$\blacksquare$
