---
name: 'A dense subspace refined by external sequences is a Baire space exactly when its trace on every countable intersection of dense open sets is dense'
kind: general
concerns:
  properties: [baire]
status: lean
lean: TopologyByExample.SequenceApex.Trace.baire_iff
---
## Statement

Let $X$ be a dense subset of a space $Z$, and let $X^*$ be the
[refinement of $X$ by external sequences](external-sequences-closure.md)
$s_{x,i}$ for $x\in X$ and $i\in I$, where $I\ne\varnothing$. Then $X^*$ is
a [Baire space](../properties/baire.md) if and only if
$X\cap\bigcap_n V_n$ is dense in $Z$ for every sequence of dense
open subsets $V_n$ of $Z$.

## Proof

A subset of $X$ is dense in the refinement exactly when it is dense
in $Z$. Indeed the refined topology contains the ordinary traces and
every nonempty refined open set contains the trace of a nonempty
ambient open set. In particular $X\cap V_n$ is open dense in the
refinement, which proves necessity.

Conversely let $U_n$ be dense open in the refinement. Take $V_n$
to be the union of all ambient open sets with trace contained in
$U_n$. For each $x\in U_n$ the set $V_n$ contains the assigned tails
at $x$, so $x\in\overline{V_n}^Z$. Thus $V_n$ is dense. Now
$\bigcap_n U_n$ contains $X\cap\bigcap_n V_n$, which is dense by
hypothesis. $\blacksquare$
