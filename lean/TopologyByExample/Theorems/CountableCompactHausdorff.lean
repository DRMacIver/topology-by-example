/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Sigma
public import Mathlib.Order.Sum.Order
public import Mathlib.SetTheory.Ordinal.Arithmetic
public import Mathlib.Topology.Order.Compact
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.FewerThanContinuum
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.SmallPropertySets

/-!
# Countable compact Hausdorff spaces

This file proves:
* `ordinalTopologySpace_of_compact_t2_countable`: every countable compact Hausdorff space admits a
  compatible well-order topology (the Mazurkiewicz–Sierpiński theorem).
* `finitelyManyOrbits_of_compact_t2_countable_finiteCBRank`: every countable compact Hausdorff
  space of finite Cantor–Bendixson rank has finitely many autohomeomorphism orbits.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Order

namespace TopologyByExample.CountableCompactHausdorff

universe u

/-! ### Shared helpers for compact zero-dimensional Hausdorff spaces -/

/-- If a compact topology `τ` is finer than a Hausdorff topology `σ` (`τ ≤ σ`), then `τ = σ`. -/
private theorem topology_eq_of_le_compact_t2 {X : Type u} {τ σ : TopologicalSpace X}
    (hcomp : @CompactSpace X τ) (ht2 : @T2Space X σ) (hle : τ ≤ σ) : τ = σ := by
  have hcont : @Continuous X X τ σ id := continuous_id_iff_le.mpr hle
  let h := @Continuous.homeoOfEquivCompactToT2 X X τ σ hcomp ht2 (Equiv.refl X) hcont
  refine TopologicalSpace.ext_iff.mpr fun s ↦ ?_
  have hiff := @Homeomorph.isOpen_preimage X X τ σ h s
  exact hiff

/-- Every countable compact Hausdorff space is scattered. -/
private theorem scattered_of_compact_t2_countable {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [Countable X] : ScatteredSpace X := by
  by_contra h
  have hge := SmallPropertySets.not_card_lt_continuum_of_compact_t2_not_scattered h
  exact hge (Cardinal.mk_le_aleph0.trans_lt Cardinal.aleph0_lt_continuum)

/-- Every countable compact Hausdorff space is zero-dimensional. -/
private theorem zeroDim_of_compact_t2_countable {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [Countable X] : ZeroDimensionalSpace X := by
  have : TotallySeparatedSpace X :=
    totallySeparatedSpace_of_mk_lt_continuum
      (Cardinal.mk_le_aleph0.trans_lt Cardinal.aleph0_lt_continuum)
  infer_instance

/-- Every countable compact Hausdorff space is first countable. -/
private theorem firstCountable_of_compact_t2_countable {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [Countable X] : FirstCountableTopology X := by
  have : CechCompleteSpace X := CechCompleteSpace.of_weaklyLocallyCompact
  have hgdelta : ∀ x : X, IsGδ ({x} : Set X) := fun x ↦ by
    have heq : ({x} : Set X) = ⋂ y : {y : X // y ≠ x}, ({y.val} : Set X)ᶜ := by
      ext z
      simp only [mem_singleton_iff, mem_iInter, mem_compl_iff, Subtype.forall]
      exact ⟨fun hzx y hy hzy ↦ hy (hzy.symm.trans hzx),
        fun hall ↦ by_contra fun hzx ↦ hall z hzx rfl⟩
    rw [heq]
    exact IsGδ.iInter_of_isOpen fun y ↦ isClosed_singleton.isOpen_compl
  exact firstCountable_of_cech_of_gdelta hgdelta

/-- In a compact zero-dimensional Hausdorff space, disjoint closed sets are separated by a
clopen set. -/
private theorem exists_isClopen_sep {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [ZeroDimensionalSpace X]
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ Disjoint U B := by
  have hpoint : ∀ x ∈ A, ∃ V : Set X, IsClopen V ∧ x ∈ V ∧ Disjoint V B := by
    intro x hxA
    have hxBc : x ∈ Bᶜ := disjoint_left.mp hAB hxA
    obtain ⟨V, ⟨hVclop, hxV⟩, hVBc⟩ :=
      (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp inferInstance x).mem_iff.mp
        (hB.isOpen_compl.mem_nhds hxBc)
    exact ⟨V, hVclop, hxV, disjoint_left.mpr fun _ hzV hzB ↦ hVBc hzV hzB⟩
  choose V hVclop hxV hVB using hpoint
  have hcov : A ⊆ ⋃ x : A, V x.val x.property := fun x hx ↦
    mem_iUnion.mpr ⟨⟨x, hx⟩, hxV x hx⟩
  obtain ⟨s, hs⟩ := hA.isCompact.elim_finite_subcover (fun x : A ↦ V x.val x.property)
    (fun x ↦ (hVclop x.val x.property).isOpen) hcov
  refine ⟨⋃ x ∈ s, V x.val x.property, ?_, hs, ?_⟩
  · exact s.finite_toSet.isClopen_biUnion fun x _ ↦ hVclop x.val x.property
  · rw [disjoint_iUnion_left]
    intro x
    rw [disjoint_iUnion_left]
    intro _
    exact hVB x.val x.property

/-- A decreasing clopen neighbourhood basis at a point `p` in a countable compact Hausdorff space,
starting at `univ`. -/
private theorem exists_clopen_antitone_basis {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [Countable X] (p : X) :
    ∃ V : ℕ → Set X, V 0 = univ ∧ (∀ n, IsClopen (V n)) ∧ (∀ n, p ∈ V n) ∧
      Antitone V ∧ (𝓝 p).HasBasis (fun _ ↦ True) V := by
  classical
  have : ZeroDimensionalSpace X := zeroDim_of_compact_t2_countable
  have : FirstCountableTopology X := firstCountable_of_compact_t2_countable
  obtain ⟨W, hWbas, _⟩ := exists_antitone_basis (𝓝 p)
  have hCex : ∀ n : ℕ, ∃ C : Set X, (IsClopen C ∧ p ∈ C) ∧ C ⊆ W n := fun n ↦
    (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp inferInstance p).mem_iff.mp
      (hWbas.mem_of_mem (trivial : True))
  choose C hC using hCex
  let V : ℕ → Set X := fun n ↦ Nat.rec univ (fun k prev ↦ prev ∩ C k) n
  have hV0 : V 0 = univ := rfl
  have hVclop : ∀ n, IsClopen (V n) := by
    intro n
    induction n with
    | zero => exact isClopen_univ
    | succ k ih => exact ih.inter (hC k).1.1
  have hVp : ∀ n, p ∈ V n := by
    intro n
    induction n with
    | zero => exact mem_univ p
    | succ k ih => exact ⟨ih, (hC k).1.2⟩
  have hVanti : Antitone V := antitone_nat_of_succ_le fun k ↦ inter_subset_left
  have hVbas : (𝓝 p).HasBasis (fun _ ↦ True) V := by
    refine ⟨fun s ↦ ⟨fun hs ↦ ?_, ?_⟩⟩
    · obtain ⟨n, -, hn⟩ := hWbas.mem_iff.mp hs
      exact ⟨n + 1, trivial, inter_subset_right.trans ((hC n).2.trans hn)⟩
    · rintro ⟨n, -, hn⟩
      exact mem_of_superset ((hVclop n).isOpen.mem_nhds (hVp n)) hn
  exact ⟨V, hV0, hVclop, hVp, hVanti, hVbas⟩

/-! ### Transfinite Cantor–Bendixson derivatives -/

/-- Transfinite Cantor–Bendixson derivative `cbTrans α s` of a set `s`. -/
private noncomputable def cbTrans {X : Type u} [TopologicalSpace X] :
    Ordinal.{u} → Set X → Set X :=
  fun α s ↦ Ordinal.limitRecOn α s (fun _ prev ↦ cbDerivedSet prev)
    (fun l _ f ↦ ⋂ β : Iio l, f β.val β.property)

private theorem cbTrans_zero {X : Type u} [TopologicalSpace X] (s : Set X) :
    cbTrans 0 s = s :=
  Ordinal.limitRecOn_zero _ _ _

private theorem cbTrans_add_one {X : Type u} [TopologicalSpace X] (α : Ordinal.{u}) (s : Set X) :
    cbTrans (α + 1) s = cbDerivedSet (cbTrans α s) :=
  Ordinal.limitRecOn_add_one α _ _ _

private theorem cbTrans_limit {X : Type u} [TopologicalSpace X] {l : Ordinal.{u}}
    (hl : Order.IsSuccLimit l) (s : Set X) :
    cbTrans l s = ⋂ β : Iio l, cbTrans β.val s :=
  Ordinal.limitRecOn_limit l _ _ _ hl

private theorem cbTrans_antitone {X : Type u} [TopologicalSpace X] (s : Set X) :
    Antitone (fun α : Ordinal.{u} ↦ cbTrans α s) := by
  intro α β hαβ
  induction β using Ordinal.limitRecOn with
  | zero =>
    have h0 : α = 0 := nonpos_iff_eq_zero.mp hαβ
    rw [h0]
  | add_one γ ih =>
    rcases eq_or_lt_of_le hαβ with rfl | hlt
    · exact Subset.rfl
    · change cbTrans (γ + 1) s ⊆ cbTrans α s
      rw [cbTrans_add_one]
      exact Subset.trans (fun _ hx ↦ hx.1) (ih (Order.lt_add_one_iff.mp hlt))
  | limit l hl ih =>
    rcases eq_or_lt_of_le hαβ with rfl | hlt
    · exact Subset.rfl
    · change cbTrans l s ⊆ cbTrans α s
      rw [cbTrans_limit hl]
      exact iInter_subset (fun β : Iio l ↦ cbTrans β.val s) ⟨α, hlt⟩

private theorem isClosed_cbDerivedSet {X : Type u} [TopologicalSpace X] {s : Set X}
    (hs : IsClosed s) : IsClosed (cbDerivedSet s) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  by_cases hxs : x ∈ s
  · simp only [mem_compl_iff, cbDerivedSet, mem_ofPred_eq, hxs, true_and,
      mem_closure_iff_nhds, not_forall] at hx
    obtain ⟨U, hU, hdisj⟩ := hx
    obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.mp hU
    refine ⟨V, ?_, hVo, hxV⟩
    intro y hyV hyder
    have hy_ne : y ≠ x := fun hyx ↦ by
      subst hyx
      obtain ⟨z, hzV, hzs, hzx⟩ := mem_closure_iff.mp hyder.2 V hVo hxV
      exact hdisj ⟨z, hVU hzV, hzs, hzx⟩
    exact hdisj ⟨y, hVU hyV, hyder.1, hy_ne⟩
  · refine ⟨sᶜ, ?_, hs.isOpen_compl, hxs⟩
    intro y hyc hyder
    exact hyc hyder.1

private theorem isClosed_cbTrans {X : Type u} [TopologicalSpace X] {s : Set X}
    (hs : IsClosed s) (α : Ordinal.{u}) : IsClosed (cbTrans α s) := by
  induction α using Ordinal.limitRecOn with
  | zero => rw [cbTrans_zero]; exact hs
  | add_one γ ih => rw [cbTrans_add_one]; exact isClosed_cbDerivedSet ih
  | limit l hl ih =>
    rw [cbTrans_limit hl]
    exact isClosed_iInter fun β ↦ ih β.val β.property

/-- `cbTrans` commutes with clopen subspaces: `cbTrans α U = cbTrans α univ ∩ U`. -/
private theorem cbTrans_clopen_eq_inter {X : Type u} [TopologicalSpace X] {U : Set X}
    (hU : IsClopen U) (α : Ordinal.{u}) :
    cbTrans α U = cbTrans α univ ∩ U := by
  induction α using Ordinal.limitRecOn with
  | zero => simp [cbTrans_zero]
  | add_one γ ih =>
    rw [cbTrans_add_one, cbTrans_add_one, ih]
    ext x
    simp only [cbDerivedSet, mem_ofPred_eq, mem_inter_iff]
    constructor
    · rintro ⟨⟨hxγ, hxU⟩, hxcl⟩
      refine ⟨⟨hxγ, ?_⟩, hxU⟩
      exact closure_mono (sdiff_subset_sdiff_left inter_subset_left) hxcl
    · rintro ⟨⟨hxγ, hxcl⟩, hxU⟩
      refine ⟨⟨hxγ, hxU⟩, ?_⟩
      rw [mem_closure_iff]
      intro W hWo hxW
      obtain ⟨y, ⟨hyW, hyU⟩, hyγ, hyx⟩ :=
        mem_closure_iff.mp hxcl (W ∩ U) (hWo.inter hU.isOpen) ⟨hxW, hxU⟩
      exact ⟨y, hyW, ⟨hyγ, hyU⟩, hyx⟩
  | limit l hl ih =>
    rw [cbTrans_limit hl, cbTrans_limit hl]
    ext x
    simp only [mem_iInter, mem_inter_iff]
    constructor
    · intro hx
      have h0 : (0 : Ordinal.{u}) < l := hl.pos
      have hxU : x ∈ U := ((ih 0 h0) ▸ hx ⟨0, h0⟩).2
      exact ⟨fun β ↦ ((ih β.val β.property) ▸ hx β).1, hxU⟩
    · rintro ⟨h1, h2⟩ β
      rw [ih β.val β.property]
      exact ⟨h1 β, h2⟩

/-- `cbTrans` passes through subtype embeddings. -/
private theorem cbTrans_subtype_val {X : Type u} [TopologicalSpace X] {D : Set X}
    (α : Ordinal.{u}) (s : Set D) :
    Subtype.val '' cbTrans α s = cbTrans α (Subtype.val '' s) := by
  induction α using Ordinal.limitRecOn with
  | zero => simp [cbTrans_zero]
  | add_one γ ih =>
    rw [cbTrans_add_one, cbTrans_add_one, ← ih]
    ext x
    constructor
    · rintro ⟨⟨x, hxD⟩, ⟨hxs, hxcl⟩, rfl⟩
      refine ⟨⟨⟨x, hxD⟩, hxs, rfl⟩, ?_⟩
      rw [mem_closure_iff]
      intro U hUo hxU
      have hpre : IsOpen (Subtype.val ⁻¹' U : Set D) := hUo.preimage continuous_subtypeVal
      obtain ⟨y, hyU, hys, hyx⟩ := mem_closure_iff.mp hxcl _ hpre hxU
      exact ⟨y.val, hyU, ⟨y, hys, rfl⟩, fun h ↦ hyx (Subtype.ext h)⟩
    · rintro ⟨⟨⟨x, hxD⟩, hxs, rfl⟩, hxcl⟩
      refine ⟨⟨x, hxD⟩, ⟨hxs, ?_⟩, rfl⟩
      rw [mem_closure_iff]
      intro U hUo hxU
      obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
      obtain ⟨y, hyW, ⟨z, hzs, rfl⟩, hzx⟩ := mem_closure_iff.mp hxcl W hWo hxU
      exact ⟨z, hyW, hzs, fun h ↦ hzx (congrArg Subtype.val h)⟩
  | limit l hl ih =>
    rw [cbTrans_limit hl, cbTrans_limit hl]
    ext x
    simp only [mem_image, mem_iInter]
    constructor
    · rintro ⟨y, hy, rfl⟩ β
      rw [← ih β.val β.property]
      exact ⟨y, hy β, rfl⟩
    · intro hx
      have h0 : (0 : Ordinal.{u}) < l := hl.pos
      have hx0 := hx ⟨0, h0⟩
      rw [← ih 0 h0] at hx0
      obtain ⟨y, _, rfl⟩ := hx0
      refine ⟨y, fun β ↦ ?_, rfl⟩
      have hxβ := hx β
      rw [← ih β.val β.property] at hxβ
      obtain ⟨z, hz, hzy⟩ := hxβ
      exact (Subtype.ext hzy) ▸ hz

/-- In a scattered space, `cbTrans α univ` eventually becomes empty. -/
private theorem exists_cbTrans_eq_empty {X : Type u} [TopologicalSpace X] [ScatteredSpace X] :
    ∃ α : Ordinal.{u}, cbTrans α (univ : Set X) = ∅ := by
  by_contra hall
  push Not at hall
  have hstrict : ∀ α : Ordinal.{u}, cbTrans (α + 1) (univ : Set X) ⊂ cbTrans α univ := by
    intro α
    rw [cbTrans_add_one]
    obtain ⟨x, hx, U, hU, hUx⟩ :=
      scatteredSpace_iff_exists_isolated.mp inferInstance (cbTrans α univ) (hall α)
    have hxnot : x ∉ cbDerivedSet (cbTrans α univ) := by
      rintro ⟨-, hxcl⟩
      obtain ⟨y, hyU, hyα, hyx⟩ := mem_closure_iff_nhds.mp hxcl U hU
      exact hyx (mem_singleton_iff.mp (hUx ⟨hyU, hyα⟩))
    exact ssubset_iff_subset_ne.mpr ⟨fun _ h ↦ h.1, fun heq ↦ hxnot (heq.symm ▸ hx)⟩
  choose f hf using fun α : Ordinal.{u} ↦ exists_of_ssubset (hstrict α)
  have hfinj : Function.Injective f := by
    intro α β hαβ
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact (hf α).2 (hαβ ▸ cbTrans_antitone univ (Order.add_one_le_of_lt hlt) (hf β).1)
    · exact (hf β).2 (hαβ.symm ▸ cbTrans_antitone univ (Order.add_one_le_of_lt hgt) (hf α).1)
  let κ : Ordinal.{u} := (Order.succ (Cardinal.mk X)).ord
  have hcard : Cardinal.mk (Iio κ) = Cardinal.lift.{u + 1} (Order.succ (Cardinal.mk X)) := by
    rw [Ordinal.cardinalMk_Iio, Cardinal.card_ord]
  have hle : Cardinal.mk (Iio κ) ≤ Cardinal.lift.{u + 1} (Cardinal.mk X) := by
    rw [← Cardinal.mk_uLift]
    exact Cardinal.mk_le_of_injective (f := fun β : Iio κ ↦ ULift.up (f β.val))
      (fun a b hab ↦ Subtype.ext (hfinj (congrArg ULift.down hab)))
  rw [hcard, Cardinal.lift_le] at hle
  exact not_lt_of_ge hle (Order.lt_succ (Cardinal.mk X))

/-- If `cbTrans α univ` is empty in a compact space and `α` is a limit ordinal, then
`cbTrans β univ` is already empty for some `β < α`. -/
private theorem exists_lt_cbTrans_eq_empty_of_limit {X : Type u} [TopologicalSpace X]
    [CompactSpace X] {l : Ordinal.{u}} (hl : Order.IsSuccLimit l)
    (hemp : cbTrans l (univ : Set X) = ∅) :
    ∃ β < l, cbTrans β (univ : Set X) = ∅ := by
  by_contra hno
  push Not at hno
  have : Nonempty (Iio l) := ⟨⟨0, hl.pos⟩⟩
  have hne : (⋂ β : Iio l, cbTrans β.val (univ : Set X)).Nonempty := by
    refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (fun β : Iio l ↦ cbTrans β.val univ) ?_ ?_ ?_ ?_
    · intro β₁ β₂
      refine ⟨⟨max β₁.val β₂.val, max_lt (mem_Iio.mp β₁.property) (mem_Iio.mp β₂.property)⟩,
        cbTrans_antitone univ (le_max_left _ _), cbTrans_antitone univ (le_max_right _ _)⟩
    · intro β
      exact hno β.val β.property
    · intro β
      exact (isClosed_cbTrans isClosed_univ β.val).isCompact
    · intro β
      exact isClosed_cbTrans isClosed_univ β.val
  rw [← cbTrans_limit hl, hemp] at hne
  exact Set.not_nonempty_empty hne

/-- In a compact space, if `cbDerivedSet s = ∅` and `s` is closed, then `s` is finite. -/
private theorem finite_of_isClosed_cbDerivedSet_eq_empty {X : Type u} [TopologicalSpace X]
    [CompactSpace X] {s : Set X} (hs : IsClosed s) (hder : cbDerivedSet s = ∅) : s.Finite := by
  have hdisc : ∀ x ∈ s, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U ∩ s = {x} := by
    intro x hxs
    have hxnot : x ∉ cbDerivedSet s := hder ▸ notMem_empty x
    simp only [cbDerivedSet, mem_ofPred_eq, hxs, true_and, mem_closure_iff_nhds,
      not_forall] at hxnot
    obtain ⟨W, hW, hdisj⟩ := hxnot
    obtain ⟨U, hUW, hUo, hxU⟩ := mem_nhds_iff.mp hW
    refine ⟨U, hUo, hxU, subset_antisymm ?_ (singleton_subset_iff.mpr ⟨hxU, hxs⟩)⟩
    rintro y ⟨hyU, hys⟩
    by_contra hyx
    exact hdisj ⟨y, hUW hyU, hys, hyx⟩
  choose U hUo hxU hUs using hdisc
  obtain ⟨t, ht⟩ := hs.isCompact.elim_finite_subcover (fun x : s ↦ U x.val x.property)
    (fun x ↦ hUo x.val x.property) (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hxU x hx⟩)
  refine (t.finite_toSet.image Subtype.val).subset ?_
  intro y hys
  obtain ⟨x, hxt, hyU⟩ := mem_iUnion₂.mp (ht hys)
  have hmem : y ∈ ({x.val} : Set X) := (hUs x.val x.property) ▸ ⟨hyU, hys⟩
  have hyx : y = x.val := mem_singleton_iff.mp hmem
  exact ⟨x, hxt, hyx.symm⟩

/-! ### Mazurkiewicz–Sierpiński: well-order topology on countable compact Hausdorff spaces -/

/-- Disjoint sum of two compact well-ordered spaces (with order topologies) is an ordinal
space. -/
private theorem ordinalTopologySpace_sum_of_compact {X Y : Type u}
    [τX : TopologicalSpace X] [τY : TopologicalSpace Y]
    [CompactSpace X] [CompactSpace Y]
    [hX : OrdinalTopologySpace X] [hY : OrdinalTopologySpace Y] :
    OrdinalTopologySpace (X ⊕ Y) := by
  classical
  obtain ⟨oX, hwX, htX⟩ := hX.out
  obtain ⟨oY, hwY, htY⟩ := hY.out
  let : LinearOrder X := oX
  let : LinearOrder Y := oY
  let : WellFoundedLT X := hwX
  let : WellFoundedLT Y := hwY
  let : OrderTopology X := htX
  let : OrderTopology Y := htY
  let : TopologicalSpace (X ⊕ₗ Y) := TopologicalSpace.induced ofLex inferInstance
  have hsum_eq : (inferInstance : TopologicalSpace (X ⊕ₗ Y)) = Preorder.topology (X ⊕ₗ Y) := by
    have hcomp_lex : CompactSpace (X ⊕ₗ Y) :=
      (Homeomorph.mk toLex ((continuous_induced_rng (f := ofLex)).mpr continuous_id)
        continuous_induced_dom).compactSpace
    have hT2Ord : @T2Space (X ⊕ₗ Y) (Preorder.topology (X ⊕ₗ Y)) := by
      let : TopologicalSpace (X ⊕ₗ Y) := Preorder.topology (X ⊕ₗ Y)
      have : OrderTopology (X ⊕ₗ Y) := ⟨rfl⟩
      infer_instance
    have hle : (inferInstance : TopologicalSpace (X ⊕ₗ Y)) ≤ Preorder.topology (X ⊕ₗ Y) := by
      rw [show Preorder.topology (X ⊕ₗ Y) = generateFrom _ from rfl,
        le_generateFrom_iff_subset_isOpen]
      rintro U ⟨a, rfl | rfl⟩
      · refine ⟨ofLex '' Ioi a, ?_, by ext z; simp⟩
        rw [isOpen_sum_iff]
        rcases ha : ofLex a with x | y
        · have ha' : a = toLex (Sum.inl x) := by rw [← toLex_ofLex a, ha]
          subst ha'
          refine ⟨?_, ?_⟩
          · have : Sum.inl ⁻¹' (ofLex '' Ioi (toLex (Sum.inl x : X ⊕ Y))) = Ioi x := by
              ext z; simp [Sum.Lex.lt_def]
            rw [this]; exact isOpen_Ioi
          · have : Sum.inr ⁻¹' (ofLex '' Ioi (toLex (Sum.inl x : X ⊕ Y))) = univ := by
              ext z; simp [Sum.Lex.lt_def]
            rw [this]; exact isOpen_univ
        · have ha' : a = toLex (Sum.inr y) := by rw [← toLex_ofLex a, ha]
          subst ha'
          refine ⟨?_, ?_⟩
          · have : Sum.inl ⁻¹' (ofLex '' Ioi (toLex (Sum.inr y : X ⊕ Y))) = ∅ := by
              ext z; simp [Sum.Lex.lt_def]
            rw [this]; exact isOpen_empty
          · have : Sum.inr ⁻¹' (ofLex '' Ioi (toLex (Sum.inr y : X ⊕ Y))) = Ioi y := by
              ext z; simp [Sum.Lex.lt_def]
            rw [this]; exact isOpen_Ioi
      · refine ⟨ofLex '' Iio a, ?_, by ext z; simp⟩
        rw [isOpen_sum_iff]
        rcases ha : ofLex a with x | y
        · have ha' : a = toLex (Sum.inl x) := by rw [← toLex_ofLex a, ha]
          subst ha'
          refine ⟨?_, ?_⟩
          · have : Sum.inl ⁻¹' (ofLex '' Iio (toLex (Sum.inl x : X ⊕ Y))) = Iio x := by
              ext z; simp [Sum.Lex.lt_def]
            rw [this]; exact isOpen_Iio
          · have : Sum.inr ⁻¹' (ofLex '' Iio (toLex (Sum.inl x : X ⊕ Y))) = ∅ := by
              ext z; simp [Sum.Lex.lt_def]
            rw [this]; exact isOpen_empty
        · have ha' : a = toLex (Sum.inr y) := by rw [← toLex_ofLex a, ha]
          subst ha'
          refine ⟨?_, ?_⟩
          · have : Sum.inl ⁻¹' (ofLex '' Iio (toLex (Sum.inr y : X ⊕ Y))) = univ := by
              ext z; simp [Sum.Lex.lt_def]
            rw [this]; exact isOpen_univ
          · have : Sum.inr ⁻¹' (ofLex '' Iio (toLex (Sum.inr y : X ⊕ Y))) = Iio y := by
              ext z; simp [Sum.Lex.lt_def]
            rw [this]; exact isOpen_Iio
    exact topology_eq_of_le_compact_t2 hcomp_lex hT2Ord hle
  have hOrdLex : OrdinalTopologySpace (X ⊕ₗ Y) :=
    ⟨inferInstance, inferInstance, ⟨hsum_eq⟩⟩
  exact (Homeomorph.ordinalTopology_iff
    (Homeomorph.mk toLex ((continuous_induced_rng (f := ofLex)).mpr continuous_id)
      continuous_induced_dom)).mpr hOrdLex

/-- A lexicographic sum of well-founded linear orders over `ℕ`, topped with a maximum element,
is well-founded. -/
private theorem wellFoundedLT_withTop_sigmaLex {α : ℕ → Type u} [∀ k, LinearOrder (α k)]
    (hw : ∀ k, WellFoundedLT (α k)) : WellFoundedLT (WithTop (Lex (Σ k : ℕ, α k))) := by
  have hwf_lex : WellFoundedLT (Lex (Σ k : ℕ, α k)) := by
    refine ⟨fun a ↦ ?_⟩
    rcases ha : ofLex a with ⟨k, s⟩
    rw [← toLex_ofLex a, ha]
    clear ha a
    revert s
    induction k using Nat.strong_induction_on with
    | ind k ihk =>
      intro s
      induction s using (hw k).induction with
      | ind s ihs =>
        refine Acc.intro _ fun b hb ↦ ?_
        rcases hbeq : ofLex b with ⟨k', s'⟩
        rw [← toLex_ofLex b, hbeq] at hb ⊢
        rcases Sigma.lex_iff.mp hb with hlt_k | ⟨hk_eq, _⟩
        · exact ihk k' hlt_k s'
        · have hk' : k' = k := hk_eq
          subst hk'
          rcases Sigma.lex_iff.mp hb with h | ⟨_, h⟩
          · exact (lt_irrefl _ h).elim
          · exact ihs s' h
  have hacc : ∀ s : Lex (Σ k : ℕ, α k), Acc (· < ·) (WithTop.some s) := fun s ↦ by
    induction s using hwf_lex.induction with
    | ind s ih =>
      refine Acc.intro _ fun b hb ↦ ?_
      cases b with
      | top => exact (not_top_lt hb).elim
      | coe t => exact ih t (WithTop.coe_lt_coe.mp hb)
  refine ⟨fun a ↦ ?_⟩
  cases a with
  | coe s => exact hacc s
  | top =>
    refine Acc.intro _ fun b hb ↦ ?_
    cases b with
    | top => exact (lt_irrefl _ hb).elim
    | coe s => exact hacc s

private theorem sigmaLex_right_of_eq {X : Type u} {S : ℕ → Set X} [∀ k, LinearOrder (S k)]
    {k₁ k₂ : ℕ} {x₁ : S k₁} {x₂ : S k₂} (h : k₁ = k₂)
    (hlex : toLex (⟨k₁, x₁⟩ : Σ j, S j) < toLex (⟨k₂, x₂⟩ : Σ j, S j))
    (hx₂ : x₂.val ∈ S k₁) : x₁ < ⟨x₂.val, hx₂⟩ := by
  subst h
  rcases Sigma.lex_iff.mp hlex with hlt | ⟨_, hlt⟩
  · exact (lt_irrefl _ hlt).elim
  · exact hlt

private theorem sigmaLex_left_of_eq {X : Type u} {S : ℕ → Set X} [∀ k, LinearOrder (S k)]
    {k₁ k₂ : ℕ} {x₁ : S k₁} {x₂ : S k₂} (h : k₁ = k₂)
    (hlex : toLex (⟨k₁, x₁⟩ : Σ j, S j) < toLex (⟨k₂, x₂⟩ : Σ j, S j))
    (hx₁ : x₁.val ∈ S k₂) : ⟨x₁.val, hx₁⟩ < x₂ := by
  subst h
  rcases Sigma.lex_iff.mp hlex with hlt | ⟨_, hlt⟩
  · exact (lt_irrefl _ hlt).elim
  · exact hlt

/-- If `p : X` has a decreasing clopen neighbourhood basis `V : ℕ → Set X` with `V 0 = univ`,
and each shell `V k \ V (k + 1)` is an ordinal space, then `X` itself is an ordinal space. -/
private theorem ordinalTopologySpace_of_clopen_shells {X : Type u} [τ : TopologicalSpace X]
    [CompactSpace X] [T2Space X] (p : X) (V : ℕ → Set X)
    (hV0 : V 0 = univ) (hVclop : ∀ n, IsClopen (V n)) (hVp : ∀ n, p ∈ V n)
    (hVanti : Antitone V) (hVbas : (𝓝 p).HasBasis (fun _ ↦ True) V)
    (hShell : ∀ k : ℕ, OrdinalTopologySpace (V k \ V (k + 1) : Set X)) :
    OrdinalTopologySpace X := by
  classical
  have hleave : ∀ x : X, x ≠ p → ∃ k : ℕ, x ∉ V (k + 1) := by
    intro x hxp
    obtain ⟨n, -, hn⟩ := hVbas.mem_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds hxp.symm)
    have hx_not_Vn : x ∉ V n := fun hxn ↦ hn hxn rfl
    cases n with
    | zero => exact (hx_not_Vn (hV0 ▸ mem_univ x)).elim
    | succ k => exact ⟨k, hx_not_Vn⟩
  let S : ℕ → Set X := fun k ↦ V k \ V (k + 1)
  have hSclop : ∀ k, IsClopen (S k) := fun k ↦ (hVclop k).inter (hVclop (k + 1)).compl
  choose oS hwS htS using fun k ↦ (hShell k).out
  let rank : ∀ x : X, x ≠ p → ℕ := fun x hxp ↦ Nat.find (hleave x hxp)
  have hmem_S : ∀ (x : X) (hxp : x ≠ p), x ∈ S (rank x hxp) := by
    intro x hxp
    refine ⟨?_, Nat.find_spec (hleave x hxp)⟩
    cases hr : rank x hxp with
    | zero => exact hV0 ▸ mem_univ x
    | succ m =>
      have hlt : m < rank x hxp := by omega
      exact not_not.mp (Nat.find_min (hleave x hxp) hlt)
  let : ∀ k, LinearOrder (S k) := oS
  let : ∀ k, WellFoundedLT (S k) := hwS
  let : ∀ k, OrderTopology (S k) := htS
  let idx : X → WithTop (Lex (Σ k : ℕ, S k)) := fun x ↦
    if hxp : x = p then ⊤ else WithTop.some (toLex (⟨rank x hxp, ⟨x, hmem_S x hxp⟩⟩ : Σ k : ℕ, S k))
  have hidx_inj : Function.Injective idx := by
    intro x y hxy
    by_cases hx : x = p <;> by_cases hy : y = p
    · exact hx.trans hy.symm
    · simp only [idx, hx, hy, ↓reduceDIte] at hxy
      exact absurd hxy WithTop.top_ne_coe
    · simp only [idx, hx, hy, ↓reduceDIte] at hxy
      exact absurd hxy WithTop.coe_ne_top
    · simp only [idx, hx, hy, ↓reduceDIte] at hxy
      have heq := WithTop.coe_injective hxy
      have heq' : (⟨rank x hx, ⟨x, hmem_S x hx⟩⟩ : Σ k : ℕ, S k) =
          ⟨rank y hy, ⟨y, hmem_S y hy⟩⟩ := toLex.injective heq
      exact congrArg (fun q : Σ k : ℕ, S k ↦ q.2.val) heq'
  have hwf_top : WellFoundedLT (WithTop (Lex (Σ k : ℕ, S k))) :=
    wellFoundedLT_withTop_sigmaLex hwS
  have hrank_lt_iff : ∀ (x : X) (k : ℕ), x ∈ V k ↔ ∀ (hxp : x ≠ p), k ≤ rank x hxp := by
    intro x k
    constructor
    · intro hxV hxp
      by_contra hlt
      push Not at hlt
      exact Nat.find_spec (hleave x hxp) (hVanti (Nat.succ_le_of_lt hlt) hxV)
    · intro hall
      by_cases hxp : x = p
      · exact hxp ▸ hVp k
      · exact hVanti (hall hxp) (hmem_S x hxp).1
  have hlt_of_mem_S_mem_V : ∀ {k : ℕ} {x y : X}, x ∈ S k → y ∈ V (k + 1) → idx x < idx y := by
    intro k x y hxS hyV
    have hxp : x ≠ p := fun h ↦ hxS.2 (h ▸ hVp (k + 1))
    have hrx : rank x hxp = k :=
      le_antisymm (Nat.find_min' (hleave x hxp) hxS.2) ((hrank_lt_iff x k).mp hxS.1 hxp)
    by_cases hyp : y = p
    · simp only [idx, hxp, hyp, ↓reduceDIte]
      exact WithTop.coe_lt_top _
    · have hry : k + 1 ≤ rank y hyp := (hrank_lt_iff y (k + 1)).mp hyV hyp
      simp only [idx, hxp, hyp, ↓reduceDIte]
      exact WithTop.coe_lt_coe.mpr (Sigma.Lex.left _ _ (by omega))
  have hIoi_open : ∀ a : X, IsOpen {z : X | idx a < idx z} := by
    intro a
    by_cases hap : a = p
    · subst hap
      have hemp : {z : X | idx a < idx z} = ∅ := by
        ext z
        simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false]
        intro hlt
        simp only [idx, ↓reduceDIte] at hlt
        exact not_top_lt hlt
      rw [hemp]; exact isOpen_empty
    · let k := rank a hap
      have haS : a ∈ S k := hmem_S a hap
      have heq : {z : X | idx a < idx z} =
          (Subtype.val '' Ioi (⟨a, haS⟩ : S k)) ∪ V (k + 1) := by
        ext z
        constructor
        · intro haz
          by_cases hzV : z ∈ V (k + 1)
          · exact Or.inr hzV
          · left
            have hzp : z ≠ p := fun h ↦ hzV (h ▸ hVp (k + 1))
            have hrz_le : rank z hzp ≤ k := Nat.find_min' (hleave z hzp) hzV
            have hlt_e : idx a < idx z := haz
            simp only [idx, hap, hzp, ↓reduceDIte, WithTop.coe_lt_coe] at hlt_e
            rcases Sigma.lex_iff.mp hlt_e with hlt_k | ⟨hr_eq, _⟩
            · exact absurd hlt_k (not_lt_of_ge hrz_le)
            · have hrk : rank z hzp = k := hr_eq.symm
              have hzS : z ∈ S k := hrk ▸ hmem_S z hzp
              exact ⟨⟨z, hzS⟩, sigmaLex_right_of_eq hr_eq hlt_e hzS, rfl⟩
        · rintro (⟨⟨z, hzS⟩, haz, rfl⟩ | hzV)
          · have hzp : z ≠ p := fun h ↦ hzS.2 (h ▸ hVp (k + 1))
            have hrz : rank z hzp = k :=
              le_antisymm (Nat.find_min' (hleave z hzp) hzS.2) ((hrank_lt_iff z k).mp hzS.1 hzp)
            change idx a < idx z
            simp only [idx, hap, hzp, ↓reduceDIte]
            refine WithTop.coe_lt_coe.mpr ?_
            have hsig : ∀ (r : ℕ) (h : r = k) (hz : z ∈ S r),
                (⟨r, ⟨z, hz⟩⟩ : Σ j, S j) = ⟨k, ⟨z, hzS⟩⟩ := fun r h hz ↦ by
              subst h; rfl
            rw [hsig (rank z hzp) hrz (hmem_S z hzp)]
            exact Sigma.Lex.right _ _ haz
          · exact hlt_of_mem_S_mem_V haS hzV
      rw [heq]
      exact ((hSclop k).isOpen.isOpenEmbedding_subtypeVal.isOpenMap _ isOpen_Ioi).union
        (hVclop (k + 1)).isOpen
  have hIio_open : ∀ a : X, IsOpen {z : X | idx z < idx a} := by
    intro a
    by_cases hap : a = p
    · subst hap
      have hcompl : {z : X | idx z < idx a} = ({a} : Set X)ᶜ := by
        ext z
        simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff]
        constructor
        · intro hlt hza
          subst hza
          exact lt_irrefl _ hlt
        · intro hza
          simp only [idx, hza, ↓reduceDIte]
          exact WithTop.coe_lt_top _
      rw [hcompl]; exact isClosed_singleton.isOpen_compl
    · let k := rank a hap
      have haS : a ∈ S k := hmem_S a hap
      have heq : {z : X | idx z < idx a} =
          (V k)ᶜ ∪ (Subtype.val '' Iio (⟨a, haS⟩ : S k)) := by
        ext z
        constructor
        · intro hza
          by_cases hzV : z ∈ V k
          · right
            have hzp : z ≠ p := fun h ↦ by
              have hlt' : idx z < idx a := hza
              simp only [idx, h, ↓reduceDIte] at hlt'
              exact not_top_lt hlt'
            have hrz_ge : k ≤ rank z hzp := (hrank_lt_iff z k).mp hzV hzp
            have hlt_e : idx z < idx a := hza
            simp only [idx, hap, hzp, ↓reduceDIte, WithTop.coe_lt_coe] at hlt_e
            rcases Sigma.lex_iff.mp hlt_e with hlt_k | ⟨hr_eq, _⟩
            · exact absurd hlt_k (not_lt_of_ge hrz_ge)
            · have hrk : rank z hzp = k := hr_eq
              have hzS : z ∈ S k := hrk ▸ hmem_S z hzp
              exact ⟨⟨z, hzS⟩, sigmaLex_left_of_eq hr_eq hlt_e hzS, rfl⟩
          · exact Or.inl hzV
        · rintro (hzVc | ⟨⟨z, hzS⟩, hza, rfl⟩)
          · have hzp : z ≠ p := fun h ↦ hzVc (h ▸ hVp k)
            have hrz_lt : rank z hzp < k := by
              by_contra hge
              push Not at hge
              exact hzVc (hVanti hge (hmem_S z hzp).1)
            change idx z < idx a
            simp only [idx, hap, hzp, ↓reduceDIte]
            exact WithTop.coe_lt_coe.mpr (Sigma.Lex.left _ _ hrz_lt)
          · have hzp : z ≠ p := fun h ↦ hzS.2 (h ▸ hVp (k + 1))
            have hrz : rank z hzp = k :=
              le_antisymm (Nat.find_min' (hleave z hzp) hzS.2) ((hrank_lt_iff z k).mp hzS.1 hzp)
            change idx z < idx a
            simp only [idx, hap, hzp, ↓reduceDIte]
            refine WithTop.coe_lt_coe.mpr ?_
            have hsig : ∀ (r : ℕ) (h : r = k) (hz : z ∈ S r),
                (⟨r, ⟨z, hz⟩⟩ : Σ j, S j) = ⟨k, ⟨z, hzS⟩⟩ := fun r h hz ↦ by
              subst h; rfl
            rw [hsig (rank z hzp) hrz (hmem_S z hzp)]
            exact Sigma.Lex.right _ _ hza
      rw [heq]
      exact (hVclop k).isClosed.isOpen_compl.union
        ((hSclop k).isOpen.isOpenEmbedding_subtypeVal.isOpenMap _ isOpen_Iio)
  let oX : LinearOrder X :=
    { le := fun x y ↦ idx x ≤ idx y
      lt := fun x y ↦ idx x < idx y
      le_refl := fun x ↦ le_refl (idx x)
      le_trans := fun _ _ _ h1 h2 ↦ le_trans h1 h2
      lt_iff_le_not_ge := fun x y ↦ lt_iff_le_not_ge (a := idx x) (b := idx y)
      le_antisymm := fun _ _ h1 h2 ↦ hidx_inj (le_antisymm h1 h2)
      le_total := fun x y ↦ le_total (idx x) (idx y)
      toDecidableLE := fun x y ↦ Classical.propDecidable _ }
  have hwX : @WellFoundedLT X oX.toLT := InvImage.wf idx hwf_top
  have hT2Ord : @T2Space X (@Preorder.topology X oX.toPreorder) := by
    let : LinearOrder X := oX
    let : TopologicalSpace X := Preorder.topology X
    have : OrderTopology X := ⟨rfl⟩
    infer_instance
  have hle : τ ≤ @Preorder.topology X oX.toPreorder := by
    rw [show @Preorder.topology X oX.toPreorder = generateFrom _ from rfl,
      le_generateFrom_iff_subset_isOpen]
    rintro U ⟨a, rfl | rfl⟩
    · exact hIoi_open a
    · exact hIio_open a
  have heq := topology_eq_of_le_compact_t2 (inferInstance : CompactSpace X) hT2Ord hle
  have hord_final : @OrderTopology X τ oX.toPreorder := ⟨heq⟩
  exact @OrdinalTopologySpace.mk X τ ⟨oX, hwX, hord_final⟩

/-- Splitting a clopen set `U` yields a homeomorphism `X ≃ₜ U ⊕ Uᶜ`. -/
private noncomputable def homeomorphSumClopen {X : Type u} [TopologicalSpace X] {U : Set X}
    (hU : IsClopen U) : X ≃ₜ (U ⊕ (Uᶜ : Set X)) := by
  classical
  refine
    { toFun := fun x ↦ if hx : x ∈ U then Sum.inl ⟨x, hx⟩ else Sum.inr ⟨x, hx⟩
      invFun := fun s ↦ s.elim Subtype.val Subtype.val
      left_inv := fun x ↦ by by_cases hx : x ∈ U <;> simp [hx]
      right_inv := fun s ↦ by
        cases s with
        | inl x => simp [x.property]
        | inr x =>
          have hx : x.val ∉ U := x.property
          simp [hx]
      continuous_toFun := by
        rw [continuous_def]
        intro W hWo
        rw [isOpen_sum_iff] at hWo
        obtain ⟨W₁, hW₁o, hW₁eq⟩ := isOpen_induced_iff.mp hWo.1
        obtain ⟨W₂, hW₂o, hW₂eq⟩ := isOpen_induced_iff.mp hWo.2
        have hpre : (fun x ↦ if hx : x ∈ U then Sum.inl ⟨x, hx⟩ else Sum.inr ⟨x, hx⟩) ⁻¹' W =
            (U ∩ W₁) ∪ (Uᶜ ∩ W₂) := by
          ext x
          by_cases hx : x ∈ U
          · simp only [mem_preimage, hx, ↓reduceDIte, mem_union, mem_inter_iff, mem_compl_iff,
              not_true_eq_false, false_and, or_false, true_and]
            have : (⟨x, hx⟩ : U) ∈ Sum.inl ⁻¹' W ↔ x ∈ W₁ := by
              rw [← hW₁eq]; rfl
            exact this
          · simp only [mem_preimage, hx, ↓reduceDIte, mem_union, mem_inter_iff, mem_compl_iff,
              false_and, false_or, not_false_eq_true, true_and]
            have : (⟨x, hx⟩ : (Uᶜ : Set X)) ∈ Sum.inr ⁻¹' W ↔ x ∈ W₂ := by
              rw [← hW₂eq]; rfl
            exact this
        rw [hpre]
        exact (hU.isOpen.inter hW₁o).union (hU.isClosed.isOpen_compl.inter hW₂o)
      continuous_invFun := continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩ }

/-- Every countable compact Hausdorff space admits a compatible well-order topology
(Mazurkiewicz–Sierpiński theorem). -/
theorem ordinalTopologySpace_of_compact_t2_countable {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [Countable X] : OrdinalTopologySpace X := by
  have hmain : ∀ α : Ordinal.{u}, ∀ (Y : Type u) [TopologicalSpace Y] [CompactSpace Y]
      [T2Space Y] [Countable Y], cbTrans α (univ : Set Y) = ∅ → OrdinalTopologySpace Y := by
    intro α
    induction α using Ordinal.limitRecOn with
    | zero =>
      intro Y _ _ _ _ h0
      rw [cbTrans_zero] at h0
      have : IsEmpty Y := ⟨fun y ↦ by
        have hy : y ∈ (univ : Set Y) := mem_univ y
        rw [h0] at hy
        exact hy⟩
      have : DiscreteTopology Y := inferInstance
      exact SmallPropertySets.ordinalTopologySpace_of_countable_discrete
    | add_one γ ih =>
      have hcard_ind : ∀ (n : ℕ) (Y : Type u) [TopologicalSpace Y] [CompactSpace Y]
          [T2Space Y] [Countable Y], cbTrans (γ + 1) (univ : Set Y) = ∅ →
          (cbTrans γ (univ : Set Y)).ncard ≤ n → OrdinalTopologySpace Y := by
        intro n
        induction n with
        | zero =>
          intro Y _ _ _ _ hsucc hcard0
          have hfin : (cbTrans γ (univ : Set Y)).Finite :=
            finite_of_isClosed_cbDerivedSet_eq_empty (isClosed_cbTrans isClosed_univ γ)
              (cbTrans_add_one γ (univ : Set Y) ▸ hsucc)
          have hemp : cbTrans γ (univ : Set Y) = ∅ :=
            (Set.ncard_eq_zero hfin).mp (Nat.eq_zero_of_le_zero hcard0)
          exact ih Y hemp
        | succ m ihm =>
          intro Y _ _ _ _ hsucc hcard
          have hfin : (cbTrans γ (univ : Set Y)).Finite :=
            finite_of_isClosed_cbDerivedSet_eq_empty (isClosed_cbTrans isClosed_univ γ)
              (cbTrans_add_one γ (univ : Set Y) ▸ hsucc)
          rcases (cbTrans γ (univ : Set Y)).eq_empty_or_nonempty with hemp | ⟨p, hp⟩
          · exact ih Y hemp
          · by_cases hrest : (cbTrans γ (univ : Set Y) \ {p}).Nonempty
            · have : ZeroDimensionalSpace Y := zeroDim_of_compact_t2_countable
              have hcl_rest : IsClosed (cbTrans γ (univ : Set Y) \ {p}) :=
                (hfin.subset sdiff_subset).isClosed
              obtain ⟨U, hUclop, hpU, hUdisj⟩ :=
                exists_isClopen_sep isClosed_singleton hcl_rest
                  (disjoint_singleton_left.mpr fun h' ↦ h'.2 rfl)
              have : CompactSpace U := isCompact_iff_compactSpace.mp hUclop.isClosed.isCompact
              have : CompactSpace (Uᶜ : Set Y) :=
                isCompact_iff_compactSpace.mp hUclop.isOpen.isClosed_compl.isCompact
              have hU_succ : cbTrans (γ + 1) (univ : Set U) = ∅ := by
                have himg : Subtype.val '' cbTrans (γ + 1) (univ : Set U) = ∅ := by
                  rw [cbTrans_subtype_val, Subtype.coe_image_univ,
                    cbTrans_clopen_eq_inter hUclop, hsucc, empty_inter]
                exact image_eq_empty.mp himg
              have hUc_succ : cbTrans (γ + 1) (univ : Set (Uᶜ : Set Y)) = ∅ := by
                have himg : Subtype.val '' cbTrans (γ + 1) (univ : Set (Uᶜ : Set Y)) = ∅ := by
                  rw [cbTrans_subtype_val, Subtype.coe_image_univ,
                    cbTrans_clopen_eq_inter hUclop.compl, hsucc, empty_inter]
                exact image_eq_empty.mp himg
              have hU_top : Subtype.val '' cbTrans γ (univ : Set U) = {p} := by
                rw [cbTrans_subtype_val, Subtype.coe_image_univ, cbTrans_clopen_eq_inter hUclop]
                ext z
                constructor
                · rintro ⟨hzγ, hzU⟩
                  by_contra hzp
                  exact disjoint_left.mp hUdisj hzU ⟨hzγ, hzp⟩
                · rintro rfl
                  exact ⟨hp, hpU rfl⟩
              have hUc_top : Subtype.val '' cbTrans γ (univ : Set (Uᶜ : Set Y)) =
                  cbTrans γ univ \ {p} := by
                rw [cbTrans_subtype_val, Subtype.coe_image_univ,
                  cbTrans_clopen_eq_inter hUclop.compl]
                ext z
                constructor
                · rintro ⟨hzγ, hzUc⟩
                  exact ⟨hzγ, fun hzp ↦ hzUc (hpU hzp)⟩
                · rintro ⟨hzγ, hzp⟩
                  exact ⟨hzγ, fun hzU ↦ disjoint_left.mp hUdisj hzU ⟨hzγ, hzp⟩⟩
              have hUc_card : (cbTrans γ (univ : Set (Uᶜ : Set Y))).ncard ≤ m := by
                rw [← Set.ncard_image_of_injective _ Subtype.val_injective, hUc_top]
                have hlt : (cbTrans γ (univ : Set Y) \ {p}).ncard <
                    (cbTrans γ (univ : Set Y)).ncard := by
                  refine Set.ncard_lt_ncard ?_ hfin
                  exact ssubset_iff_subset_ne.mpr ⟨sdiff_subset, fun heq ↦
                    (show p ∉ cbTrans γ univ \ {p} from fun h' ↦ h'.2 rfl) (heq.symm ▸ hp)⟩
                omega
              have : OrdinalTopologySpace (Uᶜ : Set Y) := ihm (Uᶜ : Set Y) hUc_succ hUc_card
              have : OrdinalTopologySpace U := by
                obtain ⟨V, hV0, hVclop, hVp, hVanti, hVbas⟩ :=
                  exists_clopen_antitone_basis (⟨p, hpU rfl⟩ : U)
                refine ordinalTopologySpace_of_clopen_shells ⟨p, hpU rfl⟩ V hV0 hVclop hVp hVanti
                  hVbas fun k ↦ ?_
                let Sk : Set U := V k \ V (k + 1)
                have hSkclop : IsClopen Sk := (hVclop k).inter (hVclop (k + 1)).compl
                have : CompactSpace Sk := isCompact_iff_compactSpace.mp hSkclop.isClosed.isCompact
                have hSk_empty : cbTrans γ (univ : Set Sk) = ∅ := by
                  have himg : Subtype.val '' cbTrans γ (univ : Set Sk) = ∅ := by
                    rw [cbTrans_subtype_val, Subtype.coe_image_univ,
                      cbTrans_clopen_eq_inter hSkclop]
                    ext ⟨z, hzU⟩
                    simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
                    intro hzγ hzSk
                    have hzp : z = p := by
                      have : z ∈ Subtype.val '' cbTrans γ (univ : Set U) := ⟨⟨z, hzU⟩, hzγ, rfl⟩
                      rw [hU_top] at this
                      exact mem_singleton_iff.mp this
                    have heqp : (⟨z, hzU⟩ : U) = ⟨p, hpU rfl⟩ := Subtype.ext hzp
                    exact hzSk.2 (heqp ▸ hVp (k + 1))
                  exact image_eq_empty.mp himg
                exact ih Sk hSk_empty
              have : OrdinalTopologySpace (U ⊕ (Uᶜ : Set Y)) :=
                ordinalTopologySpace_sum_of_compact
              exact (Homeomorph.ordinalTopology_iff (homeomorphSumClopen hUclop)).mpr inferInstance
            · rw [not_nonempty_iff_eq_empty] at hrest
              have htop_eq : cbTrans γ (univ : Set Y) = {p} := by
                ext z
                constructor
                · intro hzγ
                  by_contra hzp
                  have : z ∈ cbTrans γ (univ : Set Y) \ {p} := ⟨hzγ, hzp⟩
                  rw [hrest] at this
                  exact this
                · rintro rfl; exact hp
              obtain ⟨V, hV0, hVclop, hVp, hVanti, hVbas⟩ := exists_clopen_antitone_basis p
              refine ordinalTopologySpace_of_clopen_shells p V hV0 hVclop hVp hVanti hVbas
                fun k ↦ ?_
              let Sk : Set Y := V k \ V (k + 1)
              have hSkclop : IsClopen Sk := (hVclop k).inter (hVclop (k + 1)).compl
              have : CompactSpace Sk := isCompact_iff_compactSpace.mp hSkclop.isClosed.isCompact
              have hSk_empty : cbTrans γ (univ : Set Sk) = ∅ := by
                have himg : Subtype.val '' cbTrans γ (univ : Set Sk) = ∅ := by
                  rw [cbTrans_subtype_val, Subtype.coe_image_univ,
                    cbTrans_clopen_eq_inter hSkclop, htop_eq]
                  ext z
                  simp only [mem_inter_iff, mem_singleton_iff, mem_empty_iff_false, iff_false,
                    not_and]
                  rintro rfl hzSk
                  exact hzSk.2 (hVp (k + 1))
                exact image_eq_empty.mp himg
              exact ih Sk hSk_empty
      intro Y _ _ _ _ hsucc
      exact hcard_ind (cbTrans γ (univ : Set Y)).ncard Y hsucc le_rfl
    | limit l hl ih =>
      intro Y _ _ _ _ hemp
      obtain ⟨β, hβl, hβemp⟩ := exists_lt_cbTrans_eq_empty_of_limit hl hemp
      exact ih β hβl Y hβemp
  have : ScatteredSpace X := scattered_of_compact_t2_countable
  obtain ⟨α, hα⟩ := exists_cbTrans_eq_empty (X := X)
  exact hmain α X hα

/-! ### Finite Cantor–Bendixson rank implies finitely many orbits -/

/-- For finite `n : ℕ`, `cbTrans n s = cbDerivedSetIter n s`. -/
private theorem cbTrans_nat_eq_iter {X : Type u} [TopologicalSpace X] (n : ℕ) (s : Set X) :
    cbTrans (n : Ordinal.{u}) s = cbDerivedSetIter n s := by
  induction n with
  | zero => simp [cbTrans_zero, cbDerivedSetIter]
  | succ k ih =>
    rw [Nat.cast_succ, cbTrans_add_one, ih]
    rfl

/-- Clopen invariance of `cbDerivedSetIter`. -/
private theorem cbDerivedSetIter_clopen_eq_inter {X : Type u} [TopologicalSpace X] {U : Set X}
    (hU : IsClopen U) (n : ℕ) :
    cbDerivedSetIter n U = cbDerivedSetIter n univ ∩ U := by
  rw [← cbTrans_nat_eq_iter, ← cbTrans_nat_eq_iter]
  exact cbTrans_clopen_eq_inter hU n

/-- Subtype invariance of `cbDerivedSetIter`. -/
private theorem cbDerivedSetIter_subtype_val' {X : Type u} [TopologicalSpace X] {D : Set X}
    (n : ℕ) (s : Set D) :
    Subtype.val '' cbDerivedSetIter n s = cbDerivedSetIter n (Subtype.val '' s) := by
  rw [← cbTrans_nat_eq_iter, ← cbTrans_nat_eq_iter]
  exact cbTrans_subtype_val n s

/-- Splitting a finite set of top-rank points in a compact zero-dimensional Hausdorff space into a
finite disjoint clopen cover where each piece contains exactly one top-rank point. -/
private theorem exists_clopen_partition_top {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [ZeroDimensionalSpace X] {k : ℕ}
    (hnext : cbDerivedSetIter (k + 1) (univ : Set X) = ∅)
    (hne : (cbDerivedSetIter k (univ : Set X)).Nonempty) :
    ∃ (m : ℕ) (P : Fin (m + 1) → Set X),
      (∀ i, IsClopen (P i)) ∧
      (∀ i j, i ≠ j → Disjoint (P i) (P j)) ∧
      (⋃ i, P i) = univ ∧
      (∀ i, ∃ x : X, cbDerivedSetIter k (univ : Set X) ∩ P i = {x}) := by
  have hfin : (cbDerivedSetIter k (univ : Set X)).Finite :=
    finite_of_isClosed_cbDerivedSet_eq_empty
      (cbTrans_nat_eq_iter k (univ : Set X) ▸ isClosed_cbTrans isClosed_univ k) hnext
  have hrec : ∀ (n : ℕ) (S : Set X), IsClopen S →
      (cbDerivedSetIter k univ ∩ S).Finite →
      (cbDerivedSetIter k univ ∩ S).Nonempty →
      (cbDerivedSetIter k univ ∩ S).ncard = n + 1 →
      ∃ P : Fin (n + 1) → Set X,
        (∀ i, IsClopen (P i)) ∧
        (∀ i j, i ≠ j → Disjoint (P i) (P j)) ∧
        (⋃ i, P i) = S ∧
        (∀ i, ∃ x : X, cbDerivedSetIter k univ ∩ P i = {x}) := by
    intro n
    induction n with
    | zero =>
      intro S hSclop _ _ hScard
      obtain ⟨x, hx⟩ := Set.ncard_eq_one.mp hScard
      refine ⟨fun _ ↦ S, fun _ ↦ hSclop, fun i j hij ↦ (hij (Fin.ext (by omega))).elim,
        by rw [iUnion_const], fun _ ↦ ⟨x, hx⟩⟩
    | succ r ihr =>
      intro S hSclop hSfin hSne hScard
      obtain ⟨p, hp⟩ := hSne
      have hrest_ne : ((cbDerivedSetIter k univ ∩ S) \ {p}).Nonempty := by
        by_contra hemp
        rw [not_nonempty_iff_eq_empty] at hemp
        have hsub : cbDerivedSetIter k univ ∩ S ⊆ {p} := sdiff_eq_empty.mp hemp
        have hle : (cbDerivedSetIter k univ ∩ S).ncard ≤ 1 :=
          (Set.ncard_le_ncard hsub (finite_singleton p)).trans (by simp)
        omega
      have hcl_rest : IsClosed ((cbDerivedSetIter k univ ∩ S) \ {p}) :=
        (hSfin.subset sdiff_subset).isClosed
      obtain ⟨U0, hU0clop, hpU0, hU0disj⟩ :=
        exists_isClopen_sep isClosed_singleton hcl_rest
          (disjoint_singleton_left.mpr fun h' ↦ h'.2 rfl)
      let U : Set X := S ∩ U0
      let R : Set X := S \ U0
      have hUclop : IsClopen U := hSclop.inter hU0clop
      have hRclop : IsClopen R := hSclop.inter hU0clop.compl
      have hUtop : cbDerivedSetIter k univ ∩ U = {p} := by
        ext z
        constructor
        · rintro ⟨hz, hzS, hzU0⟩
          by_contra hzp
          exact disjoint_left.mp hU0disj hzU0 ⟨⟨hz, hzS⟩, hzp⟩
        · rintro rfl
          exact ⟨hp.1, hp.2, hpU0 rfl⟩
      have hRtop : cbDerivedSetIter k univ ∩ R = (cbDerivedSetIter k univ ∩ S) \ {p} := by
        ext z
        constructor
        · rintro ⟨hz, hzS, hzU0c⟩
          exact ⟨⟨hz, hzS⟩, fun hzp ↦ hzU0c (hpU0 hzp)⟩
        · rintro ⟨⟨hz, hzS⟩, hzp⟩
          exact ⟨hz, hzS, fun hzU0 ↦ disjoint_left.mp hU0disj hzU0 ⟨⟨hz, hzS⟩, hzp⟩⟩
      have hRfin : (cbDerivedSetIter k univ ∩ R).Finite :=
        hSfin.subset (by rw [hRtop]; exact sdiff_subset)
      have hRcard : (cbDerivedSetIter k univ ∩ R).ncard = r + 1 := by
        rw [hRtop, Set.ncard_sdiff_singleton_of_mem hp, hScard]
        omega
      obtain ⟨PR, hPRclop, hPRdisj, hPRcov, hPRtop⟩ :=
        ihr R hRclop hRfin (hRtop.symm ▸ hrest_ne) hRcard
      let P : Fin (r + 2) → Set X := Fin.cons U PR
      refine ⟨P, ?_, ?_, ?_, ?_⟩
      · intro i; refine Fin.cases hUclop hPRclop i
      · intro i j hij
        revert hij
        refine Fin.cases ?_ (fun i' ↦ ?_) i <;> refine Fin.cases ?_ (fun j' ↦ ?_) j <;> intro hij
        · exact (hij rfl).elim
        · have hsub : PR j' ⊆ R := by rw [← hPRcov]; exact subset_iUnion PR j'
          exact (disjoint_left.mpr fun z (hzU : z ∈ U) (hzR : z ∈ R) ↦ hzR.2 hzU.2).mono_right hsub
        · have hsub : PR i' ⊆ R := by rw [← hPRcov]; exact subset_iUnion PR i'
          exact (disjoint_left.mpr fun z (hzU : z ∈ U) (hzR : z ∈ R) ↦ hzR.2 hzU.2).symm.mono_left
            hsub
        · exact hPRdisj i' j' fun h' ↦ hij (congrArg Fin.succ h')
      · ext z
        simp only [mem_iUnion, P]
        constructor
        · rintro ⟨i, hzi⟩
          refine Fin.cases (fun h' ↦ h'.1) (fun i' h' ↦ ?_) i hzi
          have : z ∈ R := hPRcov ▸ mem_iUnion.mpr ⟨i', h'⟩
          exact this.1
        · intro hzS
          by_cases hzU0 : z ∈ U0
          · exact ⟨0, hzS, hzU0⟩
          · have hzR : z ∈ R := ⟨hzS, hzU0⟩
            rw [← hPRcov] at hzR
            obtain ⟨i', hzi'⟩ := mem_iUnion.mp hzR
            exact ⟨i'.succ, hzi'⟩
      · intro i
        refine Fin.cases ⟨p, hUtop⟩ hPRtop i
  have hpos : 0 < (cbDerivedSetIter k (univ : Set X)).ncard := (Set.ncard_pos hfin).mpr hne
  let m := (cbDerivedSetIter k (univ : Set X)).ncard - 1
  have hm : (cbDerivedSetIter k (univ : Set X) ∩ univ).ncard = m + 1 := by
    rw [inter_univ]; omega
  obtain ⟨P, hPclop, hPdisj, hPcov, hPtop⟩ :=
    hrec m univ isClopen_univ (by simpa using hfin) (by simpa using hne) hm
  exact ⟨m, P, hPclop, hPdisj, hPcov, hPtop⟩

/-- Partitioning `X \ {p}` into a sequence of pairwise disjoint compact clopen pieces, each having
a unique point of CB-rank `k`, whenever `cbDerivedSetIter (k + 1) univ = {p}`. -/
private theorem exists_clopen_seq_of_unique_rank_succ {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [Countable X] {k : ℕ} {p : X}
    (htop : cbDerivedSetIter (k + 1) (univ : Set X) = {p}) :
    ∃ P : ℕ → Set X,
      (∀ n, IsClopen (P n)) ∧
      (∀ m n, m ≠ n → Disjoint (P m) (P n)) ∧
      (⋃ n, P n) = ({p} : Set X)ᶜ ∧
      (∀ n, ∃ x : X, cbDerivedSetIter k (univ : Set X) ∩ P n = {x}) ∧
      (∀ W ∈ 𝓝 p, ∃ N : ℕ, ∀ n ≥ N, P n ⊆ W) := by
  classical
  have : ZeroDimensionalSpace X := zeroDim_of_compact_t2_countable
  obtain ⟨V, hV0, hVclop, hVp, hVanti, hVbas⟩ := exists_clopen_antitone_basis p
  have hV_has_rank_k : ∀ m : ℕ, ∃ y ∈ V m, y ≠ p ∧ y ∈ cbDerivedSetIter k (univ : Set X) := by
    intro m
    have hp_mem : p ∈ cbDerivedSet (cbDerivedSetIter k (univ : Set X)) := by
      have : p ∈ cbDerivedSetIter (k + 1) (univ : Set X) := htop ▸ mem_singleton p
      exact this
    obtain ⟨y, hyVm, hyk, hyp⟩ :=
      mem_closure_iff.mp hp_mem.2 (V m) (hVclop m).isOpen (hVp m)
    exact ⟨y, hyVm, hyp, hyk⟩
  have hnext_idx : ∀ m : ℕ, ∃ m' > m, ((V m \ V m') ∩ cbDerivedSetIter k univ).Nonempty := by
    intro m
    obtain ⟨y, hyVm, hyp, hyk⟩ := hV_has_rank_k m
    obtain ⟨m', -, hm'⟩ := hVbas.mem_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds hyp.symm)
    have hym' : y ∉ V m' := fun h' ↦ hm' h' rfl
    refine ⟨max (m + 1) m', by omega, y, ⟨hyVm, fun h' ↦ hym' (hVanti (le_max_right _ _) h')⟩, hyk⟩
  let a : ℕ → ℕ := fun n ↦ Nat.rec 0 (fun _ prev ↦ (hnext_idx prev).choose) n
  have ha_strict : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ (hnext_idx (a n)).choose_spec.1
  have ha_le : ∀ n, n ≤ a n := ha_strict.id_le
  let B : ℕ → Set X := fun n ↦ V (a n) \ V (a (n + 1))
  have hBclop : ∀ n, IsClopen (B n) := fun n ↦ (hVclop (a n)).inter (hVclop (a (n + 1))).compl
  have hBne : ∀ n, (B n ∩ cbDerivedSetIter k univ).Nonempty :=
    fun n ↦ (hnext_idx (a n)).choose_spec.2
  have hBsplit : ∀ n : ℕ, ∃ (r : ℕ) (Q : Fin (r + 1) → Set X),
      (∀ i, IsClopen (Q i)) ∧
      (∀ i j, i ≠ j → Disjoint (Q i) (Q j)) ∧
      (⋃ i, Q i) = B n ∧
      (∀ i, ∃ x : X, cbDerivedSetIter k univ ∩ Q i = {x}) := by
    intro n
    have : CompactSpace (B n) := isCompact_iff_compactSpace.mp (hBclop n).isClosed.isCompact
    have : ZeroDimensionalSpace (B n) := zeroDim_of_compact_t2_countable
    have hB_next : cbDerivedSetIter (k + 1) (univ : Set (B n)) = ∅ := by
      have himg : Subtype.val '' cbDerivedSetIter (k + 1) (univ : Set (B n)) = ∅ := by
        rw [cbDerivedSetIter_subtype_val', Subtype.coe_image_univ,
          cbDerivedSetIter_clopen_eq_inter (hBclop n), htop]
        ext z
        simp only [mem_inter_iff, mem_singleton_iff, mem_empty_iff_false, iff_false, not_and]
        rintro rfl hzB
        exact hzB.2 (hVp (a (n + 1)))
      exact image_eq_empty.mp himg
    have hB_k_ne : (cbDerivedSetIter k (univ : Set (B n))).Nonempty := by
      obtain ⟨y, hyB, hyk⟩ := hBne n
      refine ⟨⟨y, hyB⟩, ?_⟩
      have : y ∈ Subtype.val '' cbDerivedSetIter k (univ : Set (B n)) := by
        rw [cbDerivedSetIter_subtype_val', Subtype.coe_image_univ,
          cbDerivedSetIter_clopen_eq_inter (hBclop n)]
        exact ⟨hyk, hyB⟩
      obtain ⟨⟨z, hzB⟩, hzk, hzy⟩ := this
      have : (⟨z, hzB⟩ : B n) = ⟨y, hyB⟩ := Subtype.ext hzy
      exact this ▸ hzk
    obtain ⟨r, Q', hQ'clop, hQ'disj, hQ'cov, hQ'top⟩ :=
      exists_clopen_partition_top hB_next hB_k_ne
    refine ⟨r, fun i ↦ Subtype.val '' Q' i, ?_, ?_, ?_, ?_⟩
    · intro i
      exact ⟨(hBclop n).isClosed.isClosedEmbedding_subtypeVal.isClosedMap _ (hQ'clop i).isClosed,
        (hBclop n).isOpen.isOpenEmbedding_subtypeVal.isOpenMap _ (hQ'clop i).isOpen⟩
    · intro i j hij
      exact Set.disjoint_image_of_injective Subtype.val_injective (hQ'disj i j hij)
    · rw [← image_iUnion, hQ'cov, Subtype.coe_image_univ]
    · intro i
      obtain ⟨⟨x, hxB⟩, hxQ⟩ := hQ'top i
      refine ⟨x, ?_⟩
      have himg : Subtype.val '' (cbDerivedSetIter k (univ : Set (B n)) ∩ Q' i) = {x} := by
        rw [hxQ, image_singleton]
      rw [← himg, image_inter Subtype.val_injective, cbDerivedSetIter_subtype_val',
        Subtype.coe_image_univ, cbDerivedSetIter_clopen_eq_inter (hBclop n)]
      ext z
      simp only [mem_inter_iff, mem_image, Subtype.exists]
      constructor
      · rintro ⟨hzk, w, hwB, hwQ, rfl⟩
        exact ⟨⟨hzk, hwB⟩, w, hwB, hwQ, rfl⟩
      · rintro ⟨⟨hzk, _⟩, w, hwB, hwQ, rfl⟩
        exact ⟨hzk, w, hwB, hwQ, rfl⟩
  choose r Q hQclop hQdisj hQcov hQtop using hBsplit
  let pref : ℕ → ℕ := fun n ↦ Nat.rec 0 (fun m acc ↦ acc + (r m + 1)) n
  have hpref_strict : StrictMono pref :=
    strictMono_nat_of_lt_succ fun m ↦ Nat.lt_add_of_pos_right (Nat.succ_pos _)
  have hpref_succ : ∀ n, pref (n + 1) = pref n + (r n + 1) := fun _ ↦ rfl
  have hblk_ex : ∀ m : ℕ, ∃ n : ℕ, m < pref (n + 1) := fun m ↦
    ⟨m, lt_of_le_of_lt (hpref_strict.id_le m) (hpref_strict (Nat.lt_succ_self m))⟩
  let blk : ℕ → ℕ := fun m ↦ Nat.find (hblk_ex m)
  have hblk_lt : ∀ m, m < pref (blk m + 1) := fun m ↦ Nat.find_spec (hblk_ex m)
  have hblk_ge : ∀ m, pref (blk m) ≤ m := by
    intro m
    cases hb : blk m with
    | zero => simp [pref]
    | succ k =>
      have hmin := Nat.find_min (hblk_ex m) (by omega : k < blk m)
      omega
  let off : ∀ m : ℕ, Fin (r (blk m) + 1) := fun m ↦
    ⟨m - pref (blk m), by
      have h1 := hblk_ge m
      have h2 := hblk_lt m
      rw [hpref_succ] at h2
      omega⟩
  let P : ℕ → Set X := fun m ↦ Q (blk m) (off m)
  have hP_sub_B : ∀ m, P m ⊆ B (blk m) := fun m ↦ by
    rw [← hQcov (blk m)]
    exact subset_iUnion (Q (blk m)) (off m)
  have hB_disj : ∀ n₁ n₂, n₁ ≠ n₂ → Disjoint (B n₁) (B n₂) := by
    intro n₁ n₂ hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact disjoint_left.mpr fun z hz1 hz2 ↦
        hz1.2 (hVanti (ha_strict.monotone (Nat.succ_le_of_lt hlt)) hz2.1)
    · exact disjoint_left.mpr fun z hz1 hz2 ↦
        hz2.2 (hVanti (ha_strict.monotone (Nat.succ_le_of_lt hgt)) hz1.1)
  refine ⟨P, fun m ↦ hQclop (blk m) (off m), ?_, ?_, fun m ↦ hQtop (blk m) (off m), ?_⟩
  · intro m₁ m₂ hmne
    by_cases hb : blk m₁ = blk m₂
    · have hoff_val : (off m₁).val ≠ (off m₂).val := by
        intro heq
        have h1 := hblk_ge m₁
        have h2 := hblk_ge m₂
        have heq' : m₁ - pref (blk m₁) = m₂ - pref (blk m₂) := heq
        rw [hb] at h1 heq'
        exact hmne (by omega)
      have hdisj_aux : ∀ {n₁ n₂ : ℕ} (i₁ : Fin (r n₁ + 1)) (i₂ : Fin (r n₂ + 1)),
          n₁ = n₂ → i₁.val ≠ i₂.val → Disjoint (Q n₁ i₁) (Q n₂ i₂) := by
        rintro n₁ _ i₁ i₂ rfl hval
        exact hQdisj n₁ i₁ i₂ (fun h' ↦ hval (congrArg Fin.val h'))
      exact hdisj_aux (off m₁) (off m₂) hb hoff_val
    · exact (hB_disj (blk m₁) (blk m₂) hb).mono (hP_sub_B m₁) (hP_sub_B m₂)
  · ext z
    simp only [mem_iUnion, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro ⟨m, hzm⟩ rfl
      exact (hP_sub_B m hzm).2 (hVp (a (blk m + 1)))
    · intro hzp
      have hzp' : z ≠ p := hzp
      obtain ⟨N, -, hN⟩ := hVbas.mem_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds hzp'.symm)
      have hz_not : z ∉ V (a N) := fun h' ↦ hN (hVanti (ha_le N) h') rfl
      have hex : ∃ n : ℕ, z ∉ V (a (n + 1)) := by
        cases N with
        | zero => exact (hz_not (hV0 ▸ mem_univ z)).elim
        | succ k => exact ⟨k, hz_not⟩
      let n := Nat.find hex
      have hzn : z ∈ B n := by
        refine ⟨?_, Nat.find_spec hex⟩
        cases hn : n with
        | zero => exact hV0 ▸ mem_univ z
        | succ k => exact not_not.mp (Nat.find_min hex (by omega : k < n))
      rw [← hQcov n] at hzn
      obtain ⟨i, hzi⟩ := mem_iUnion.mp hzn
      let m := pref n + i.val
      have hbm : blk m = n := by
        refine le_antisymm ?_ ?_
        · refine Nat.find_min' (hblk_ex m) ?_
          rw [hpref_succ]
          exact Nat.add_lt_add_left i.isLt _
        · by_contra hlt
          push Not at hlt
          have h1 := hblk_lt m
          have h2 : pref (blk m + 1) ≤ pref n := hpref_strict.monotone (Nat.succ_le_of_lt hlt)
          omega
      have hPm_eq : P m = Q n i := by
        have hQ_eq_aux : ∀ {n₁ n₂ : ℕ} (i₁ : Fin (r n₁ + 1)) (i₂ : Fin (r n₂ + 1)),
            n₁ = n₂ → i₁.val = i₂.val → Q n₁ i₁ = Q n₂ i₂ := by
          rintro n₁ _ i₁ i₂ rfl hval
          rw [Fin.ext hval]
        have hoff_val : (off m).val = i.val := by
          change pref n + i.val - pref (blk m) = i.val
          rw [hbm]
          exact Nat.add_sub_cancel_left (pref n) i.val
        exact hQ_eq_aux (off m) i hbm hoff_val
      exact ⟨m, hPm_eq ▸ hzi⟩
  · intro W hW
    obtain ⟨K, -, hKW⟩ := hVbas.mem_iff.mp hW
    refine ⟨pref K, fun m hm ↦ ?_⟩
    have hK_le : K ≤ blk m := by
      by_contra hlt
      push Not at hlt
      have h1 := hblk_lt m
      have h2 : pref (blk m + 1) ≤ pref K := hpref_strict.monotone (Nat.succ_le_of_lt hlt)
      omega
    exact ((hP_sub_B m).trans sdiff_subset).trans
      ((hVanti ((ha_le K).trans (ha_strict.monotone hK_le))).trans hKW)

/-- Any two countable compact Hausdorff spaces with a unique top point of the same finite
Cantor–Bendixson rank `k` are homeomorphic (mapping the unique top point to the unique top
point). -/
private theorem homeomorph_of_unique_finite_rank :
    ∀ (k : ℕ) (X Y : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [Countable X]
      [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] [Countable Y]
      (p : X) (q : Y),
      cbDerivedSetIter k (univ : Set X) = {p} →
      cbDerivedSetIter k (univ : Set Y) = {q} →
      ∃ e : X ≃ₜ Y, e p = q := by
  intro k
  induction k with
  | zero =>
    intro X Y _ _ _ _ _ _ _ _ p q hp hq
    simp only [cbDerivedSetIter] at hp hq
    have hX : ∀ x : X, x = p := fun x ↦ mem_singleton_iff.mp (hp ▸ mem_univ x)
    have hY : ∀ y : Y, y = q := fun y ↦ mem_singleton_iff.mp (hq ▸ mem_univ y)
    refine ⟨{ toFun := fun _ ↦ q
              invFun := fun _ ↦ p
              left_inv := fun x ↦ (hX x).symm
              right_inv := fun y ↦ (hY y).symm
              continuous_toFun := continuous_const
              continuous_invFun := continuous_const }, rfl⟩
  | succ j ih =>
    intro X Y _ _ _ _ _ _ _ _ p q hp hq
    classical
    obtain ⟨P, hPclop, hPdisj, hPcov, hPtop, hPtail⟩ :=
      exists_clopen_seq_of_unique_rank_succ hp
    obtain ⟨Q, hQclop, hQdisj, hQcov, hQtop, hQtail⟩ :=
      exists_clopen_seq_of_unique_rank_succ hq
    have hpiece : ∀ n : ℕ, ∃ e : P n ≃ₜ Q n, True := by
      intro n
      have : CompactSpace (P n) := isCompact_iff_compactSpace.mp (hPclop n).isClosed.isCompact
      have : CompactSpace (Q n) := isCompact_iff_compactSpace.mp (hQclop n).isClosed.isCompact
      obtain ⟨x, hx⟩ := hPtop n
      obtain ⟨y, hy⟩ := hQtop n
      have hxP : x ∈ P n := (hx ▸ mem_singleton x).2
      have hyQ : y ∈ Q n := (hy ▸ mem_singleton y).2
      have hP_rank : cbDerivedSetIter j (univ : Set (P n)) = {⟨x, hxP⟩} := by
        apply Set.image_injective.mpr Subtype.val_injective
        rw [cbDerivedSetIter_subtype_val', Subtype.coe_image_univ,
          cbDerivedSetIter_clopen_eq_inter (hPclop n), hx, image_singleton]
      have hQ_rank : cbDerivedSetIter j (univ : Set (Q n)) = {⟨y, hyQ⟩} := by
        apply Set.image_injective.mpr Subtype.val_injective
        rw [cbDerivedSetIter_subtype_val', Subtype.coe_image_univ,
          cbDerivedSetIter_clopen_eq_inter (hQclop n), hy, image_singleton]
      obtain ⟨e, _⟩ := ih (P n) (Q n) ⟨x, hxP⟩ ⟨y, hyQ⟩ hP_rank hQ_rank
      exact ⟨e, trivial⟩
    choose fn _ using hpiece
    have hP_ex : ∀ x : X, x ≠ p → ∃ n, x ∈ P n := fun x hxp ↦
      mem_iUnion.mp (hPcov.symm ▸ hxp)
    have hQ_ex : ∀ y : Y, y ≠ q → ∃ n, y ∈ Q n := fun y hyq ↦
      mem_iUnion.mp (hQcov.symm ▸ hyq)
    let toF : X → Y := fun x ↦
      if hxp : x = p then q
      else let n := Nat.find (hP_ex x hxp); (fn n ⟨x, Nat.find_spec (hP_ex x hxp)⟩).val
    let invF : Y → X := fun y ↦
      if hyq : y = q then p
      else let n := Nat.find (hQ_ex y hyq); ((fn n).symm ⟨y, Nat.find_spec (hQ_ex y hyq)⟩).val
    have hP_uniq : ∀ {x : X} {m n : ℕ}, x ∈ P m → x ∈ P n → m = n := by
      intro x m n hm hn
      by_contra hne
      exact disjoint_left.mp (hPdisj m n hne) hm hn
    have hQ_uniq : ∀ {y : Y} {m n : ℕ}, y ∈ Q m → y ∈ Q n → m = n := by
      intro y m n hm hn
      by_contra hne
      exact disjoint_left.mp (hQdisj m n hne) hm hn
    have hfn_eq : ∀ {m n : ℕ} {x : X} (hm : x ∈ P m) (hn : x ∈ P n),
        m = n → (fn m ⟨x, hm⟩).val = (fn n ⟨x, hn⟩).val := by
      rintro m _ x hm hn rfl; rfl
    have hfn_symm_eq : ∀ {m n : ℕ} {y : Y} (hm : y ∈ Q m) (hn : y ∈ Q n),
        m = n → ((fn m).symm ⟨y, hm⟩).val = ((fn n).symm ⟨y, hn⟩).val := by
      rintro m _ y hm hn rfl; rfl
    have htoF_on : ∀ (n : ℕ) (x : P n), toF x.val = (fn n x).val := by
      intro n x
      have hxp : x.val ≠ p := by
        have : x.val ∈ ({p} : Set X)ᶜ := hPcov ▸ mem_iUnion.mpr ⟨n, x.property⟩
        exact this
      simp only [toF, hxp, ↓reduceDIte]
      exact hfn_eq (Nat.find_spec (hP_ex x.val hxp)) x.property
        (hP_uniq (Nat.find_spec (hP_ex x.val hxp)) x.property)
    have hinvF_on : ∀ (n : ℕ) (y : Q n), invF y.val = ((fn n).symm y).val := by
      intro n y
      have hyq : y.val ≠ q := by
        have : y.val ∈ ({q} : Set Y)ᶜ := hQcov ▸ mem_iUnion.mpr ⟨n, y.property⟩
        exact this
      simp only [invF, hyq, ↓reduceDIte]
      exact hfn_symm_eq (Nat.find_spec (hQ_ex y.val hyq)) y.property
        (hQ_uniq (Nat.find_spec (hQ_ex y.val hyq)) y.property)
    have hleft : Function.LeftInverse invF toF := by
      intro x
      by_cases hxp : x = p
      · subst hxp; simp [toF, invF]
      · obtain ⟨n, hxn⟩ := hP_ex x hxp
        have h1 := htoF_on n ⟨x, hxn⟩
        have h2 := hinvF_on n (fn n ⟨x, hxn⟩)
        rw [h1, h2, Homeomorph.symm_apply_apply]
    have hright : Function.RightInverse invF toF := by
      intro y
      by_cases hyq : y = q
      · subst hyq; simp [toF, invF]
      · obtain ⟨n, hyn⟩ := hQ_ex y hyq
        have h1 := hinvF_on n ⟨y, hyn⟩
        have h2 := htoF_on n ((fn n).symm ⟨y, hyn⟩)
        rw [h1, h2, Homeomorph.apply_symm_apply]
    have hcont : Continuous toF := by
      rw [continuous_iff_continuousAt]
      intro x
      by_cases hxp : x = p
      · subst hxp
        rw [ContinuousAt, show toF x = q by simp [toF]]
        intro W hW
        obtain ⟨N, hNW⟩ := hQtail W hW
        have hcl_fin : IsClosed (⋃ n ∈ Finset.range N, P n) :=
          isClosed_biUnion_finset fun n _ ↦ (hPclop n).isClosed
        have hopen : IsOpen (⋃ n ∈ Finset.range N, P n)ᶜ := hcl_fin.isOpen_compl
        have hxmem : x ∈ (⋃ n ∈ Finset.range N, P n)ᶜ := by
          simp only [mem_compl_iff, mem_iUnion, not_exists]
          intro n _ hxn
          have : x ∈ ({x} : Set X)ᶜ := hPcov ▸ mem_iUnion.mpr ⟨n, hxn⟩
          exact this rfl
        rw [Filter.mem_map]
        refine mem_of_superset (hopen.mem_nhds hxmem) fun z hz ↦ ?_
        by_cases hzx : z = x
        · subst hzx; simpa [toF] using mem_of_mem_nhds hW
        · obtain ⟨n, hzn⟩ := hP_ex z hzx
          have hnN : N ≤ n := by
            by_contra hlt
            push Not at hlt
            exact hz (mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr hlt, hzn⟩)
          rw [mem_preimage, htoF_on n ⟨z, hzn⟩]
          exact hNW n hnN (fn n ⟨z, hzn⟩).property
      · obtain ⟨n, hxn⟩ := hP_ex x hxp
        have hcont_on : ContinuousOn toF (P n) := by
          have hcomp : Continuous (fun z : P n ↦ (fn n z).val) :=
            continuous_subtypeVal.comp (fn n).continuous
          rw [continuousOn_iff_continuous_domRestrict]
          have heq : (P n).domRestrict toF = fun z : P n ↦ (fn n z).val := by
            ext z; exact htoF_on n z
          rw [heq]; exact hcomp
        exact hcont_on.continuousAt ((hPclop n).isOpen.mem_nhds hxn)
    let eqv : X ≃ Y := ⟨toF, invF, hleft, hright⟩
    exact ⟨hcont.homeoOfEquivCompactToT2 (f := eqv), by change toF p = q; simp [toF]⟩

/-- Every countable compact Hausdorff space of finite Cantor–Bendixson rank has finitely many
autohomeomorphism orbits (points of the same Cantor–Bendixson rank lie in the same orbit). -/
theorem finitelyManyOrbits_of_compact_t2_countable_finiteCBRank {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [Countable X] [hcb : FiniteCantorBendixsonRankSpace X] :
    FinitelyManyOrbitsSpace X := by
  classical
  have : ZeroDimensionalSpace X := zeroDim_of_compact_t2_countable
  obtain ⟨N, hN⟩ := hcb.exists_cbDerivedSetIter_eq_empty
  have hex_rk : ∀ x : X, ∃ j : ℕ, x ∉ cbDerivedSetIter (j + 1) (univ : Set X) :=
    fun x ↦ ⟨N, by
      have hsub : cbDerivedSetIter (N + 1) (univ : Set X) ⊆ cbDerivedSetIter N univ :=
        fun _ h ↦ h.1
      rw [hN] at hsub
      exact subset_empty_iff.mp hsub ▸ notMem_empty x⟩
  let rk : X → ℕ := fun x ↦ Nat.find (hex_rk x)
  have hrk_lt : ∀ x : X, rk x < N := by
    intro x
    by_contra hge
    push Not at hge
    cases hN0 : N with
    | zero =>
      rw [hN0] at hN
      exact (hN ▸ mem_univ x : x ∈ (∅ : Set X))
    | succ m =>
      have hle : m < rk x := by omega
      have hmem : x ∈ cbDerivedSetIter (m + 1) (univ : Set X) :=
        not_not.mp (Nat.find_min (hex_rk x) hle)
      rw [← hN0, hN] at hmem
      exact hmem
  have hrk_mem : ∀ x : X, x ∈ cbDerivedSetIter (rk x) (univ : Set X) := by
    intro x
    cases hr : rk x with
    | zero => exact mem_univ x
    | succ m =>
      have hlt : m < rk x := by omega
      exact not_not.mp (Nat.find_min (hex_rk x) hlt)
  have hrk_notmem : ∀ x : X, x ∉ cbDerivedSetIter (rk x + 1) (univ : Set X) :=
    fun x ↦ Nat.find_spec (hex_rk x)
  have hisol_clopen : ∀ (x : X) (W : Set X), IsOpen W → x ∈ W →
      ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ U ⊆ W ∧
        cbDerivedSetIter (rk x) (univ : Set X) ∩ U = {x} := by
    intro x W hWo hxW
    have hxnot : x ∉ cbDerivedSet (cbDerivedSetIter (rk x) (univ : Set X)) := hrk_notmem x
    simp only [cbDerivedSet, mem_ofPred_eq, hrk_mem x, true_and, mem_closure_iff_nhds,
      not_forall] at hxnot
    obtain ⟨G, hG, hGdisj⟩ := hxnot
    obtain ⟨U, ⟨hUclop, hxU⟩, hUGW⟩ :=
      (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp inferInstance x).mem_iff.mp
        (Filter.inter_mem hG (hWo.mem_nhds hxW))
    refine ⟨U, hUclop, hxU, hUGW.trans inter_subset_right, subset_antisymm ?_
      (singleton_subset_iff.mpr ⟨hrk_mem x, hxU⟩)⟩
    rintro z ⟨hzrk, hzU⟩
    by_contra hzx
    exact hGdisj ⟨z, (hUGW hzU).1, hzrk, hzx⟩
  have hsame_orbit : ∀ x y : X, rk x = rk y → ∃ h : X ≃ₜ X, h x = y := by
    intro x y hrkeq
    by_cases hxy : x = y
    · exact ⟨Homeomorph.refl X, hxy⟩
    · obtain ⟨Wx, Wy, hWxo, hWyo, hxWx, hyWy, hWdisj⟩ := t2_separation hxy
      obtain ⟨U, hUclop, hxU, hUW, hUtop⟩ := hisol_clopen x Wx hWxo hxWx
      obtain ⟨V, hVclop, hyV, hVW, hVtop⟩ := hisol_clopen y Wy hWyo hyWy
      have hUVdisj : Disjoint U V := hWdisj.mono hUW hVW
      have : CompactSpace U := isCompact_iff_compactSpace.mp hUclop.isClosed.isCompact
      have : CompactSpace V := isCompact_iff_compactSpace.mp hVclop.isClosed.isCompact
      have hU_rk : cbDerivedSetIter (rk x) (univ : Set U) = {⟨x, hxU⟩} := by
        apply Set.image_injective.mpr Subtype.val_injective
        rw [cbDerivedSetIter_subtype_val', Subtype.coe_image_univ,
          cbDerivedSetIter_clopen_eq_inter hUclop, hUtop, image_singleton]
      have hV_rk : cbDerivedSetIter (rk x) (univ : Set V) = {⟨y, hyV⟩} := by
        apply Set.image_injective.mpr Subtype.val_injective
        rw [cbDerivedSetIter_subtype_val', Subtype.coe_image_univ,
          cbDerivedSetIter_clopen_eq_inter hVclop, hrkeq, hVtop, image_singleton]
      obtain ⟨φ, hφxy⟩ := homeomorph_of_unique_finite_rank (rk x) U V ⟨x, hxU⟩ ⟨y, hyV⟩ hU_rk hV_rk
      let swapF : X → X := fun z ↦
        if hzU : z ∈ U then (φ ⟨z, hzU⟩).val
        else if hzV : z ∈ V then (φ.symm ⟨z, hzV⟩).val
        else z
      have hswap_inv : Function.Involutive swapF := by
        intro z
        by_cases hzU : z ∈ U
        · have hφV : (φ ⟨z, hzU⟩).val ∈ V := (φ ⟨z, hzU⟩).property
          have hφnU : (φ ⟨z, hzU⟩).val ∉ U := disjoint_right.mp hUVdisj hφV
          simp only [swapF, hzU, hφnU, hφV, ↓reduceDIte]
          exact congrArg Subtype.val (φ.symm_apply_apply ⟨z, hzU⟩)
        · by_cases hzV : z ∈ V
          · have hφU : (φ.symm ⟨z, hzV⟩).val ∈ U := (φ.symm ⟨z, hzV⟩).property
            simp only [swapF, hzU, hzV, hφU, ↓reduceDIte]
            exact congrArg Subtype.val (φ.apply_symm_apply ⟨z, hzV⟩)
          · simp only [swapF, hzU, hzV, ↓reduceDIte]
      have hswap_cont : Continuous swapF := by
        rw [continuous_iff_continuousAt]
        intro z
        by_cases hzU : z ∈ U
        · have hcon : ContinuousOn swapF U := by
            rw [continuousOn_iff_continuous_domRestrict]
            have heq : U.domRestrict swapF = fun w : U ↦ (φ w).val := by
              ext w; simp only [domRestrict_apply, swapF, w.property, ↓reduceDIte]
            rw [heq]; exact continuous_subtypeVal.comp φ.continuous
          exact hcon.continuousAt (hUclop.isOpen.mem_nhds hzU)
        · by_cases hzV : z ∈ V
          · have hcon : ContinuousOn swapF V := by
              rw [continuousOn_iff_continuous_domRestrict]
              have heq : V.domRestrict swapF = fun w : V ↦ (φ.symm w).val := by
                ext w
                have hwnU : w.val ∉ U := disjoint_right.mp hUVdisj w.property
                simp only [domRestrict_apply, swapF, hwnU, w.property, ↓reduceDIte]
              rw [heq]; exact continuous_subtypeVal.comp φ.symm.continuous
            exact hcon.continuousAt (hVclop.isOpen.mem_nhds hzV)
          · have hopen : IsOpen (U ∪ V)ᶜ := (hUclop.isClosed.union hVclop.isClosed).isOpen_compl
            have hcon : ContinuousOn swapF (U ∪ V)ᶜ := by
              refine continuousOn_id.congr fun w hw ↦ ?_
              have h1 : w ∉ U := fun h ↦ hw (Or.inl h)
              have h2 : w ∉ V := fun h ↦ hw (Or.inr h)
              simp only [swapF, h1, h2, ↓reduceDIte, id_eq]
            exact hcon.continuousAt (hopen.mem_nhds (by simp [hzU, hzV]))
      refine ⟨{ toEquiv := hswap_inv.toPerm swapF
                continuous_toFun := hswap_cont
                continuous_invFun := hswap_cont }, ?_⟩
      change swapF x = y
      simp only [swapF, hxU, ↓reduceDIte]
      exact congrArg Subtype.val hφxy
  have hfin_quot : Finite (Quotient (homeoOrbitSetoid X)) := by
    refine Finite.of_injective (fun q : Quotient (homeoOrbitSetoid X) ↦
      (⟨rk q.out, hrk_lt q.out⟩ : Fin N)) ?_
    intro q₁ q₂ hq
    have hrk_eq : rk q₁.out = rk q₂.out := congrArg Fin.val hq
    have hrel : (homeoOrbitSetoid X).r q₁.out q₂.out := hsame_orbit q₁.out q₂.out hrk_eq
    rw [← Quotient.out_eq q₁, ← Quotient.out_eq q₂]
    exact Quotient.sound hrel
  exact ⟨hfin_quot⟩

end TopologyByExample.CountableCompactHausdorff
