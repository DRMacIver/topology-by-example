---
name: Cantor-tree Mrówka space on a Q-set
construction: base
requires: [martins-axiom-sigma-centred, ~ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.MrowkaDevelop.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch
  module: TopologyByExample.Spaces.MrowkaDevelop
forms:
  subject: the Cantor-tree Mrówka space on a Q-set
---
## Definition

Assume [Martin’s axiom for $\sigma$-centred posets](../../axioms/martins-axiom-sigma-centred.md)
and the negation of [the continuum hypothesis](../../axioms/ch.md).
Fix $Q\subseteq 2^\omega$ of cardinality $\aleph_1$. By the
[relative $G_\delta$ theorem](../../theorems/cantor-subsets-relative-gdelta.md),
$Q$ is a *Q-set*, meaning that every subset of $Q$ is a $G_\delta$
in $Q$ with the relative Cantor topology.

The Mrówka space $X=2^{<\omega}\sqcup Q$ has the finite binary strings
as isolated points, called *nodes*. Each $q\in Q$ gives a *tip*, with
basic neighbourhoods
$$
N(q,k)=\{q\}\cup\{q\upharpoonright n:n\ge k\},\qquad k\in\mathbb N.
$$
Here $q\upharpoonright n$ denotes the first $n$ bits of $q$. These
neighbourhoods decrease with $k$ and meet the other branches only
in isolated nodes. In particular, the tips are a closed discrete
subspace in this topology.

## Description

This [Hausdorff](t2.md) space is
[weakly locally compact](weakly-locally-compact.md), hence
[regular](../../theorems/t2-weakly-locally-compact-implies-regular.md)
and [locally relatively compact](../../theorems/regular-weakly-locally-compact-implies-locally-relatively-compact.md).
It is [developable](developable.md), so
[subparacompact](../../theorems/developable-implies-subparacompact.md)
and [submetacompact](../../theorems/subparacompact-implies-submetacompact.md).

The Q-set property gives [complete normality](completely-normal.md).
Since $X$ is [normal](../../theorems/completely-normal-implies-normal.md)
and has [finite Cantor–Bendixson rank](finite-cantor-bendixson-rank.md),
it is [countably paracompact](../../theorems/normal-finite-cantor-bendixson-rank-implies-countably-paracompact.md).
It is [not paracompact](paracompact.md), so it cannot be
[strongly paracompact](../../theorems/strongly-paracompact-implies-paracompact.md).

See also its [one-point compactification](../mrowka-qset-compact/index.md).
