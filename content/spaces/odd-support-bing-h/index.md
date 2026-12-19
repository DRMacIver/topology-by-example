---
name: "A subspace of Bing's Example H with countable odd support off the distinguished points"
construction: base
lean:
  type: TopologyByExample.Spaces.OddSupportBingH.X
  module: TopologyByExample.Spaces.OddSupportBingH
forms:
  subject: the subspace of Bing's Example H with countable odd support off the distinguished points
---
## Definition

For $Q=\mathcal P(\mathbb R)$ the points of
[Bing's Example H](../bing-example-h/index.md) are the functions
$y\colon Q\to\mathbb N$. The *odd support* of $y$ is the set of
coordinates $q$ at which $y(q)$ is odd. Retain all functions of
countable odd support and all the distinguished points $x_p$ for
$p\in\mathbb R$, where $x_p(q)$ equals $1$ for $p\in q$ and $0$
otherwise. Give the resulting set $X$ the subspace topology.

Thus the points off $M=\{x_p:p\in\mathbb R\}$ are isolated. At $x_p$
use the basic neighbourhoods
$$
B(p,F,n)=\{x_p\}\cup\{y\in X:
  (\forall q\in Q)\ y(q)>n+1,\quad
  (\forall q\in F)\ y(q)\equiv x_p(q)\pmod{2}\},
$$
where $F\subseteq Q$ is finite and $n\in\mathbb N$. Call these
neighbourhoods *spikes*. Each spike meets $M$ only at its centre.

## Description

The space is [meta-Lindelöf](meta-lindelof.md) and
[subparacompact](subparacompact.md), yet
[fails metacompactness](metacompact.md). Even with a spike chosen
at each distinguished point, infinitely many of the chosen spikes
must meet. A parity test at a single coordinate for each spike keeps
this multiplicity countable.

The space is [perfectly normal](perfectly-normal.md),
[ultranormal](ultranormal.md) and a
[D-space](van-douwen-d-space.md).
