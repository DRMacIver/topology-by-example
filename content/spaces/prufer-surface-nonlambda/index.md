---
name: 'Prüfer surface on a set of size continuum which is not a $\lambda$-set'
aliases: [Prüfer surface on the Cantor set]
family: prufer-surfaces
hypothesis: [continuum, not-lambda]
order: 3
witness:
  A: TopologyByExample.Pruefer.cantorCopy Set.univ
witness_proofs:
  continuum: TopologyByExample.Pruefer.fullCantor_profile.1
  not-lambda: TopologyByExample.Pruefer.fullCantor_profile.2
example: the middle-thirds Cantor set
example_name: the Prüfer surface on the Cantor set
construction: base
lean:
  module: TopologyByExample.Spaces.PrueferExamples
forms:
  subject: 'a Prüfer surface on a set of size continuum which is not a $\lambda$-set'
---
## Definition

Take the [partially Prüferised half-plane](../../families/prufer-surfaces/index.md)
$P_A$ for a set $A\subseteq\mathbb R$ of size $\mathfrak c$ with a
countable subset that is not relatively $G_\delta$. For example, the
middle-thirds Cantor set is homeomorphic to the space of binary
sequences, which [fails the $\lambda$-set condition](../../theorems/cantor-not-lambda.md).

## Description

The surface has a [closed discrete subset of size continuum](../../families/prufer-surfaces/values/closed-discrete-continuum.md),
one point on each boundary line. It is
[not pseudonormal](../../families/prufer-surfaces/values/not-pseudonormal.md).
