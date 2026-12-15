/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Theorems.StoneCechClosedCopies
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace

/-!
# Core compactness without generation by compact subspaces

A variation of the Hofmann–Lawson construction with base βℕ. Delete
at most one height per fibre, preserving the frame of open sets.
A diagonal choice of deletions makes all compact projections finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.UltraHeights

/-- An indexed family of sets at least as large as the index set
admits distinct representatives. -/
theorem representatives {I Y : Type} (A : I → Set Y) (hA : ∀ i, #I ≤ #(A i)) :
    ∃ f : I → Y, Function.Injective f ∧ ∀ i, f i ∈ A i := by
  classical
  obtain ⟨e⟩ : Nonempty ((#I).ord.ToType ≃ I) := Cardinal.eq.mp (mk_ord_toType _)
  have fresh (i : (#I).ord.ToType) (f : ∀ j, j < i → Y) :
      ∃ y ∈ A (e i), ∀ j hj, y ≠ f j hj := by
    have h := mk_Iio_lt i (by simp)
    rw [mk_ord_toType] at h
    let F (j : Iio i) := f j j.property
    obtain ⟨y, hy, hn⟩ := not_subset.mp (show ¬ A (e i) ⊆ range F from fun hs ↦
      (h.trans_le (hA (e i))).not_ge ((mk_le_mk_of_subset hs).trans mk_range_le))
    exact ⟨y, hy, fun j hj he ↦ hn ⟨⟨j, hj⟩, he.symm⟩⟩
  let F : (#I).ord.ToType → Y := wellFounded_lt.fix fun i f ↦ (fresh i f).choose
  have hf (i) : F i ∈ A (e i) ∧ ∀ j, j < i → F i ≠ F j := by
    have eq : F i = (fresh i (fun j _ ↦ F j)).choose := WellFounded.fix_eq _ _ _
    rw [eq]
    exact (fresh i (fun j _ ↦ F j)).choose_spec
  have hin : Function.Injective F := by
    intro i j he
    rcases lt_trichotomy i j with h | h | h
    · exact ((hf j).2 i h he.symm).elim
    · exact h
    exact ((hf i).2 j h he).elim
  exact ⟨F ∘ e.symm, hin.comp e.symm.injective, fun i ↦ by simpa using (hf (e.symm i)).1⟩

/-- The horizontal space βℕ. -/
abbrev Base := Ultrafilter ℕ

/-- Each family of closed cuts with infinite zeroth member gets one coordinate. -/
abbrev Family := {E : ℚ → Closeds Base // (E 0).carrier.Infinite}

private theorem closeds_bound : #(Closeds Base) ≤ 2 ^ 𝔠 := by
  let d (C : Closeds Base) := {s : Set ℕ | {u : Base | s ∈ u} ⊆ C.carrierᶜ}
  have mono (C D : Closeds Base) (h : d C = d D) : C.carrierᶜ ⊆ D.carrierᶜ := by
    intro x hx
    obtain ⟨_, ⟨s, rfl⟩, hm, hs⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open
      hx C.isClosed.isOpen_compl
    have hd : s ∈ d D := h ▸ (show s ∈ d C from hs)
    exact hd hm
  have hi : Function.Injective d := fun C D h ↦
    Closeds.ext (compl_injective (Subset.antisymm (mono C D h) (mono D C h.symm)))
  exact (mk_le_of_injective hi).trans_eq (by simp [mk_set])

private theorem family_bound : #Family ≤ 2 ^ 𝔠 := by
  refine (mk_subtype_le _).trans ?_
  rw [mk_arrow, mk_eq_aleph0 ℚ, lift_id, lift_id]
  exact (power_le_power_right closeds_bound).trans_eq (by
    rw [← power_mul,
      Cardinal.mul_eq_left aleph0_lt_continuum.le aleph0_lt_continuum.le aleph0_ne_zero])

/-- The closed cuts admit distinct representatives at height zero. -/
theorem existence : ∃ f : Family → Base, Function.Injective f ∧
    ∀ E, f E ∈ (E.val 0).carrier := by
  refine representatives _ (fun E ↦ family_bound.trans ?_)
  obtain ⟨f, hf⟩ := StoneCechNaturals.exists_closedEmbedding_of_infinite_isClosed
    E.property (E.val 0).isClosed
  have h := mk_le_of_injective hf.injective
  rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0] at h
  exact h

/-- A chosen point of the zeroth member, distinct for different families. -/
def point : Family → Base := existence.choose

/-- A height described by the closed cuts at its chosen coordinate. -/
def Cut (E : Family) (t : ℝ) : Prop := ∀ q : ℚ, point E ∈ (E.val q).carrier ↔ (q : ℝ) ≤ t

/-- Vertically, omit any height described by its assigned family of cuts. -/
abbrev Space := {p : Base × LowerOpenUnit // ∀ E, p.1 = point E → ¬ Cut E p.2.val.val}

private theorem between (x : Base) {a b : ℝ} (ha : 0 ≤ a) (hb : b ≤ 1) (h : a < b) :
    ∃ p : Space, p.val.1 = x ∧ a < p.val.2.val.val ∧ p.val.2.val.val < b := by
  obtain ⟨r, hr, hr'⟩ := exists_between h
  obtain ⟨s, hs, hs'⟩ := exists_between hr'
  let m : LowerOpenUnit := ⟨⟨r, ha.trans_lt hr, hr'.trans_le hb⟩⟩
  let n : LowerOpenUnit := ⟨⟨s, ha.trans_lt (hr.trans hs), hs'.trans_le hb⟩⟩
  by_cases he : ∀ E, x = point E → ¬ Cut E r
  · exact ⟨⟨(x, m), he⟩, rfl, hr, hr'⟩
  push Not at he
  obtain ⟨E, rfl, he⟩ := he
  refine ⟨⟨(point E, n), ?_⟩, rfl, hr.trans hs, hs'⟩
  intro D h hd
  obtain rfl := existence.choose_spec.1 h
  obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hs
  exact hq.not_ge ((he q).mp ((hd q).mpr hq'.le))

private theorem onto (x : Base) : ∃ p : Space, p.val.1 = x := by
  obtain ⟨p, hp, _⟩ := between x le_rfl le_rfl zero_lt_one
  exact ⟨p, hp⟩

instance : Nontrivial Space := by
  have : Nontrivial Base := Ultrafilter.pure_injective.nontrivial
  exact Function.Surjective.nontrivial
    (show Function.Surjective (fun p : Space ↦ p.val.1) from onto)

private theorem reflects {U V : Set (Base × LowerOpenUnit)} (hu : IsOpen U) (hv : IsOpen V)
    (hs : (Subtype.val : Space → _) ⁻¹' U ⊆ Subtype.val ⁻¹' V) : U ⊆ V := by
  rintro ⟨x, y⟩ h
  obtain ⟨G, H, _, hh, hx, hy, hg⟩ := isOpen_prod_iff.mp hu x y h
  obtain ⟨a, ha, rfl⟩ := LowerOpenUnit.isOpen_iff.mp hh
  obtain ⟨⟨⟨_, z⟩, hz⟩, rfl, hyz, hza⟩ := between x y.val.property.1.le ha.2 hy
  have hm : (_, z) ∈ V := hs (a := ⟨(_, z), hz⟩) (hg ⟨hx, hza⟩)
  obtain ⟨P, Q, _, hq, hp, hzq, ht⟩ := isOpen_prod_iff.mp hv _ z hm
  obtain ⟨b, _, rfl⟩ := LowerOpenUnit.isOpen_iff.mp hq
  exact ht ⟨hp, lt_trans hyz hzq⟩

/-- Core compactness passes to an embedded subspace on which taking
traces of open sets reflects inclusion. -/
theorem core_of_reflects {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CoreCompactSpace Y] {f : X → Y} (hf : IsEmbedding f)
    (hr : ∀ U V : Set Y, IsOpen U → IsOpen V → f ⁻¹' U ⊆ f ⁻¹' V → U ⊆ V) :
    CoreCompactSpace X := by
  constructor
  intro U hu x hx
  obtain ⟨W, hw, rfl⟩ := hf.isInducing.isOpen_iff.mp hu
  obtain ⟨V, hv, hm, hs, ht⟩ := CoreCompactSpace.exists_wayBelowOpen _ hw _ hx
  refine ⟨_, hv.preimage hf.continuous, hm, preimage_mono hs, fun C hc hcov ↦ ?_⟩
  choose G hg he using fun s : C ↦ hf.isInducing.isOpen_iff.mp (hc _ s.property)
  have hsub : W ⊆ ⋃₀ range G := by
    apply hr _ _ hw (isOpen_sUnion (forall_mem_range.mpr hg))
    intro y hy
    obtain ⟨s, hsc, hys⟩ := mem_sUnion.mp (hcov hy)
    refine mem_sUnion.mpr ⟨_, mem_range_self (⟨s, hsc⟩ : C), ?_⟩
    exact (Set.ext_iff.mp (he ⟨s, hsc⟩) y).mpr hys
  obtain ⟨D, hd, hfin, hVD⟩ := ht _ (forall_mem_range.mpr hg) hsub
  refine ⟨preimage f '' D, ?_, hfin.image _, fun y hy ↦ ?_⟩
  · rintro _ ⟨s, hs, rfl⟩
    obtain ⟨t, rfl⟩ := hd hs
    exact (he t).symm ▸ t.property
  obtain ⟨s, hs, hys⟩ := mem_sUnion.mp (hVD hy)
  exact mem_sUnion.mpr ⟨f ⁻¹' s, mem_image_of_mem _ hs, hys⟩

/-- Vertical omissions preserve core compactness. -/
theorem core : CoreCompactSpace Space := by
  have : CoreCompactSpace (Base × LowerOpenUnit) := coreCompactSpace_of_locallyCompactSpace
  exact core_of_reflects IsEmbedding.subtypeVal fun _ _ ↦ reflects

private def proj (p : Space) : Base := p.val.1

private theorem cont : Continuous proj := continuous_fst.comp continuous_subtypeVal

private theorem height_cont : Continuous (fun p : Space ↦ p.val.2) :=
  continuous_snd.comp continuous_subtypeVal

/-- Every compact subspace meets just finitely many vertical fibres. -/
theorem projection_finite (K : Set Space) (hk : IsCompact K) :
    ((fun p : Space ↦ p.val.1) '' K).Finite := by
  let D (q : ℚ) := K ∩ {p : Space | (q : ℝ) ≤ p.val.2.val.val}
  have hd (q) : IsCompact (D q) := by
    have he : {p : Space | (q : ℝ) ≤ p.val.2.val.val} =
        ((fun p : Space ↦ p.val.2) ⁻¹' {y : LowerOpenUnit | y.val.val < (q : ℝ)})ᶜ := by
      ext
      simp
    exact hk.inter_right (he ▸ ((LowerOpenUnit.isOpen_lt q).preimage height_cont).isClosed_compl)
  let E (q : ℚ) : Closeds Base := ⟨proj '' D q, ((hd q).image cont).isClosed⟩
  by_contra hinf
  have hzero : (E 0).carrier.Infinite := by
    refine (show (proj '' K).Infinite from hinf).mono (image_mono fun p hp ↦ ⟨hp, ?_⟩)
    exact_mod_cast p.val.2.val.property.1.le
  let A : Family := ⟨E, hzero⟩
  let x := point A
  obtain ⟨p, hp, hpx⟩ := (show x ∈ proj '' D 0 from existence.choose_spec.2 A)
  let F := K ∩ {p | proj p = x}
  have hf : IsCompact F := hk.inter_right (isClosed_eq cont continuous_const)
  obtain ⟨_, ⟨z, hz, rfl⟩, hmax⟩ := LowerOpenUnit.exists_max_of_isCompact
    (hf.image height_cont) ⟨p.val.2, p, ⟨hp.1, hpx⟩, rfl⟩
  refine z.property A hz.2 fun q ↦ ?_
  change x ∈ proj '' D q ↔ _
  constructor
  · rintro ⟨u, hu, he⟩
    exact le_trans hu.2 (hmax u.val.2 ⟨u, ⟨hu.1, he⟩, rfl⟩)
  exact fun h ↦ ⟨z, ⟨hz.1, h⟩, hz.2⟩

private theorem proj_open : IsOpenMap proj := by
  rintro U hu
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  refine isOpen_iff_forall_mem_open.mpr ?_
  rintro _ ⟨⟨⟨x, y⟩, hy⟩, h, rfl⟩
  obtain ⟨G, H, hg, hh, hx, hy, ht⟩ := isOpen_prod_iff.mp hv x y h
  obtain ⟨a, ha, rfl⟩ := LowerOpenUnit.isOpen_iff.mp hh
  refine ⟨G, fun u hu ↦ ?_, hg, hx⟩
  obtain ⟨⟨⟨_, z⟩, hz⟩, rfl, _, hza⟩ := between u y.val.property.1.le ha.2 hy
  exact ⟨⟨(_, z), hz⟩, ht ⟨hu, hza⟩, rfl⟩

/-- Every inverse image from the base is closed on compact subspaces,
but the base itself is not discrete. -/
theorem not_one : ¬ CompactlyCoherentSpace Space := by
  intro h
  have closed (C : Set Base) : IsClosed (proj ⁻¹' C) := by
    apply (CompactlyCoherentSpace.isClosed_iff _).mpr
    intro K hk
    have hc : IsClosed (proj '' K ∩ C) := ((projection_finite K hk).inter_of_left _).isClosed
    have he : (Subtype.val : K → _) ⁻¹' (proj ⁻¹' C) =
        (proj ∘ Subtype.val) ⁻¹' (proj '' K ∩ C) := by
      ext y
      exact ⟨fun hy ↦ ⟨mem_image_of_mem _ y.property, hy⟩, fun hy ↦ hy.2⟩
    rw [he]
    exact hc.preimage (cont.comp continuous_subtypeVal)
  have disc : DiscreteTopology Base := discreteTopology_iff_isOpen_singleton.mpr fun x ↦ by
    have ho : IsOpen (proj ⁻¹' {x}) := isClosed_compl_iff.mp (closed {x}ᶜ)
    rw [← image_preimage_eq {x} (show Function.Surjective proj from onto)]
    exact proj_open _ ho
  have inf : Infinite Base := Infinite.of_injective _ (Ultrafilter.pure_injective (α := ℕ))
  have : Finite Base := finite_of_compact_of_discrete
  exact inf.false

end TopologyByExample.UltraHeights
