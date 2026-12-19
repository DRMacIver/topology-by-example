---
name: A locally countable $T_D$ space of second category has an isolated point
kind: implication
hypotheses: [t-d, locally-countable, second-category]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.TDSpace.isolated_of_secondCategory_locallyCountable
---
## Statement

Every [locally countable](../properties/locally-countable.md)
[$T_D$](../properties/t-d.md) space of
[second category](../properties/second-category.md) has an
[isolated point](../properties/has-isolated-point.md).

## Proof

First, a non-isolated singleton $\{x\}$ in a $T_D$ space is nowhere dense.
Indeed, write $\{x\}=U\cap F$ with $U$ open and $F$ closed.
If $V=\operatorname{int}\overline{\{x\}}$ were nonempty, it would meet
$\{x\}$, so $x\in V$. As $V\subseteq F$, this would give
$\{x\}=U\cap V$ open.

If there were no isolated points, every countable open set would therefore
be meagre. Such sets cover $X$ by local countability. By the Banach category
theorem the union of any family of open meagre sets is meagre, contradicting
the hypothesis on $X$. $\blacksquare$
