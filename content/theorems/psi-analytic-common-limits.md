---
name: 'Common limits for analytic families on a Mrówka space'
kind: general
concerns:
  spaces: [mad-psi-space, cp-mad-psi-space]
  properties: [regular, t2, second-countable]
status: lean
lean: TopologyByExample.ParameterizedHL.analytic_psi
---
## Statement

Let $\mathcal A$ be an [infinite maximal almost-disjoint family](infinite-maximal-almost-disjoint-family.md)
on $\mathbb N$. Let $\mathcal F$ be a family of continuous maps from
[$\Psi(\mathcal A)$](psi-compact-traces.md) to a
[second countable](../properties/second-countable.md)
[regular](../properties/regular.md) Hausdorff space $K$.
Suppose the restrictions $(F(n))_{n\in\mathbb N}$ for $F\in\mathcal F$
form an analytic subset of $K^{\mathbb N}$, meaning a continuous image
of a [Polish space](../properties/polish.md), possibly empty.

If $S\subseteq\mathbb N$ lies in no compact subset of $\Psi(\mathcal A)$,
then there is an $R\subseteq S$ with the same property such that
$|L_R|\ge\mathfrak a$ and, for each $F\in\mathcal F$, the sequence
$F(n)$ along $R$ converges to a value $v_F$ satisfying
$F(p)=v_F$ for every $p$ in the [set $L_R$ of added limits](psi-large-limit-set.md).

## Proof

The [ideal of compact traces](psi-compact-traces.md) admits
[positive diagonals](almost-disjoint-positive-diagonals.md).
Every infinite $Y\subseteq S$ meets some $M\in\mathcal A$ infinitely.
Along $Y\cap M$ every $F$ converges to $F(p_M)$ by continuity.
The [common subsequence theorem](analytic-positive-convergence.md)
gives a positive $R\subseteq S$ along which all the restrictions converge.
Its [set of added limits has size at least $\mathfrak a$](psi-large-limit-set.md).
Each $p\in L_R$ is the limit of a subsequence from $R$, so continuity
and uniqueness of limits give $F(p)=v_F$. $\blacksquare$
