---
name: Pixley–Roy space of the real line
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.PixleyRoyLine.Space
  module: TopologyByExample.Spaces.PixleyRoyLine
forms:
  subject: the Pixley–Roy space of the real line
---
## Definition

The points are the nonempty finite subsets of $\mathbb R$. For a finite set $F$ and an open set
$V\subseteq\mathbb R$ let
$$
[F,V]=\{G:F\subseteq G\subseteq V\},
$$
where $G$ ranges over the points. A set $W$ is open if for every $F\in W$ there is an open set
$V\subseteq\mathbb R$ with $F\subseteq V$ and $[F,V]\subseteq W$. This is a topology, since
$[F,V]\cap[F,V']=[F,V\cap V']$.

If $G\in[F,V]$, then $[G,V]\subseteq[F,V]$, so the sets $[F,V]$ are open. For a point $F$ those with $F\subseteq V$
form a neighbourhood base of $F$.

The sets $[F,V]$ are also closed. Let $G\notin[F,V]$. If $F\subseteq G$, then $G\not\subseteq V$, and
no element of $[G,\mathbb R]$ is contained in $V$. Otherwise there is
$x\in F\setminus G$, and no element of $[G,\mathbb R\setminus\{x\}]$ contains $F$. In both cases $G$ has a neighbourhood disjoint from
$[F,V]$.

## Description

The space is [first countable](first-countable.md), [zero-dimensional](zero-dimensional.md)
and [metacompact](metacompact.md). It satisfies the
[countable chain condition](countable-chain-condition.md) but is neither
[separable](separable.md) nor [Lindelöf](lindelof.md). It is
[not countably paracompact](countably-paracompact.md), and it is
[a countable union of nowhere dense sets](second-category.md).
