/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionPetals

/-!
# An obstruction to embeddings in Σ-products

Neighbourhoods specified by the root of a Δ-system of finite supports
give a common neighbourhood, up to countably many exceptions at each
point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal

/-- Thin a family of neighbourhoods so that on some neighbourhood each
point violates only countably many members of the thinned family. -/
theorem SigmaEmbedding.local_intersection {X A : Type} [TopologicalSpace X]
    (h : SigmaEmbedding X) {κ : Cardinal.{0}} (hr : κ.IsRegular) (hk : ℵ₀ < κ)
    {S : Set A} (hS : κ ≤ #S) (p : X) (U : A → Set X) (hu : ∀ a, U a ∈ 𝓝 p) :
    ∃ T ⊆ S, κ ≤ #T ∧ ∃ V ∈ 𝓝 p, ∀ x ∈ V, {a ∈ T | x ∉ U a}.Countable := by
  classical
  obtain ⟨ι, Y, t, b, e, hfirst, he, hs⟩ := h
  choose B hb using fun i ↦ (𝓝 (e p i)).exists_antitone_basis
  have hfin (a : A) : ∃ F : Finset ι, ∃ l : ι → ℕ,
      ∀ x, (∀ i ∈ F, e x i ∈ B i (l i)) → x ∈ U a := by
    have ha := hu a
    rw [he.isInducing.nhds_eq_comap, nhds_pi] at ha
    obtain ⟨⟨F, l⟩, ⟨hf, -⟩, hsub⟩ :=
      ((hasBasis_pi fun i ↦ (hb i).toHasBasis).comap e).mem_iff.mp ha
    exact ⟨hf.toFinset, l, fun x h ↦ hsub (show e x ∈ F.pi (fun i ↦ B i (l i))
      from fun i hi ↦ h i (hf.mem_toFinset.mpr hi))⟩
  choose F L hFL using hfin
  obtain ⟨T, ht, hc, R, l, hl, hd⟩ := constant_root hr hk hS F L
  let V := (R : Set ι).pi (fun i ↦ B i (l i))
  have hv : V ∈ 𝓝 (e p) := set_pi_mem_nhds R.finite_toSet fun i _ ↦ (hb i).mem _
  refine ⟨T, ht, hc, e ⁻¹' V, he.continuous.continuousAt.preimage_mem_nhds hv, ?_⟩
  intro x hx
  refine (countable_hits _ hd ((hs x).union (hs p))).mono ?_
  rintro a ⟨ha, hn⟩
  refine ⟨ha, ?_⟩
  by_contra! hmiss
  apply hn (hFL a x ?_)
  intro i hi
  by_cases hr : i ∈ R
  · rw [hl a ha i hr]
    exact hx i hr
  have heq := hmiss i (Finset.mem_sdiff.mpr ⟨hi, hr⟩)
  have hexi : e x i = e p i := by
    have hx' : e x i = b i := Classical.byContradiction fun h ↦ heq (Or.inl h)
    have hp' : e p i = b i := Classical.byContradiction fun h ↦ heq (Or.inr h)
    exact hx'.trans hp'.symm
  rw [hexi]
  exact mem_of_mem_nhds ((hb i).mem _)

end TopologyByExample.OrdinalFunction
