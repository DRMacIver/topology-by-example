---
name: A right-ray refinement of a set of reals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CodedRightRay.Space
  module: TopologyByExample.Spaces.CodedRightRay
forms:
  subject: the right-ray refinement of a set of reals
---
## Definition

Fix an injection $q:\omega_1\to\mathbb R$. Choose $p<\omega_1$
such that every open neighbourhood of $q(p)$ contains uncountably
many points of $q(\omega_1)$. This is possible since the members
of a countable real base meeting $q(\omega_1)$ in countable sets
together account for only countably many points of $q(\omega_1)$.

On $\omega_1$ put $T_\alpha=\{p\}\cup[\alpha,\omega_1)$ for
$\alpha<\omega_1$. Take as a base the sets
$$
T_\alpha\cap q^{-1}(V)
$$
for open $V\subseteq\mathbb R$. These sets cover the space and
are closed under finite nonempty intersections, since the tails
are nested.

## Description

The tails make [tightness at $p$ uncountable](countable-tightness.md)
and [prevent local separability](locally-separable.md).
The [countable power is Lindelöf](powerfully-lindelof.md), so
the space is [$\omega$-Lindelöf](../../theorems/powerfully-lindelof-implies-omega-lindelof.md).

If [$\mathfrak p=\mathfrak c$](../../axioms/pseudo-intersection-number-continuum.md)
and [CH](../../axioms/ch.md) fails, its
[cardinality $\aleph_1$](cardinality-aleph-one.md) is
[less than $\mathfrak c$](../../theorems/not-ch-cardinality-aleph-one-implies-cardinality-less-than-c.md).
Then the space is a [$\gamma$-space](../../theorems/pseudo-intersection-number-continuum-small-omega-lindelof-implies-gamma-space.md)
and, by [submetrizability](submetrizable.md), a
[Q-space](../../theorems/p-eq-c-submetrizable-small-imply-every-subset-gdelta.md).
Yet [every zero-dimensional subspace is countable](countable-dimensional.md).
