---
name: 'Closures and full outer measure in a measure refinement'
kind: general
concerns:
  properties: [separable, nodec]
status: lean
lean: TopologyByExample.MeasureInterval.closure_outer_measure
---
## Statement

In the [measure refinement](measure-traces-closures.md) $X$
of $S$ of finite outer measure, let $D\subseteq X$ and let $H$
be a measurable hull of $D$ on the line. Then
$$
\overline D=D\cup H^*,\qquad
\lambda^*(\overline D)=\lambda^*(D).
$$
Consequently $D$ is dense if and only if
$\lambda^*(D)=\lambda^*(S)$. Neither $D$ nor $S$ need be measurable.

## Proof

The trace $H^*$ is contained in $\overline D$ by the
[null set argument](measure-traces-null.md). The exceptional set
$D\setminus H^*$ is null since
[almost every point of $H$ accepts $H$](measure-traces-density.md).
Thus it is closed, and its union with the clopen set $H^*$ is a
closed set containing $D$. This proves the closure formula.
Almost every point outside $H$ accepts its complement, so
$\overline D\setminus H$ is null. The equality of outer measures
follows.

*Density gives full outer measure.* The construction discards
only a null set of points of $S$, so $\lambda^*(X)=\lambda^*(S)$.
Use the closure formula with $\overline D=X$.

*Full outer measure gives density.* Let $P$ be the hull of $S$.
Since $D\subseteq P\cap H$ and $\lambda^*(D)=\lambda(P)<\infty$,
the difference $P\setminus H$ is null. Thus
[$H^*=X$](measure-traces-clopen-algebra.md), giving $\overline D=X$. $\blacksquare$
