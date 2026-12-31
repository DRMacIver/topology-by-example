/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Principles.ClosedTrees
public import TopologyByExample.Spaces.GammaTowerQSet
public import TopologyByExample.Forcing.Universe.Properties

/-!
# Interpreting the Q-set sentence in the universe

Encode a Cantor real by its function graph. A relatively Gδ
subset corresponds to the complement of a countable union of
tree bodies, restricted to the set of coded reals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.LargeQ

open Set CantorTree Cardinal TransitiveModel PsiPartitions

private theorem countable_iff {X : Set Bits} :
    IsCountableIn Set.univ (cantor.subsetCode X) ↔ X.Countable := by
  rw [isCountableIn_univ_iff, cantor.card_subsetCode, mk_le_aleph0_iff, countable_coe_iff]

private theorem countable_codes {F : ZFSet.{0}} (h : IsCountableIn Set.univ F) : Countable F := by
  rw [isCountableIn_univ_iff] at h
  rw [← mk_le_aleph0_iff, ZFSet.cardinalMk_coe_sort]
  simpa only [lift_aleph0] using (lift_le.{1} (a := F.card) (b := ℵ₀)).mpr h

private theorem decode {X : Set Bits} (h : IsQSetIn Set.univ (cantor.subsetCode X)) :
    QSet X := by
  intro A
  let Z := cantor.subsetCode (Subtype.val '' Aᶜ)
  have hz : Z ⊆ cantor.subsetCode X := by
    intro x hx
    obtain ⟨_, ⟨y, _, rfl⟩, rfl⟩ := cantor.mem_subsetCode.mp hx
    exact cantor.enc_mem.mpr y.property
  obtain ⟨F, _, hc, hf⟩ := h.2 Z (mem_univ _) hz
  have := countable_codes hc
  have he : A = ⋂ T : F, (Subtype.val ⁻¹' body T.val)ᶜ := by
    ext x
    rw [mem_iInter]
    have hh : x ∉ A ↔ ∃ T ∈ F, InTreeBody (cantor.enc x.val) T := by
      rw [← hf _ (cantor.enc_mem.mpr x.property)]
      exact (Subtype.val_injective.mem_set_image (s := Aᶜ)).symm.trans cantor.enc_mem.symm
    simp only [mem_compl_iff, mem_preimage, body, mem_ofPred_eq, Subtype.forall]
    exact not_iff_not.mp (by simpa only [not_forall, not_not, exists_prop] using hh)
  rw [he]
  exact IsGδ.iInter_of_isOpen fun T ↦
    ((isClosed_body _).preimage continuous_subtypeVal).isOpen_compl

private theorem encode {X : Set Bits} (h : QSet X) :
    IsQSetIn Set.univ (cantor.subsetCode X) := by
  constructor
  · intro x hx
    obtain ⟨y, _, rfl⟩ := cantor.mem_subsetCode.mp hx
    exact cantor.mem y
  intro A _ ha
  let B : Set X := {x | cantor.enc x.val ∈ A}
  obtain ⟨V, ho, he⟩ := (h Bᶜ).eq_iInter_nat
  choose U hu hv using fun n ↦ Topology.IsInducing.subtypeVal.isOpen_iff.mp (ho n)
  let t (n : ℕ) := tree (U n)ᶜ
  refine ⟨ZFSet.range t, mem_univ _, isCountableIn_univ_iff.mpr ?_, ?_⟩
  · simpa only [lift_id, mk_nat] using ZFSet.lift_card_range_le (f := t)
  intro x hx
  obtain ⟨y, hy, rfl⟩ := cantor.mem_subsetCode.mp hx
  have hm : cantor.enc y ∉ A ↔ ∀ n, y ∈ U n := by
    change (⟨y, hy⟩ : X) ∈ Bᶜ ↔ _
    rw [he, mem_iInter]
    exact forall_congr' fun n ↦ by rw [← hv n]; rfl
  apply not_iff_not.mp
  rw [hm]
  constructor
  · rintro hall ⟨T, hT, hmem⟩
    obtain ⟨n, rfl⟩ := ZFSet.mem_range.mp hT
    have hx : y ∈ body (tree (U n)ᶜ) := hmem
    rw [body_tree_of_closed (hu n).isClosed_compl] at hx
    exact hx (hall n)
  intro hn n
  by_contra hy
  exact hn ⟨t n, ZFSet.mem_range.mpr ⟨n, rfl⟩, subset_body_tree _ hy⟩

/-- The internal Q-set condition agrees with ordinary relative Gδ sets. -/
theorem univ_iff : ExistsQSetIn (univ : Set ZFSet.{0}) ↔ GammaTowers.LargeQ := by
  constructor
  · rintro ⟨X, _, hu, h⟩
    obtain ⟨T, rfl⟩ := (cantor.pow.mem_iff X).mp (mem_powersetIn_univ.mpr h.1)
    exact ⟨T, fun hc ↦ hu (countable_iff.mpr hc), decode h⟩
  rintro ⟨T, hu, h⟩
  exact ⟨_, mem_univ _, fun hc ↦ hu (countable_iff.mp hc), encode h⟩

end TopologyByExample.Forcing.LargeQ
