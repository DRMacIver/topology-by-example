---
name: 'Pointwise and uniform convergence for Borel families on a Mrówka space'
kind: general
concerns:
  spaces: [mad-psi-space, cp-mad-psi-space, cantor-set]
status: lean
lean: TopologyByExample.ParameterizedHL.psi_global_uniform
---
## Statement

Let $\mathcal A$ be an
[infinite maximal almost-disjoint family](infinite-maximal-almost-disjoint-family.md)
on $\mathbb N$. Call $S\subseteq\mathbb N$ *positive* if it lies
in no compact subset of [$\Psi(\mathcal A)$](psi-compact-traces.md).
Let $X=(2^{\mathbb N})^d$ with $d\ge 0$ finite and let $K$ be a
separable metric space. For each $x\in X$ let
$F_x\colon\Psi(\mathcal A)\to K$ be continuous.
Suppose that $x\mapsto F_x(n)$ is Borel for each $n\in\mathbb N$.

Every positive $S$ has a positive subset $A$ such that the
[set $L_A$ of added limits](psi-large-limit-set.md) is closed and
discrete of size at least $\mathfrak a$, and there is a map
$v\colon X\to K$ with
$$
F_x(n)\longrightarrow v(x)\quad(n\in A,\ n\to\infty),\qquad
F_x(p)=v(x)\quad(p\in L_A)
$$
for every $x\in X$. The convergence is uniform on some product of $d$
nonempty perfect subsets of $2^{\mathbb N}$.

## Proof

The map $x\mapsto(F_x(n))_{n\in\mathbb N}$ into $K^{\mathbb N}$
is Borel by [second countability](separable-metrizable-implies-second-countable.md). Regard it as a map into the countable
power of the completion of $K$. Its graph is Borel in a Polish space,
since equality with each output coordinate is a Borel condition.
The graph is therefore [analytic](../glossary/analytic-and-projective-sets.md).
Projecting a continuous parametrisation of the graph onto the second
factor gives a continuous parametrisation of the image in $K^{\mathbb N}$
with its subspace topology.

By the [common limits theorem](psi-analytic-common-limits.md) there
is a positive $R\subseteq S$ along which $F_x(n)$ converges to a
value $v(x)$ for every $x\in X$. The
[ideal of compact traces](psi-compact-traces.md) admits
[positive diagonals](almost-disjoint-positive-diagonals.md).
Apply the [uniform convergence theorem](positive-uniform-convergence.md)
within $R$ to $f_n(x)=F_x(n)$. The distance tests are Borel and every
subsequence along $R$ still converges pointwise. We obtain a positive
$A\subseteq R$ and a perfect product on which convergence is uniform,
necessarily to $v$.

Every subset of the added points is closed and discrete in
$\Psi(\mathcal A)$. The [cardinality bound](psi-large-limit-set.md)
applies to $A$. For $p_M\in L_A$ the subsequence along $M\cap A$
converges under $F_x$ to $F_x(p_M)$ by continuity, so $F_x(p_M)=v(x)$. $\blacksquare$
