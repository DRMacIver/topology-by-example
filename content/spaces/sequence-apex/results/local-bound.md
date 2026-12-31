---
name: 'A self-map continuous at each point of a closed set moves the points of its interior to fewer than continuum many values'
order: 11
status: lean
lean: TopologyByExample.SequenceApex.small_on
---
## Statement

Suppose $A$ is closed in $X$ and $f\colon X\to X$ is continuous
at each point of $A$. Then
$$
|f[\{x\in\operatorname{int} A:f(x)\ne x\}]|<\mathfrak c.
$$

## Proof

Put $g=f$ on $A$ and $g=p$ outside $A$, and form the code
$((a_n,g(a_n)))$ from a dense sequence in $X$ as for a [continuous self-map](moved-image.md).

If the code predicts $z$ in the strip at a chosen entry $x$,
then for every refined neighbourhood $U$ of $x$ and every
ambient neighbourhood $V$ of $z$, there is some $a_n\in U$
with $g(a_n)\in V$. Indeed the two corresponding ambient open
parts contain a common tail, hence meet in an open set containing
some $a_n$.

This forces $x\in A$ by closedness, since $z\ne p$.
It also forces $z=f(x)$. Otherwise take disjoint neighbourhoods
of $z$ and $f(x)$ in $Z$, the former missing $p$ as well.
A sufficiently small $U$ maps under $f$ into the latter,
so $g[U]$ misses the former. Thus all predictions in the strip
belong to the graph. On $\operatorname{int} A$ the code predicts $f(x)$ by continuity. The
[bound on labels](predictions.md) now gives the estimate as in the
[global case](moved-image.md). $\blacksquare$
