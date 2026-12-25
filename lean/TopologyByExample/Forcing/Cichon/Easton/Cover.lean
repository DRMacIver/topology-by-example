/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Easton.Nice
import TopologyByExample.Forcing.Layer025

/-!
# Short sequences after a common ccc forcing

For a sequence in the larger extension taking its values in a ground
set, the ccc bound gives countably many possibilities at each index.
The list of countable sets is itself old. The graph of the sequence
therefore lies in a small ground set, where the nice name argument
applies. The cutoff only has to be an ordinal above the naturals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.ShortSequences

open TransitiveModel ZFSet

variable {M N : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {κ δ X f : ZFSet.{u}}

private theorem approximation (h : ShortSequences M.carrier N.carrier κ) (hw : omega ∈ κ)
    (hp : HasCCC N.carrier (P.over h.subset)) (hg : IsGeneric (P.over h.subset) G)
    (hd : δ ∈ κ) (hx : X ∈ M.carrier) (hf : f ∈ (N.extend _ hg).carrier)
    (hu : IsFunc δ X f) :
    ∃ F ∈ M.carrier, IsFunction F ∧ dom F = δ ∧
      (∀ i ∈ δ, IsCountableIn M.carrier (apply F i)) ∧ f ⊆ prod δ (sUnion (ran F)) := by
  have hδ := TransitiveModel.trans h.bound hd
  obtain ⟨F, hF, hv, he, hs, ht⟩ :=
    ccc_countable_approx N _ hp hg (h.subset hδ) (h.subset hx) hf hu
  have hold (i) (hi : i ∈ δ) :
      apply F i ∈ M.carrier ∧ IsCountableIn M.carrier (apply F i) := by
    have ha : apply F i ∈ ran F :=
      mem_ran.mpr ⟨i, pair_apply_mem hv (he.symm ▸ hi)⟩
    exact h.small hw (TransitiveModel.trans (ran_mem hF) ha) hx (hs i hi).1 (hs i hi).2
  have hfo : F ∈ M.carrier := by
    refine h.mem hd (powersetIn_mem hx) hF ⟨fun z hz ↦ ?_, he ▸ hv.isFunc_dom_ran.2⟩
    obtain ⟨i, B, rfl⟩ := hv.1 z hz
    have hi : i ∈ δ := he ▸ mem_dom.mpr ⟨B, hz⟩
    rw [← apply_eq_of_mem hv hz]
    exact pair_mem_prod.mpr ⟨hi, (mem_powersetIn hx).mpr ⟨(hold i hi).1, (hs i hi).1⟩⟩
  refine ⟨F, hfo, hv, he, fun i hi ↦ (hold i hi).2, fun z hz ↦ ?_⟩
  obtain ⟨i, hi, x, -, rfl⟩ := mem_prod.mp (hu.1 hz)
  exact pair_mem_prod.mpr ⟨hi, mem_sUnion.mpr ⟨apply F i,
    mem_ran.mpr ⟨i, pair_apply_mem hv (he.symm ▸ hi)⟩,
    apply_eq_of_mem (isFunction_of_isFunc hu) hz ▸ ht i hi⟩⟩

private theorem cardinal_bound (hk : κ ∈ M.carrier) (ho : κ.IsOrdinal) (hw : omega ∈ κ)
    (hd : δ ∈ κ) : ∃ μ ∈ κ, IsCardinalIn M.carrier μ ∧ omega ⊆ μ ∧
      HasInjectionIn M.carrier δ μ := by
  have hδ := TransitiveModel.trans hk hd
  have hμ := (cardIn_mem_iff hδ hk ho).mpr ⟨δ, hd, hasInjectionIn_refl hδ⟩
  rcases (isOrdinal_cardIn hδ).mem_trichotomous isOrdinal_omega with h | h | h
  · exact ⟨omega, hw, isCardinalIn_alephNatIn 0, fun _ hz ↦ hz,
      hasInjectionIn_trans hδ (cardIn_mem hδ) omega_mem (hasInjectionIn_cardIn hδ)
        (hasInjectionIn_of_subset (cardIn_mem hδ) (isOrdinal_omega.isTransitive _ h))⟩
  · exact ⟨cardIn M.carrier δ, hμ, isCardinalIn_cardIn hδ, h.symm ▸ fun _ hz ↦ hz,
      hasInjectionIn_cardIn hδ⟩
  · exact ⟨cardIn M.carrier δ, hμ, isCardinalIn_cardIn hδ,
      (isOrdinal_cardIn hδ).isTransitive _ h, hasInjectionIn_cardIn hδ⟩

/-- Descent of a short sequence taking values in a set from the original ground. -/
theorem ground_sequence (h : ShortSequences M.carrier N.carrier κ) (ho : κ.IsOrdinal)
    (hw : omega ∈ κ) (hp : HasCCC N.carrier (P.over h.subset))
    (hg : IsGeneric (P.over h.subset) G) (hd : δ ∈ κ) (hx : X ∈ M.carrier)
    (hf : f ∈ (N.extend _ hg).carrier) (hu : IsFunc δ X f) :
    f ∈ (M.extend P hg.ground).carrier := by
  obtain ⟨F, hF, hv, he, hs, ht⟩ := h.approximation hw hp hg hd hx hf hu
  obtain ⟨μ, hμ, hc, hl, hi⟩ := cardinal_bound h.bound ho hw hd
  have hm := TransitiveModel.trans h.bound hμ
  have hδ := TransitiveModel.trans h.bound hd
  have hy := sUnion_mem (ran_mem hF)
  have hb : HasInjectionIn M.carrier (sUnion (ran F)) μ := by
    refine hasInjectionIn_sUnion_of_indexed_card hm hc hl hδ hi hF hv he fun i hii ↦ ?_
    have hiF : apply F i ∈ ran F :=
      mem_ran.mpr ⟨i, pair_apply_mem hv (he.symm ▸ hii)⟩
    exact hasInjectionIn_trans (TransitiveModel.trans (ran_mem hF) hiF) omega_mem hm
      (hs i hii) (hasInjectionIn_of_subset omega_mem hl)
  exact h.niceSubset hw hp hg hμ (prod_mem hδ hy)
    (hasInjectionIn_prod_of_bounds hm hc hl hδ hy hi hb) hf ht

end TopologyByExample.Forcing.Reflection.ShortSequences
