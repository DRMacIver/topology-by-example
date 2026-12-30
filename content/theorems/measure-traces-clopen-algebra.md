---
name: 'The clopen algebra of a measure refinement'
kind: general
concerns:
  properties: [zero-dimensional, extremally-disconnected, countably-many-regular-open-sets, weight-at-most-c]
status: lean
lean: TopologyByExample.MeasureInterval.clopen_algebra
references:
  - {source: tall-1976-density-topology, locator: "Theorem 2.8, p. 276", note: "the regular open algebra of the density topology is the measure algebra"}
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
represents it as the trace of a single Borel set.

*From null difference to inclusion.* The trace operation preserves
complements and finite intersections, and $P^*=X$. Thus the trace
of $(P\cap U)\setminus V$ is $U^*\setminus V^*$. No point
[accepts a null set](measure-traces-density.md), proving the inclusion.

*From inclusion to null difference.* If $(P\cap U)\setminus V$ had
positive measure, its trace would be nonempty by the
[positive measure criterion for traces](measure-traces-closures.md).
This would contradict $U^*\subseteq V^*$.

There are only $\mathfrak c$ Borel subsets of the line. Every regular open set is
clopen since $X$ is extremally disconnected, and the clopen sets
form a base. $\blacksquare$
