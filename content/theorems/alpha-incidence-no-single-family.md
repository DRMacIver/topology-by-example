---
name: 'No one hereditary family represents compact-incidence selection'
kind: general
concerns:
  properties: [alpha-1-5, alpha-1, countable, t2, almost-discrete, strongly-frechet-urysohn]
  operators: [countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Overlap.compact_not_one_family
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
For every hereditary family $\mathcal R$ of finite subsets of
$\mathbb N$ containing $\varnothing$, there is a countable
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md) space with
[$\alpha_{1.5}$](../properties/alpha-1-5.md) and without
[$\alpha_1$](../properties/alpha-1.md), whose
[countable power](../operators/countable-power.md) is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md),
on which exactly one of the following holds.

* [Compact-incidence selection](alpha-incidence-all-countable.md)
  holds at every point.
* The [test for $\mathcal R$](alpha-incidence-labels.md) holds
  at every point.

## Proof

*An infinite set with every finite subset allowed.* All arrays can
use labels in this set. Then the family test implies $\alpha_1$,
by applying it to the increasing finite unions of an arbitrary
sequence of converging sets. Use the
[example with compact-incidence selection but without $\alpha_1$](alpha-incidence-compact-not-one.md).

*No such infinite set.* As in the proof of the
[profile theorem](alpha-incidence-family-profiles.md),
$\mathcal R$ has rank at most some countable ordinal $\beta$.
Choose $\kappa=\omega^{\beta+1}$, a countable power strictly
above $\beta$. Take the
[example realising $\kappa$](alpha-incidence-critical-spectrum.md).
Compact-incidence selection fails at the point whose first failure
is $\kappa$. Every array admitting labels in $\mathcal R$ has
rank at most $\beta$, by pulling the ranking back to the
[nerve](alpha-incidence-nerve.md). Thus the family test holds
at every point. $\blacksquare$
