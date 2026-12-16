---
name: "Integer broom"
aliases: []
cross_ids:
  steen-seebach: [121]
  pi-base: S000118
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.IntegerBroom"
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
---
## Definition

Let $T = \{0\} \cup \{1/k : k \ge 1\}$, with the subspace topology of $\mathbb{R}$: a sequence
converging to $0$, together with its limit. Let $Y = \mathbb{Z}_{>0} \times T$, where the positive
integers carry the right order topology (whose nonempty open sets are the sets
$\{n : n \ge m\}$) and $Y$ carries the product topology. The point $(n, \theta)$ of $Y$ is to be thought of
as the point of the plane with polar coordinates $(n, \theta)$.

The **integer broom** is $B = Y \cup \{o\}$, where $o$ is a new point, the origin, and the open sets
of $B$ are the open sets of $Y$ together with $B$ itself. So the only neighbourhood of $o$ is the
whole space. In other words, $B$ is the [open extension](../../operators/open-extension.md) of $Y$.
The open sets of $Y$ are the unions of the sets $\{n : n \ge m\} \times V$ with $m \ge 1$ and $V$
open in $T$.

## Description

The integer broom is [compact](compact.md), since any open cover has a member containing $o$, and
[ultraconnected](ultraconnected.md), since $o$ lies in the closure of every point. It is
[T₀](t0.md), [countable](countable.md) and [first countable](first-countable.md). It is
[not completely normal](completely-normal.md): two separated sets inside $Y$ cannot be separated by
open sets. It is [not semiregular](semiregular.md), [not locally connected](locally-connected.md)
and [not of second category](second-category.md).
