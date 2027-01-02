---
name: Quasi-metrizable
aliases: []
role: secondary
counted: false
lean: (TopologyByExample.QuasiMetrizableSpace X)
lean_invariant: TopologyByExample.QuasiMetrizableSpace.invariant
forms:
  adjective: quasi-metrizable
  predicate: is quasi-metrizable
  negation: is not quasi-metrizable
  plural: are quasi-metrizable
  plural_negation: are not quasi-metrizable
references:
  - {source: de-brecht-quasi-polish, locator: "Definition 11", note: "definition of a quasi-metric"}
---
## Definition

A *quasi-metric* is a function $d:X\times X\to[0,\infty)$ satisfying
$d(x,x)=0$, the triangle inequality $d(x,z)\le d(x,y)+d(y,z)$ and
the separation condition
$$d(x,y)=d(y,x)=0\quad\Longrightarrow\quad x=y.$$
It is *compatible* if the forward balls $B_d(x,r)=\{y:d(x,y)<r\}$,
for $r>0$, form a neighbourhood base at each $x$.
A space is **quasi-metrizable** if it admits a compatible quasi-metric.

## Motivation

The equality $d(x,y)=0$ means exactly that every neighbourhood of $x$
contains $y$. Allowing this equality in one direction accommodates
the [specialisation preorder](../glossary/specialisation-preorder.md).
Every [second countable $T_0$ space](../theorems/second-countable-t0-implies-quasi-metrizable.md)
admits such a distance.

## Conventions

Some authors reserve the name quasi-metric for distances with the stronger
condition that $d(x,y)=0$ alone implies $x=y$. Since $d(x,y)=0$ means that every
neighbourhood of $x$ contains $y$, a compatible quasi-metric has this property
exactly when the space is [T₁](t1.md). The spaces quasi-metrizable in that
sense are therefore the quasi-metrizable T₁ spaces.
