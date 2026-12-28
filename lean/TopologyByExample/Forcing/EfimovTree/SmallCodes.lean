/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.EfimovTree.Codes
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.SouslinExtension.Sequences

/-!
# Coding the nodes which occur in one family

Suppose that the first coordinates of a family of nodes in the last model all belong to
stage `κ`. In the last model choose a name at stage `κ` for each of these sets. By the ccc
there is a ground-model set of at most `ℵ₁` names covering the chosen names. Evaluating
these names at stage `κ` now suffices to code the family, even if CH fails at that stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EfimovTree

open TransitiveModel Book IndependentSplitting

/-- Evaluating at most `ℵ₁` names gives at most `ℵ₁` subsets of `O`. -/
private theorem small_values {T : Set ZFSet.{u}} [TransitiveModel T] {D O g : ZFSet.{u}}
    (hD : D ∈ T) (hDS : SmallIn T D) (hO : O ∈ T) (hg : g ∈ T) :
    ∃ X ∈ T, SmallIn T X ∧ (∀ s ∈ X, s ⊆ O) ∧ ∀ τ ∈ D, ∀ s, s ⊆ O →
      (∀ η ∈ O, η ∈ s ↔ ∃ p ∈ g, ZFSet.pair p η ∈ τ) → s ∈ X := by
  obtain ⟨f, hf, hf', he⟩ := exists_selector_of_definable hD (powersetIn_mem hO)
    (P := fun τ s ↦ ∀ η ∈ O, η ∈ s ↔ ∃ p ∈ g, ZFSet.pair p η ∈ τ) (by tvdef) fun τ hτ ↦ by
      have hτ := trans hD hτ
      exact ⟨ZFSet.sep (fun η ↦ ∃ p ∈ g, ZFSet.pair p η ∈ τ) O,
        (mem_powersetIn hO).mpr ⟨sep_mem_of_definable (by tvdef) hO, ZFSet.sep_subset⟩,
        fun η hη ↦ ZFSet.mem_sep.trans (and_iff_right hη)⟩
  have hs : ∀ s ∈ ran f, s ⊆ O :=
    fun _ h ↦ ((mem_powersetIn hO).mp (ran_subset_of_isFunc hf' h)).2
  refine ⟨ran f, ran_mem hf, smallIn_ran hDS hD hf hf', hs, fun τ hτ s hso h ↦ ?_⟩
  have hτ' := apply_mem_ran_of_isFunc hf' hτ
  suffices s = apply f τ by exact this.symm ▸ hτ'
  ext η
  by_cases hη : η ∈ O
  · exact (h η hη).trans (he τ hτ η hη).symm
  exact iff_of_false (fun h ↦ hη (hso h)) (fun h ↦ hη (hs _ hτ' h))

variable {M : CTM.{u}} {U : BookFrame M} {B : Book M U} [Book.Ccc B] {G : Set ZFSet.{u}}
  {κ δ γ φ A : ZFSet.{u}}

/-- A code at stage `κ` for every node of the family with index in `A`. -/
theorem exists_code_at (hG : IsGeneric (B.poset B.index_top) G)
    (hφ : IsFamily (St hG B.index_top) δ γ φ) (hκ : B.Index κ)
    (hA : A ∈ St hG B.index_top) (hAs : A ⊆ dom φ)
    (hs : ∀ x ∈ A, ∀ s a, Member φ x s a → s ∈ St hG hκ) :
    ∃ e, IsCoding (St hG hκ) e {s | ∃ x ∈ A, ∃ a, Member φ x s a} := by
  have ht := B.index_top
  have hN := ground_subset hG ht
  have hO := hN (aleph1In_mem (M := M.carrier))
  have hg := st_mono hG ht hκ (B.index_subset hκ) (gs_mem hG hκ)
  have hP := powersetIn_mem hO
  let P (x τ : ZFSet.{u}) := ∃ s ∈ powersetIn (St hG ht) (aleph1In M.carrier),
    ∃ a ∈ aleph1In M.carrier, Member φ x s a ∧ ∀ η ∈ aleph1In M.carrier,
      η ∈ s ↔ ∃ p ∈ gs (G := G) hκ, ZFSet.pair p η ∈ τ
  have hdef : Definable2 (St hG ht) P := by
    have hm := hφ.mem
    unfold P Member
    generalize powersetIn (St hG ht) (aleph1In M.carrier) = W, aleph1In M.carrier = O,
      gs (G := G) hκ = g at *
    tvdef
  obtain ⟨f, hf, hf', he⟩ := exists_selector_of_definable hA (hN (nameSets_mem (M := M))) hdef
    fun x hx ↦ by
      obtain ⟨s, a, hm⟩ := hφ.exists_member (hAs hx)
      obtain ⟨-, ha, hsa, hp, -⟩ := hφ.at_top hG hm
      obtain ⟨τ, hτ, hv⟩ := (lives_iff hG hκ hκ (fun _ h ↦ h)
        (fun _ h ↦ mem_aleph1_trans (hsa h) ha)).mpr (hs _ hx _ _ hm)
      refine ⟨τ, hτ, s, hp, a, ha, hm, fun η hη ↦ (hv η hη).trans ?_⟩
      exact ⟨fun ⟨p, hp, _, h⟩ ↦ ⟨p, hp, h⟩, fun ⟨p, hp, h⟩ ↦
        ⟨p, hp, fun _ _ w _ hw ↦ dom_subset hκ ((mem_gs hG hκ).mp hp).2
          (mem_dom.mpr ⟨w, hw⟩), h⟩⟩
  have hAS : SmallIn (St hG ht) A := hasInjectionIn_of_subset hA fun _ hx ↦
    let ⟨_, _, hm⟩ := hφ.exists_member (hAs hx)
    (hφ.member hm).1
  obtain ⟨D, hD, hDS, -, hsub⟩ := ccc_exists_ground_cover M _ (B.hasCCC ht) (res_gen hG ht)
    (ran_mem hf) nameSets_mem (ran_subset_of_isFunc hf') (smallIn_ran hAS hA hf hf')
  have hK := ground_subset hG hκ
  obtain ⟨X, hX, hXS, hXO, hval⟩ := small_values (hK hD)
    (by unfold SmallIn; rw [aleph1_st]; exact hDS.in_larger_model hK)
    (hK (aleph1In_mem (M := M.carrier))) (gs_mem hG hκ)
  refine exists_code_for hX hXS ((aleph1_st hG hκ).symm ▸ hXO) ?_
  rintro s ⟨x, hx, a, hm⟩ _ _ _
  obtain ⟨s', hp, a', -, hm', hv⟩ := he x hx
  obtain ⟨rfl, rfl⟩ := hφ.member_unique hm hm'
  exact hval _ (hsub (apply_mem_ran_of_isFunc hf' hx)) _ ((mem_powersetIn hO).mp hp).2 hv

end TopologyByExample.Forcing.EfimovTree
