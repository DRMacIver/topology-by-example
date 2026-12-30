---
name: 'The clopen algebra of a measure refinement'
kind: general
concerns:
  properties: [zero-dimensional, extremally-disconnected, countably-many-regular-open-sets, weight-at-most-c]
status: lean
lean: TopologyByExample.MeasureInterval.trace_subset_iff
---
## Statement

Let $X$ be the [measure refinement](measure-traces-closures.md)
of $S\subseteq\mathbb R$ of finite outer measure, with measurable
hull $P$. Its clopen algebra is the algebra of Borel subsets of
$P$ modulo null sets. More precisely, every clopen set is a trace
of a Borel set and for Borel $U,V$,
$$
U^*\subseteq V^*
\quad\Longleftrightarrow\quad
\lambda((P\cap U)\setminus V)=0.
$$
In particular $X$ has at most $\mathfrak c$ regular open sets
and [weight at most $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

Write a clopen set as a union of basic open sets. It equals its
closure, so the [countable union formula](measure-traces-closures.md)
represents it by a single Borel test. Lebesgue measurable tests can
be replaced by Borel ones since their difference is null.

*From null difference to inclusion.* The trace operation preserves
complements and finite intersections, and $P^*=X$. Thus the trace
of $(P\cap U)\setminus V$ is $U^*\setminus V^*$. No point
[accepts a null set](measure-traces-density.md), proving the inclusion.

*From inclusion to null difference.* If $(P\cap U)\setminus V$ had
positive measure, its trace would be nonempty by the
[positive test criterion](measure-traces-closures.md).
This would contradict $U^*\subseteq V^*$.

There are only $\mathfrak c$ Borel tests. Every regular open set is
clopen since $X$ is extremally disconnected, and the clopen sets
form a base. $\blacksquare$
