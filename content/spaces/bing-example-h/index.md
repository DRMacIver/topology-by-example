---
name: "Bing's Example H"
aliases: []
cross_ids: {}
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BingExampleH.Space
  module: TopologyByExample.Spaces.BingExampleH
references:
  - {source: bing-1951-metrization, locator: "Example H, pp. 185–186"}
---
## Definition

Put $Q=\mathcal P(\mathbb R)$ and $X=\mathbb N^Q$. For $p\in\mathbb R$, let
$x_p(q)=1$ when $p\in q$ and $x_p(q)=0$ otherwise, and write
$M=\{x_p:p\in\mathbb R\}$. Every point of $X\setminus M$ is isolated.
A neighbourhood basis at $x_p$ consists of the sets
$$N(p,F,n)=\{x_p\}\cup\{y\in X:(\forall q\in Q)\ y(q)>n+1,
\quad (\forall q\in F)\ y(q)\equiv x_p(q)\pmod 2\},$$
where $F\subseteq Q$ is finite and $n\in\mathbb N$.

At a distinguished point, taking the union of two finite specifications and
the larger height gives a spike contained in both original spikes. Every
other point in a spike is isolated, since its coordinate values exceed $1$.
Thus these sets and the isolated singletons form a basis.

## Description

This space is [perfectly normal](perfectly-normal.md) and
[zero-dimensional](zero-dimensional.md), but
[not collectionwise normal](results/not-collectionwise-normal.md).
It is [countably paracompact](../../theorems/perfectly-normal-implies-countably-paracompact.md), although it is
[not metacompact](metacompact.md). Its underlying set has
[cardinality $2^{2^{\mathfrak c}}$](results/cardinality.md).
