---
name: Countably many Michael lines with Lindelöf finite powers
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.PowerThreshold.nontrivial, lean_proof: '@Nontrivial.to_nonempty _ TopologyByExample.PowerThreshold.nontrivial'}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.PowerThreshold.nontrivial}
lean:
  type: TopologyByExample.PowerThreshold.Space ℕ
  module: TopologyByExample.Spaces.PowerThreshold
forms:
  subject: the sum of countably many Michael lines
references:
  - {source: okunev-tamano-1996, locator: 'Theorems 1.5, 1.12 and 1.13', note: 'Disjoint sets of reals and the separation of Lindelöf powers. The theorem numbers have not been checked against the paper.'}
---
## Definition

Use the [construction of $X_J$](../three-michael-lines/index.md)
with $J=\mathbb N$. Thus for each $i$ the $i$th summand is the real
line with all points outside $\bigcup_{j\ne i}E_j$ isolated, where
the sets $E_j$ are disjoint and each $E_j^n$ meets every fat closed
subset of $\mathbb R^n$ for every finite $n$.

## Description

The space is [$\omega$-Lindelöf](omega-lindelof.md), yet its
[countable power fails to be Lindelöf](powerfully-lindelof.md).
A tuple with finitely many coordinates must omit a label, whereas
a countable tuple can use every label.
