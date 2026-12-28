---
name: Cardinality comparisons for a two-pole extension
kind: transfer
operator: two-pole-extension
clauses:
  - [~result.cardinality-aleph-one, arg1.cardinality-aleph-one]
  - [~arg1.cardinality-aleph-one, result.cardinality-aleph-one]
  - [~result.cardinality-c, arg1.cardinality-c]
  - [~arg1.cardinality-c, result.cardinality-c]
  - [~result.cardinality-2-to-c, arg1.cardinality-2-to-c]
  - [~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
  - [~arg1.cardinality-at-most-c, result.cardinality-at-most-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-less-than-c, arg1.cardinality-less-than-c]
  - [~arg1.cardinality-less-than-c, result.cardinality-less-than-c]
  - [~result.cardinality-less-than-2-to-c, arg1.cardinality-less-than-2-to-c]
  - [~arg1.cardinality-less-than-2-to-c, result.cardinality-less-than-2-to-c]
status: lean
lean: TopologyByExample.TwoPoleExtension.card_eq
lean_proof: >-
  ⟨(TopologyByExample.TwoPoleExtension.mk_eq_iff Cardinal.aleph0_lt_aleph_one).mp,
   (TopologyByExample.TwoPoleExtension.mk_eq_iff Cardinal.aleph0_lt_aleph_one).mpr,
   (TopologyByExample.TwoPoleExtension.mk_eq_iff Cardinal.aleph0_lt_continuum).mp,
   (TopologyByExample.TwoPoleExtension.mk_eq_iff Cardinal.aleph0_lt_continuum).mpr,
   (TopologyByExample.TwoPoleExtension.mk_eq_iff
     (Cardinal.aleph0_le_continuum.trans_lt (Cardinal.cantor _))).mp,
   (TopologyByExample.TwoPoleExtension.mk_eq_iff
     (Cardinal.aleph0_le_continuum.trans_lt (Cardinal.cantor _))).mpr,
   (TopologyByExample.TwoPoleExtension.mk_le_iff Cardinal.aleph0_le_continuum).mp,
   (TopologyByExample.TwoPoleExtension.mk_le_iff Cardinal.aleph0_le_continuum).mpr,
   (TopologyByExample.TwoPoleExtension.mk_le_iff
     (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor _).le)).mp,
   (TopologyByExample.TwoPoleExtension.mk_le_iff
     (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor _).le)).mpr,
   (TopologyByExample.TwoPoleExtension.mk_lt_iff Cardinal.aleph0_lt_continuum).mp,
   (TopologyByExample.TwoPoleExtension.mk_lt_iff Cardinal.aleph0_lt_continuum).mpr,
   (TopologyByExample.TwoPoleExtension.mk_lt_iff
     (Cardinal.aleph0_le_continuum.trans_lt (Cardinal.cantor _))).mp,
   (TopologyByExample.TwoPoleExtension.mk_lt_iff
     (Cardinal.aleph0_le_continuum.trans_lt (Cardinal.cantor _))).mpr⟩
---
## Statement

A space and its [two-pole extension](../operators/two-pole-extension.md)
have the same comparisons of cardinality with
[$\aleph_1$](../properties/cardinality-aleph-one.md),
[$\mathfrak c$](../properties/cardinality-c.md) and
[$2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

Adding two points leaves a finite set finite and preserves the
cardinality of every infinite set. Thus equality to any uncountable
cardinal, and both strict and non-strict bounds by it, are unchanged.
$\blacksquare$
