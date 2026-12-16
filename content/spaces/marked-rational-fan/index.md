---
name: Marked wedge of rational quotient fans
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.MarkedRationalFan.Space
  module: TopologyByExample.Spaces.MarkedRationalFan
forms:
  subject: the marked wedge of rational quotient fans
---
## Definition

Let $F$ be the [quotient fan](../../operators/knaster-quotient.md) over
$\mathbb Q$. Fix a dispersion point $p$ of $F$ and a mark $z\ne p$.
Identify the copies of $p$ in countably infinitely many copies of $F$.
A set is open if its trace on each copy is open and, whenever it contains
the common tip, it contains all but finitely many marks.

## Description

The marks converge to the tip. This makes the space
[sequential](sequential.md) while allowing a set to reach the tip only
after [two stages of taking sequence limits](frechet-urysohn.md).
