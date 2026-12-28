---
name: Line with partial functions as labels
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PartialLine.Space
  module: TopologyByExample.Spaces.PartialFunctionLine
forms:
  subject: the line with partial functions as labels
---
## Definition

Assign to each $x\in\mathbb R$ a finite subset $A(x)$ of
$\mathbb N\times\mathbb R$ so that every fibre is dense in the
ordinary line. To do this, well-order the pairs consisting of
a nonempty bounded open interval with rational endpoints and
a finite subset of $\mathbb N\times\mathbb R$ in order type
$\mathfrak c$. For each pair take a fresh point of the interval
and assign it the prescribed set. Fewer than $\mathfrak c$ points
have been used at each step. Assign the empty set to all
remaining points.

Let $E(x)=A(x)$ if $A(x)$ is the graph of a partial function,
and $E(x)=\varnothing$ otherwise. Put
$$
j(x)=1+\max(\{0\}\cup\operatorname{dom}E(x)),\qquad
L(x)=E(x)\cup\{(j(x),x)\}.
$$
Thus $L(x)$ is the graph of a finite partial function taking
the value $x$ at the new coordinate $j(x)$. Use the basic open sets
$$
P(V,F)=\{x\in V:F\subseteq L(x)\}
$$
for $V$ Euclidean open and $F\subseteq\mathbb N\times\mathbb R$
finite. At $x$ the sets $P(V,L(x))$ with $x\in V$ give a local
base.

## Description

The coordinate $j(x)$ makes it possible to sort basic
neighbourhoods into [countably many disjoint families](sigma-disjoint-base.md).
The space is [σ-closed-discrete](sigma-closed-discrete.md) and
[weakly Lindelöf](weakly-lindelof.md). The freedom to choose
unused coordinates keeps the line connected, with
[every point a cut point](cut-point-space.md).
