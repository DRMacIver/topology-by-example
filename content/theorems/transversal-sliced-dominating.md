---
name: 'The labelled example when $\mathfrak a<\mathfrak d$'
kind: general
concerns:
  properties: [countably-infinite, t2, almost-discrete, frechet-urysohn, strongly-frechet-urysohn, alpha-4, alpha-3, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Sliced.exists_space_of_almostDisjoint_lt
---
## Statement

Let $\mathfrak a$ be the least size of an infinite
[maximal almost-disjoint family](../glossary/almost-disjoint-family-and-tower.md)
on $\mathbb N$. Suppose $\mathfrak a$ is less than the
[dominating number](bounding-dominating-splitting-numbers.md)
$\mathfrak d$.

There is a [countably infinite](../properties/countably-infinite.md)
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
space with [$\alpha_4$](../properties/alpha-4.md) and
[cofinite capture on every row](transversal-all-rows.md)
at every point, failing [$\alpha_3$](../properties/alpha-3.md).
It satisfies the [unrestricted](transversal-overlap.md) and ordinary
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
and fails the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

Fix an infinite maximal almost-disjoint family $\mathcal F$ of
size $\mathfrak a$. We verify the thinning property for the
[labelling construction](transversal-sliced-model.md).
Take distinct $B_n\in\mathcal F$ and infinite $S_n\subseteq B_n$.

For each finite $\mathcal C\subseteq\mathcal F$ let $f_{\mathcal C}(n)$
bound $B_n\cap\bigcup\mathcal C$ whenever $B_n\notin\mathcal C$.
The intersection is then finite. Use zero at the remaining finitely
many indices. There are fewer than $\mathfrak d$ such functions,
so some $g:\mathbb N\to\mathbb N$ exceeds each of them infinitely
often. Put $W_n=\{m\in S_n:m>g(n)\}$.

Every $W_n$ is infinite. Given $\mathcal C$, choose $n$ with
$B_n\notin\mathcal C$ and $g(n)>f_{\mathcal C}(n)$. Then $W_n$ misses
$\bigcup\mathcal C$ entirely, as required. $\blacksquare$

The [construction by splitting codes](transversal-fourth-zfc.md)
gives the same conclusion in ZFC.
