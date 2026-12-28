---
name: Punctured copies of a Michael tower
requires: [ch]
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.MichaelTower.example_uncountable
    lean_proof: 'letI := TopologyByExample.MichaelTower.example_uncountable required_pos_ch; inferInstance'
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.MichaelTower.example_uncountable
    lean_proof: 'letI := TopologyByExample.MichaelTower.example_uncountable required_pos_ch; inferInstance'
lean:
  type: TopologyByExample.MichaelTower.Example required_pos_ch
  module: TopologyByExample.Spaces.PuncturedTower
forms:
  subject: the sum of punctured copies of a Michael tower
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Fix a
[sparse tower of length $\omega_1$](../../theorems/michael-sparse-tower-under-ch.md).
Regard subsets of $\mathbb N$ as points of [Cantor space](../cantor-set/index.md).
Let $M$ consist of the tower and the set $D$ of finite subsets
of $\mathbb N$. Retain the usual relative neighbourhoods at $D$
and isolate each tower member.

List $D$ as $(d_n)_{n\in\mathbb N}$ and take the topological sum
$$
Z=\coprod_{n\in\mathbb N}(M\setminus\{d_n\}).
$$

## Description

The sum is [first countable](first-countable.md),
[zero-dimensional](zero-dimensional.md) and
[submetrizable](submetrizable.md). It has
[the γ property](gamma-space.md), but its
[countable power is not Lindelöf](powerfully-lindelof.md).
Every tower point survives in every summand, whereas no
finite subset survives in them all.
