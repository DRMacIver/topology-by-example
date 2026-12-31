---
name: 'A subset of a marked sum is dense exactly when its closure in the ordinary sum contains the marks of an ultrafilter set of rows'
kind: general
concerns: {properties: [hyperconnected, separable]}
status: lean
lean: TopologyByExample.SectionSum.dense_iff
---
## Statement

Let $K$ be a space, $a=(a_n)$ a sequence in $K$ and $p$ an
[ultrafilter](../glossary/filter-and-ultrafilter.md) on $\mathbb N$.
The *ordinary sum* is $\mathbb N\times K$ with $\mathbb N$ discrete. Its
*rows* are the sets $\{n\}\times K$, and its *marks* are the points
$m_n=(n,a_n)$. The *marked sum* $X(p,a)$ is the set $\mathbb N\times K$ with
the topology whose open sets are the empty set and all open sets $U$ of the
ordinary sum with $\{n:m_n\in U\}\in p$.

A subset $A$ is dense in $X(p,a)$ if and only if
$$
\{n:m_n\in\operatorname{cl}_{\rm sum} A\}\in p,
$$
where the closure is taken in the ordinary sum.

## Proof

The open sets form a topology by upward closure and finite intersection
in $p$. If the displayed set lies in $p$, every nonempty open set
contains a mark in the original closure, hence meets $A$.
Otherwise the complement of the original closure is a nonempty open
set of $X(p,a)$ missing $A$. $\blacksquare$

In particular the marks form a countable dense set, so $X(p,a)$ is
[separable](../properties/separable.md). Any two nonempty open
sets contain a common mark by the filter property, so $X(p,a)$ is
[hyperconnected](../properties/hyperconnected.md).
