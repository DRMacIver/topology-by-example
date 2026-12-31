/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Large projections of residual sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

open Cardinal hiding univ

variable {L Y : Type} [TopologicalSpace L] [TopologicalSpace Y]

/-- A residual set in a crowded Polish space has at least continuum many
points in each nonempty open set. -/
theorem patch_large [PolishSpace L] [PerfectSpace L] {G U : Set L}
    (hg : IsGδ G) (hd : Dense G) (hu : IsOpen U) (hn : U.Nonempty) : 𝔠 ≤ #(U ∩ G : Set L) := by
  let S := U ∩ G
  have hs : ¬ S.Countable := by
    intro hc
    have := hc.to_subtype
    let H (x : S) := ({x.val}ᶜ : Set L)
    have ho (x : S) : IsOpen (H x) := isOpen_compl_singleton
    have ht : Dense (⋂ x, H x) :=
      dense_iInter_of_isOpen ho fun x ↦ dense_compl_singleton x.val
    obtain ⟨x, hx, hx', he⟩ := (Dense.inter_of_Gδ hg
      (IsGδ.iInter fun x ↦ (ho x).isGδ) hd ht).inter_open_nonempty U hu hn
    exact mem_iInter.mp he ⟨x, hx, hx'⟩ rfl
  have : PolishSpace S := (hu.isGδ.inter hg).polishSpace
  have hn' : ¬ (univ : Set S).Countable := fun h ↦ hs (countable_coe_iff.mp
    (countable_univ_iff.mp h))
  obtain ⟨f, _, _, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hn'
  have hm : #(ℕ → Bool) = 𝔠 := by
    rw [mk_arrow, lift_uzero, lift_uzero, mk_nat, mk_bool, two_power_aleph0]
  exact hm ▸ mk_le_of_injective hi

theorem open_large [PolishSpace L] [PerfectSpace L] {U : Set L}
    (hu : IsOpen U) (hn : U.Nonempty) : 𝔠 ≤ #U := by
  simpa using patch_large isOpen_univ.isGδ dense_univ hu hn

/-- Project a dense Gδ in a product through any open patch. -/
theorem projection_large [PolishSpace L] [PerfectSpace L]
    [SecondCountableTopology Y] [BaireSpace Y]
    {G P : Set (L × Y)} (hg : IsGδ G) (hd : Dense G) (hp : IsOpen P) (hn : P.Nonempty) :
    𝔠 ≤ #(Prod.fst '' (P ∩ G)) := by
  obtain ⟨V, hv, rfl⟩ := hg.eq_iInter_nat
  let B := {U ∈ countableBasis Y | U.Nonempty}
  have : Countable B := ((countable_countableBasis Y).mono
    (show B ⊆ _ from fun _ h ↦ h.1)).to_subtype
  let W (i : ℕ × B) := Prod.fst '' (V i.1 ∩ univ ×ˢ i.2.val)
  have ho (i : ℕ × B) : IsOpen (W i) := isOpenMap_fst _
    ((hv _).inter (isOpen_univ.prod (isOpen_of_mem_countableBasis i.2.property.1)))
  have hw (i : ℕ × B) : Dense (W i) := by
    refine dense_iff_inter_open.mpr fun U hu hne ↦ ?_
    obtain ⟨⟨x, y⟩, ⟨hx, hy⟩, ha⟩ := hd.inter_open_nonempty _
      (hu.prod (isOpen_of_mem_countableBasis i.2.property.1)) (hne.prod i.2.property.2)
    exact ⟨x, hx, (x, y), ⟨mem_iInter.mp ha _, trivial, hy⟩, rfl⟩
  refine (patch_large (IsGδ.iInter fun i ↦ (ho i).isGδ) (dense_iInter_of_isOpen ho hw)
    (isOpenMap_fst P hp) (hn.image Prod.fst)).trans (mk_le_mk_of_subset ?_)
  rintro _ ⟨⟨⟨x, y⟩, hxy, rfl⟩, hx⟩
  let l (z : Y) := (x, z)
  have h (n : ℕ) : Dense (l ⁻¹' V n) := by
    refine (isBasis_countableBasis Y).dense_iff.mpr fun U hu hne ↦ ?_
    obtain ⟨⟨x', z⟩, ⟨hz, _, hz'⟩, he⟩ := mem_iInter.mp hx (n, ⟨U, hu, hne⟩)
    change x' = x at he
    subst x'
    exact ⟨z, hz', hz⟩
  have hl : Continuous l := continuous_const.prodMk continuous_id
  have hl' := dense_iInter_of_isOpen (fun n ↦ (hv n).preimage hl) h
  obtain ⟨z, hz, hv'⟩ := hl'.inter_open_nonempty _ (hp.preimage hl) ⟨y, hxy⟩
  exact ⟨(x, z), ⟨hz, mem_iInter.mpr fun n ↦ mem_iInter.mp hv' n⟩, rfl⟩

end TopologyByExample.SequenceApex
