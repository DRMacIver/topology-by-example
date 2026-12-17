---
name: Collapsed Erdős dispersion space
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: TopologyByExample.CollapsedErdosInfinity.nontrivial
lean:
  type: TopologyByExample.CollapsedErdosInfinity
  module: TopologyByExample.Spaces.CollapsedErdosInfinity
forms:
  subject: the collapsed Erdős dispersion space
---
## Definition

Let $X$ be the [complete Erdős dispersion space](../complete-erdos-dispersion-space/index.md), with dispersion point $p$. Choose a countably infinite closed discrete subset $A \subseteq X$ containing $p$; such a set [exists](results/collapsed-set.md). The **collapsed Erdős dispersion space** is the quotient $Y = X / A$ obtained by identifying all points of $A$ to a single point $q$, equipped with the quotient topology. Write $\pi : X \to Y$ for the quotient map.

## Description

The space is [T₁](t1.md), [perfectly normal](perfectly-normal.md), [paracompact](paracompact.md), [separable](separable.md) and [Baire](baire.md), and $q$ is a [dispersion point](has-dispersion-point.md). It is [not first countable](first-countable.md), [not σ-compact](sigma-compact.md), and has [cardinality continuum](cardinality-c.md).
