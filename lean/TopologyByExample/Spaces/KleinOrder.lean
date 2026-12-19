/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart12

/-!
# An aspherical sixteen-point order with torsion in homology

Take the product of the eight-point and four-point circles and identify
opposite points of the first circle while reflecting the second circle.
The quotient projection is a covering, so the quotient is aspherical.
A chain contraction leaves an integral boundary with coefficient two.

The covering argument, quotient map and tree are adapted from
`FiniteT0FullAsphericalCertCovering`, `FiniteT0FullAsphericalCertExamples` and
`FiniteT0FullPi1CertKleinQuotient`. The chain data come from `FiniteT0FastKlein`.

This file was written by Codex (OpenAI's AI model) using work by Claude
(Anthropic's AI model), both working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.KleinOrder

open FinitePoset hiding ofLimbs
open FinitePoset.Pi1Cert.Examples

/-- The lower sets of the sixteen points in the quotient. -/
def code : Code :=
  ⟨[1, 2, 4, 8, 19, 35, 76, 140, 261, 522, 1029, 2058, 4959, 9135, 19567, 35999],
    by decide +kernel⟩

private def tree : Pi1Cert.TreeData :=
  ⟨0, [0, 4, 8, 12, 0, 0, 12, 13, 0, 12, 0, 14, 0, 0, 0, 0],
    [0, 2, 2, 2, 1, 1, 2, 2, 1, 2, 1, 2, 1, 1, 1, 1]⟩

/-- A spanning tree joins all sixteen points. -/
theorem pathConnected : PathConnectedSpace code.Space :=
  Pi1Cert.pathConnectedSpace tree (by decide +kernel)

private theorem openUpper {X : Type} [PartialOrder X] [TopologicalSpace X]
    [Topology.IsUpperSet X] (x : X) : IsOpen (Ici x) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

/-- Over a minimal neighbourhood the sheets are the upper sets of the points
in the fibre. Unique lifting downwards makes these sheets disjoint. -/
private theorem orderCover {X Y : Type} [PartialOrder X] [PartialOrder Y]
    [TopologicalSpace X] [TopologicalSpace Y] [Topology.IsUpperSet X] [Topology.IsUpperSet Y]
    (p : X → Y) (hs : Function.Surjective p) (hm : ∀ x y, x ≤ y → p x ≤ p y)
    (hr : ∀ a x y, a ≤ x → a ≤ y → p x ≤ p y → x ≤ y)
    (hu : ∀ a c, p a ≤ c → ∃ x, a ≤ x ∧ p x = c)
    (hi : ∀ a x y, x ≤ a → y ≤ a → p x = p y → x = y)
    (hd : ∀ a c, c ≤ p a → ∃ x, x ≤ a ∧ p x = c) : IsCoveringMap p := by
  intro b
  obtain ⟨x, hx⟩ := hs b
  have : Nonempty (Y → X) := ⟨fun _ ↦ x⟩
  have : DiscreteTopology (p ⁻¹' {b}) := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun i ↦ ?_
    have he : ({i} : Set (p ⁻¹' {b})) = Subtype.val ⁻¹' Ici i.val := by
      ext j
      simp only [mem_singleton_iff, mem_preimage, mem_Ici]
      exact ⟨fun h ↦ h ▸ le_rfl, fun h ↦ Subtype.ext
        (hi j.val _ _ le_rfl h (j.property.trans i.property.symm))⟩
    rw [he]
    exact (openUpper _).preimage continuous_subtypeVal
  have : Nonempty (p ⁻¹' {b}) := ⟨⟨x, hx⟩⟩
  refine IsEvenlyCovered.of_trivialization (t := (openUpper b).trivializationDiscrete
    (fun i : p ⁻¹' {b} ↦ Ici i.val) (Ici b) ?_ ?_ ?_ ?_ ?_) (show b ∈ Ici b from le_rfl)
  · intro i W hW
    have he : p i.val = b := i.property
    rw [Topology.IsUpperSet.isOpen_iff_isUpperSet, Topology.IsUpperSet.isOpen_iff_isUpperSet]
    constructor
    · rintro hU x y hxy ⟨hx, hix⟩
      exact ⟨hU (hm x y hxy) hx, hix.trans hxy⟩
    · intro h c c' hcc' hc
      have hbc : p i.val ≤ c := by rw [he]; exact hW hc
      obtain ⟨x, hix, rfl⟩ := hu i.val _ hbc
      obtain ⟨y, hiy, rfl⟩ := hu i.val _ (hbc.trans hcc')
      exact (h (hr i.val _ _ hix hiy hcc') ⟨hc, hix⟩).1
  · intro i x hx y hy he
    exact le_antisymm (hr i.val _ _ hx hy he.le) (hr i.val _ _ hy hx he.ge)
  · intro i c hc
    exact hu i.val c (by rw [show p i.val = b from i.property]; exact hc)
  · intro i j hij
    refine Set.disjoint_left.mpr fun z hi' hj ↦ hij (Subtype.ext ?_)
    exact hi z _ _ hi' hj (i.property.trans j.property.symm)
  · intro c hc
    obtain ⟨x, hxc, hx⟩ := hd c b hc
    exact mem_iUnion.mpr ⟨⟨x, hx⟩, hxc⟩

private def circle8 : Code := ⟨[1, 2, 4, 8, 19, 38, 76, 137], by decide +kernel⟩

private def projection (p : circle8.Space × circle4Code.Space) : code.Space :=
  let table := [0, 1, 4, 5, 2, 3, 6, 7, 0, 1, 5, 4, 2, 3, 7, 6, 8, 9, 12, 13, 10, 11,
    14, 15, 8, 9, 13, 12, 10, 11, 15, 14]
  ⟨table.getD (4 * p.1.val + p.2.val) 0 % 16, Nat.mod_lt _ (by decide)⟩

private theorem onto : Function.Surjective projection := by decide +kernel

private theorem covering : IsCoveringMap projection := by
  apply orderCover projection onto <;> decide +kernel

/-- Higher homotopy vanishes upstairs and the covering induces isomorphisms
on all the higher homotopy groups. -/
theorem asph : AsphericalSpace code.Space := by
  have : Nonempty circle8.Space := ⟨⟨0, by decide⟩⟩
  have := circle4_pathConnectedSpace
  have ha : AsphericalSpace (circle8.Space × circle4Code.Space) :=
    CWComplexes.prod_aspherical_iff.mpr
      ⟨asphericalSpace_of_heightAtMostOne (by decide +kernel),
        asphericalSpace_of_heightAtMostOne (by decide +kernel)⟩
  refine ⟨fun b n hn ↦ ?_⟩
  obtain ⟨x, rfl⟩ := onto b
  have := ha.out x n hn
  exact (CWComplexes.coveringHomotopyGroupEquiv covering x hn).symm.injective.subsingleton

open FinitePoset.HomologyCert

/-- Level 0: the chains with 0 points. -/
private def lv0 : FLevel where
  nl := 1
  mt := 0
  ft := 0
  hoff := 0x100000000
  hent := 0x2000c
  kh := 1
  kφ := 0
  frees := []
  pairs := []
  bcells := []

/-- Level 1: the chains with 1 point. -/
private def lv1 : FLevel where
  nl := 0x10
  mt := 0x8000400020001000080004000200010000800040002000100008000400020001
  ft := 0
  hoff := ofLimbs [
    0x900000008000000050000000400000003000000020000000100000000,
    0x18000000160000001400000014000000110000000e0000000d0000000c,
    0x1a]
  hent := ofLimbs [
    0x1001c00020018000100100001001400010013000100120001001100010010,
    0x200200001001000010017000100160001001d000200180001001000010015,
    0x2002000010010000200180001001000010027000200200001001000010026,
    0x2002c00010014]
  kh := 3
  kφ := 0
  frees := []
  pairs := []
  bcells := []

/-- Level 2: the chains with 2 points. -/
private def lv2 : FLevel where
  nl := 0x30
  mt := ofLimbs [
    0x808080204040401020802020104010100880084004800440022002100120011,
    0x2200210020802020200820042002200112001100104010101008100410021001,
    0x8800840080808010800880048002800148004400404040204008400440024001]
  ft := ofLimbs [
    0x7000300070002000600030006000200050001000500000004000100040000,
    0xb0003000b0001000a0002000a000000090003000900010008000200080000,
    0xc0009000c0008000c0006000c0004000c0003000c0002000c0001000c0000,
    0xd0009000d0008000d0007000d0005000d0003000d0002000d0001000d0000,
    0xe000b000e000a000e0006000e0005000e0003000e0002000e0001000e0000,
    0xf000b000f000a000f0007000f0004000f0003000f0002000f0001000f0000]
  hoff := ofLimbs [
    0xf0000000a000000090000000800000003000000020000000100000000,
    0x1f00000016000000150000001400000013000000120000001100000010,
    0x2400000024000000240000002400000024000000240000002400000024,
    0x2e0000002c0000002c0000002c0000002c000000280000002400000024,
    0x40000000400000003e0000003c00000038000000380000003000000030,
    0x680000006400000058000000580000004a000000440000004200000040,
    0x74]
  hent := ofLimbs [
    0x2000f0001000e000200090001000700020006000200080002000100020000,
    0x2000b0001000d0002000c0002000a00020005000100040002000300020002,
    0x1000700020006000200150002001400020007000200060002000500020004,
    0x100020002001600010011000200100002000f0001000e0002000900010008,
    0x2000f0001000e000100070002000600020017000100130002001200020003,
    0x2000f000100070002000c000100040001000d0002000c0002000500010004,
    0x10011000200100002000f0001000e00020009000100080001000700020006,
    0x2001200010002000200100001000800010013000200120002000300010002,
    0x1001800020015000100140002000000010019000200010001001800020000,
    0x1000c0002000b0001000a0001000500020004000200000001001d0002001c,
    0x1001d0002001c0001001b0002001a0001001800020015000100140002000d,
    0x20015000100140002000d0001000c0001000a000100050002000400020000,
    0x2001c0001001800010014000200000001001d0002001c0002001a00010018,
    0x100100001000f0002000e0001000900020008000200070001000600020001,
    0x2001e000100190001001600020011]
  kh := 0xe
  kφ := 1
  frees := [
    ⟨[(16, 1), (18, -1), (32, -1), (34, 1)],
     0x2c2c0000a000,
     ofLimbs [
       0x2000000020000000000000000000000000000000000000000000000000000,
       0x0,
       0x20000000200020000000000000000000200000002000200000000]⟩]
  pairs := [
    (-2, ⟨[(16, 1), (19, -1), (24, -1), (27, 1)],
      0x88028a004088,
      ofLimbs [
        0x200000000000000000000000000020000000000000002000000000000,
        0x2000000000000000200000002000000000000000000000000000000000000,
        0x1000000000000000200000000000000000000000000000000000000020000]⟩)]
  bcells := []

/-- Level 3: the chains with 3 points. -/
private def lv3 : FLevel where
  nl := 0x20
  mt := ofLimbs [
    0x2208220221042101208820842022202112081202110411011048104410121011,
    0x8808880284048401808880848012801148084802440444014048404440224021]
  ft := ofLimbs [
    0x9001600100008001500130005001500120004001400110001001400100000,
    0x1a0006001c00190003001c0018000200170013000b00170011000a00160012,
    0x1f001b000b001f0019000a001e001a0009001e00180008001d001b0007001d,
    0xd00260020000c002500230005002500220004002400210003002400200002,
    0x2a0006002c00290001002c0028000000270023000f00270021000e00260022,
    0x2f002b000f002f0029000e002e002a000d002e0028000c002d002b0007002d]
  hoff := 0
  hent := 0
  kh := 0
  kφ := 1
  frees := []
  pairs := []
  bcells := [
    ⟨[(0, 1), (1, -1), (2, 1), (3, -1), (4, 1), (5, -1), (6, 1), (7, -1), (8, -1),
      (9, 1), (10, -1), (11, 1), (12, -1), (13, 1), (14, -1), (15, 1), (16, 1),
      (17, -1), (18, -1), (19, 1), (20, -1), (21, 1), (22, 1), (23, -1), (24, -1),
      (25, 1), (26, 1), (27, -1), (28, 1), (29, -1), (30, -1), (31, 1)],
     0x80000000,
     ofLimbs [
       0x0,
       0x2000000000000000000000000000000000000000000000000000000000000]⟩]

/-- The certificate. -/
private def cert : FCert := ⟨8, [lv0, lv1, lv2, lv3]⟩

/-- The integral chain complex has a summand with differential multiplication by two. -/
theorem homology : ¬TorsionFreeHomologySpace code.Space := by
  have ok : cert.ok code = true := by decide +kernel
  have low : lall Block.lowOK (cert.toCert code).blocks = true := by decide +kernel
  have h := HomologyValues.agrees_ofCert (FCert.sound ok) low
  intro ht
  have hf : (HomologyValues.ofCert (cert.toCert code)).torsionFreeHomology = false := by
    decide +kernel
  exact Bool.false_ne_true (hf.symm.trans (h.torsionFreeHomology.mp ht))

end TopologyByExample.KleinOrder
