---
name: 'A common positive subsequence for an analytic family'
kind: general
concerns:
  properties: [regular, second-countable]
status: lean
lean: TopologyByExample.ParameterizedHL.DiagonalIdeal.analytic_convergence
---
## Statement

Let $K$ be [regular](../properties/regular.md) and
[second countable](../properties/second-countable.md).
Let $E\subseteq K^{\mathbb N}$ be analytic, meaning the continuous
image of a [Polish space](../properties/polish.md), possibly empty.
Let $I$ be an ideal on $\mathbb N$ containing the finite sets and
[admitting positive diagonals](almost-disjoint-positive-diagonals.md),
and let $S\notin I$.

Suppose that for every infinite $Y\subseteq S$ there is an infinite
$T\subseteq Y$ along which every sequence in $E$ converges in $K$.
Then there is an $R\subseteq S$ outside $I$ along which every sequence
in $E$ converges in $K$.

## Proof

If $E$ is empty take $R=S$. Otherwise take a continuous parametrisation $x\mapsto u_x$ of $E$ by a Polish
space $X$. Choose a countable base for $K$ and let $D$ consist of the
ordered pairs $(U,V)$ of basic open sets with $\overline U\subseteq V$.
Give $D$ the discrete topology. The product $X\times D$ is Polish.
At $(x,U,V)$ the two tests at index $n$ are
$$
u_x(n)\in U,\qquad u_x(n)\notin\overline V.
$$
They are open in the parameter. A convergent subsequence cannot pass
both tests infinitely often, since its limit would belong to both
$\overline U$ and $K\setminus V$. By
[avoidance of splitting](open-tests-positive-unsplit.md) there is a
positive $R\subseteq S$ split by none of these tests.

Choose a common convergent subsequence within $R$. Fix $u_x$ and a
limit $v$ of that subsequence. For any neighbourhood $W$ of $v$,
regularity gives basic sets with
$v\in U\subseteq\overline U\subseteq V\subseteq\overline V\subseteq W$.
The first test succeeds infinitely often on $R$, so the second succeeds
only finitely often. Thus $u_x$ converges to $v$ along $R$. $\blacksquare$
