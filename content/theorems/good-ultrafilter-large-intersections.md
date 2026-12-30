---
name: Nonempty intersections of few open sets in good ultrafilter spaces have full size
kind: general
concerns: {properties: [countable-sets-closed, star-compact]}
status: lean
lean: TopologyByExample.StarUltrafilters.mk_inter
---
## Statement

Let $\kappa$ be an uncountable regular cardinal, $\lambda=2^{2^\kappa}$,
$|A|=2^\lambda$ and $J=A^\kappa\times A$. Let $K$ be a nonempty
[compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
space of size at most $2^\lambda$, and let $g:A\to K\times 2^J$ be a map
with the two properties of the [column construction](independent-columns-membership.md).
Let $X$ be the set of ultrafilters on $A$ that are
[good for $\kappa$](good-ultrafilter-countable-avoidance.md) and contain
some set of size at most $\kappa$, with the topology induced by
$q\mapsto\lim_q g$.

Every nonempty intersection of at most $\lambda$ open sets in $X$
has cardinality $2^\lambda$.

## Proof

Put $\mu=2^\lambda=|A|$. Every point is
carried by the range of some function $\kappa\to A$. There are
$\mu^\kappa=\mu$ such functions. Each range carries at most
$2^{2^\kappa}=\lambda$ ultrafilters, since they are determined by
their traces on the range. Thus $|X|\le\mu$.

Take a point of the intersection and keep its compact coordinate
fixed. For each open set, keeping finitely many bits fixed suffices
to stay in it. The union of these finite sets uses at most $\lambda$
of the $\mu$ available coordinates. Choose a further $\lambda$ coordinates
outside this union. Each assignment of bits on these extra coordinates
can be combined with the fixed values. By the first property of $g$,
some $a\in A$ has the fixed first coordinate and all these bits, and the
principal ultrafilter at $a$ is a point of $X$ with value $g(a)$. Distinct
assignments therefore give $\mu$ distinct points in the intersection. $\blacksquare$

In particular $|X|=2^\lambda$.
