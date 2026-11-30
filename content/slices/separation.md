---
name: "Separation axioms"
properties: [t0, t1, t2, urysohn, regular, completely-regular, normal, completely-normal, perfectly-normal]
base_spaces: [one-point-space, omega-one, rational-sequence-compactification, rational-sequence-topology, mysior-space, k-topology, non-urysohn-space, cofinite-naturals, sierpinski-space, indiscrete-pair]
top_space: one-point-space
order: 4
in_progress: true
lean_name: S4
chains:
  - [perfectly-normal-implies-completely-normal, completely-normal-implies-normal,
     normal-r0-implies-completely-regular, perfectly-normal-implies-r0]
  - [regular-implies-r0, normal-r0-implies-completely-regular]
  - [t1-implies-r0, normal-r0-implies-completely-regular, completely-regular-implies-regular]
lean:
  module: TopologyByExample.Slices.S4.Complete
  correctness: TopologyByExample.Slices.S4.solve_correct_library
  completeness: TopologyByExample.Slices.S4.exists_topCat_realises_iff_consistent
  count: TopologyByExample.Slices.S4.ncard_setOf_realisable
---
This study considers nine separation properties together:
[T₀](../properties/t0.md), [T₁](../properties/t1.md),
[Hausdorff](../properties/t2.md), [Urysohn](../properties/urysohn.md),
[regular](../properties/regular.md),
[completely regular](../properties/completely-regular.md),
[normal](../properties/normal.md),
[completely normal](../properties/completely-normal.md) and
[perfectly normal](../properties/perfectly-normal.md). The study determines which of the $2^9 = 512$ combinations of these
properties occur in a topological space.

## The implications

Seven implications hold directly:
[T₁ spaces are T₀](../theorems/t1-implies-t0.md),
[Hausdorff spaces are T₁](../theorems/t2-implies-t1.md),
[Urysohn spaces are Hausdorff](../theorems/urysohn-implies-t2.md),
[completely regular spaces are regular](../theorems/completely-regular-implies-regular.md),
[completely normal spaces are normal](../theorems/completely-normal-implies-normal.md),
[perfectly normal spaces are completely normal](../theorems/perfectly-normal-implies-completely-normal.md),
and [regular T₀ spaces are Urysohn](../theorems/t0-regular-implies-urysohn.md).

Three more pass through the property [R₀](../properties/r0.md) and Urysohn's
lemma, that
[normal R₀ spaces are completely regular](../theorems/normal-r0-implies-completely-regular.md):

- a regular normal space is completely regular, since
  [regular spaces are R₀](../theorems/regular-implies-r0.md);
- a T₁ normal space is regular, since
  [T₁ spaces are R₀](../theorems/t1-implies-r0.md) and completely regular spaces
  are regular;
- a perfectly normal space is completely regular, since it is completely normal,
  hence normal, and [perfectly normal spaces are R₀](../theorems/perfectly-normal-implies-r0.md).

Every other implication among the nine properties follows from these ten.
Exactly 19 of the 512 combinations occur: precisely those that violate none of
them. Every other combination is ruled out by one of the ten, and each of the 19
is realised by a space built from the examples below. Nothing beyond ZFC is
needed.

## The examples

Each of the nine properties holds of a disjoint sum exactly when it holds of
both summands (see the [sum](../operators/sum.md) construction). Hence if two
combinations occur, so does the combination in which a property holds exactly
when it holds in both, and every combination that occurs is obtained in this
way from the combinations of the following ten spaces:

- the [one-point space](../spaces/one-point-space/index.md), which has all nine
  properties;
- the [first uncountable ordinal](../spaces/omega-one/index.md): completely
  normal, and so each of the other properties, but not perfectly normal;
- the [one-point compactification of the rational sequence topology](../spaces/rational-sequence-compactification/index.md):
  normal and completely regular, and so T₀, T₁, Hausdorff, Urysohn and regular,
  but not completely normal and not perfectly normal;
- the [rational sequence topology](../spaces/rational-sequence-topology/index.md):
  T₀, T₁, Hausdorff, Urysohn, regular and completely regular, but not normal,
  not completely normal and not perfectly normal;
- [Mysior's space](../spaces/mysior-space/index.md): T₀, T₁, Hausdorff, Urysohn
  and regular, but not completely regular, normal, completely normal or
  perfectly normal;
- the [K-topology on the real line](../spaces/k-topology/index.md): T₀, T₁,
  Hausdorff and Urysohn, but none of the other five;
- [a countable Hausdorff space that is not Urysohn](../spaces/non-urysohn-space/index.md):
  T₀, T₁ and Hausdorff, but none of the other six;
- the [cofinite topology on the natural numbers](../spaces/cofinite-naturals/index.md):
  T₀ and T₁, but none of the other seven;
- [Sierpiński space](../spaces/sierpinski-space/index.md): T₀, normal and
  completely normal, but not T₁, Hausdorff, Urysohn, regular, completely
  regular or perfectly normal;
- the [two-point indiscrete space](../spaces/indiscrete-pair/index.md): regular,
  completely regular, normal, completely normal and perfectly normal, but not
  T₀, T₁, Hausdorff or Urysohn.

Each space page proves the values stated for it. None of the ten can be
omitted: the one-point space is the only one with all nine properties, and none
of the other nine is obtained from the combinations of the remaining spaces in
this way.
