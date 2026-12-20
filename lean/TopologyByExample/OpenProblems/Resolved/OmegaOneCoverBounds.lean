/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.Theorems.LindelofCharacterBound

/-!
# Cardinal bounds for ω₁-Lindelöf spaces under CH

The first countability argument needs only a countable subcover on the closed set
constructed by the cardinal closing-off theorem. In the separable case a family of at
most continuum many open sets separates points from one another. We use the cover
hypothesis on the complements of the sets in a countable pseudo-base at each point.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Topology TopologicalSpace
open TopologyByExample.CardinalFunctions

namespace TopologyByExample.OpenProblems.Resolved.OmegaOneCoverBounds

variable {X : Type} [TopologicalSpace X]

/-- The cover hypothesis can be used on any closed subset. -/
private theorem subcover (ch : 𝔠 = (ℵ₁ : Cardinal.{0}))
    (h : Opit2Ch18To37.IsOmegaOneLindelof X) {S : Set X} (hs : IsClosed S)
    {B : Set (Set X)} (ho : ∀ U ∈ B, IsOpen U) (hc : S ⊆ ⋃₀ B) (hb : #B ≤ 𝔠) :
    ∃ C ⊆ B, C.Countable ∧ S ⊆ ⋃₀ C := by
  have hsize : #(insert Sᶜ B : Set (Set X)) ≤ ℵ₁ :=
    mk_insert_le.trans ((add_le_add hb le_rfl).trans_eq ((add_one_eq aleph0_le_continuum).trans ch))
  have hcov : ⋃₀ insert Sᶜ B = Set.univ := by
    rw [sUnion_insert]
    exact eq_univ_of_forall fun x ↦ or_iff_not_imp_left.mpr fun hx ↦ hc (not_not.mp hx)
  obtain ⟨C, hC, hcnt, hfull⟩ := h _ (forall_mem_insert.2 ⟨hs.isOpen_compl, ho⟩) hcov hsize
  refine ⟨C ∩ B, inter_subset_right, hcnt.mono inter_subset_left, ?_⟩
  intro x hx
  obtain ⟨V, hv, hxv⟩ := mem_sUnion.mp (show x ∈ ⋃₀ C from hfull.symm ▸ mem_univ x)
  exact mem_sUnion.mpr ⟨V, ⟨hv, (mem_insert_iff.mp (hC hv)).resolve_left
    (by rintro rfl; exact hxv hx)⟩, hxv⟩

/-- Closed subsets of size at most continuum are Lindelöf under the cover hypothesis. -/
private theorem bound (ch : 𝔠 = (ℵ₁ : Cardinal.{0}))
    (h : Opit2Ch18To37.IsOmegaOneLindelof X) {S : Set X} (hs : IsClosed S)
    (hc : #S ≤ 𝔠) : HasCoverBound S ℵ₀ := by
  intro B ho hu
  choose V hv hm using fun x : S ↦ mem_sUnion.mp (hu x.property)
  have hsub : range V ⊆ B := range_subset_iff.mpr hv
  obtain ⟨C, hC, hcnt, hcov⟩ := subcover ch h hs (B := range V)
    (fun U hU ↦ ho U (hsub hU))
    (fun x hx ↦ ⟨_, mem_range_self ⟨x, hx⟩, hm ⟨x, hx⟩⟩) (mk_range_le.trans hc)
  exact ⟨C, hC.trans hsub, le_aleph0_iff_set_countable.mpr hcnt, hcov⟩

/-- TBE-OP-2948 holds under CH by saturation of the closing-off set. -/
public theorem op2948 (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    CardinalInvariantsAndPartitions.FirstCountableOmegaOneLindelofT2CardLeC := by
  classical
  intro X t h₂ hf h
  rcases isEmpty_or_nonempty X with he | hn
  · simp
  obtain ⟨x⟩ := hn
  have hχ := localCharacter_le_aleph0 (X := X)
  choose U ho hb using fun y : X ↦ exists_open_indexed_localBase (hχ y)
  let H := ClosingOff.carrier U x
  have hc : #H ≤ 𝔠 := (ClosingOff.cardinal_carrier_le U x le_rfl hχ).trans_eq two_power_aleph0
  have hH := bound ch (X := X) (fun B hB hcov hc ↦ h B hc hB hcov)
    (ClosingOff.isClosed_carrier U x le_rfl hχ) hc
  suffices H = Set.univ by rwa [this, mk_univ] at hc
  refine eq_univ_of_forall fun y ↦ ?_
  by_contra hy
  have avoid (a : H) : ∃ i, U a.val i ⊆ ({y} : Set X)ᶜ :=
    hb a.val _ (isOpen_compl_singleton.mem_nhds (fun he ↦
      hy (mem_singleton_iff.mp he ▸ a.property)))
  choose j hj using avoid
  obtain ⟨f, hcov⟩ := hH.enumerated ⟨x, ClosingOff.point_mem_carrier U x le_rfl⟩
    (fun a : H ↦ U a.val (j a)) (fun a ↦ (ho _ _).1)
    (fun z hz ↦ mem_iUnion.mpr ⟨⟨z, hz⟩, (ho _ _).2⟩)
  let g : (ℵ₀ : Cardinal.{0}).out → H × (ℵ₀ : Cardinal.{0}).out := fun n ↦ (f n, j (f n))
  have hy' : y ∉ ClosingOff.prescribedUnion U H g := by
    intro hmem
    obtain ⟨i, hi⟩ := mem_iUnion.mp hmem
    exact hj (f i) hi rfl
  obtain ⟨z, hz, hmiss⟩ := ClosingOff.saturated U x le_rfl g ⟨y, hy'⟩
  exact hmiss (hcov hz)

/-- A countable pseudocharacter bound gives a countable family isolating each point. -/
private theorem isolate [T1Space X] (h : topPseudocharacter X ≤ ℵ₀) (x : X) :
    ∃ B : Set (Set X), B.Countable ∧ (∀ U ∈ B, IsOpen U) ∧ ⋂₀ B = {x} := by
  let C := {κ : Cardinal.{0} | ∃ B : Set (Set X),
    (∀ U ∈ B, IsOpen U) ∧ ⋂₀ B = {x} ∧ #B = κ}
  have hn : C.Nonempty := by
    refine ⟨_, {U | IsOpen U ∧ x ∈ U}, fun _ hu ↦ hu.1, ?_, rfl⟩
    ext y
    rw [mem_sInter, mem_singleton_iff]
    constructor
    · intro hy
      by_contra hne
      exact hy {y}ᶜ ⟨isOpen_compl_singleton, Ne.symm hne⟩ rfl
    · rintro rfl _ hu
      exact hu.2
  have hc : sInf C ≤ ℵ₀ := (le_ciSup Cardinal.bddAbove_of_small x).trans h
  obtain ⟨B, ho, hb, hsize⟩ := csInf_mem hn
  exact ⟨B, le_aleph0_iff_set_countable.mp (hsize.trans_le hc), ho, hb⟩

/-- TBE-OP-2580 holds under CH, even without the countable tightness assumption. -/
public theorem op2580 (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    Opit2Ch18To37.BuzyakovaSeparableOmegaOneLindelofCountablyTightCardLeC := by
  classical
  intro X t h₂ hs h _ hψ
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  let B := (fun s : Set X ↦ (closure s)ᶜ) '' 𝒫 D
  have hB : #B ≤ 𝔠 := by
    refine mk_image_le.trans ?_
    rw [mk_powerset, ← two_power_aleph0]
    exact power_le_power_left (by simp) (le_aleph0_iff_set_countable.mpr hc)
  have code (x : X) : ∃ C : Set B, #C ≤ ℵ₀ ∧ ⋃ V ∈ C, V.val = {x}ᶜ := by
    obtain ⟨A, hA, ho, hi⟩ := isolate hψ x
    let F := {V ∈ B | x ∉ V}
    have hF : F ⊆ B := fun _ hv ↦ hv.1
    have hFo : ∀ V ∈ F, IsOpen V := by
      rintro _ ⟨⟨s, _, rfl⟩, _⟩
      exact isClosed_closure.isOpen_compl
    have cover (U : A) : U.valᶜ ⊆ ⋃₀ F := by
      intro y hy
      have hne : x ≠ y := fun he ↦ hy (he ▸ mem_sInter.mp (hi.symm ▸ mem_singleton x) _ U.property)
      obtain ⟨V, W, hv, hw, hxv, hyw, hvw⟩ := t2_separation hne
      refine mem_sUnion.mpr ⟨(closure (V ∩ D))ᶜ, ⟨⟨_, inter_subset_right, rfl⟩,
        not_not.mpr (hd.open_subset_closure_inter hv hxv)⟩, ?_⟩
      exact fun hcl ↦ (closure_minimal (show V ∩ D ⊆ Wᶜ from
        fun _ hz ↦ disjoint_left.mp hvw hz.1)
        hw.isClosed_compl hcl) hyw
    choose C hsub hcnt hcov using fun U : A ↦
      subcover ch h (ho U U.property).isClosed_compl hFo (cover U)
        ((mk_le_mk_of_subset hF).trans hB)
    have : Countable A := hA.to_subtype
    let E := ⋃ U, C U
    have hE : E ⊆ F := iUnion_subset hsub
    refine ⟨Subtype.val ⁻¹' E, le_aleph0_iff_set_countable.mpr
      ((countable_iUnion hcnt).preimage Subtype.val_injective), ?_⟩
    ext y
    rw [mem_iUnion₂]
    constructor
    · rintro ⟨V, hv, hy⟩ rfl
      exact (hE hv).2 hy
    · intro hy
      have hn : y ∉ ⋂₀ A := hi.symm ▸ hy
      rw [mem_sInter] at hn
      push Not at hn
      obtain ⟨U, hu, hyu⟩ := hn
      obtain ⟨V, hv, hyv⟩ := mem_sUnion.mp (hcov ⟨U, hu⟩ hyu)
      exact ⟨⟨V, (hsub ⟨U, hu⟩ hv).1⟩, mem_iUnion.mpr ⟨⟨U, hu⟩, hv⟩, hyv⟩
  choose C hc' he using code
  let f : X → {S : Set B // #S ≤ ℵ₀} := fun x ↦ ⟨C x, hc' x⟩
  have hfi : Function.Injective f := by
    intro x y hxy
    have eq : C x = C y := congrArg Subtype.val hxy
    have hh := he x
    rw [eq, he y] at hh
    exact (singleton_injective (compl_injective hh)).symm
  exact (mk_le_of_injective hfi).trans ((mk_bounded_set_le B ℵ₀).trans
    ((power_le_power_right (max_le hB aleph0_le_continuum)).trans_eq continuum_power_aleph0))

end TopologyByExample.OpenProblems.Resolved.OmegaOneCoverBounds
