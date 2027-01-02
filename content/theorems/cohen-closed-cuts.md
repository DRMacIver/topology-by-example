---
name: 'Closed covers across a cut in a long sequence'
kind: general
status: lean
lean: TopologyByExample.SetTheory.CohenRowTraces.Traces.cuts
concerns:
  properties: [second-countable]
---
## Statement

Assume the first clause of the [Cohen trace hypothesis](../axioms/cohen-row-traces.md).
Let $(x_\xi)_{\xi<\omega_2}$ be a sequence in a [second countable](../properties/second-countable.md)
space. There is some $\gamma<\omega_2$ such that for every
$\gamma<\beta<\omega_2$ and every countable closed cover of the
sequence, some member contains terms $x_\xi,x_\eta$ with
$\xi<\beta\le\eta$.

## Proof

Use the [closed cover theorem](cohen-closed-covers.md) to choose
cofinal sets $D_n$ of indices. Take $\gamma<\omega_2$ bounding
one chosen index from each $D_n$, possible since the cofinality
of $\omega_2$ is uncountable. Every cover as in the statement has
a member containing the terms indexed by some $D_n$. These include
the term chosen from $D_n$ and terms arbitrarily far out. $\blacksquare$
