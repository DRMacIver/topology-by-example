---
name: "Knaster–Kuratowski quotient fan over the Boolean function space $C_p(2^\\omega,2)$"
construction:
  operator: knaster-quotient
  args: [cp-bool-cantor]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.KnasterQuotient.nonempty_space}
lean:
  type: "TopologyByExample.KnasterQuotient.Space (TopologyByExample.PointwiseFunctionSpace (ℕ → Bool) Bool)"
  module: TopologyByExample.Spaces.MixedOperatorSpaces
forms:
  subject: "the Knaster–Kuratowski quotient fan over the Boolean function space $C_p(2^\\omega,2)$"
---
## Definition

Let $X$ be the [Boolean function space $C_p(2^\omega,2)$](../cp-bool-cantor/index.md). The space is the [Knaster–Kuratowski quotient fan](../../operators/knaster-quotient.md) $Q_K(X)$ over $X$.

## Description

The space $X$ is [countable](../cp-bool-cantor/countable.md) and [regular](../../theorems/pointwise-function-space-regular.md), and it is [not sequential](../cp-bool-cantor/sequential.md). As $X$ is countable, regular and Hausdorff, the quotient fan is [a normal $T_1$ space and Lindelöf](../../theorems/knaster-quotient-sigma-compact.md), and hence [paracompact](../../theorems/regular-lindelof-implies-paracompact.md). It is [separable](../../theorems/knaster-quotient-density.md), because [$X$ is](../../theorems/countable-implies-separable.md). It is [countably tight](../../theorems/knaster-quotient-tightness.md), because the countable space $X$ is, but it is [not sequential](../../theorems/knaster-quotient-section.md), because $X$ is not.

The countable regular space $X$ is Lindelöf and hence [normal](../../theorems/regular-lindelof-implies-normal.md). So it is completely regular, and as a countable space it is [zero-dimensional](../../theorems/completely-regular-less-than-continuum-implies-zero-dimensional.md). As it is Hausdorff, it is totally disconnected. Hence the quotient fan is connected and has a [dispersion point](../../theorems/knaster-quotient-dispersion.md). By Urysohn's lemma this connected normal $T_1$ space has at least $\mathfrak c$ points, and as it has [at most $\mathfrak c$ points](../../theorems/knaster-quotient-size.md), its cardinality is $\mathfrak c$. [Spaces with a dispersion point are biconnected](../../theorems/dispersion-point-implies-biconnected.md), and [σ-compact normal Hausdorff biconnected spaces have at most one point](../../theorems/sigma-compact-t2-normal-biconnected-implies-subsingleton.md), so the quotient fan is not σ-compact. Every path in it is [constant](../../theorems/t1-dispersion-point-implies-totally-path-disconnected.md). The quotient fan is [a countable union of nowhere dense sets](../../theorems/knaster-quotient-meagre.md), since $X$ is: it has [no isolated points](../cp-bool-cantor/has-isolated-point.md), and [countable $T_1$ spaces without isolated points are meagre](../../theorems/countable-t1-second-category-implies-isolated-point.md). So the quotient fan is not a Baire space, and hence [not scattered](../../theorems/scattered-implies-baire.md). Therefore it is [not locally connected](../../theorems/t0-normal-dispersion-point-locally-connected-implies-scattered.md).
