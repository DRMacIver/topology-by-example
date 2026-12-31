---
name: 'The covering number of the meagre ideal in a measure refinement'
kind: general
concerns:
  properties: [baire, second-category]
status: lean
lean: TopologyByExample.MeasureInterval.covering_eq
---
## Statement

Let $X$ be the [measure refinement](measure-traces-closures.md)
of a Lebesgue measurable set of positive finite measure.
The least size of a cover of $X$ by meagre sets is
$\operatorname{cov}(\mathcal N)$, the least size of a cover of the
real line by Lebesgue null sets.

## Proof

*From null covers to meagre covers.* The intersections with $X$
of the members of a null cover of the real line are
[meagre in $X$](measure-traces-null.md), and cover it.

*From meagre covers to null covers.* The underlying set $X$ is
Lebesgue measurable and has positive measure since the construction
discards only a null set. Hence $Z=\mathbb R\setminus(X+\mathbb Q)$
is null by the [rational translate argument](measure-traces-rational-translates.md).
Given a meagre cover $\mathcal M$ of $X$, the sets
$$
(M+\mathbb Q)\cup Z,\qquad M\in\mathcal M,
$$
cover the real line. Here $\mathcal M$ is nonempty since $X$ has
positive measure. Each $M$ is [null](measure-traces-null.md), and
countably many translates of a null set still have null union.
This gives a null cover of size at most $|\mathcal M|$. $\blacksquare$
