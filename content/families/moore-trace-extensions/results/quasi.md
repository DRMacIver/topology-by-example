---
name: 'Lifting open families with unique members'
order: 13
status: lean
lean: TopologyByExample.MooreTraces.Data.quasi
references:
  - source: van-douwen-przymusinski-1980-separable
    locator: '4.9, p. 155'
---
## Statement

Suppose $\mathcal D_n\subseteq\mathcal B$ are families
such that for every $x\in U$ open in $X$ some $\mathcal D_n$
has exactly one member containing $x$, and this member lies
in $U$. Then $Y$ is quasi-developable, meaning that it has a
sequence of open families in which the nonempty stars at each
point form a neighbourhood base.

## Proof

Take the families $\{D^k:D\in\mathcal D_n\}$ for every
pair $(n,k)$ and one more family of all added singletons.
Given $x\in X$ in a basic neighbourhood $B^\ell$, take
the level $n$ with unique $D\ni x$ contained in $B$.
For a sufficiently large $k$ the star at level $(n,k)$
is $D^k\subseteq B^\ell$. The singleton family works at
the integers. $\blacksquare$
