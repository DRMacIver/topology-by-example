---
name: 'Fréchet selection by avoiding a point-finite family'
kind: general
concerns:
  properties: [hereditarily-paracompact, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.CapturesLimits.frechet_of_paracompact
---
## Statement

Let $X$ be [hereditarily paracompact](../properties/hereditarily-paracompact.md).
Suppose that for every ultrafilter $p$ converging to $x$ there are
decreasing compact sets $K_n\in p$ meeting the
[condition on the limits of $p$](compact-ultrafilter-limits-countable-base.md).
Then $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Given $x\in\overline S$, extend the neighbourhood filter at $x$
together with $S$ to an ultrafilter $p$. Write $L$ for its set of
limits. Cover $K_0\setminus L$ by the traces of open sets outside
$p$ and take a locally finite open refinement $\mathcal V$ in
$K_0\setminus L$. Each member of $\mathcal V$, regarded as a subset
of $X$, still lies outside $p$.

Choose $u_n\in K_n\cap S$ avoiding every member of $\mathcal V$
visited by $u_0,\ldots,u_{n-1}$. Only finitely many are forbidden
by point-finiteness, so the choices are possible. For an open
neighbourhood $W$ of $x$ choose $n$ with $K_n\cap L\subseteq W$.
The compact set $K_n\setminus W$ lies in $K_0\setminus L$, so is
covered by finitely many members of $\mathcal V$. Each is visited
at most once. Eventually the sequence is in $K_n$ and misses all
of them, so is in $W$. $\blacksquare$
