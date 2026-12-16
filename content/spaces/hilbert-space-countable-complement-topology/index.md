---
name: 'Hilbert space $\ell^2$ with the countable complement topology'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.HilbertCountableComplement
  module: TopologyByExample.Spaces.HilbertSpaceCountableComplement
forms:
  subject: 'the Hilbert space $\ell^2$ with the countable complement topology'
---
## Definition

The underlying set is the real Hilbert space $\ell^2$ of square-summable real sequences. A subset $U \subseteq \ell^2$ is open if it is empty or it is open in the norm topology and $\ell^2 \setminus U$ is countable.

Finite intersections of nonempty open sets are open in the norm topology and have countable complement (a finite union of countable sets is countable), and arbitrary unions of open sets are open in the norm topology and, if nonempty, contain a nonempty member and therefore have countable complement. Thus this family is a topology, coarser than the norm topology.

## Description

The space is [T₁](t1.md), [hyperconnected](hyperconnected.md), [injectively path connected](injectively-path-connected.md), [locally injectively path connected](locally-injectively-path-connected.md) and [strategically Rothberger](strategically-rothberger.md), hence [path connected](../../theorems/injectively-path-connected-implies-path-connected.md) and [Rothberger](../../theorems/strategically-rothberger-implies-rothberger.md). Being [nondegenerate](nondegenerate.md) and [hyperconnected](hyperconnected.md), it is [not Hausdorff](../../theorems/hyperconnected-t2-implies-subsingleton.md), and it is [not arc connected](arc-connected.md). Every compact subset has nowhere dense norm closure in $\ell^2$, so the space is [not σ-compact](sigma-compact.md) and [not weakly locally compact](weakly-locally-compact.md).
