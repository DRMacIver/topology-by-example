/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Geometry.Manifold.Instances.Sphere
public import Mathlib.Topology.ExtremallyDisconnected
public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer001
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer013
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CombCylinderFixedPoint
public import TopologyByExample.Spaces.RationalAffinePlaneHomeomorphisms
public import TopologyByExample.Spaces.SparseTwin025
public import TopologyByExample.Spaces.SparseTwin037
import all TopologyByExample.Spaces.SparseTwin025
import all TopologyByExample.Spaces.SparseTwin037
public import TopologyByExample.Spaces.RealDirectSum
public import TopologyByExample.Spaces.RealDirectSumCountability
public import TopologyByExample.Spaces.SparseTwin055
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.ScottArensBernsteinSpace
public import TopologyByExample.Spaces.SolomonVariant
public import TopologyByExample.Spaces.StationaryGraphQuotients
public import TopologyByExample.Spaces.SwingleProfiles
public import TopologyByExample.Theorems.SparseTwin034
public import TopologyByExample.Theorems.SparseTwin032
public import TopologyByExample.Theorems.SparseTwin042
public import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.Consolidated.GeneralLayer002
public import TopologyByExample.Theorems.Consolidated.Sweep30
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.LinearHomeomorphisms
public import TopologyByExample.Theorems.PolishSpacesDimDecomp
public import TopologyByExample.Theorems.SparseTwin091
public import TopologyByExample.Theorems.StronglyLocallyHomogeneousCdh
import all TopologyByExample.Spaces.RSWPol

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedRS`

Consolidated from 54 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: ScatteredIntervalProperties.lean
section _Consolidated_001

/-!
# The scattered product of an interval and the countable ordinals

The base level is discrete and open. Every sequence has a subsequence converging at a
level above all its terms. Compact subsets have horizontal projections with empty interior.
The last assertion also applies to the extension by a natural tail.

OpenAI Codex (GPT-6) wrote this formalization under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.ScatteredOmegaOneInterval
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.ScatteredIntervalProperties

/-- The isolated bottom points must all occur in every dense set. -/
theorem not_separable : ¬ PartialMatchScatteredOmegaOneIntervalHasSeparable := by
  rintro ⟨D, hD, hdense⟩
  have covers (t : unitInterval) : (⟨t, ⊥⟩ : ScatteredOmegaOneInterval) ∈ D := by
    have hopen := isOpen_singleton_union_lt t ⊥
    simp only [not_lt_bot, ofPred_false, union_empty] at hopen
    obtain ⟨p, hpD, hp⟩ := hdense.exists_mem_open hopen (singleton_nonempty _)
    simpa only [mem_singleton_iff.mp hp] using hpD
  have hall : ScatteredOmegaOneInterval.coord '' D = univ :=
    eq_univ_of_forall fun t ↦ ⟨_, covers t, rfl⟩
  have count := hD.image ScatteredOmegaOneInterval.coord
  rw [hall, countable_univ_iff, ← Cardinal.mk_le_aleph0_iff, Cardinal.mk_unitInterval] at count
  exact Cardinal.aleph0_lt_continuum.not_ge count

/-- Extract a convergent horizontal subsequence and lift its limit above all levels. -/
theorem sequentially_compact : PartialMatchScatteredOmegaOneIntervalHasSequentiallyCompact := by
  constructor
  intro x _
  obtain ⟨t, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq fun n ↦ (x n).coord
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (countable_range fun n ↦ (x n).level)
  refine ⟨⟨t, Order.succ α⟩, mem_univ _, φ, hφ, tendsto_nhds.mpr ?_⟩
  intro U hU hpoint
  obtain ⟨V, hV, htV, hVU⟩ :=
    (isOpen_iff.mp hU).2 t _ hpoint (bot_le.trans_lt (Order.lt_succ α))
  have hnear : ∀ᶠ n in atTop, (x (φ n)).coord ∈ V := ht (hV.mem_nhds htV)
  exact hnear.mono fun n hn ↦
    hVU _ hn _ ((hα (mem_range_self (φ n))).trans_lt (Order.lt_succ α))

/-- A continuous image of a compact subset of a scattered space cannot contain a
nonempty open subset of the unit interval. -/
private theorem no_open_image {X : Type} [TopologicalSpace X] [ScatteredSpace X]
    {K : Set X} (hK : IsCompact K) {f : X → unitInterval} (hf : Continuous f)
    {V : Set unitInterval} (hV : IsOpen V) (hne : V.Nonempty) (hsub : V ⊆ f '' K) : False := by
  classical
  let P := closure V
  have hP : P ⊆ f '' K := closure_minimal hsub (hK.image hf).isClosed
  let D := K ∩ f ⁻¹' P
  have : CompactSpace D :=
    isCompact_iff_compactSpace.mp (hK.inter_right (isClosed_closure.preimage hf))
  let g : D → P := fun d ↦ ⟨f d, d.property.2⟩
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  have hsurj : Function.Surjective g := by
    intro p
    obtain ⟨x, hx, hxp⟩ := hP p.property
    exact ⟨⟨x, hx, show f x ∈ P from hxp.symm ▸ p.property⟩, Subtype.ext hxp⟩
  obtain ⟨E, hcompact, honto, hminimal⟩ := exists_compact_surjective_zorn_subset hg hsurj
  let : CompactSpace E := hcompact
  let j : E → X := fun e ↦ e.val.val
  have hj : Function.Injective j := Subtype.val_injective.comp Subtype.val_injective
  have : ScatteredSpace E := ScatteredSpace.of_injective hj (continuous_subtypeVal.comp
    continuous_subtypeVal)
  obtain ⟨v,hv⟩ := hne
  have hp : (⟨v, subset_closure hv⟩ : P) ∈ g '' E := honto ▸ mem_univ _
  obtain ⟨d,hd,-⟩ := hp
  obtain ⟨e, -, U, hU, hiso⟩ := scatteredSpace_iff_exists_isolated.mp
    ‹ScatteredSpace E› univ ⟨⟨d,hd⟩, trivial⟩
  have he : IsOpen ({e} : Set E) := by
    apply isOpen_iff_mem_nhds.mpr
    rintro _ rfl
    exact mem_of_superset hU (fun _ hz ↦ hiso ⟨hz, trivial⟩)
  let C : Set E := {e}ᶜ
  have hC : IsClosed C := he.isClosed_compl
  let fE := E.domRestrict g
  have hfE : Continuous fE := hg.comp continuous_subtypeVal
  have hshort : fE '' C ≠ univ := hminimal C (by simp [C]) hC
  obtain ⟨p, hp⟩ := (ne_univ_iff_exists_notMem _).mp hshort
  let L := (fun z : E ↦ (fE z).val) '' C
  have hL : IsClosed L := (hC.isCompact.image (continuous_subtypeVal.comp hfE)).isClosed
  have hpL : p.val ∉ L := by
    rintro ⟨z, hz, hzv⟩
    exact hp ⟨z, hz, Subtype.ext hzv⟩
  have only (q : unitInterval) (hq : q ∈ P) (hout : q ∉ L) : q = (fE e).val := by
    obtain ⟨d', hd', heq⟩ : (⟨q,hq⟩ : P) ∈ g '' E := honto ▸ trivial
    let z : E := ⟨d',hd'⟩
    have hvq : (fE z).val = q := congrArg Subtype.val heq
    have hz : z = e := by
      by_contra h
      exact hout ⟨z,h,hvq⟩
    exact hvq.symm.trans (congrArg (fun a : E ↦ (fE a).val) hz)
  obtain ⟨w, hwL, hwV⟩ := mem_closure_iff.mp p.property Lᶜ hL.isOpen_compl hpL
  obtain ⟨w', ⟨hw'L, hw'V⟩, hne'⟩ := preperfect_iff_nhds.mp hV.preperfect w hwV
    Lᶜ (hL.isOpen_compl.mem_nhds hwL)
  exact hne' ((only _ (subset_closure hw'V) hw'L).trans (only _ (subset_closure hwV) hwL).symm)

/-- A neighborhood at the first successor level projects onto a horizontal neighborhood. -/
theorem not_weakly_locally_compact :
    ¬ PartialMatchScatteredOmegaOneIntervalHasWeaklyLocallyCompact := by
  intro h
  let : WeaklyLocallyCompactSpace ScatteredOmegaOneInterval := h
  let : ScatteredSpace ScatteredOmegaOneInterval := ScatteredOmegaOneInterval.scatteredSpace
  let α : OmegaOne := Order.succ ⊥
  have hα : ⊥ < α := Order.lt_succ _
  obtain ⟨K, hK, hnh⟩ := exists_compact_mem_nhds (⟨0, α⟩ : ScatteredOmegaOneInterval)
  obtain ⟨U, hUK, hU, hx⟩ := mem_nhds_iff.mp hnh
  obtain ⟨V, hV, hzero, hVU⟩ := (isOpen_iff.mp hU).2 0 α hx hα
  exact no_open_image hK continuous_coord hV ⟨0,hzero⟩ fun t ht ↦
    ⟨⟨t,⊥⟩, hUK (hVU t ht ⊥ hα), rfl⟩

/-- Every neighborhood of the first tail point projects onto a neighborhood of zero. -/
theorem tail_not_weakly_locally_compact :
    ¬ PartialMatchScatteredOmegaOneNatTailHasWeaklyLocallyCompact := by
  intro h
  let : WeaklyLocallyCompactSpace ScatteredOmegaOneNatTail := h
  let : ScatteredSpace ScatteredOmegaOneNatTail := ScatteredOmegaOneNatTail.scatteredSpace
  obtain ⟨K, hK, hnh⟩ := exists_compact_mem_nhds (ScatteredOmegaOneNatTail.tail 0)
  obtain ⟨U, hUK, hU, hx⟩ := mem_nhds_iff.mp hnh
  obtain ⟨V, hV, hzero, hVU⟩ := (ScatteredOmegaOneNatTail.isOpen_iff.mp hU).2.2 0 hx
  exact no_open_image hK ScatteredOmegaOneNatTail.continuous_proj hV ⟨0,hzero⟩ fun t ht ↦
    ⟨.base ⟨t,⊥⟩, hUK (hVU t ht ⊥), rfl⟩

end TopologyByExample.OpenProblems.Solutions.ScatteredIntervalProperties

end
end _Consolidated_001

-- Source: TbeOp5701.lean
section _Consolidated_002

/-!
# TBE-OP-5701

The construction and proof are in `TopologyByExample.Spaces.RationalAffinePlaneHomeomorphisms`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5701

/-- The catalogue statement follows from the space calculation. -/
theorem proved :
    FrontierMined.PartialMatchRationalAffinePlaneCoLineSpaceHasCountableHomeomorphismGroup :=
  countableHomeomorphismGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5701

end
end _Consolidated_002

-- Source: TbeOp5702.lean
section _Consolidated_003


/-!
# TBE-OP-5702: the rational affine plane co-line space has a homeomorphism of infinite order

We disprove `FrontierMined.PartialMatchRationalAffinePlaneCoLineSpaceHasTorsionHomeomorphismGroup`.
The space is `ℚ × ℚ` with the complements of affine lines as a subbasis. The translation by
`(1, 0)` maps lines to lines, so it and its inverse are continuous; its `n`-th iterate is the
translation by `(n, 0)`, which moves every point when `n > 0`. So the homeomorphism group is not
torsion. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5702

open TopologyByExample TopologyByExample.OpenProblems Set TopologicalSpace
open TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace

/-- Translation by `v` is continuous for the co-line topology on `Space`. -/
private theorem continuous_translate (v : ℚ × ℚ) :
    Continuous fun x : Space ↦ (⟨x.val + v⟩ : Space) := by
  refine continuous_induced_rng.2 ?_
  change @Continuous Space Plane _ planeTopology fun x : Space ↦ x.val + v
  refine continuous_generateFrom_iff.2 fun U hU ↦ ?_
  obtain ⟨a, b, hab⟩ := hU
  have hpre : (fun y : Plane ↦ y + v) ⁻¹' U = (spanLine (a - v) (b - v))ᶜ := by
    have hU' : U = (spanLine a b)ᶜ := by rw [← hab, compl_compl]
    rw [hU', preimage_compl]
    congr 1
    let e : Plane ≃ᵃ[ℚ] Plane := AffineEquiv.constVAdd ℚ Plane v
    have he : (fun y : Plane ↦ y + v) = e := by
      funext y
      simp only [add_comm, AffineEquiv.constVAdd_apply, vadd_eq_add, e]
    rw [he]
    change ((line[ℚ, a, b]).comap (e : Plane →ᵃ[ℚ] Plane) : Set Plane) = _
    rw [AffineSubspace.comap_span]
    simp only [spanLine, ← e.image_symm]
    congr 2
    simp only [AffineEquiv.constVAdd_symm, AffineEquiv.constVAdd_apply, vadd_eq_add,
        image_insert_eq, image_singleton, sub_eq_neg_add, e]
  have hopen : @IsOpen Plane planeTopology ((fun y : Plane ↦ y + v) ⁻¹' U) := by
    rw [hpre]
    exact GenerateOpen.basic _ (show IsLine (spanLine (a - v) (b - v))ᶜᶜ by
      rw [compl_compl]; exact ⟨_, _, rfl⟩)
  exact ⟨_, hopen, rfl⟩

/-- Translation by `v` as a homeomorphism of `Space`. -/
private def translate (v : ℚ × ℚ) : Space ≃ₜ Space where
  toFun x := ⟨x.val + v⟩
  invFun x := ⟨x.val + -v⟩
  left_inv x := by simp only [add_neg_cancel_right]
  right_inv x := by simp only [neg_add_cancel_right]
  continuous_toFun := continuous_translate v
  continuous_invFun := continuous_translate (-v)

private theorem iterate_translate (n : ℕ) (x : Space) :
    (translate (1, 0) : Space → Space)^[n] x = ⟨x.val + ((n : ℚ), 0)⟩ := by
  induction n generalizing x with
  | zero => cases x; simp only [Function.iterate_zero, id_eq, CharP.cast_eq_zero, Space.mk.injEq,
      left_eq_add, Prod.mk_eq_zero, and_self]
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih]
    change (⟨x.val + ((n : ℚ), 0) + (1, 0)⟩ : Space) = _
    congr 1
    ext <;> simp [add_assoc]

/-- TBE-OP-5702 fails: the translation by `(1, 0)` is a homeomorphism of infinite order. -/
theorem disproved :
    ¬FrontierMined.PartialMatchRationalAffinePlaneCoLineSpaceHasTorsionHomeomorphismGroup := by
  intro h
  obtain ⟨n, hn, hid⟩ := h.out (translate (1, 0))
  have := congrArg Prod.fst (congrArg Space.val (congrFun hid ⟨0⟩))
  rw [iterate_translate] at this
  simp only [zero_add, id_eq, Prod.fst_zero, Nat.cast_eq_zero] at this
  omega

end TopologyByExample.OpenProblems.Solutions.TbeOp5702

end
end _Consolidated_003

-- Source: TbeOp5703.lean
section _Consolidated_004

/-!
# TBE-OP-5703: the rational open intervals upper-set space lacks the homeomorphism fixed-point
property

We disprove
`FrontierMined.PartialMatchRationalIntervalsUpperSetSpaceHasHomeomorphismFixedPointProperty`.
The space consists of the nonempty bounded open intervals with rational endpoints, ordered by
inclusion, with the upper-set topology. Shifting an interval one unit to the right is an order
automorphism, hence a homeomorphism of the upper-set topology, and it moves every interval. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5703

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.Spaces.RationalIntervalsUpperSetSpace

/-- Shifting an interval by `c`. -/
private def shift (c : ℚ) (x : Interval) : Interval := ⟨x.l + c, x.r + c, by linarith [x.lt]⟩

private theorem shift_mono (c : ℚ) : Monotone (shift c) := fun _ _ h ↦
  ⟨by simp only [shift]; linarith [h.1], by simp only [shift]; linarith [h.2]⟩

private theorem continuous_shift (c : ℚ) : Continuous (shift c) :=
  (Topology.IsUpperSet.monotone_iff_continuous).1 (shift_mono c)

/-- Shifting by one unit, as a homeomorphism. -/
private def shiftHomeo : Interval ≃ₜ Interval where
  toFun := shift 1
  invFun := shift (-1)
  left_inv x := endpoints (by simp [shift]) (by simp [shift])
  right_inv x := endpoints (by simp [shift]) (by simp [shift])
  continuous_toFun := continuous_shift 1
  continuous_invFun := continuous_shift (-1)

/-- TBE-OP-5703 fails: shifting every interval one unit to the right is a homeomorphism without
fixed points. -/
theorem disproved :
    ¬FrontierMined.PartialMatchRationalIntervalsUpperSetSpaceHasHomeomorphismFixedPointProperty :=
  fun h ↦ by
    obtain ⟨x, hx⟩ := h.out shiftHomeo
    have := congrArg Interval.l hx
    change x.l + 1 = x.l at this
    linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp5703

end
end _Consolidated_004

-- Source: TbeOp5704.lean
section _Consolidated_005

/-!
# Local homeomorphisms in upper-set topologies

A neighbourhood of a point inside its principal upper set must contain that entire upper
set. A homeomorphism supported there fixes its least point. Strong local homogeneity
therefore forces every comparable pair to coincide, whereas two rational open intervals
can be strictly nested.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5704

/-- In the upper-set topology of a partial order, strong local homogeneity forces
all comparable pairs to coincide. -/
theorem eq_of_le_of_stronglyLocallyHomogeneous {X : Type*} [PartialOrder X] [TopologicalSpace X]
    [Topology.IsUpperSet X] [StronglyLocallyHomogeneousSpace X] {x y : X}
    (hxy : x ≤ y) : x = y := by
  have hopen : IsOpen (Ici x) := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)
  obtain ⟨U, hU, hx, hsub, move⟩ := StronglyLocallyHomogeneousSpace.out x (Ici x) hopen le_rfl
  have hupp := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU
  obtain ⟨e, he, fix⟩ := move x hx y (hupp hxy hx)
  have hinv : e.symm x ∈ U := by
    by_contra h
    have eqx := fix (e.symm x) h
    rw [e.apply_symm_apply] at eqx
    exact h (eqx ▸ hx)
  have hs : x ≤ e.symm x := hsub hinv
  have hm := (Topology.IsUpperSet.specializes_iff_le.mpr hs).map e.continuous
  exact le_antisymm hxy (by simpa [he] using Topology.IsUpperSet.specializes_iff_le.mp hm)

open Spaces.RationalIntervalsUpperSetSpace in
/-- The upper-set space of rational open intervals is not strongly locally homogeneous. -/
theorem disproved :
    ¬ FrontierMined.PartialMatchRationalIntervalsUpperSetSpaceHasStronglyLocallyHomogeneous := by
  intro h
  let _ : StronglyLocallyHomogeneousSpace Interval := h
  let x : Interval := ⟨0, 1, by norm_num⟩
  let y : Interval := ⟨0, 2, by norm_num⟩
  have eqxy := eq_of_le_of_stronglyLocallyHomogeneous (x := x) (y := y)
    (show (0 : ℚ) ≤ 0 ∧ (1 : ℚ) ≤ 2 by norm_num)
  have hr := congrArg Interval.r eqxy
  norm_num [x, y] at hr

end TopologyByExample.OpenProblems.Solutions.TbeOp5704

end
end _Consolidated_005

-- Source: TbeOp5705.lean
section _Consolidated_006

/-!
# TBE-OP-5705: the homeomorphism group of the countable power of the rationals is not abelian

The space `ℕ → ℚ` does not have an abelian homeomorphism group. Swapping the coordinates `0`
and `1` does not commute with adding `1` in coordinate `0` only: applied to the zero sequence in
the two orders, they give sequences differing at coordinate `1`. A short argument; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5705

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

/-- TBE-OP-5705 fails: the homeomorphism group of `ℕ → ℚ` is not abelian. -/
theorem disproved : ¬ FrontierMined.PartialMatchRationalsPowerHasAbelianHomeomorphismGroup :=
  not_abelianHomeomorphismGroup_pi (ι := ℕ) (i := 0) (j := 1) (y₀ := (0 : ℚ)) (by decide)
    (Homeomorph.addRight 1) (by simp)

end TopologyByExample.OpenProblems.Solutions.TbeOp5705

end
end _Consolidated_006

-- Source: TbeOp5706.lean
section _Consolidated_007

/-!
# TBE-OP-5706: the countable power of the rationals is strongly locally homogeneous

The space `ℕ → ℚ` is strongly locally homogeneous. It is Hausdorff and zero-dimensional (a
product of zero-dimensional spaces), and its homeomorphism group acts transitively (by
translations). In such a space, for `a ≠ b` in an open set `W` and a homeomorphism `τ` with
`τ a = b`, a small clopen set `A ∋ a` in `W` is disjoint from `τ '' A ⊆ W`, and the map equal
to `τ` on `A`, to `τ⁻¹` on `τ '' A` and to the identity elsewhere is a homeomorphism supported
in `W` sending `a` to `b`. A short standard argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5706

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

/-- TBE-OP-5706 holds: `ℕ → ℚ` is strongly locally homogeneous. -/
theorem proved : FrontierMined.PartialMatchRationalsPowerHasStronglyLocallyHomogeneous := by
  have : ZeroDimensionalSpace (ℕ → ℚ) := zeroDimensionalSpace_pi
  exact stronglyLocallyHomogeneousSpace_of_zeroDimensional
    (pi_transitive fun _ a b ↦ ⟨Homeomorph.addRight (b - a), by simp⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp5706

end
end _Consolidated_007

-- Source: TbeOp5707.lean
section _Consolidated_008

/-!
# TBE-OP-5707: the countable direct sum of real lines is not countably compact

We prove `¬ FrontierMined.PartialMatchRealDirectSumHasCountablyCompact`: the direct sum `ℝ^(∞)`
of countably many real lines, with the inductive-limit topology, is not countably compact. The
first coordinate is a continuous map onto `ℝ`; a continuous image of a countably compact space
is countably compact, and a countably compact subset of the (hereditarily Lindelöf) real line is
compact, but `ℝ` is not compact. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5707

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5707 fails: the countable direct sum of real lines maps continuously onto `ℝ` by its
first coordinate, so it is not countably compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchRealDirectSumHasCountablyCompact := by
  intro h
  have hc : IsCountablyCompact ((fun x : RealDirectSum ↦ x 0) '' Set.univ) :=
    h.isCountablyCompact_univ.image (RealDirectSum.continuous_eval 0)
  have hsurj : (fun x : RealDirectSum ↦ x 0) '' Set.univ = Set.univ := by
    refine Set.eq_univ_of_forall fun r ↦ ⟨RealDirectSum.single 0 r, trivial, ?_⟩
    simp only [RealDirectSum.single_apply, ↓reduceIte]
  rw [hsurj] at hc
  exact noncompact_univ ℝ hc.isCompact

end TopologyByExample.OpenProblems.Solutions.TbeOp5707

end
end _Consolidated_008

-- Source: TbeOp5708.lean
section _Consolidated_009

/-!
# TBE-OP-5708: the countable direct sum of real lines is not metrizable

We prove `¬ FrontierMined.PartialMatchRealDirectSumHasMetrizable`: the direct sum `ℝ^(∞)` of
countably many real lines, with the inductive-limit topology, is not first countable at `0`, so
it is not metrizable. Given neighbourhoods `U₀, U₁, …` of `0`, continuity of `t ↦ t eₙ` gives
`tₙ > 0` with `tₙ eₙ ∈ Uₙ`. The box `{x : |x k| < t k for all k}` is open, since its trace on
each finite-dimensional stage is open, and it contains `0`; but it contains no `Uₙ`, since
`tₙ eₙ` lies outside it. So no countable family of neighbourhoods is a base at `0`. The
classical diagonal argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5708

open TopologyByExample TopologyByExample.OpenProblems Filter Topology

/-- TBE-OP-5708 fails: the countable direct sum of real lines is not first countable, hence not
metrizable. -/
theorem disproved : ¬ FrontierMined.PartialMatchRealDirectSumHasMetrizable := by
  intro (_ : TopologicalSpace.MetrizableSpace RealDirectSum)
  exact not_isCountablyGenerated_nhds_zero inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5708

end
end _Consolidated_009

-- Source: TbeOp5709.lean
section _Consolidated_010

/-!
# TBE-OP-5709: the countable direct sum of real lines is strongly 2-homogeneous

We prove `FrontierMined.PartialMatchRealDirectSumHasStrongly2Homogeneous`: the direct sum
`ℝ^(∞)` of countably many real lines, with the inductive-limit topology, is strongly
2-homogeneous. Addition and scalar multiplication are continuous and the coordinate functionals
are continuous and separate points; hence, given distinct points `x₁, x₂` and distinct points
`y₁, y₂`, there is a continuous linear automorphism `A` with `A (x₂ - x₁) = y₂ - y₁` (a shear
`z ↦ z + f z • (w - v)` for a suitable continuous functional `f`), and the affine map
`z ↦ y₁ + A (z - x₁)` is a homeomorphism sending `x₁ ↦ y₁` and `x₂ ↦ y₂`. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5709

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5709 holds: the countable direct sum of real lines is strongly 2-homogeneous, by
affine maps. -/
theorem proved : FrontierMined.PartialMatchRealDirectSumHasStrongly2Homogeneous :=
  Solutions.LinearHomeomorphisms.stronglyTwoHomogeneousSpace_of_separatingDual RealDirectSum

end TopologyByExample.OpenProblems.Solutions.TbeOp5709

end
end _Consolidated_010

-- Source: TbeOp5710.lean
section _Consolidated_011

/-!
# TBE-OP-5710: the countable direct sum of real lines has a homeomorphism of infinite order

We prove `¬ FrontierMined.PartialMatchRealDirectSumHasTorsionHomeomorphismGroup`: the direct
sum `ℝ^(∞)` of countably many real lines, with the inductive-limit topology, is a topological
group, so translation by the nonzero vector `e₀` is a homeomorphism; its `n`-th iterate is
translation by `n • e₀`, which moves every point when `n > 0`. So the homeomorphism group is not
torsion. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5710

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5710 fails: translation by the first basis vector is a homeomorphism of the countable
direct sum of real lines with no positive iterate equal to the identity. -/
theorem disproved : ¬ FrontierMined.PartialMatchRealDirectSumHasTorsionHomeomorphismGroup := by
  rintro ⟨h⟩
  obtain ⟨n, hn, hid⟩ := h (Homeomorph.addRight (RealDirectSum.single 0 1))
  have key : ∀ m : ℕ,
      ((Homeomorph.addRight (RealDirectSum.single 0 1) : RealDirectSum ≃ₜ RealDirectSum) :
        RealDirectSum → RealDirectSum)^[m] 0 = (m : ℝ) • RealDirectSum.single 0 1 := by
    intro m
    induction m with
    | zero => simp only [Homeomorph.coe_addRight, Function.iterate_zero, id_eq, CharP.cast_eq_zero,
        zero_smul]
    | succ m ih =>
      rw [Function.iterate_succ_apply', ih]
      simp only [Homeomorph.coe_addRight, Nat.cast_add, Nat.cast_one, add_smul, one_smul]
  have h0 := congrFun hid 0
  rw [key] at h0
  have := congrArg (fun x : RealDirectSum ↦ x 0) h0
  simp only [RealDirectSum.smul_apply, RealDirectSum.single_apply, RealDirectSum.zero_apply,
    id] at this
  simp only [↓reduceIte, mul_one, Nat.cast_eq_zero] at this
  omega

end TopologyByExample.OpenProblems.Solutions.TbeOp5710

end
end _Consolidated_011

-- Source: TbeOp5711.lean
section _Consolidated_012

/-!
# TBE-OP-5711: the real layered space has an abelian homeomorphism group

The real layered space has integer levels, each an ordered copy of `ℝ`, with the topology of
upper sets of a partial order. The maps `(n, t) ↦ (n + m, t + s)` preserve the order, so they are
homeomorphisms; they act transitively, and they commute with one another. The space is uniquely
homogeneous: a homeomorphism is determined by the image of one point. Hence every homeomorphism
is one of these shifts, and any two homeomorphisms commute. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5711

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.Spaces.RealLayeredSpace

/-- The shift `(n, t) ↦ (n + m, t + s)` of the real layered space. -/
def shiftF (m : ℤ) (s : ℝ) (x : X) : X := ⟨x.n + m, x.r + s⟩

/-- The shifts preserve the order. -/
theorem shiftF_mono (m : ℤ) (s : ℝ) : Monotone (shiftF m s) := by
  intro x y h
  rcases h with ⟨hn, hr⟩ | ⟨hn, hr⟩
  · exact Or.inl ⟨by simp [shiftF, hn], by dsimp [shiftF]; linarith⟩
  · refine Or.inr ⟨by dsimp [shiftF]; omega, ?_⟩
    dsimp only [shiftF]
    rw [show y.n + m - (x.n + m) = y.n - x.n by omega]
    linarith

/-- Monotone self-maps of the real layered space are continuous. -/
theorem continuous_of_monotone {f : X → X} (hf : Monotone f) : Continuous f :=
  continuous_def.mpr fun _ hu ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    ((Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu).preimage hf)

/-- The shift `(n, t) ↦ (n + m, t + s)` as a homeomorphism of the real layered space. -/
def shift (m : ℤ) (s : ℝ) : X ≃ₜ X where
  toFun := shiftF m s
  invFun := shiftF (-m) (-s)
  left_inv x := by cases x; simp only [shiftF, add_neg_cancel_right]
  right_inv x := by cases x; simp only [shiftF, neg_add_cancel_right]
  continuous_toFun := continuous_of_monotone (shiftF_mono _ _)
  continuous_invFun := continuous_of_monotone (shiftF_mono _ _)

/-- The value of a shift at a point. -/
theorem shift_apply (m : ℤ) (s : ℝ) (x : X) : shift m s x = ⟨x.n + m, x.r + s⟩ := rfl

/-- Every homeomorphism of the real layered space is a shift. -/
theorem eq_shift (f : X ≃ₜ X) : f = shift (f ⟨0, 0⟩).n (f ⟨0, 0⟩).r := by
  obtain ⟨h, -, hu⟩ := unique.out ⟨0, 0⟩ (f ⟨0, 0⟩)
  have h2 : shift (f ⟨0, 0⟩).n (f ⟨0, 0⟩).r ⟨0, 0⟩ = f ⟨0, 0⟩ := by
    simp only [shift_apply, zero_add]
  exact (hu f rfl).trans (hu _ h2).symm

/-- TBE-OP-5711 holds: the real layered space has an abelian homeomorphism group. -/
theorem proved : FrontierMined.PartialMatchRealLayeredSpaceHasAbelianHomeomorphismGroup := by
  refine ⟨fun f g ↦ ?_⟩
  rw [eq_shift f, eq_shift g]
  ext x
  simp only [Homeomorph.trans_apply, shift_apply]
  congr 1 <;> ring

end TopologyByExample.OpenProblems.Solutions.TbeOp5711

end
end _Consolidated_012

-- Source: TbeOp5712.lean
section _Consolidated_013

/-!
# TBE-OP-5712: Real layered space is not metrizable

`Spaces.RealLayeredSpace.X` carries the upper-set topology of a partial order in which
`⟨0, 0⟩ < ⟨0, 1⟩`. Hence `⟨0, 1⟩` specializes to `⟨0, 0⟩`, so the space is not $T_1$ and
therefore not metrizable. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5712

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5712: `Spaces.RealLayeredSpace.X` is not metrizable. -/
theorem disproved : ¬ FrontierMined.PartialMatchRealLayeredSpaceHasMetrizable := by
  intro h
  have : TopologicalSpace.MetrizableSpace Spaces.RealLayeredSpace.X := h
  let a : Spaces.RealLayeredSpace.X := ⟨0, 0⟩
  let b : Spaces.RealLayeredSpace.X := ⟨0, 1⟩
  have hle : a ≤ b := Or.inl ⟨rfl, by norm_num⟩
  have hspec : b ⤳ a := Topology.IsUpperSet.specializes_iff_le.2 hle
  have hba : b = a := hspec.eq
  have h10 : (1 : ℝ) = 0 := congrArg Spaces.RealLayeredSpace.X.r hba
  exact one_ne_zero h10

end TopologyByExample.OpenProblems.Solutions.TbeOp5712

end
end _Consolidated_013

-- Source: TbeOp5714.lean
section _Consolidated_014

/-!
# TBE-OP-5714: the countable power of the real line is strongly 2-homogeneous

We prove `FrontierMined.PartialMatchRealPowerHasStrongly2Homogeneous`: the product `ℝ^ℕ` is
strongly 2-homogeneous. It is a locally convex Hausdorff real topological vector space, so its
continuous linear functionals separate points; hence, given distinct points `x₁, x₂` and distinct
points `y₁, y₂`, there is a continuous linear automorphism `A` with `A (x₂ - x₁) = y₂ - y₁`
(a shear `z ↦ z + f z • (w - v)` for a suitable functional `f`), and the affine map
`z ↦ y₁ + A (z - x₁)` is a homeomorphism sending `x₁ ↦ y₁` and `x₂ ↦ y₂`. A standard argument;
not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5714

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5714 holds: the countable power of the real line is strongly 2-homogeneous, by affine
maps. -/
theorem proved : FrontierMined.PartialMatchRealPowerHasStrongly2Homogeneous :=
  Solutions.LinearHomeomorphisms.stronglyTwoHomogeneousSpace_of_separatingDual (ℕ → ℝ)

end TopologyByExample.OpenProblems.Solutions.TbeOp5714

end
end _Consolidated_014

-- Source: TbeOp5716.lean
section _Consolidated_015

/-!
# TBE-OP-5716: the countable power of the reals is not uniquely homogeneous

We prove `¬ FrontierMined.PartialMatchRealPowerHasUniquelyHomogeneous`. A uniquely homogeneous
space has exactly one homeomorphism sending a given point to a given point; in `ℕ → ℝ` both the
identity and the negation `x ↦ -x` fix the zero sequence, and they differ.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5716

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5716 fails: `ℕ → ℝ` is not uniquely homogeneous. -/
theorem disproved : ¬ FrontierMined.PartialMatchRealPowerHasUniquelyHomogeneous := by
  intro h
  obtain ⟨k, -, hk⟩ := h.out (0 : ℕ → ℝ) 0
  have h1 := hk (Homeomorph.refl _) rfl
  have h2 := hk (Homeomorph.neg (ℕ → ℝ)) (by simp)
  have h3 := congrArg (fun f : (ℕ → ℝ) ≃ₜ (ℕ → ℝ) ↦ f (fun _ ↦ 1) 0) (h2.trans h1.symm)
  norm_num at h3

end TopologyByExample.OpenProblems.Solutions.TbeOp5716

end
end _Consolidated_015

-- Source: TbeOp5717.lean
section _Consolidated_016

/-!
# The real projective plane admits no H-space structure

The antipodal deck transformation of the sphere would be homotopic to the identity.
A quaternionic transport argument would then give a nonvanishing tangent vector field.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5717

/-- The real projective plane does not admit an H-space structure. -/
theorem disproved : ¬FrontierMined.PartialMatchRealProjectivePlaneHasHSpace :=
  CWComplexes.realProjectivePlane_not_hSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5717

end
end _Consolidated_016

-- Source: TbeOp5718.lean
section _Consolidated_017

/-!
# TBE-OP-5718: the real projective plane is strongly 2-homogeneous

We prove `FrontierMined.PartialMatchRealProjectivePlaneHasStrongly2Homogeneous`: any ordered pair
of distinct points of `ℝP²` can be carried to any other by a homeomorphism.

The real projective plane is strongly locally homogeneous, connected and Hausdorff. Removing the
image of the north pole `n` leaves the image of the sphere minus the two antipodal points `±n`;
stereographic projection from `n` identifies that set with the plane minus one point, which is
connected. In a strongly locally homogeneous space the homeomorphisms supported in a connected
open set act transitively on it, so one moves the first point into place and then the second
point by a homeomorphism supported in the complement of the first
(`Sweep29HTwoHomogeneous.stronglyTwoHomogeneous_of_stronglyLocallyHomogeneous`). A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5718

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.CWManifolds

/-- Removing the image of the north pole from `ℝP²` leaves a preconnected set. -/
theorem isPreconnected_compl_singleton :
    ∃ p₀ : RealProjectivePlane, IsPreconnected ({p₀}ᶜ : Set RealProjectivePlane) := by
  have : Fact (Module.finrank ℝ (EuclideanSpace ℝ (Fin 3)) = 2 + 1) :=
    ⟨finrank_euclideanSpace_fin⟩
  let n : sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 := ⟨EuclideanSpace.single 2 1, by simp⟩
  let m : sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 := ⟨-(n : EuclideanSpace ℝ (Fin 3)), by simp⟩
  let φ := stereographic' 2 n
  have hmn : m ≠ n := by
    intro h
    have h2 := congrArg
      (fun v : sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 ↦ (v : EuclideanSpace ℝ (Fin 3)) 2) h
    simp only [Fin.isValue, PiLp.neg_apply, PiLp.single_eq_same, m, n] at h2
    norm_num at h2
  have hm : m ∈ φ.source := by rw [stereographic'_source]; exact hmn
  have hrank : 1 < Module.rank ℝ (EuclideanSpace ℝ (Fin 2)) := by
    rw [← Module.finrank_eq_rank, finrank_euclideanSpace_fin]; norm_num
  have hpc := (isConnected_compl_singleton_of_one_lt_rank hrank (φ m)).isPreconnected
  refine ⟨RealProjectivePlane.ofSphere n, ?_⟩
  have himg : (RealProjectivePlane.ofSphere ∘ φ.symm) '' {φ m}ᶜ =
      {RealProjectivePlane.ofSphere n}ᶜ := by
    ext y
    constructor
    · rintro ⟨z, hz, rfl⟩ hy
      have hzt : z ∈ φ.target := by rw [stereographic'_target]; trivial
      have hs : φ.symm z ∈ φ.source := φ.map_target hzt
      rw [stereographic'_source] at hs
      rcases (RealProjectivePlane.ofSphere_eq_iff _ _).1 hy with h | h
      · exact hs h
      · apply hz
        have : φ.symm z = m := Subtype.ext h
        rw [← this, φ.right_inv hzt]
        rfl
    · intro hy
      obtain ⟨x, rfl⟩ := RealProjectivePlane.surjective_ofSphere y
      have hxn : x ≠ n := fun h ↦ hy (by rw [h]; rfl)
      have hxm : x ≠ m := fun h ↦ hy ((RealProjectivePlane.ofSphere_eq_iff _ _).2
        (Or.inr (by rw [h])))
      have hxs : x ∈ φ.source := by rw [stereographic'_source]; exact hxn
      refine ⟨φ x, fun h ↦ hxm (φ.injOn hxs hm h), ?_⟩
      simp only [Function.comp_apply, φ.left_inv hxs]
  rw [← himg]
  exact hpc.image _ ((RealProjectivePlane.continuous_ofSphere.comp_continuousOn
    (φ.continuousOn_symm.mono (by rw [stereographic'_target]; exact subset_univ _))))

/-- TBE-OP-5718 holds: the real projective plane is strongly 2-homogeneous. -/
theorem proved : FrontierMined.PartialMatchRealProjectivePlaneHasStrongly2Homogeneous := by
  have : StronglyLocallyHomogeneousSpace RealProjectivePlane :=
    realProjectivePlane_stronglyLocallyHomogeneous
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  have : PathConnectedSpace RealProjectivePlane :=
    @PathConnectedSpace.mk _ _ RealProjectivePlane.nonempty
      RealProjectivePlane.pathPreconnectedSpace.joined
  obtain ⟨p₀, hp₀⟩ := isPreconnected_compl_singleton
  exact Sweep29HTwoHomogeneous.stronglyTwoHomogeneous_of_stronglyLocallyHomogeneous hp₀

end TopologyByExample.OpenProblems.Solutions.TbeOp5718

end
end _Consolidated_017

-- Source: TbeOp5719.lean
section _Consolidated_018

/-!
# TBE-OP-5719: the real line with a cocountable point is not core-compact

We prove `¬ FrontierMined.PartialMatchRealsCocountablePointHasCoreCompact`. An open set `V`
containing the extra point `∞` contains cocountably many reals, so it contains reals `f k ≥ k` for
every `k`. The sets `W n`, the complements of `{f k | k ≥ n}`, are open (that set is countable and
closed in the real line, since only finitely many of its points lie below any bound) and cover the
space; a finite subfamily lies in one `W N`, which misses `f N ∈ V`. So no open set containing `∞`
is way below the whole space. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5719

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems RealsCocountablePoint

/-- TBE-OP-5719: the real line with a cocountable point is not core-compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchRealsCocountablePointHasCoreCompact := by
  classical
  intro h
  obtain ⟨V, hV, hxV, -, hway⟩ := h.exists_wayBelowOpen univ isOpen_univ infty (mem_univ _)
  have hTc : (ofReal ⁻¹' V)ᶜ.Countable := (isOpen_iff.1 hV).2 hxV
  have hex : ∀ k : ℕ, ∃ r : ℝ, ofReal r ∈ V ∧ (k : ℝ) ≤ r := by
    intro k
    by_contra hk
    push Not at hk
    have hsub : univ ⊆ (fun x : ℝ ↦ (k : ℝ) + Real.exp x) ⁻¹' (ofReal ⁻¹' V)ᶜ := by
      intro x _ hx
      exact (hk _ hx).not_ge (le_add_of_nonneg_right (Real.exp_pos x).le)
    exact not_countable_univ ((hTc.preimage
      ((add_right_injective (k : ℝ)).comp Real.exp_injective)).mono hsub)
  choose f hfV hkf using hex
  let W : ℕ → Set RealsCocountablePoint := fun n ↦ (ofReal '' range fun k ↦ f (k + n))ᶜ
  have hclosed : ∀ n, IsClosed (range fun k ↦ f (k + n)) := by
    intro n
    rw [← iUnion_singleton_eq_range]
    refine LocallyFinite.isClosed_iUnion (fun y ↦ ?_) fun _ ↦ isClosed_singleton
    refine ⟨Iio (y + 1), Iio_mem_nhds (lt_add_one y), ?_⟩
    refine (finite_lt_nat (⌈y + 1⌉₊)).subset fun k hk ↦ ?_
    obtain ⟨z, rfl, hz⟩ := hk
    have h1 : ((k + n : ℕ) : ℝ) ≤ f (k + n) := hkf _
    have hz' : f (k + n) < y + 1 := hz
    have hn0 : (0 : ℝ) ≤ n := n.cast_nonneg
    have h2 : (k : ℝ) < y + 1 := by
      push_cast at h1
      linarith
    exact Nat.lt_ceil.2 h2
  have hWo : ∀ n, IsOpen (W n) := fun n ↦ by
    refine isOpen_iff.2 ⟨?_, fun _ ↦ ?_⟩
    · simpa only [preimage_compl, preimage_image_ofReal, isOpen_compl_iff,
        W] using (hclosed n).isOpen_compl
    · simpa only [preimage_compl, preimage_image_ofReal, compl_compl, W] using countable_range _
  have hcov : univ ⊆ ⋃₀ range W := by
    intro p _
    rcases eq_infty_or_exists p with rfl | ⟨r, rfl⟩
    · exact ⟨W 0, mem_range_self _, infty_notMem_image _⟩
    · obtain ⟨n, hn⟩ := exists_nat_gt r
      refine ⟨W n, mem_range_self _, ?_⟩
      rintro ⟨_, ⟨k, rfl⟩, he⟩
      have h1 := hkf (k + n)
      have := ofReal_injective he
      push_cast at h1
      linarith [(k.cast_nonneg : (0 : ℝ) ≤ k)]
  obtain ⟨ℱ, hℱW, hℱ, hVℱ⟩ := hway (range W) (by rintro _ ⟨n, rfl⟩; exact hWo n) hcov
  let g : Set RealsCocountablePoint → ℕ := fun A ↦ if hA : A ∈ range W then hA.choose else 0
  have hg : ∀ A ∈ ℱ, W (g A) = A := fun A hA ↦ by
    simp only [g, dite_eq_left (hℱW hA)]
    exact (hℱW hA).choose_spec
  obtain ⟨N, hN⟩ := (hℱ.image g).bddAbove
  obtain ⟨A, hAℱ, hA⟩ := hVℱ (hfV N)
  have hn : g A ≤ N := hN ⟨A, hAℱ, rfl⟩
  rw [← hg A hAℱ] at hA
  exact hA ⟨f N, ⟨N - g A, by simp only [Nat.sub_add_cancel hn]⟩, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5719

end
end _Consolidated_018

-- Source: TbeOp5720.lean
section _Consolidated_019

/-!
# TBE-OP-5720: the homeomorphism group of the continuum power of the real line is not abelian

The space `unitInterval → ℝ` (the power of the real line indexed by the unit interval) does not
have an abelian homeomorphism group. Swapping the coordinates `0` and `1` does not commute with
adding `1` in coordinate `0` only: applied to the zero function in the two orders, they give
functions differing at coordinate `1`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5720

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

/-- TBE-OP-5720 fails: the homeomorphism group of the continuum power of `ℝ` is not abelian. -/
theorem disproved : ¬ FrontierMined.PartialMatchRealsContinuumPowerHasAbelianHomeomorphismGroup :=
  not_abelianHomeomorphismGroup_pi (ι := unitInterval) (i := 0) (j := 1) (y₀ := (0 : ℝ))
    (by simp) (Homeomorph.addRight 1) (by simp)

end TopologyByExample.OpenProblems.Solutions.TbeOp5720

end
end _Consolidated_019

-- Source: TbeOp5722.lean
section _Consolidated_020

/-!
# TBE-OP-5722: the right order topology on the rational unit interval is a Baire space

We prove `FrontierMined.PartialMatchRightOrderRationalUnitIntervalHasBaire`. Open sets of the
right order topology are upper sets, so every nonempty open set contains the top point `1`. A
countable intersection of dense open sets therefore contains `1`, which lies in every nonempty open
set, so the intersection is dense. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5722

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems

/-- The right order topology on the rational unit interval. -/
private abbrev X := Topology.WithUpper (Icc (0 : ℚ) 1)

/-- TBE-OP-5722: the right order topology on the rational unit interval is a Baire space. -/
theorem proved : FrontierMined.PartialMatchRightOrderRationalUnitIntervalHasBaire := by
  let top : X := Topology.WithUpper.toUpper ⟨1, by norm_num, le_rfl⟩
  have key : ∀ U : Set X, IsOpen U → U.Nonempty → top ∈ U := by
    rintro U hU ⟨y, hy⟩
    exact Topology.IsUpper.isUpperSet_of_isOpen hU (show y ≤ top from y.property.2) hy
  refine ⟨fun f hfo hfd ↦ dense_iff_inter_open.2 fun U hU hne ↦ ⟨top, key U hU hne, ?_⟩⟩
  exact mem_iInter.2 fun n ↦ key _ (hfo n) (hfd n).nonempty

end TopologyByExample.OpenProblems.Solutions.TbeOp5722

end
end _Consolidated_020

-- Source: TbeOp5723.lean
section _Consolidated_021

/-!
# TBE-OP-5723: the right order topology on the rational unit interval is its Scott topology

We prove `FrontierMined.PartialMatchRightOrderRationalUnitIntervalHasScott`. The specialisation
order of the right order topology is the usual order. An open set `U` containing the supremum `s`
of a directed set `D` contains a basic open set, the complement of the lower closure of a finite
set `t`; if `D` missed `U`, every element of `D` would lie below the largest element of `t`, and so
would `s`. Conversely, a Scott-open set `U` is an upper set, and for `x` in `U` other than `0`, the
points below `x` form a directed set with supremum `x` (the rationals are dense), so some `d < x`
lies in `U`, and the open set of points above `d` contains `x` and lies in `U`. A short argument;
not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5723

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems

/-- The right order topology on the rational unit interval. -/
private abbrev X := Topology.WithUpper (Icc (0 : ℚ) 1)

/-- The specialisation preorder is the order. -/
private theorem specLE_iff {x y : X} : SpecLE x y ↔ x ≤ y := by
  unfold SpecLE
  rw [Topology.IsUpper.closure_singleton]
  rfl

/-- The order is dense. -/
private theorem exists_mid {u x : X} (h : u < x) : ∃ d : X, u < d ∧ d < x := by
  obtain ⟨d, hud, hdx⟩ := exists_between (show (u.val : ℚ) < x.val from h)
  exact ⟨⟨d, u.property.1.trans hud.le, hdx.le.trans x.property.2⟩, hud, hdx⟩

/-- TBE-OP-5723: the right order topology on the rational unit interval is its Scott topology. -/
theorem proved : FrontierMined.PartialMatchRightOrderRationalUnitIntervalHasScott := by
  refine ⟨fun U ↦ ⟨fun hU ↦ ⟨hU.isSaturated, fun D hDne _ s hs hsU ↦ ?_⟩, fun ⟨hsat, hdir⟩ ↦ ?_⟩⟩
  · obtain ⟨B, ⟨t, ht, rfl⟩, hsB, hBU⟩ :=
      Topology.IsUpper.isTopologicalBasis.exists_subset_of_mem_open hsU hU
    by_contra hDU
    rw [not_nonempty_iff_eq_empty] at hDU
    have hDt : ∀ d ∈ D, ∃ a ∈ t, d ≤ a := fun d hd ↦ by
      by_contra h
      have : d ∈ (lowerClosure t : Set X)ᶜ := fun ⟨a, ha, hda⟩ ↦ h ⟨a, ha, hda⟩
      exact (hDU ▸ (⟨hd, hBU this⟩ : d ∈ D ∩ U) : d ∈ (∅ : Set X))
    obtain ⟨d₀, hd₀⟩ := hDne
    obtain ⟨a₀, ha₀, -⟩ := hDt d₀ hd₀
    obtain ⟨m, hm, hmax⟩ := exists_max_image t id ht ⟨a₀, ha₀⟩
    have hsm : SpecLE s m := hs.2 m fun d hd ↦ by
      obtain ⟨a, ha, hda⟩ := hDt d hd
      exact specLE_iff.2 (hda.trans (hmax a ha))
    exact hsB ⟨m, hm, specLE_iff.1 hsm⟩
  · have hup : IsUpperSet U := fun a b hab ha ↦
      isSaturated_iff_forall_specLE.1 hsat a ha b (specLE_iff.2 hab)
    refine isOpen_iff_forall_mem_open.2 fun x hx ↦ ?_
    by_cases hx0 : (x.val : ℚ) = 0
    · refine ⟨univ, fun y _ ↦ hup (show (x.val : ℚ) ≤ y.val by rw [hx0]; exact y.property.1) hx,
        isOpen_univ, mem_univ x⟩
    have hpos : (0 : ℚ) < x.val := lt_of_le_of_ne x.property.1 (Ne.symm hx0)
    let bot : X := Topology.WithUpper.toUpper ⟨0, le_rfl, by norm_num⟩
    have hlub : IsSpecLUB (Iio x) x := by
      refine ⟨fun d hd ↦ specLE_iff.2 (le_of_lt hd), fun u hu ↦ specLE_iff.2 ?_⟩
      by_contra hux
      push Not at hux
      obtain ⟨d, hud, hdx⟩ := exists_mid hux
      exact (not_le.2 hud) (specLE_iff.1 (hu d hdx))
    have hdirD : DirectedOn SpecLE (Iio x) := by
      intro a ha b hb
      rcases le_total a b with hab | hba
      · exact ⟨b, hb, specLE_iff.2 hab, specLE_iff.2 le_rfl⟩
      · exact ⟨a, ha, specLE_iff.2 le_rfl, specLE_iff.2 hba⟩
    obtain ⟨d, hdx, hdU⟩ := hdir (Iio x) ⟨bot, show (0 : ℚ) < x.val from hpos⟩ hdirD x hlub hx
    exact ⟨(Iic d)ᶜ, fun y hy ↦ hup (le_of_lt (not_le.1 hy)) hdU, isClosed_Iic.isOpen_compl,
      fun h ↦ (not_le.2 (show d < x from hdx)) h⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5723

end
end _Consolidated_021

-- Source: TbeOp5724.lean
section _Consolidated_022

/-!
# A specialization obstruction to compact-open inversion

If a homeomorphism specializes pointwise to the identity, continuity of inversion would
make its inverse specialize to the identity as well. Translation on the upper real line
has a strict specialization in just one direction at every point.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp5724

/-- Pointwise specialization to the identity in a compact-open homeomorphism group
forces reverse pointwise specialization. -/
theorem reverse_specializes {X : Type} [TopologicalSpace X] (hG : CompactOpenHomeoGroup X)
    (f : X ≃ₜ X) (hf : ∀ x, f x ⤳ x) (x : X) : x ⤳ f x := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hind : IsInducing (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) := ⟨rfl⟩
  have hspec : f ⤳ Homeomorph.refl X :=
    hind.specializes_iff.1 (ContinuousMap.specializes_coe.1 (specializes_pi.2 hf))
  have hs := hspec.map (CompactOpenHomeoGroup.continuous_symm (self := hG))
  have hpt := specializes_pi.1 (ContinuousMap.specializes_coe.2 (hind.specializes_iff.2 hs)) (f x)
  simpa only [Homeomorph.coe_toContinuousMap, Homeomorph.symm_apply_apply, Homeomorph.refl_symm,
      Homeomorph.toContinuousMap_refl, ContinuousMap.id_apply] using hpt

private abbrev R := WithUpper ℝ
private noncomputable def shiftFn (s : ℝ) (x : R) : R :=
  WithUpper.toUpper (WithUpper.ofUpper x + s)
private theorem continuous_shift (s : ℝ) : Continuous (shiftFn s) := by
  apply IsUpper.continuous_iff_Iic.2
  intro a
  have eq : shiftFn s ⁻¹' Iic a = Iic (WithUpper.toUpper (WithUpper.ofUpper a - s)) := by
    ext x
    change WithUpper.ofUpper x + s ≤ WithUpper.ofUpper a ↔
      WithUpper.ofUpper x ≤ WithUpper.ofUpper a - s
    exact le_sub_iff_add_le.symm
  rw [eq]
  exact isClosed_Iic

private noncomputable def shift : R ≃ₜ R where
  toFun := shiftFn 1
  invFun := shiftFn (-1)
  left_inv x := by
    change WithUpper.toUpper (WithUpper.ofUpper x + 1 + -1) = x
    simp only [add_neg_cancel_right, WithUpper.toUpper_ofUpper]
  right_inv x := by
    change WithUpper.toUpper (WithUpper.ofUpper x + -1 + 1) = x
    simp only [neg_add_cancel_right, WithUpper.toUpper_ofUpper]
  continuous_toFun := continuous_shift _
  continuous_invFun := continuous_shift _

/-- Translation in the upper real-line factor violates the specialization obstruction. -/
theorem disproved :
    ¬ FrontierMined.PartialMatchRightOrderRealsTimesDiscreteRealsHasCompactOpenHomeoGroup := by
  intro h
  let f := shift.prodCongr (Homeomorph.refl (WithDiscreteTopology ℝ))
  have hf (x : R × WithDiscreteTopology ℝ) : f x ⤳ x := by
    apply specializes_prod.2
    refine ⟨IsUpper.specializes_iff.2 ?_, specializes_rfl⟩
    change WithUpper.ofUpper x.1 ≤ WithUpper.ofUpper x.1 + 1
    linarith
  let x : R × WithDiscreteTopology ℝ := (WithUpper.toUpper 0, WithTopology.toTopology ⊥ (0 : ℝ))
  have hs := IsUpper.specializes_iff.1 (specializes_prod.1 (reverse_specializes h f hf x)).1
  change (0 : ℝ) + 1 ≤ 0 at hs
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp5724

end
end _Consolidated_022

-- Source: TbeOp5726.lean
section _Consolidated_023

/-!
# Fixed points on the rigid compact comb attachment

The comb cylinder, the product of the comb and the unit interval, has the fixed-point property
(`TopologyByExample.CombSpace.combCylinder_fixedPointProperty`), and the rigid attachment theorem
carries this to the rigid compact comb attachment
(`TopologyByExample.Spaces.RigidCompactCombAttachment.fixedPointProperty`).

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5726

/-- TBE-OP-5726. The rigid compact comb attachment has the fixed-point property. -/
theorem proved : FrontierMined.PartialMatchRigidCompactCombAttachmentHasFixedPointProperty :=
  Spaces.RigidCompactCombAttachment.fixedPointProperty

end TopologyByExample.OpenProblems.Solutions.TbeOp5726

end
end _Consolidated_023

-- Source: TbeOp5734.lean
section _Consolidated_024

/-!
# TBE-OP-5734: the rigid nowhere locally compact Polish space is weakly infinite-dimensional

The space `TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space` is a subspace of the
product `(ℕ → ℕ) × RigidDendrite`. Since `RigidDendrite` is Polish and has covering dimension at
most `1`, it is countable-dimensional, so it is a countable union of zero-dimensional subspaces
`Z n`. The product of Baire space `ℕ → ℕ` with each `Z n` is zero-dimensional, and hence each
preimage `{x : Space | x.val.2 ∈ Z n}` is zero-dimensional. Thus `Space` is countable-dimensional;
being Polish (hence second-countable and completely normal), it is weakly infinite-dimensional.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working under the
direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5734

open TopologyByExample TopologyByExample.OpenProblems
  TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish Set Topology TopologicalSpace

private theorem zeroDimensionalSpace_of_isEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [ZeroDimensionalSpace Y] {f : X → Y} (hf : Topology.IsEmbedding f) :
    ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  have hbas := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := Y)).1 inferInstance
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) fun x U hxU hU ↦ ?_
  obtain ⟨V, hV, rfl⟩ := hf.isInducing.isOpen_iff.1 hU
  obtain ⟨W, hWcl, hfxW, hWV⟩ := hbas.exists_subset_of_mem_open hxU hV
  exact ⟨f ⁻¹' W, hWcl.preimage hf.continuous, hfxW, preimage_mono hWV⟩

private theorem zeroDimensionalSpace_prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] : ZeroDimensionalSpace (X × Y) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  have hX := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := X)).1 inferInstance
  have hY := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := Y)).1 inferInstance
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) fun p U hpU hU ↦ ?_
  obtain ⟨V, W, hV, hW, hpV, hpW, hVW⟩ := isOpen_prod_iff.1 hU p.1 p.2 hpU
  obtain ⟨V', hV'cl, hpV', hV'V⟩ := hX.exists_subset_of_mem_open hpV hV
  obtain ⟨W', hW'cl, hpW', hW'W⟩ := hY.exists_subset_of_mem_open hpW hW
  exact ⟨V' ×ˢ W', hV'cl.prod hW'cl, ⟨hpV', hpW'⟩, (prod_mono hV'V hW'W).trans hVW⟩

/-- TBE-OP-5734: the rigid nowhere locally compact Polish space is weakly infinite-dimensional. -/
theorem proved :
  FrontierMined.PartialMatchRigidNowhereLocallyCompactPolishHasWeaklyInfiniteDimensional := by
  have _ : PolishSpace RigidDendrite := RigidDendrite.polishSpace
  have _ : DimAtMostOneSpace RigidDendrite := RigidDendrite.dimAtMostOneSpace
  have hCD : CountableDimensionalSpace RigidDendrite :=
    PolishSpaces.dimAtMostOne_secondCountable_regular_countableDimensional
  obtain ⟨Z, hZcov, hZzd⟩ := hCD.out
  let S : ℕ → Set Space := fun n ↦ {x : Space | x.val.2 ∈ Z n}
  have hScov : (⋃ n, S n) = univ := by
    ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    have hx : x.val.2 ∈ ⋃ n, Z n := hZcov ▸ trivial
    obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    exact ⟨n, hn⟩
  have hSzd : ∀ n, ZeroDimensionalSpace (S n) := fun n ↦ by
    have _ : ZeroDimensionalSpace (Z n) := hZzd n
    have _ : ZeroDimensionalSpace (B × Z n) := zeroDimensionalSpace_prod
    let f : S n → B × Z n := fun x ↦ (x.val.val.1, ⟨x.val.val.2, x.property⟩)
    let g : B × Z n → B × RigidDendrite := fun p ↦ (p.1, p.2.val)
    have hg : Topology.IsEmbedding g :=
      Topology.IsEmbedding.id.prodMap Topology.IsEmbedding.subtypeVal
    have hcomp : Topology.IsEmbedding (g ∘ f) :=
      Topology.IsEmbedding.subtypeVal.comp Topology.IsEmbedding.subtypeVal
    have hf : Topology.IsEmbedding f := by
      refine ⟨⟨?_⟩, fun x y hxy ↦ hcomp.injective (congrArg g hxy)⟩
      rw [hcomp.isInducing.eq_induced, hg.isInducing.eq_induced, induced_compose]
    exact zeroDimensionalSpace_of_isEmbedding hf
  have _ : CountableDimensionalSpace Space := ⟨S, hScov, hSzd⟩
  have _ : PolishSpace Space := polishSpace
  have _ : CompletelyNormalSpace Space := by
    let _ := TopologicalSpace.upgradeIsCompletelyMetrizable Space
    infer_instance
  exact PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

end TopologyByExample.OpenProblems.Solutions.TbeOp5734

end
end _Consolidated_024

-- Source: TbeOp5737.lean
section _Consolidated_025


/-!
# TBE-OP-5737: the Rubin–Schori–Walsh space does not have open homeomorphism orbits

We disprove `FrontierMined.PartialMatchRswSpaceHasOpenOrbits`. In `RSWSpace`, the isolated seed
points `rswIso j` form a dense subset, whereas `rswZero` is not isolated. Every point in the
autohomeomorphism orbit of `rswZero` is also non-isolated, so this orbit is disjoint from the
dense set `range rswIso` and therefore cannot be open.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5737

open TopologyByExample TopologyByExample.OpenProblems Set

/-- TBE-OP-5737 fails: the orbit of the non-isolated point `rswZero` in `RSWSpace` is not open,
since the isolated seed points are dense. -/
theorem disproved : ¬FrontierMined.PartialMatchRswSpaceHasOpenOrbits := by
  intro hOpen
  have hOrbOpen : IsOpen {y : RSWSpace | ∃ h : RSWSpace ≃ₜ RSWSpace, h rswZero = y} :=
    hOpen.out rswZero
  obtain ⟨y, ⟨h, hhy⟩, j, rfl⟩ :=
    dense_range_rswIso.inter_open_nonempty _ hOrbOpen ⟨rswZero, Homeomorph.refl _, rfl⟩
  have hZeroOpen : IsOpen ({rswZero} : Set RSWSpace) := by
    have heq : ({rswZero} : Set RSWSpace) = h ⁻¹' {rswIso j} := by
      ext z
      simp only [mem_singleton_iff, ← hhy, mem_preimage, EmbeddingLike.apply_eq_iff_eq]
    rw [heq]
    exact (isOpen_singleton_rswIso j).preimage h.continuous
  exact not_isOpen_singleton_rswZero hZeroOpen

end TopologyByExample.OpenProblems.Solutions.TbeOp5737

end
end _Consolidated_025

-- Source: TbeOp5738.lean
section _Consolidated_026

/-!
# TBE-OP-5738: the Rubin–Schori–Walsh space is not strongly locally homogeneous

We disprove `FrontierMined.PartialMatchRswSpaceHasStronglyLocallyHomogeneous`. Since `RSWSpace`
is completely metrizable, strong local homogeneity would imply countable dense homogeneity via
`StronglyLocallyHomogeneousCdh.countableDenseHomogeneous_of_stronglyLocallyHomogeneous`,
contradicting `rswSpace_not_countableDenseHomogeneous`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5738

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.StronglyLocallyHomogeneousCdh

/-- TBE-OP-5738 fails: `RSWSpace` is completely metrizable and not countable dense homogeneous,
hence not strongly locally homogeneous. -/
theorem disproved : ¬FrontierMined.PartialMatchRswSpaceHasStronglyLocallyHomogeneous := by
  intro hSLH
  have _ : StronglyLocallyHomogeneousSpace RSWSpace := hSLH
  have _ : TopologicalSpace.IsCompletelyMetrizableSpace RSWSpace := rswSpace_completelyMetrizable
  exact rswSpace_not_countableDenseHomogeneous
    countableDenseHomogeneous_of_stronglyLocallyHomogeneous

end TopologyByExample.OpenProblems.Solutions.TbeOp5738

end
end _Consolidated_026

-- Source: TbeOp5741.lean
section _Consolidated_027

/-!
# TBE-OP-5741: Rudin's Dowker space is not rigid

In coordinate `1` (which ranges over `[0, ω₂]`), the half-open intervals `(0, ω₁]` and
`(ω₁, ω₁ + ω₁]` are disjoint clopen order-isomorphic pieces via `α ↦ ω₁ + α`. Swapping these two
intervals in coordinate `1` while fixing all values `> ω₁ + ω₁` and all other coordinates `n ≠ 1`
preserves the cofinality of every positive ordinal (hence preserves membership in
`RudinDowker.Space`) and defines a continuous involution on the box topology. It moves
`RudinDowker.constantOmegaOne` (whose coordinate `1` is `ω₁`, sent to `ω₁ + ω₁`), so
`RudinDowker.Space` is not rigid. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5741

open TopologyByExample TopologyByExample.OpenProblems Set Topology
open scoped Cardinal Ordinal
open RudinDowker

private theorem omega1_add_omega1_lt_omega2 : ω₁ + ω₁ < Ordinal.omega ((1 : ℕ) + 1) := by
  have h2 : Ordinal.omega ((1 : ℕ) + 1) = (Cardinal.aleph ((1 : ℕ) + 1)).ord :=
    (Cardinal.ord_aleph ((1 : ℕ) + 1)).symm
  rw [h2, Cardinal.lt_ord]
  have h1 : (ω₁ + ω₁).card = ℵ₁ + ℵ₁ := by
    rw [Ordinal.card_add, Ordinal.card_omega]
  rw [h1, Cardinal.add_eq_self (Cardinal.aleph0_le_aleph 1)]
  exact Cardinal.aleph.strictMono (by norm_num)

private theorem omega1_lt_omega2 : ω₁ < Ordinal.omega ((1 : ℕ) + 1) :=
  Ordinal.omega_lt_omega.2 (by norm_num)

private theorem omega1_pos : (0 : Ordinal.{0}) < ω₁ := Ordinal.omega_pos 1

private theorem lt_add_of_pos {a b : Ordinal.{0}} (hb : 0 < b) : a < a + b := by
  simpa only [lt_add_iff_pos_right, add_zero] using (add_lt_add_iff_left a).2 hb

private theorem sub_pos_of_lt {a b : Ordinal.{0}} (h : a < b) : 0 < b - a := by
  rw [pos_iff_ne_zero]
  intro heq
  exact h.not_ge (Ordinal.sub_eq_zero_iff_le.1 heq)

private noncomputable def swapOrd (α : Ordinal.{0}) : Ordinal.{0} :=
  if α = 0 then 0
  else if α ≤ ω₁ then ω₁ + α
  else if α ≤ ω₁ + ω₁ then α - ω₁
  else α

private theorem swapOrd_le_omega2 {α : Ordinal.{0}} (hα : α ≤ Ordinal.omega ((1 : ℕ) + 1)) :
    swapOrd α ≤ Ordinal.omega ((1 : ℕ) + 1) := by
  unfold swapOrd
  split_ifs with h0 h1 h2
  · exact bot_le
  · exact ((add_le_add_right h1 ω₁).trans omega1_add_omega1_lt_omega2.le)
  · exact (Ordinal.sub_le_self α ω₁).trans hα
  · exact hα

private theorem swapOrd_invol (α : Ordinal.{0}) : swapOrd (swapOrd α) = α := by
  by_cases h0 : α = 0
  · subst h0; simp only [swapOrd, ↓reduceIte]
  · by_cases h1 : α ≤ ω₁
    · have h1a : swapOrd α = ω₁ + α := by simp only [swapOrd, h0, ↓reduceIte, h1]
      rw [h1a]
      have hpos : 0 < α := pos_iff_ne_zero.2 h0
      have hne0 : ω₁ + α ≠ 0 := (omega1_pos.trans (lt_add_of_pos hpos)).ne'
      have hgt1 : ¬ ω₁ + α ≤ ω₁ := not_le.2 (lt_add_of_pos hpos)
      have hle2 : ω₁ + α ≤ ω₁ + ω₁ := add_le_add_right h1 ω₁
      simp only [swapOrd, hne0, ↓reduceIte, hgt1, hle2, Ordinal.add_sub_cancel]
    · by_cases h2 : α ≤ ω₁ + ω₁
      · have h2a : swapOrd α = α - ω₁ := by simp only [swapOrd, h0, ↓reduceIte, h1, h2]
        rw [h2a]
        have hgt1 : ω₁ < α := lt_of_not_ge h1
        have hsub_pos : 0 < α - ω₁ := sub_pos_of_lt hgt1
        have hsub_le : α - ω₁ ≤ ω₁ := by
          have : ω₁ + (α - ω₁) ≤ ω₁ + ω₁ := by
            rwa [Ordinal.add_sub_cancel_of_le hgt1.le]
          exact (add_le_add_iff_left ω₁).1 this
        simp only [swapOrd, hsub_pos.ne', ↓reduceIte, hsub_le, Ordinal.add_sub_cancel_of_le hgt1.le]
      · have h3a : swapOrd α = α := by simp only [swapOrd, h0, ↓reduceIte, h1, h2]
        rw [h3a, h3a]

private theorem swapOrd_cof (α : Ordinal.{0}) : (swapOrd α).cof = α.cof := by
  by_cases h0 : α = 0
  · subst h0; simp only [swapOrd, ↓reduceIte, Ordinal.cof_zero]
  · by_cases h1 : α ≤ ω₁
    · have h1a : swapOrd α = ω₁ + α := by simp only [swapOrd, h0, ↓reduceIte, h1]
      rw [h1a]
      exact Ordinal.cof_add ω₁ h0
    · by_cases h2 : α ≤ ω₁ + ω₁
      · have h2a : swapOrd α = α - ω₁ := by simp only [swapOrd, h0, ↓reduceIte, h1, h2]
        rw [h2a]
        have hgt1 : ω₁ < α := lt_of_not_ge h1
        have hsub_ne : α - ω₁ ≠ 0 := (sub_pos_of_lt hgt1).ne'
        have hadd : (ω₁ + (α - ω₁)).cof = (α - ω₁).cof := Ordinal.cof_add ω₁ hsub_ne
        rw [Ordinal.add_sub_cancel_of_le hgt1.le] at hadd
        exact hadd.symm
      · simp only [swapOrd, h0, ↓reduceIte, h1, h2]

private noncomputable def swapCoord1 (a : Coordinate 1) : Coordinate 1 :=
  coordinate 1 (swapOrd (ordinal a)) (swapOrd_le_omega2 (ordinal_le a))

private theorem ordinal_swapCoord1 (a : Coordinate 1) :
    ordinal (swapCoord1 a) = swapOrd (ordinal a) :=
  ordinal_coordinate 1 _ _

private theorem swapCoord1_invol (a : Coordinate 1) : swapCoord1 (swapCoord1 a) = a := by
  apply ordinal_injective
  rw [ordinal_swapCoord1, ordinal_swapCoord1, swapOrd_invol]

private noncomputable def swapSpaceFun (x : RudinDowker.Space) : RudinDowker.Space where
  coord n := if h : n = 1 then h ▸ swapCoord1 (h ▸ x.coord n) else x.coord n
  cofinalities := by
    obtain ⟨i, hi⟩ := x.cofinalities
    refine ⟨i, fun n ↦ ?_⟩
    by_cases hn : n = 1
    · subst hn
      simpa only [↓reduceDIte, ordinal_swapCoord1, swapOrd_cof] using hi 1
    · simpa only [hn, ↓reduceDIte] using hi n

private theorem swapSpaceFun_coord_one (x : RudinDowker.Space) :
    (swapSpaceFun x).coord 1 = swapCoord1 (x.coord 1) := by
  simp only [swapSpaceFun, ↓reduceDIte]

private theorem swapSpaceFun_coord_ne {x : RudinDowker.Space} {n : ℕ} (hn : n ≠ 1) :
    (swapSpaceFun x).coord n = x.coord n := by
  simp only [swapSpaceFun, hn, ↓reduceDIte]

private theorem swapSpaceFun_invol (x : RudinDowker.Space) :
    swapSpaceFun (swapSpaceFun x) = x := by
  ext n
  by_cases hn : n = 1
  · subst hn
    rw [swapSpaceFun_coord_one, swapSpaceFun_coord_one, swapCoord1_invol]
  · rw [swapSpaceFun_coord_ne hn, swapSpaceFun_coord_ne hn]

private noncomputable def cTwoOmega1 : Coordinate 1 :=
  coordinate 1 (ω₁ + ω₁) omega1_add_omega1_lt_omega2.le

private theorem continuous_swapSpaceFun : Continuous swapSpaceFun := by
  rw [continuous_iff_continuousAt]
  intro x
  rw [ContinuousAt, tendsto_nhds]
  intro U hUo hfxU
  obtain ⟨lower, hfx_box, hbox_sub⟩ := exists_box_self_subset hUo hfxU
  have h1 : ∃ l1 : Coordinate 1, l1 < x.coord 1 ∧
      ∀ a : Coordinate 1, l1 < a → a ≤ x.coord 1 →
        lower 1 < swapCoord1 a ∧ swapCoord1 a ≤ swapCoord1 (x.coord 1) := by
    have hlo : lower 1 < swapCoord1 (x.coord 1) := by
      simpa only [swapSpaceFun_coord_one] using (hfx_box 1).1
    have hxpos : (0 : Ordinal.{0}) < ordinal (x.coord 1) := by
      have := zero_lt_coord x 1
      rw [← ordinal_lt_ordinal, zero, ordinal_coordinate] at this
      exact this
    by_cases hle1 : ordinal (x.coord 1) ≤ ω₁
    · have hfx1 : ordinal (swapCoord1 (x.coord 1)) = ω₁ + ordinal (x.coord 1) := by
        rw [ordinal_swapCoord1]
        simp only [swapOrd, hxpos.ne', ↓reduceIte, hle1]
      have hl_lt : ordinal (lower 1) < ω₁ + ordinal (x.coord 1) :=
        hfx1 ▸ ordinal_lt_ordinal.2 hlo
      let l1_ord : Ordinal.{0} := if ordinal (lower 1) ≤ ω₁ then 0 else ordinal (lower 1) - ω₁
      have hl1_lt : l1_ord < ordinal (x.coord 1) := by
        dsimp only [l1_ord]
        split_ifs with h
        · exact hxpos
        · have hgt : ω₁ < ordinal (lower 1) := lt_of_not_ge h
          have : ω₁ + (ordinal (lower 1) - ω₁) < ω₁ + ordinal (x.coord 1) := by
            rwa [Ordinal.add_sub_cancel_of_le hgt.le]
          exact (add_lt_add_iff_left ω₁).1 this
      let l1 : Coordinate 1 := coordinate 1 l1_ord (hl1_lt.le.trans (ordinal_le _))
      refine ⟨l1, ordinal_lt_ordinal.1 (by simpa [l1] using hl1_lt), fun a hla hax ↦ ?_⟩
      have ha_pos : (0 : Ordinal.{0}) < ordinal a :=
        (zero_le (a := l1_ord)).trans_lt (by simpa [l1] using ordinal_lt_ordinal.2 hla)
      have ha_le1 : ordinal a ≤ ω₁ := (ordinal_le_ordinal.2 hax).trans hle1
      have hsw : ordinal (swapCoord1 a) = ω₁ + ordinal a := by
        rw [ordinal_swapCoord1]
        simp only [swapOrd, ha_pos.ne', ↓reduceIte, ha_le1]
      constructor
      · rw [← ordinal_lt_ordinal, hsw]
        by_cases h : ordinal (lower 1) ≤ ω₁
        · exact h.trans_lt (lt_add_of_pos ha_pos)
        · have hgt : ω₁ < ordinal (lower 1) := lt_of_not_ge h
          have h1' : ordinal (lower 1) - ω₁ < ordinal a := by
            simpa [l1, l1_ord, h] using ordinal_lt_ordinal.2 hla
          rw [← Ordinal.add_sub_cancel_of_le hgt.le]
          exact (add_lt_add_iff_left ω₁).2 h1'
      · rw [← ordinal_le_ordinal, hsw, hfx1]
        exact add_le_add_right (ordinal_le_ordinal.2 hax) ω₁
    · by_cases hle2 : ordinal (x.coord 1) ≤ ω₁ + ω₁
      · have hgt1 : ω₁ < ordinal (x.coord 1) := lt_of_not_ge hle1
        have hfx1 : ordinal (swapCoord1 (x.coord 1)) = ordinal (x.coord 1) - ω₁ := by
          rw [ordinal_swapCoord1]
          simp only [swapOrd, hxpos.ne', ↓reduceIte, hle1, hle2]
        have hl_lt : ordinal (lower 1) < ordinal (x.coord 1) - ω₁ :=
          hfx1 ▸ ordinal_lt_ordinal.2 hlo
        let l1_ord : Ordinal.{0} := ω₁ + ordinal (lower 1)
        have hl1_lt : l1_ord < ordinal (x.coord 1) := by
          calc ω₁ + ordinal (lower 1) < ω₁ + (ordinal (x.coord 1) - ω₁) :=
              (add_lt_add_iff_left ω₁).2 hl_lt
            _ = ordinal (x.coord 1) := Ordinal.add_sub_cancel_of_le hgt1.le
        let l1 : Coordinate 1 := coordinate 1 l1_ord (hl1_lt.le.trans (ordinal_le _))
        refine ⟨l1, ordinal_lt_ordinal.1 (by simpa [l1] using hl1_lt), fun a hla hax ↦ ?_⟩
        have ha_gt1 : ω₁ < ordinal a := by
          have hle_add : ω₁ ≤ ω₁ + ordinal (lower 1) := by
            simp only [le_add_iff_nonneg_right, zero_le]
          exact hle_add.trans_lt (by simpa [l1, l1_ord] using ordinal_lt_ordinal.2 hla)
        have ha_ne0 : ordinal a ≠ 0 := (omega1_pos.trans ha_gt1).ne'
        have ha_le2 : ordinal a ≤ ω₁ + ω₁ := (ordinal_le_ordinal.2 hax).trans hle2
        have hsw : ordinal (swapCoord1 a) = ordinal a - ω₁ := by
          rw [ordinal_swapCoord1]
          simp [swapOrd, ha_ne0, not_le.2 ha_gt1, ha_le2]
        constructor
        · rw [← ordinal_lt_ordinal, hsw]
          have h1' : ω₁ + ordinal (lower 1) < ordinal a := by
            simpa [l1, l1_ord] using ordinal_lt_ordinal.2 hla
          rw [← Ordinal.add_sub_cancel_of_le ha_gt1.le] at h1'
          exact (add_lt_add_iff_left ω₁).1 h1'
        · rw [← ordinal_le_ordinal, hsw, hfx1]
          have hle_a : ω₁ + (ordinal a - ω₁) ≤ ω₁ + (ordinal (x.coord 1) - ω₁) := by
            rw [Ordinal.add_sub_cancel_of_le ha_gt1.le, Ordinal.add_sub_cancel_of_le hgt1.le]
            exact ordinal_le_ordinal.2 hax
          exact (add_le_add_iff_left ω₁).1 hle_a
      · have hgt2 : ω₁ + ω₁ < ordinal (x.coord 1) := lt_of_not_ge hle2
        have hfx1 : swapCoord1 (x.coord 1) = x.coord 1 := by
          apply ordinal_injective
          rw [ordinal_swapCoord1]
          simp only [swapOrd, hxpos.ne', ↓reduceIte, hle1, hle2]
        let l1 : Coordinate 1 := max (lower 1) cTwoOmega1
        have hl1_lt : l1 < x.coord 1 := by
          refine max_lt (hfx1 ▸ hlo) (ordinal_lt_ordinal.1 ?_)
          rw [cTwoOmega1, ordinal_coordinate]
          exact hgt2
        refine ⟨l1, hl1_lt, fun a hla hax ↦ ?_⟩
        have ha_gt2 : ω₁ + ω₁ < ordinal a := by
          have hlt := ordinal_lt_ordinal.2 ((le_max_right _ _).trans_lt hla)
          rw [cTwoOmega1, ordinal_coordinate] at hlt
          exact hlt
        have ha_gt1 : ω₁ < ordinal a := (lt_add_of_pos omega1_pos).trans ha_gt2
        have ha_ne0 : ordinal a ≠ 0 := (omega1_pos.trans ha_gt1).ne'
        have hsw : swapCoord1 a = a := by
          apply ordinal_injective
          rw [ordinal_swapCoord1]
          simp only [swapOrd, ha_ne0, ↓reduceIte, not_le.2 ha_gt1, not_le.2 ha_gt2]
        rw [hsw, hfx1]
        exact ⟨(le_max_left _ _).trans_lt hla, hax⟩
  obtain ⟨l1, hl1_lt, hl1_prop⟩ := h1
  let lower' : Ambient := Function.update lower 1 l1
  have hx_mem : x ∈ box lower' x.coord := fun n ↦ by
    by_cases hn : n = 1
    · subst hn
      exact ⟨by simpa [lower'] using hl1_lt, le_rfl⟩
    · have := (hfx_box n).1
      rw [swapSpaceFun_coord_ne hn] at this
      exact ⟨by simpa [lower', hn] using this, le_rfl⟩
  refine Filter.mem_of_superset ((isOpen_box lower' x.coord).mem_nhds hx_mem) fun y hy ↦ ?_
  apply hbox_sub
  intro n
  by_cases hn : n = 1
  · subst hn
    rw [swapSpaceFun_coord_one, swapSpaceFun_coord_one]
    have hy1 := hy 1
    simp only [lower', Function.update_self] at hy1
    exact hl1_prop (y.coord 1) hy1.1 hy1.2
  · rw [swapSpaceFun_coord_ne hn, swapSpaceFun_coord_ne hn]
    have hyn := hy n
    simp only [lower', Function.update_of_ne hn] at hyn
    exact hyn

private noncomputable def swapHomeo : RudinDowker.Space ≃ₜ RudinDowker.Space where
  toEquiv :=
    { toFun := swapSpaceFun
      invFun := swapSpaceFun
      left_inv := swapSpaceFun_invol
      right_inv := swapSpaceFun_invol }
  continuous_toFun := continuous_swapSpaceFun
  continuous_invFun := continuous_swapSpaceFun

/-- TBE-OP-5741: Rudin's Dowker space is not rigid. -/
theorem disproved : ¬ FrontierMined.PartialMatchRudinDowkerSpaceHasRigid := by
  intro hrig
  have heq := congrArg (fun h : RudinDowker.Space ≃ₜ RudinDowker.Space ↦
    ordinal ((h constantOmegaOne).coord 1)) (hrig.out swapHomeo)
  change ordinal ((swapSpaceFun constantOmegaOne).coord 1) =
    ordinal (constantOmegaOne.coord 1) at heq
  rw [swapSpaceFun_coord_one, ordinal_swapCoord1] at heq
  have hc : ordinal (constantOmegaOne.coord 1) = ω₁ := by
    simp only [constantOmegaOne, ordinal_coordinate]
  rw [hc] at heq
  have hsw : swapOrd ω₁ = ω₁ + ω₁ := by simp only [swapOrd, omega1_pos.ne', ↓reduceIte, Std.le_refl]
  rw [hsw] at heq
  exact (lt_add_of_pos omega1_pos).ne' heq

end TopologyByExample.OpenProblems.Solutions.TbeOp5741

end
end _Consolidated_027

-- Source: TbeOp5749.lean
section _Consolidated_028

/-!
# TBE-OP-5749: the sharp layered space is not bihomogeneous

In a nonempty uniquely homogeneous space that is bihomogeneous, every homeomorphism `f` is an
involution: for a point `x`, a homeomorphism exchanging `x` and `f x` must be `f` itself, by
uniqueness, so `f (f x) = x`, and then `f ∘ f`, fixing `x`, is the identity. A group in which
every element is an involution is abelian. The sharp layered space is uniquely homogeneous with a
nonabelian homeomorphism group, so it is not bihomogeneous. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5749

open TopologyByExample TopologyByExample.OpenProblems

/-- A nonempty uniquely homogeneous bihomogeneous space has an abelian homeomorphism group. -/
theorem abelianHomeomorphismGroup_of_bihomogeneous {Y : Type*} [TopologicalSpace Y]
    [Nonempty Y] (hu : UniquelyHomogeneousSpace Y) (hb : BihomogeneousSpace Y) :
    AbelianHomeomorphismGroup Y := by
  obtain ⟨x⟩ := ‹Nonempty Y›
  have hinv : ∀ (f : Y ≃ₜ Y) (z : Y), f (f z) = z := by
    intro f z
    obtain ⟨h, h1, h2⟩ := hb.out x (f x)
    obtain ⟨u, -, huniq⟩ := hu.out x (f x)
    have hhf : h = f := (huniq h h1).trans (huniq f rfl).symm
    subst hhf
    obtain ⟨v, -, huniq'⟩ := hu.out x x
    have hid : h.trans h = Homeomorph.refl Y :=
      (huniq' (h.trans h) (by simp [h2])).trans (huniq' _ rfl).symm
    simpa only [Homeomorph.trans_apply, Homeomorph.refl_apply,
        id_eq] using congrArg (fun k : Y ≃ₜ Y ↦ k z) hid
  refine ⟨fun f g ↦ Homeomorph.ext fun z ↦ ?_⟩
  simp only [Homeomorph.trans_apply]
  have e1 : g (f (g (f z))) = z := hinv (f.trans g) z
  have e2 : f (g (f z)) = g z := by
    have := congrArg g e1
    rwa [hinv g] at this
  rw [← e2, hinv f]

/-- TBE-OP-5749 fails: the sharp layered space is not bihomogeneous. -/
theorem disproved : ¬ FrontierMined.PartialMatchSharpLayeredSpaceHasBihomogeneous := fun hb ↦
  have : Nonempty Spaces.SharpLayeredSpace.X := ⟨⟨0, 0⟩⟩
  Spaces.SharpLayeredSpace.noncomm
    (abelianHomeomorphismGroup_of_bihomogeneous Spaces.SharpLayeredSpace.unique hb)

end TopologyByExample.OpenProblems.Solutions.TbeOp5749

end
end _Consolidated_028

-- Source: TbeOp5750.lean
section _Consolidated_029

/-!
# TBE-OP-5750: the sharp layered space has a countable homeomorphism group

The sharp layered space has eight points on each integer level, so it is countable. It is
uniquely homogeneous: a homeomorphism is determined by the image of one fixed point. Hence the
homeomorphism group injects into the space and is countable. A short argument; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5750

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.Spaces.SharpLayeredSpace

/-- TBE-OP-5750 holds: the sharp layered space has a countable homeomorphism group. -/
theorem proved :
    FrontierMined.PartialMatchSharpLayeredSpaceHasCountableHomeomorphismGroup := by
  have hX : Countable X := by
    refine Function.Injective.countable (f := fun x : X ↦ (x.n, x.i)) ?_
    rintro ⟨n, i⟩ ⟨m, j⟩ h
    simp only [Prod.mk.injEq] at h
    rw [h.1, h.2]
  refine ⟨Function.Injective.countable (f := fun f : X ≃ₜ X ↦ f ⟨0, 0⟩) fun f g h ↦ ?_⟩
  obtain ⟨u, -, hu⟩ := unique.out ⟨0, 0⟩ (f ⟨0, 0⟩)
  exact (hu f rfl).trans (hu g h.symm).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp5750

end
end _Consolidated_029

-- Source: TbeOp5753.lean
section _Consolidated_030

/-!
# TBE-OP-5753: Solomon space with repeated isolated levels is not countably compact

`IsolatedLevels.proj SolomonVariant.reservoir` is a continuous surjection from
`SolomonVariant.Space` onto `SolomonScattered`. If `SolomonVariant.Space` were countably compact,
then `SolomonScattered` would be countably compact and hence countably metacompact, contradicting
`SolomonScattered.not_countablyMetacompactSpace`. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5753

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5753: `SolomonVariant.Space` is not countably compact. -/
theorem disproved :
    ¬ FrontierMined.PartialMatchSolomonRepeatedIsolatedLevelsHasCountablyCompact := by
  intro h
  have : CountablyCompactSpace SolomonVariant.Space := h
  have hsurj : Function.Surjective (IsolatedLevels.proj SolomonVariant.reservoir) :=
    fun x ↦ ⟨IsolatedLevels.sample SolomonVariant.reservoir x 0,
      IsolatedLevels.proj_sample SolomonVariant.reservoir x 0⟩
  have hcc : CountablyCompactSpace SolomonScattered := by
    refine ⟨?_⟩
    rw [← hsurj.range_eq, ← image_univ]
    exact CountablyCompactSpace.isCountablyCompact_univ.image
      (IsolatedLevels.continuous_proj SolomonVariant.reservoir)
  exact SolomonScattered.not_countablyMetacompactSpace inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5753

end
end _Consolidated_030

-- Source: TbeOp5756.lean
section _Consolidated_031

/-!
# The two-sphere admits no H-space structure

A multiplication would pull the rational fundamental class back to a
two-class with nonzero square on the product, contradicting naturality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5756

/-- The two-sphere does not admit an H-space structure. -/
theorem disproved : ¬FrontierMined.PartialMatchSphereHasHSpace :=
  CWComplexes.sphere_not_hSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5756

end
end _Consolidated_031

-- Source: TbeOp5758.lean
section _Consolidated_032

/-!
# TBE-OP-5758: the bouquet of pseudo-arcs over the split interval is hereditarily separable

We prove `FrontierMined.PartialMatchSplitIntervalPseudoArcHasHereditarilySeparable`. The space is
the one-point compactification of the complement, in the product of the split interval and the
pseudo-arc, of the fibre over the origin of the pseudo-arc. The split interval is a separable
linearly ordered space, hence hereditarily separable; its product with the second countable
pseudo-arc is hereditarily separable, and so are the subspace and its one-point
compactification. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5758

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems TopologicalSpace SplitIntervalPseudoArc
  SuslinCantorCone

/-- A space embedded in a hereditarily separable space is hereditarily separable. -/
theorem hereditarilySeparableSpace_of_isEmbedding {A B : Type*} [TopologicalSpace A]
    [TopologicalSpace B] {f : A → B} (hf : IsEmbedding f) [HereditarilySeparableSpace B] :
    HereditarilySeparableSpace A :=
  ⟨fun T ↦ by
    let e := (hf.comp (IsEmbedding.subtypeVal : IsEmbedding ((↑) : T → A))).toHomeomorph
    have := HereditarilySeparableSpace.out (range (f ∘ ((↑) : T → A)))
    exact e.symm.surjective.denseRange.separableSpace e.symm.continuous⟩

attribute [local instance] origin in
/-- The bouquet of pseudo-arcs over the split interval is hereditarily separable. -/
theorem hereditarilySeparableSpace : HereditarilySeparableSpace Space := by
  have : HereditarilySeparableSpace DoubleArrow :=
    CompactHausdorff.linearlyOrderable_separable_hereditarilySeparable
      ⟨inferInstance, inferInstance⟩
  have : HereditarilySeparableSpace (DoubleArrow × PseudoArcConstruction.Space) :=
    CompactHausdorff.product_hereditarilySeparable_of_secondCountable_right
  have : HereditarilySeparableSpace ↥(bottomFiber DoubleArrow PseudoArcConstruction.Space)ᶜ :=
    hereditarilySeparableSpace_of_isEmbedding IsEmbedding.subtypeVal
  exact CompactHausdorff.onePoint_hereditarilySeparable_iff.2 inferInstance

/-- TBE-OP-5758: the bouquet of pseudo-arcs over the split interval is hereditarily separable. -/
theorem proved : FrontierMined.PartialMatchSplitIntervalPseudoArcHasHereditarilySeparable :=
  hereditarilySeparableSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5758

end
end _Consolidated_032

-- Source: TbeOp5759.lean
section _Consolidated_033

/-!
# TBE-OP-5759: the bouquet of pseudo-arcs over the split interval is separable

We prove `FrontierMined.PartialMatchSplitIntervalPseudoArcHasSeparable`. The space is the quotient
of the product of the split interval and the pseudo-arc collapsing the fibre over the origin of the
pseudo-arc. The split interval is separable and the pseudo-arc is a compact metric space, so the
product is separable, and so is its continuous image under the quotient map. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5759

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems TopologicalSpace SplitIntervalPseudoArc
  SuslinCantorCone

attribute [local instance] origin in
/-- The bouquet of pseudo-arcs over the split interval is separable: it is a continuous image of
the product of the split interval and the pseudo-arc. -/
theorem separableSpace : SeparableSpace Space := by
  have hs : Function.Surjective (collapse DoubleArrow PseudoArcConstruction.Space) :=
    ClosedSetCollapse.surjective ⟨(Classical.arbitrary DoubleArrow, ⊥), rfl⟩
  exact hs.denseRange.separableSpace continuous_collapse

/-- TBE-OP-5759: the bouquet of pseudo-arcs over the split interval is separable. -/
theorem proved : FrontierMined.PartialMatchSplitIntervalPseudoArcHasSeparable :=
  separableSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5759

end
end _Consolidated_033

-- Source: TbeOp5760.lean
section _Consolidated_034

/-!
# TBE-OP-5760: Stationary graph double-fibre quotient is not countably compact

Using `StationaryGraph.exists_above_height`, build two interleaved strictly increasing sequences
`a, b : ℕ → StationaryGraph.Base` with `idx (a n) < idx (b n) < idx (a (n + 1))`, constant height
`1 / 4` along `a`, and constant height `3 / 4` along `b`. Both sequences stay in closed fibres
disjoint from `fibre 0 ∪ fibre 1`. If `StationaryGraph.SpaceNotTS` were countably compact, then
each sequence would have an accumulation point in `Base`, which must be the least upper bound of
its ordinal indices in `StationaryOrdinal.Index` and have the corresponding height. Interleaving
forces both least upper bounds to coincide, yielding `1 / 4 = 3 / 4`, a contradiction. This is a
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5760

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.Conj3ScatteredNormalZD

/-- Height `1 / 4` in `unitInterval`. -/
private def q1 : unitInterval := ⟨1 / 4, by norm_num, by norm_num⟩

/-- Height `3 / 4` in `unitInterval`. -/
private def q3 : unitInterval := ⟨3 / 4, by norm_num, by norm_num⟩

/-- Any accumulation point of a strictly increasing constant-height sequence in
`StationaryGraph.Base` (at height `t ∉ {0, 1}`) lifted to `SpaceNotTS` comes from a point `y` of
`Base` at height `t` whose index is the least upper bound of the sequence's indices. -/
private theorem exists_lub_of_seq (hcc : CountablyCompactSpace StationaryGraph.SpaceNotTS)
    {t : unitInterval} (ht0 : t ≠ 0) (ht1 : t ≠ 1)
    {seq : ℕ → StationaryGraph.Base}
    (hmono : StrictMono fun n ↦ StationaryGraph.idx StationaryOrdinal.frame (seq n))
    (hht : ∀ n, StationaryGraph.height StationaryOrdinal.frame (seq n) = t) :
    ∃ y : StationaryGraph.Base,
      StationaryGraph.height StationaryOrdinal.frame y = t ∧
      IsLUB (range fun n ↦ StationaryGraph.idx StationaryOrdinal.frame (seq n))
        (StationaryGraph.idx StationaryOrdinal.frame y) := by
  let idx := StationaryGraph.idx StationaryOrdinal.frame
  let ht := StationaryGraph.height StationaryOrdinal.frame
  let q := collapseTwoMap (StationaryGraph.fibre 0) (StationaryGraph.fibre 1)
  have hdisj01 : Disjoint (StationaryGraph.fibre 0) (StationaryGraph.fibre 1) := by
    rw [disjoint_left]
    intro x h0 h1
    exact zero_ne_one (h0.symm.trans h1)
  have hnot0 : ∀ n, seq n ∉ StationaryGraph.fibre 0 := fun n h0 ↦ ht0 ((hht n).symm.trans h0)
  have hnot1 : ∀ n, seq n ∉ StationaryGraph.fibre 1 := fun n h1 ↦ ht1 ((hht n).symm.trans h1)
  have hseq_inj : Function.Injective seq := fun _ _ h ↦ hmono.injective (congrArg idx h)
  let f (n : ℕ) : StationaryGraph.SpaceNotTS := q (seq n)
  have hfinj : Function.Injective f := fun m n heq ↦ by
    dsimp only [f] at heq
    have h1 : q (seq m) = .of ⟨seq m, hnot0 m, hnot1 m⟩ := collapseTwoMap_eq_of_iff.2 rfl
    have h2 : q (seq n) = .of ⟨seq n, hnot0 n, hnot1 n⟩ := collapseTwoMap_eq_of_iff.2 rfl
    rw [h1, h2] at heq
    exact hseq_inj (congrArg Subtype.val (CollapseTwo.of.inj heq))
  obtain ⟨p, -, hpacc⟩ := hcc.isCountablyCompact_univ.exists_accPt_of_infinite
    (subset_univ (range f)) (Set.infinite_range_of_injective hfinj)
  have hFt_disj0 : Disjoint (StationaryGraph.fibre t) (StationaryGraph.fibre 0) :=
    disjoint_left.2 fun _ h1 h0 ↦ ht0 (h1.symm.trans h0)
  have hFt_disj1 : Disjoint (StationaryGraph.fibre t) (StationaryGraph.fibre 1) :=
    disjoint_left.2 fun _ h1 h0 ↦ ht1 (h1.symm.trans h0)
  have hFt_cl : IsClosed (q '' StationaryGraph.fibre t) := by
    rw [isClosed_collapseTwo_iff,
      preimage_image_collapseTwoMap_of_saturated hdisj01 (Or.inr hFt_disj0) (Or.inr hFt_disj1)]
    exact isClosed_singleton.preimage StationaryGraph.continuous_height
  have hp_mem : p ∈ q '' StationaryGraph.fibre t := by
    rw [← hFt_cl.closure_eq]
    have hsub : range f ⊆ q '' StationaryGraph.fibre t := by
      rintro _ ⟨n, rfl⟩
      exact ⟨seq n, hht n, rfl⟩
    exact closure_mono hsub (mem_closure_iff_clusterPt.2 hpacc.clusterPt)
  obtain ⟨y, hyht, rfl⟩ := hp_mem
  have hacc_base : ∀ U : Set StationaryGraph.Base, IsOpen U → y ∈ U →
      Disjoint U (StationaryGraph.fibre 0) → Disjoint U (StationaryGraph.fibre 1) →
      ∃ n : ℕ, seq n ∈ U ∧ seq n ≠ y := by
    intro U hUo hyU hU0 hU1
    have hqUo : IsOpen (q '' U) :=
      isOpen_image_collapseTwoMap_of_saturated hdisj01 hUo (Or.inr hU0) (Or.inr hU1)
    obtain ⟨z, ⟨hzqU, ⟨n, rfl⟩⟩, hzne⟩ :=
      accPt_iff_nhds.1 hpacc (q '' U) (hqUo.mem_nhds ⟨y, hyU, rfl⟩)
    have hmemU : seq n ∈ U := by
      have : seq n ∈ q ⁻¹' (q '' U) := hzqU
      rwa [preimage_image_collapseTwoMap_of_saturated hdisj01 (Or.inr hU0) (Or.inr hU1)] at this
    exact ⟨n, hmemU, fun heq ↦ hzne (congrArg q heq)⟩
  let V : Set unitInterval := {0, 1}ᶜ
  have hVo : IsOpen V := (isClosed_singleton.union isClosed_singleton).isOpen_compl
  have htV : t ∈ V := fun h ↦ h.elim ht0 ht1
  have hyV : ht y ∈ V := by
    change StationaryGraph.height StationaryOrdinal.frame y ∈ V
    rwa [hyht]
  have hV_disj0 : ∀ U ⊆ ht ⁻¹' V, Disjoint U (StationaryGraph.fibre 0) := fun U hU ↦
    disjoint_left.2 fun _ hx hx0 ↦ hU hx (Or.inl hx0)
  have hV_disj1 : ∀ U ⊆ ht ⁻¹' V, Disjoint U (StationaryGraph.fibre 1) := fun U hU ↦
    disjoint_left.2 fun _ hx hx1 ↦ hU hx (Or.inr hx1)
  refine ⟨y, hyht, ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    by_contra hlt
    push Not at hlt
    let init : Set StationaryGraph.Base := { z | idx z ≤ idx y }
    let bad : Set StationaryGraph.Base := (seq '' { k : ℕ | k < n }) \ {y}
    have hbad_cl : IsClosed bad := (((Set.finite_lt_nat n).image seq).sdiff).isClosed
    let U : Set StationaryGraph.Base := (init ∩ ht ⁻¹' V) \ bad
    have hUo : IsOpen U :=
      ((StationaryGraph.isClopen_initial (idx y)).2.inter
        (hVo.preimage StationaryGraph.continuous_height)).sdiff hbad_cl
    have hyU : y ∈ U := ⟨⟨le_rfl (a := idx y), hyV⟩, fun h ↦ h.2 rfl⟩
    obtain ⟨m, ⟨⟨hmy, _⟩, hmnotbad⟩, hmne⟩ := hacc_base U hUo hyU
      (hV_disj0 U (sdiff_subset.trans inter_subset_right))
      (hV_disj1 U (sdiff_subset.trans inter_subset_right))
    have hmn : m < n := hmono.lt_iff_lt.1 (hmy.trans_lt hlt)
    exact hmnotbad ⟨⟨m, hmn, rfl⟩, hmne⟩
  · intro u hu
    by_contra hlt
    push Not at hlt
    let U : Set StationaryGraph.Base := StationaryGraph.box StationaryOrdinal.frame u (idx y) V
    have hUo : IsOpen U := StationaryGraph.isOpen_box u (idx y) hVo
    have hyU : y ∈ U := ⟨hlt, le_rfl (a := idx y), hyV⟩
    obtain ⟨n, ⟨hun, _, _⟩, _⟩ := hacc_base U hUo hyU
      (hV_disj0 U fun _ hz ↦ hz.2.2) (hV_disj1 U fun _ hz ↦ hz.2.2)
    exact hun.not_ge (hu ⟨n, rfl⟩)

/-- TBE-OP-5760: `StationaryGraph.SpaceNotTS` is not countably compact. -/
theorem disproved :
    ¬ FrontierMined.PartialMatchStationaryGraphDoubleQuotientHasCountablyCompact := by
  intro hcc
  let idx := StationaryGraph.idx StationaryOrdinal.frame
  let step1 (b : StationaryOrdinal.Index) : StationaryGraph.Base :=
    (StationaryGraph.exists_above_height (F := StationaryOrdinal.frame) q1 b).choose
  have hstep1_gt (b : StationaryOrdinal.Index) : b < idx (step1 b) :=
    (StationaryGraph.exists_above_height (F := StationaryOrdinal.frame) q1 b).choose_spec.1
  have hstep1_ht (b : StationaryOrdinal.Index) :
      StationaryGraph.height StationaryOrdinal.frame (step1 b) = q1 :=
    (StationaryGraph.exists_above_height (F := StationaryOrdinal.frame) q1 b).choose_spec.2
  let step3 (b : StationaryOrdinal.Index) : StationaryGraph.Base :=
    (StationaryGraph.exists_above_height (F := StationaryOrdinal.frame) q3 b).choose
  have hstep3_gt (b : StationaryOrdinal.Index) : b < idx (step3 b) :=
    (StationaryGraph.exists_above_height (F := StationaryOrdinal.frame) q3 b).choose_spec.1
  have hstep3_ht (b : StationaryOrdinal.Index) :
      StationaryGraph.height StationaryOrdinal.frame (step3 b) = q3 :=
    (StationaryGraph.exists_above_height (F := StationaryOrdinal.frame) q3 b).choose_spec.2
  let b0 : StationaryOrdinal.Index := Classical.arbitrary StationaryOrdinal.Index
  let pair : ℕ → StationaryGraph.Base × StationaryGraph.Base :=
    Nat.rec (step1 b0, step3 (idx (step1 b0))) fun _ prev ↦
      (step1 (idx prev.2), step3 (idx (step1 (idx prev.2))))
  let a (n : ℕ) : StationaryGraph.Base := (pair n).1
  let b (n : ℕ) : StationaryGraph.Base := (pair n).2
  have hab : ∀ n, idx (a n) < idx (b n) := fun n ↦ by
    cases n with
    | zero => exact hstep3_gt (idx (step1 b0))
    | succ n => exact hstep3_gt (idx (step1 (idx (pair n).2)))
  have hba : ∀ n, idx (b n) < idx (a (n + 1)) := fun n ↦ hstep1_gt (idx (pair n).2)
  have ha_mono : StrictMono (fun n ↦ idx (a n)) :=
    strictMono_nat_of_lt_succ fun n ↦ (hab n).trans (hba n)
  have hb_mono : StrictMono (fun n ↦ idx (b n)) :=
    strictMono_nat_of_lt_succ fun n ↦ (hba n).trans (hab (n + 1))
  have ha_ht : ∀ n, StationaryGraph.height StationaryOrdinal.frame (a n) = q1 := fun n ↦ by
    cases n with
    | zero => exact hstep1_ht b0
    | succ n => exact hstep1_ht (idx (pair n).2)
  have hb_ht : ∀ n, StationaryGraph.height StationaryOrdinal.frame (b n) = q3 := fun n ↦ by
    cases n with
    | zero => exact hstep3_ht (idx (step1 b0))
    | succ n => exact hstep3_ht (idx (step1 (idx (pair n).2)))
  have hq1_0 : q1 ≠ 0 := fun heq ↦ by
    have h1 : (1 / 4 : ℝ) = 0 := congrArg Subtype.val heq
    norm_num at h1
  have hq1_1 : q1 ≠ 1 := fun heq ↦ by
    have h1 : (1 / 4 : ℝ) = 1 := congrArg Subtype.val heq
    norm_num at h1
  have hq3_0 : q3 ≠ 0 := fun heq ↦ by
    have h1 : (3 / 4 : ℝ) = 0 := congrArg Subtype.val heq
    norm_num at h1
  have hq3_1 : q3 ≠ 1 := fun heq ↦ by
    have h1 : (3 / 4 : ℝ) = 1 := congrArg Subtype.val heq
    norm_num at h1
  obtain ⟨y1, hy1_ht, hy1_lub⟩ := exists_lub_of_seq hcc hq1_0 hq1_1 ha_mono ha_ht
  obtain ⟨y2, hy2_ht, hy2_lub⟩ := exists_lub_of_seq hcc hq3_0 hq3_1 hb_mono hb_ht
  have hle12 : idx y1 ≤ idx y2 := hy1_lub.2 fun _ ⟨n, hn⟩ ↦
    hn ▸ (hab n).le.trans (hy2_lub.1 ⟨n, rfl⟩)
  have hle21 : idx y2 ≤ idx y1 := hy2_lub.2 fun _ ⟨n, hn⟩ ↦
    hn ▸ (hba n).le.trans (hy1_lub.1 ⟨n + 1, rfl⟩)
  have heq : y1 = y2 := StationaryGraph.Graph.ext (Subtype.ext (le_antisymm hle12 hle21))
  have hq13 : q1 = q3 := hy1_ht.symm.trans (heq ▸ hy2_ht)
  have h13 : (1 / 4 : ℝ) = 3 / 4 := congrArg Subtype.val hq13
  norm_num at h13

end TopologyByExample.OpenProblems.Solutions.TbeOp5760

end
end _Consolidated_034

-- Source: TbeOp5715.lean
section _Consolidated_035

/-!
# TBE-OP-5715: the countable power of the real line is strongly locally homogeneous

We prove `FrontierMined.PartialMatchRealPowerHasStronglyLocallyHomogeneous`:
the space `ℕ → ℝ` is strongly locally homogeneous. It is the case `ι = ℕ` of
`RealPowerStrongLocalHomogeneity.stronglyLocallyHomogeneousSpace_pi_real`: for every index type
`ι`, each open cylinder given by a sup-norm ball on finitely many coordinates carries
homeomorphisms fixing its complement that act transitively on it, built from tent-function
perturbations of the identity. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5715

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5715: the countable power of the real line is strongly locally homogeneous. -/
theorem proved : FrontierMined.PartialMatchRealPowerHasStronglyLocallyHomogeneous :=
  RealPowerStrongLocalHomogeneity.stronglyLocallyHomogeneousSpace_pi_real ℕ

end TopologyByExample.OpenProblems.Solutions.TbeOp5715

end
end _Consolidated_035

-- Source: TbeOp5721.lean
section _Consolidated_036

/-!
# TBE-OP-5721: the continuum power of the real line is strongly locally homogeneous

We prove `FrontierMined.PartialMatchRealsContinuumPowerHasStronglyLocallyHomogeneous`:
the space `RealsContinuumPower` (that is, `unitInterval → ℝ`) is strongly locally homogeneous.
It is the case `ι = unitInterval` of
`RealPowerStrongLocalHomogeneity.stronglyLocallyHomogeneousSpace_pi_real`: for every index type
`ι`, each open cylinder given by a sup-norm ball on finitely many coordinates carries
homeomorphisms fixing its complement that act transitively on it, built from tent-function
perturbations of the identity. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5721

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5721: the continuum power of the real line is strongly locally homogeneous. -/
theorem proved : FrontierMined.PartialMatchRealsContinuumPowerHasStronglyLocallyHomogeneous :=
  RealPowerStrongLocalHomogeneity.stronglyLocallyHomogeneousSpace_pi_real unitInterval

end TopologyByExample.OpenProblems.Solutions.TbeOp5721

end
end _Consolidated_036

-- Source: TbeOp5735.lean
section _Consolidated_037

/-!
# TBE-OP-5735: `ℝP³` with an attached interval has uncountably many autohomeomorphisms

The statement asks whether real projective 3-space with a closed interval attached at a point has
a countable homeomorphism group. It does not, and the same holds for any space with an interval
attached: each homeomorphism of `[0, 1]` fixing `0` reparametrizes the interval and, extended by
the identity on the rest, is an autohomeomorphism. The piecewise-linear homeomorphisms sending
`1/2` to `r`, for `r ∈ (0, 1)`, give uncountably many distinct ones. A short argument; not
claimed as new.

The constructions are in `TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5735

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-- TBE-OP-5735 fails: real projective 3-space with an attached interval does not have a countable
homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchRp3StickHasCountableHomeomorphismGroup :=
  cwStick_not_countableHomeomorphismGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5735

end
end _Consolidated_037

-- Source: TbeOp5736.lean
section _Consolidated_038

/-!
# TBE-OP-5736: `ℝP³` with an attached interval has a homeomorphism of infinite order

The statement asks whether every autohomeomorphism of real projective 3-space with a closed
interval attached at a point has finite order. It does not. Reparametrize the interval by the
piecewise-linear homeomorphism of `[0, 1]` that fixes `0` and `1` and halves `[0, 1/2]`, and fix
the rest. Its `n`-th iterate sends the midpoint of the interval to the point at parameter
`1 / 2 ^ (n + 1)`, so no positive iterate is the identity. A short argument; not claimed as new.

The constructions are in `TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5736

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-- TBE-OP-5736 fails: real projective 3-space with an attached interval does not have a torsion
homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchRp3StickHasTorsionHomeomorphismGroup :=
  cwStick_not_torsionHomeomorphismGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5736

end
end _Consolidated_038

-- Source: TbeOp5754.lean
section _Consolidated_039

/-!
# TBE-OP-5754: the cofinite-plus-generic spectrum is not homogeneous

We disprove `FrontierMined.PartialMatchSpecRealsHasHomogeneous`. The generic point is the only
point lying in every nonempty open set, so every homeomorphism fixes it, and it cannot be moved to
a closed point. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5754

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5754 fails: the cofinite-plus-generic spectrum of the reals is not homogeneous. -/
theorem disproved : ¬FrontierMined.PartialMatchSpecRealsHasHomogeneous :=
  fun h ↦ Sweep29AOrbits.specReal_not_openOrbitsSpace (@HomeoGroups.homogeneous_openOrbits _ _ h)

end TopologyByExample.OpenProblems.Solutions.TbeOp5754

end
end _Consolidated_039

-- Source: TbeOp5755.lean
section _Consolidated_040

/-!
# TBE-OP-5755: the cofinite-plus-generic spectrum does not have open homeomorphism orbits

We disprove `FrontierMined.PartialMatchSpecRealsHasOpenOrbits`. The generic point is the only
point lying in every nonempty open set, so every homeomorphism fixes it and its orbit is the
singleton of the generic point. That singleton is not open, since a nonempty open set has finite
complement and there are infinitely many closed points. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5755

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5755 fails: the cofinite-plus-generic spectrum of the reals does not have open
homeomorphism orbits. -/
theorem disproved : ¬FrontierMined.PartialMatchSpecRealsHasOpenOrbits :=
  Sweep29AOrbits.specReal_not_openOrbitsSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5755

end
end _Consolidated_040

-- Source: TbeOp5725.lean
section _Consolidated_041

/-!
# TBE-OP-5725: the rigid compact comb attachment is countable-dimensional

We prove `FrontierMined.PartialMatchRigidCompactCombAttachmentHasCountableDimensional`.
The comb space is a closed subset of the plane, so it is finite-dimensional; its product with
`[0, 1]` is a product of two compact finite-dimensional spaces, hence finite-dimensional; and the
rigid dendrite attachment over a compact finite-dimensional base is finite-dimensional. A
finite-dimensional separable metrizable space is countable-dimensional. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5725

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5725 holds: the rigid compact comb attachment is countable-dimensional. -/
theorem proved : FrontierMined.PartialMatchRigidCompactCombAttachmentHasCountableDimensional :=
  Sweep29CComb.countableDimensionalSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5725

end
end _Consolidated_041

-- Source: TbeOp5727.lean
section _Consolidated_042

/-!
# TBE-OP-5727: the rigid compact comb attachment has no countable dispersion set

We disprove `FrontierMined.PartialMatchRigidCompactCombAttachmentHasHasCountableDispersionSet`.
The base of the attachment, the comb space times `[0, 1]`, embeds in it as a closed
subspace, and contains the square formed by the base segment of the comb times `[0, 1]`. The
plane maps continuously and injectively into that square, and the plane has no countable
dispersion set; a continuous injection pulls a countable dispersion set back, so none of these
spaces has one. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5727

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5727 fails: the rigid compact comb attachment has no countable dispersion set. -/
theorem disproved :
    ¬FrontierMined.PartialMatchRigidCompactCombAttachmentHasHasCountableDispersionSet :=
  Sweep29CComb.not_hasCountableDispersionSet

end TopologyByExample.OpenProblems.Solutions.TbeOp5727

end
end _Consolidated_042

-- Source: TbeOp5728.lean
section _Consolidated_043

/-!
# TBE-OP-5728: the rigid compact comb attachment is weakly infinite-dimensional

We prove `FrontierMined.PartialMatchRigidCompactCombAttachmentHasWeaklyInfiniteDimensional`.
The space is finite-dimensional (the comb space times `[0, 1]` is a compact finite-dimensional
base, and the rigid dendrite attachment preserves finite dimension over such a base), hence
countable-dimensional, and a countable-dimensional separable metrizable space is weakly
infinite-dimensional. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5728

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5728 holds: the rigid compact comb attachment is weakly infinite-dimensional. -/
theorem proved : FrontierMined.PartialMatchRigidCompactCombAttachmentHasWeaklyInfiniteDimensional :=
  Sweep29CComb.weaklyInfiniteDimensionalSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5728

end
end _Consolidated_043

-- Source: TbeOp5730.lean
section _Consolidated_044

/-!
# TBE-OP-5730: the rigid nowhere locally compact Polish space is not locally connected

We disprove `FrontierMined.PartialMatchRigidNowhereLocallyCompactPolishHasLocallyConnected`.
The space is the product of Baire space with the rigid dendrite minus one point above each
member of a countable set of base points. Baire space is uncountable, so some base point carries
no deleted point and its whole fibre, a copy of the rigid dendrite, lies in the space.
If the space were locally connected, the component of a point `(b, d)` of such a fibre would be
open. Its projection to Baire space is connected, hence a single point, so the component lies in
the fibre over `b`. But every neighbourhood of `(b, d)` contains a point `(c, d)` with `c ≠ b` a
base point carrying no deleted point. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5730

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5730 fails: the rigid nowhere locally compact Polish space is not locally
connected. -/
theorem disproved :
    ¬FrontierMined.PartialMatchRigidNowhereLocallyCompactPolishHasLocallyConnected :=
  Sweep29CRigidPolish.not_locallyConnectedSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5730

end
end _Consolidated_044

-- Source: TbeOp5732.lean
section _Consolidated_045

/-!
# TBE-OP-5732: the rigid nowhere locally compact Polish space is not totally disconnected

We disprove `FrontierMined.PartialMatchRigidNowhereLocallyCompactPolishHasTotallyDisconnected`.
The space is the product of Baire space with the rigid dendrite minus one point above each
member of a countable set of base points. Baire space is uncountable, so some base point carries
no deleted point and its whole fibre, a copy of the rigid dendrite, lies in the space.
That fibre is connected and has more than one point. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5732

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5732 fails: the rigid nowhere locally compact Polish space is not totally
disconnected. -/
theorem disproved :
    ¬FrontierMined.PartialMatchRigidNowhereLocallyCompactPolishHasTotallyDisconnected :=
  Sweep29CRigidPolish.not_totallyDisconnectedSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5732

end
end _Consolidated_045

-- Source: TbeOp5733.lean
section _Consolidated_046

/-!
# TBE-OP-5733: the rigid nowhere locally compact Polish space is not totally separated

We disprove `FrontierMined.PartialMatchRigidNowhereLocallyCompactPolishHasTotallySeparated`.
The space is the product of Baire space with the rigid dendrite minus one point above each
member of a countable set of base points. Baire space is uncountable, so some base point carries
no deleted point and its whole fibre, a copy of the rigid dendrite, lies in the space.
That fibre is connected and has more than one point, so the space is not even totally
disconnected. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5733

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5733 fails: the rigid nowhere locally compact Polish space is not totally
separated. -/
theorem disproved :
    ¬FrontierMined.PartialMatchRigidNowhereLocallyCompactPolishHasTotallySeparated :=
  fun h ↦ Sweep29CRigidPolish.not_totallyDisconnectedSpace
    (@TotallySeparatedSpace.totallyDisconnectedSpace _ _ h)

end TopologyByExample.OpenProblems.Solutions.TbeOp5733

end
end _Consolidated_046

-- Source: TbeOp5739.lean
section _Consolidated_047

/-!
# TBE-OP-5739: Complete arc space over Rudin's Dowker space is not separable

`RudinArcSpace` is `CompleteArcSpace RudinDowker.Space`. Since `RudinDowker.Space` has
cardinality at least the continuum (`RudinDowker.continuum_le_cardinal`), it is uncountable, so
`RudinArcSpace` has uncountably many pairwise disjoint open arcs and is not separable. This is a
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5739

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5739: `RudinArcSpace` is not separable. -/
theorem disproved : ¬ FrontierMined.PartialMatchRudinArcSpaceHasSeparable := by
  have hunc : ¬Countable RudinDowker.Space := fun _ ↦
    (not_le_of_gt Cardinal.aleph0_lt_continuum)
      (RudinDowker.continuum_le_cardinal.trans (Cardinal.mk_le_aleph0 (α := RudinDowker.Space)))
  exact completeArcSpace_not_separableSpace_of_uncountable hunc

end TopologyByExample.OpenProblems.Solutions.TbeOp5739

end
end _Consolidated_047

-- Source: TbeOp5740.lean
section _Consolidated_048

/-!
# TBE-OP-5740: Complete Bernstein space over Rudin's Dowker space is not weakly locally compact

`RudinBernsteinSpace` is `CompleteBernsteinSpace RudinDowker.Space`. Since `RudinDowker.Space` is
an infinite Hausdorff space (having cardinality at least the continuum),
`completeBernsteinSpace_not_weaklyLocallyCompactSpace` rules out weak local compactness. This is a
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5740

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5740: `RudinBernsteinSpace` is not weakly locally compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchRudinBernsteinSpaceHasWeaklyLocallyCompact := by
  have : Infinite RudinDowker.Space := not_finite_iff_infinite.mp fun _ ↦
    (not_le_of_gt Cardinal.aleph0_lt_continuum)
      (RudinDowker.continuum_le_cardinal.trans (Cardinal.mk_le_aleph0 (α := RudinDowker.Space)))
  exact completeBernsteinSpace_not_weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5740

end
end _Consolidated_048

-- Source: TbeOp5746.lean
section _Consolidated_049

/-!
# TBE-OP-5746: Complete Bernstein space over Scott's modified Arens square is not countably compact

`ScottArensBernsteinSpace` is `CompleteBernsteinSpace ScottArensSquare`. Since `ScottArensSquare`
is a nontrivial $T_1$ space, a single Bernstein edge contains an infinite closed discrete set, so
the space is not countably compact. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5746

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5746: `ScottArensBernsteinSpace` is not countably compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchScottArensBernsteinSpaceHasCountablyCompact := by
  have : Nontrivial ScottArensSquare :=
    ⟨⟨⟨ArensPlane.mk 0 0, ScottArensSquare.isArensSet.left_mem⟩,
      ⟨ArensPlane.mk 1 0, ScottArensSquare.isArensSet.right_mem⟩,
      fun h ↦ by
        have hx : (ArensPlane.mk 0 0).x = (ArensPlane.mk 1 0).x :=
          congrArg (fun p : ScottArensSquare ↦ p.val.x) h
        norm_num at hx⟩⟩
  exact completeBernsteinSpace_not_countablyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5746

end
end _Consolidated_049

-- Source: TbeOp5747.lean
section _Consolidated_050

/-!
# TBE-OP-5747: Complete Bernstein space over Scott's modified Arens square is not second countable

`ScottArensBernsteinSpace` is `CompleteBernsteinSpace ScottArensSquare`. Since `ScottArensSquare`
is an infinite Hausdorff space (having no isolated points while nonempty),
`ScottArensBernsteinSpace` is not first countable and hence not second countable. This is a short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5747

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5747: `ScottArensBernsteinSpace` is not second countable. -/
theorem disproved : ¬ FrontierMined.PartialMatchScottArensBernsteinSpaceHasSecondCountable := by
  intro h
  have : SecondCountableTopology ScottArensBernsteinSpace := h
  have : Nonempty ScottArensSquare :=
    ⟨⟨ArensPlane.mk 0 0, ScottArensSquare.isArensSet.left_mem⟩⟩
  have : Infinite ScottArensSquare := not_finite_iff_infinite.mp fun _ ↦ by
    have : DiscreteTopology ScottArensSquare := inferInstance
    exact ScottArensSquare.not_hasIsolatedPoint ⟨Classical.arbitrary _, isOpen_discrete _⟩
  exact completeBernsteinSpace_not_firstCountableTopology (X := ScottArensSquare) inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5747

end
end _Consolidated_050

-- Source: TbeOp5748.lean
section _Consolidated_051

/-!
# TBE-OP-5748: Complete Bernstein space over Scott's modified Arens square is not σ-compact

`ScottArensBernsteinSpace` is `CompleteBernsteinSpace ScottArensSquare`. Since `ScottArensSquare`
is a nontrivial $T_1$ space, `completeBernsteinSpace_not_sigmaCompactSpace` shows that σ-compactness
would make `BernsteinPlane.carrier` σ-compact, contradicting `BernsteinPlane.not_sigmaCompactSpace`.
This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5748

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5748: `ScottArensBernsteinSpace` is not σ-compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchScottArensBernsteinSpaceHasSigmaCompact := by
  have : Nontrivial ScottArensSquare :=
    ⟨⟨⟨ArensPlane.mk 0 0, ScottArensSquare.isArensSet.left_mem⟩,
      ⟨ArensPlane.mk 1 0, ScottArensSquare.isArensSet.right_mem⟩,
      fun h ↦ by
        have hx : (ArensPlane.mk 0 0).x = (ArensPlane.mk 1 0).x :=
          congrArg (fun p : ScottArensSquare ↦ p.val.x) h
        norm_num at hx⟩⟩
  exact completeBernsteinSpace_not_sigmaCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5748

end
end _Consolidated_051

-- Source: TbeOp5762.lean
section _Consolidated_052

/-!
# TBE-OP-5762: Global Swingle expansion with an Arens square summand is not countably compact

`SwingleArensGlobal` maps continuously and bijectively onto
`RadialGraph Swingle.basePoint (NaturalsContinuumPower ⊕ ArensSquare)` via
`DenseFilterExpansion.Data.continuous_forget`. If `SwingleArensGlobal` were countably compact,
then the `RadialGraph` space would be countably compact, hence its closed subspace
`NaturalsContinuumPower ⊕ ArensSquare` (`RadialGraph.isClosedEmbedding_fibre`), its closed
subspace `NaturalsContinuumPower`, and its continuous surjective projection onto the discrete
natural numbers `ℕ` would all be countably compact, a contradiction. This is a short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5762

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5762: `SwingleArensGlobal` is not countably compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchSwingleArensGlobalHasCountablyCompact := by
  intro h
  have : CountablyCompactSpace SwingleArensGlobal := h
  have : TopologicalSpace.SeparableSpace NaturalsContinuumPower :=
    NaturalsContinuumPower.separableSpace
  let D := NaturalsContinuumPower ⊕ ArensSquare
  let d := Swingle.graphData D
  have hcc_rg : CountablyCompactSpace (RadialGraph Swingle.basePoint D) := by
    refine ⟨?_⟩
    rw [← (d.forget univ).surjective.range_eq, ← image_univ]
    exact CountablyCompactSpace.isCountablyCompact_univ.image (d.continuous_forget univ)
  have hcc_D : CountablyCompactSpace D :=
    countablyCompactSpace_of_isClosedEmbedding
      (RadialGraph.isClosedEmbedding_fibre (p := Swingle.basePoint) (D := D))
  have hcc_pow : CountablyCompactSpace NaturalsContinuumPower :=
    countablyCompactSpace_of_isClosedEmbedding
      (IsClosedEmbedding.inl (X := NaturalsContinuumPower) (Y := ArensSquare))
  have hcc_nat : CountablyCompactSpace ℕ := by
    refine ⟨?_⟩
    let ev : NaturalsContinuumPower → ℕ := fun f ↦ f 0
    have hev_cont : Continuous ev := continuous_apply 0
    have hev_surj : Function.Surjective ev := fun n ↦ ⟨fun _ ↦ n, rfl⟩
    rw [← hev_surj.range_eq, ← image_univ]
    exact CountablyCompactSpace.isCountablyCompact_univ.image hev_cont
  have hfin : (univ : Set ℕ).Finite := finite_of_forall_isClosed fun _ _ ↦ isClosed_discrete _
  exact Set.infinite_univ hfin

end TopologyByExample.OpenProblems.Solutions.TbeOp5762

end
end _Consolidated_052

-- Source: TbeOp5713.lean
section _Consolidated_053

/-!
# TBE-OP-5713: the real layered space does not have a torsion homeomorphism group

The real layered space has integer levels, each an ordered copy of `ℝ`, with the topology of
upper sets of a partial order. The map `(n, t) ↦ (n, t + 1)` preserves the order, so it is a
homeomorphism; its `k`-th iterate sends `(0, 0)` to `(0, k)`, so no positive iterate is the
identity. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5713

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.Spaces.RealLayeredSpace TopologyByExample.OpenProblems.Solutions.TbeOp5711

/-- The iterates of the shift by one within a level. -/
theorem iterate_shift (k : ℕ) (x : X) : (shift 0 1 : X → X)^[k] x = ⟨x.n, x.r + k⟩ := by
  induction k with
  | zero => simp only [Function.iterate_zero, id_eq, CharP.cast_eq_zero, add_zero]
  | succ k ih =>
    rw [Function.iterate_succ_apply', ih, shift_apply]
    push_cast
    congr 1 <;> ring

/-- TBE-OP-5713 fails: the real layered space does not have a torsion homeomorphism group. -/
theorem disproved : ¬ FrontierMined.PartialMatchRealLayeredSpaceHasTorsionHomeomorphismGroup := by
  rintro ⟨h⟩
  obtain ⟨k, hk, hid⟩ := h (shift 0 1)
  have := congrArg X.r (congrFun hid ⟨0, 0⟩)
  rw [iterate_shift] at this
  simp only [zero_add, id_eq, Nat.cast_eq_zero] at this
  omega

end TopologyByExample.OpenProblems.Solutions.TbeOp5713

end
end _Consolidated_053

-- Source: TbeOp5757.lean
section _Consolidated_054

/-!
# TBE-OP-5757: the bouquet of pseudo-arcs over the split interval is not Corson compact

We prove `¬ FrontierMined.PartialMatchSplitIntervalPseudoArcHasCorsonCompact`. A separable
Corson compact space is metrizable. The space is separable (TBE-OP-5759: a continuous image of the
product of the split interval and the pseudo-arc) and it is not metrizable, since a fibre away from
the collapsed point contains a closed copy of the split interval. A short argument; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5757

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5757: the bouquet of pseudo-arcs over the split interval is not Corson compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchSplitIntervalPseudoArcHasCorsonCompact :=
  fun h ↦ haveI := TbeOp5759.separableSpace
  SplitIntervalPseudoArc.not_metrizableSpace
    (@CompactHausdorff.corsonCompact_separable_metrizable _ _ h _)

end TopologyByExample.OpenProblems.Solutions.TbeOp5757

end
end _Consolidated_054
