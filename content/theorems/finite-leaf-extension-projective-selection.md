---
name: Projective covering properties of the private sequence extension
kind: transfer
operator: finite-leaf-extension
clauses:
  - [~result.projectively-sigma-compact, arg1.projectively-sigma-compact]
  - [~arg1.projectively-sigma-compact, ~result.countable-extent, result.projectively-sigma-compact]
  - [~result.projectively-menger, arg1.projectively-menger]
  - [~arg1.projectively-menger, ~result.countable-extent, result.projectively-menger]
  - [~result.projectively-hurewicz, arg1.projectively-hurewicz]
  - [~arg1.projectively-hurewicz, ~result.countable-extent, result.projectively-hurewicz]
  - [~result.projectively-rothberger, arg1.projectively-rothberger]
  - [~arg1.projectively-rothberger, ~result.countable-extent, result.projectively-rothberger]
  - [~result.projectively-gamma, arg1.projectively-gamma]
  - [~arg1.projectively-gamma, ~result.countable-extent, result.projectively-gamma]
  - [~result.projectively-sigma-compact, result.countable-extent]
  - [~result.projectively-menger, ~result.closed-discrete-continuum]
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.FiniteLeafExtension.sections X).reflect h,
  fun h he ↦ (TopologyByExample.FiniteLeafExtension.sections X).lift TopologyByExample.Projectively.sigmaCompact_stable h he,
  fun h ↦ (TopologyByExample.FiniteLeafExtension.sections X).reflect h,
  fun h he ↦ (TopologyByExample.FiniteLeafExtension.sections X).lift TopologyByExample.Projectively.menger_stable h he,
  fun h ↦ (TopologyByExample.FiniteLeafExtension.sections X).reflect h,
  fun h he ↦ (TopologyByExample.FiniteLeafExtension.sections X).lift TopologyByExample.Projectively.hurewicz_stable h he,
  fun h ↦ (TopologyByExample.FiniteLeafExtension.sections X).reflect h,
  fun h he ↦ (TopologyByExample.FiniteLeafExtension.sections X).lift TopologyByExample.Projectively.rothberger_stable h he,
  fun h ↦ (TopologyByExample.FiniteLeafExtension.sections X).reflect h,
  fun h he ↦ (TopologyByExample.FiniteLeafExtension.sections X).lift TopologyByExample.Projectively.gamma_stable h he,
  fun h ↦ ((TopologyByExample.FiniteLeafExtension.sections X).sigmaCompact_iff.mp h).2,
  (TopologyByExample.FiniteLeafExtension.sections X).no_closed_discrete_continuum⟩
status: lean
lean: TopologyByExample.Projectively.IsolatedRetraction.iff_discrete
---
## Statement

Consider the [private sequence extension](../operators/finite-leaf-extension.md) $E=L(X)$.
Each of the [five projective covering properties](projective-selection-continuous-images.md)
passes from $E$ to $X$ and to every closed discrete subspace of $E$.
If $E$ has [countable extent](../properties/countable-extent.md),
each passes from $X$ to $E$.

For four properties there is an exact criterion. In each case $E$ has
the property if and only if $X$ has it and every closed discrete $A\subseteq E$
satisfies the indicated restriction.

* [Projective σ-compactness](projectively-sigma-compact-discrete-implies-countable.md) requires $A$ countable.
* [Projective Menger](projectively-menger-discrete-threshold.md) requires $|A|<\mathfrak d$.
* [Projective Hurewicz](projectively-hurewicz-discrete-threshold.md) requires $|A|<\mathfrak b$.
* [Projective Rothberger](projectively-rothberger-discrete-threshold.md) requires $|A|<\operatorname{cov}(\mathcal M)$.

In particular a projectively Menger $E$ has no
[closed discrete subspace of size continuum](../properties/closed-discrete-continuum.md).

## Proof

Use the natural projection with the original copy of $X$ as a continuous
section. Its complement consists of isolated points. For a section through
closed isolated points take the first point $d(x,0)$ of each row. Thus the results on
[closed discrete subspaces](projective-closed-discrete-isolated.md)
and [countable extent](projective-countable-extent-isolated.md) apply.

For the four exact criteria, combine the
[closed discrete test](projective-discrete-criterion-isolated.md)
with the corresponding result for discrete spaces linked above.
A projectively Menger discrete space has
[cardinality less than the continuum](projectively-menger-discrete-implies-cardinality-less-than-c.md). $\blacksquare$
