---
name: Left ray topology on $\omega_1$
aliases: ['left order topology on $\omega_1$']
cross_ids:
  pi-base: S000217
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨(⊥ : TopologyByExample.LeftRay)⟩"}
lean:
  type: TopologyByExample.LeftRay
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
references:
  - {source: steen-seebach-2e, locator: "Examples 49–50, p. 74", note: 'the left order topology on a linearly ordered set, defined alongside the right order topology; this space is its instance on $\omega_1$'}
forms:
  subject: the left ray topology on $\omega_1$
---
## Definition

Let $\omega_1$ be the set of countable ordinals with their usual order $<$. A set
$L \subseteq \omega_1$ is a *lower set* if $s < a$ and $a \in L$ imply $s \in L$. The **left ray
topology on $\omega_1$** is the topology on $\omega_1$ whose open sets are exactly the lower sets.
Unions and intersections of lower sets are lower sets, so this is a topology. Write $X$ for
$\omega_1$ with this topology.

Equivalently, [the open sets are $X$ itself and the rays $\{s : s < a\}$](results/open-sets.md),
$a \in \omega_1$ (the ray $\{s : s < 0\}$ being empty). In particular the sets
$\{s : s \le a\} = \{s : s < a + 1\}$ are open, and they form a base.

## Description

The space is [T₀](t0.md) but [not T₁](t1.md): the
[closure of a point $a$ is the final segment $\{s : s \ge a\}$](results/closure-of-point.md). It is
[completely normal](completely-normal.md), and hence normal, since
[completely normal spaces are normal](../../theorems/completely-normal-implies-normal.md). It is not
regular, since [regular T₀ spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md),
[Urysohn spaces are Hausdorff](../../theorems/urysohn-implies-t2.md) and
[Hausdorff spaces are T₁](../../theorems/t2-implies-t1.md). So complete normality does not give
regularity without a further separation axiom.

The space is [first countable](first-countable.md), every point having a smallest open
neighbourhood, and [separable](separable.md), the point $0$ being dense. It is
[sequentially compact](sequentially-compact.md): a sequence converges to every upper bound of its
terms, by the [description of convergence](results/convergence.md). It is
[weakly locally compact](weakly-locally-compact.md) but [not Lindelöf](lindelof.md), and so not
compact. So it is separable, first countable, sequentially compact and completely normal, but
neither regular nor Lindelöf.

[Any two nonempty open sets meet](results/open-sets-meet.md), and the closure of the point $0$ is
the whole space, so the space is [path connected](path-connected.md) and
[locally path connected](locally-path-connected.md).

The space is [the right order topology on $\omega_1$ with its order reversed](results/right-order-topology.md).
In that order $\omega_1$ has a greatest element and no least element, every nonempty subset has a
greatest element, and no countable subset is coinitial. The space is thus one of the
[right order topologies](../../families/right-order-topologies/index.md), though none of the six
spaces listed with them covers it: of those it is closest to the
[right order topology on the natural numbers in reverse order](../right-order-reverse-naturals/index.md), which is countable and Lindelöf but not countably compact, while this
space is uncountable, countably compact and not Lindelöf.
