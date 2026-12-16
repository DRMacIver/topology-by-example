---
name: Rational sequence topology
aliases: []
cross_ids:
  steen-seebach: [65]
  pi-base: S000057
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RationalSequence
  module: TopologyByExample.Spaces.RealAndMetric.Bundle06
references:
  - {source: steen-seebach-2e, locator: "Example 65"}
forms:
  subject: the rational sequence topology
---
## Definition

The underlying set is $\mathbb{R}$. Write $P = \mathbb{R} \setminus \mathbb{Q}$
for the set of irrational numbers. To each irrational $x$ assign the sequence of
its dyadic approximations from below,
$$s_x(k) = \frac{\lfloor 2^k x \rfloor}{2^k}, \qquad k \in \mathbb{N},$$
a sequence of rationals with $x - 2^{-k} < s_x(k) < x$, so that $s_x(k) \to x$
in the Euclidean topology. A set $U \subseteq \mathbb{R}$ is *open* if for every
irrational $x \in U$ all but finitely many terms $s_x(k)$ lie in $U$. These sets
form a topology: the condition is preserved by unions, and by finite
intersections since finitely many tails of $s_x$ contain a common tail.

Every set of rationals is open, so each rational is isolated. For an irrational
$x$ and $n \in \mathbb{N}$ let
$$B(x, n) = \{x\} \cup \{s_x(k) : k \ge n\},$$
and for a rational $q$ let $B(q, n) = \{q\}$. Each $B(x, n)$ is open, since its
points other than $x$ are rational, and the sets $B(x, n)$, $n \in \mathbb{N}$,
form a neighbourhood base at $x$: an open set containing an irrational $x$
contains a tail $\{s_x(k) : k \ge n\}$, hence $B(x, n)$.

The rational sequence topology is often defined with an arbitrary sequence of
rationals converging to each irrational in place of $s_x$; the dyadic
approximations are one such choice.

## Description

The space is [first countable](first-countable.md), [separable](separable.md),
[Hausdorff](t2.md) and [weakly locally compact](weakly-locally-compact.md); its
topology is [finer than the Euclidean topology](results/finer-than-euclidean.md),
and it is [locally compact](results/locally-compact.md) and
[totally separated](totally-separated.md), and so zero-dimensional, since
[totally separated spaces are totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md)
and
[weakly locally compact, totally disconnected Hausdorff spaces are zero-dimensional](../../theorems/t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional.md).
The irrationals form a
[closed discrete set of cardinality $\mathfrak{c}$](results/irrationals-closed-discrete.md),
so the space [does not have countable extent](../../theorems/closed-discrete-continuum-implies-not-countable-extent.md). Hence it is
not Lindelöf, since
[Lindelöf spaces have countable extent](../../theorems/lindelof-implies-countable-extent.md),
and not countably compact, since
[countably compact spaces are limit point compact](../../theorems/countably-compact-implies-limit-point-compact.md)
and [limit point compact spaces have countable extent](../../theorems/limit-point-compact-implies-countable-extent.md).
Being separable and not Lindelöf, it is not second countable, since
[second countable spaces are Lindelöf](../../theorems/second-countable-implies-lindelof.md),
and so not metrizable, since
[separable metrizable spaces are second countable](../../theorems/separable-metrizable-implies-second-countable.md).
So a separable, first countable, weakly locally compact Hausdorff space need not be
Lindelöf or countably compact. The space is also
[not normal](../../theorems/jones-lemma-implies-not-normal.md), and
[every compact subset contains only finitely many irrationals](results/compact-sets-finitely-many-irrationals.md).
