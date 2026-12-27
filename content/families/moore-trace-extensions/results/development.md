---
name: 'Developability is preserved for every choice of traces'
order: 12
status: lean
lean: TopologyByExample.MooreTraces.Data.developable_iff
references:
  - source: van-douwen-przymusinski-1980-separable
    locator: '4.10, p. 155'
    note: 'The source uses a suitable base. The first-parent argument here applies to every base satisfying the trace rules.'
---
## Statement

The extension $Y$ is [developable](../../../properties/developable.md)
if and only if $X$ is developable.

## Proof

*Sufficiency.* Let $(\mathcal G_n)$ be a development of $X$.
Use the cover $\mathcal D_n$ consisting of all $B\in\mathcal B$
that are contained in some member of $\mathcal G_m$ for each
$m\le n$. These families cover $X$ by the basis property applied
to finite intersections. For every neighbourhood $U$ of $x$
the star of $x$ in $\mathcal D_n$ lies in $U$ for all sufficiently
large $n$.

Well order $\mathcal B$. For each $W\in\mathcal D_n$
and $m<n$, let its *first parent* at level $m$ be the first
$V\in\mathcal D_m$ containing $W$. Such a member exists since
$W\in\mathcal D_m$. Choose $k(n,W)\ge n$ so that
$W^{k(n,W)}\subseteq V^0$ for each of its finitely many first parents.
This is possible by almost inclusion of the traces.
The level $n$ cover of $Y$ consists of these lifts and
all added singletons.

At an integer $a$ the star is a singleton once $n>a$.
For $x\in X$ and a basic neighbourhood $B^k$ choose $m$ with
$\operatorname{st}(x,\mathcal D_m)\subseteq B$.
Take the first $V\in\mathcal D_m$ containing $x$.
Since $V\subseteq B$, choose $\ell$ with $V^\ell\subseteq B^k$.
Take $n>m$ with $n\ge\ell$ and
$\operatorname{st}(x,\mathcal D_n)\subseteq V$.
Every $W\in\mathcal D_n$ containing $x$ has $V$ as first parent
at level $m$, since any earlier parent would contain $x$.
Thus its lift lies in $V^0$, and the cutoff is at least $\ell$.
The whole star in $Y$ lies in $V^\ell\subseteq B^k$.

*Necessity.* Restrict a development of $Y$ to the
[embedded copy of $X$](embedding.md). $\blacksquare$
