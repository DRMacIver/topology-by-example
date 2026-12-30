---
name: Density in an ultrafilter coarsening of a disjoint sum
kind: general
concerns: {properties: [hyperconnected, separable]}
status: lean
lean: TopologyByExample.SectionSum.dense_iff
---
## Statement

Take a space $K$, a sequence $a_n\in K$ and an ultrafilter $p$ on
$\mathbb N$. On $\mathbb N\times K$ let $m_n=(n,a_n)$.
Write $X(p,a)$ for the space obtained from the ordinary disjoint sum
by keeping the empty set and all open sets $U$ with
$\{n:m_n\in U\}\in p$.

A subset $A$ is dense in $X(p,a)$ exactly when
$$
\{n:m_n\in\operatorname{cl}_{\rm sum} A\}\in p,
$$
where the closure is taken in the original disjoint sum. In particular
$X(p,a)$ is [separable](../properties/separable.md)
and [hyperconnected](../properties/hyperconnected.md).

## Proof

The open sets form a topology by upward closure and finite intersection
in $p$. If the displayed set lies in $p$, every nonempty open set
contains a mark in the original closure, hence meets $A$.
Otherwise the complement of the original closure is a nonempty open
set of $X(p,a)$ missing $A$.

The marks themselves form a countable dense set. Any two nonempty open
sets contain a common mark by the filter property. $\blacksquare$
