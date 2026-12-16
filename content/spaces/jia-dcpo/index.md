---
name: Jia's countable dcpo
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.JiaDcpo
  module: TopologyByExample.Spaces.DomainTheory.Bundle03
forms:
  subject: Jia's countable dcpo
references:
  - {source: goubault-larrecq-jia-dcpo, locator: "Definition of L"}
---
## Definition

Give $L=\mathbb N\times\mathbb N\times(\mathbb N\cup\{\infty\})$ the Scott
topology of the following order. In block $i$, column $j$ is the chain
$(i,j,0)<(i,j,1)<\cdots<(i,j,\infty)$. The only comparisons between
different columns are
$$
(i,j,k)\le (i+1,l,\infty)\quad\text{for }k\in\mathbb N,\ k\le l.
$$

## Description

This [countable](countable.md) space is [well-filtered](well-filtered.md)
and [not sober](sober.md). Every nonempty open set reaches [all sufficiently late blocks](hyperconnected.md), whereas each compact set meets only
[finitely many blocks](compact.md).
