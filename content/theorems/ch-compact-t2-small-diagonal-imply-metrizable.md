---
name: Small diagonals in compact Hausdorff spaces under CH
kind: implication
axioms: [ch]
hypotheses: [compact, t2, small-diagonal]
conclusion: metrizable
status: lean
lean: TopologyByExample.SmallDiagonal.metrizable_of_ch
references:
- source: dow-pavlov-2006
  locator: Abstract
  note: The authors attribute the result under CH to Juhász and Szentmiklóssy.
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md).
Every [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space with a
[small diagonal](../properties/small-diagonal.md) is
[metrizable](../properties/metrizable.md).

## Proof

First consider a separable closed subspace $K$ of $X$. It is compact
Hausdorff, has a [small diagonal](small-diagonal-injections.md) and
has [weight at most the continuum](separable-regular-implies-weight-at-most-c.md).
By CH its weight is at most $\aleph_1$, so the
[deleted square cover argument](compact-t2-small-diagonal-cardinality-aleph-one-imply-metrizable.md)
makes $K$ metrizable. This is the only use of CH.

The space $X$ [has countable tightness](compact-t2-small-diagonal-imply-countable-tightness.md)
even without CH. Now $X^2$ [has countable tightness](product-countable-tightness-compact-t2.md).
Write $P=X^2\setminus\Delta_X$. For any countable $S\subseteq P$ the
set $P\cap\overline S$ is Lindelöf, since it is a subspace of the
product of the two compact metrizable closures of the projections
of $S$.

Suppose some open cover of $P$ has no countable subcover. At stage
$\alpha<\omega_1$, take countably many members covering the part in
$P$ of the closure of the previously chosen points. Then choose
$p_\alpha\in P$ outside every member taken so far, including those
taken at this stage. The points are distinct. By countable tightness,
every point of $P$ in their closure lies in the closure of some
countable initial segment, and so is covered by a member we took.

By the small diagonal property an uncountable subset of these points
has compact closure contained in $P$. A finite subfamily of the chosen
cover members covers that closure. All later points avoid the subfamily,
a contradiction. Hence $P$ is Lindelöf and
[$X$ is metrizable](lindelof-deleted-square-compacta.md).
$\blacksquare$
