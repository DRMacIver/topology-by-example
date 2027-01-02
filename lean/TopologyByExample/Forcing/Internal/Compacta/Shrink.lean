/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Basic
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# Shrinking neighbourhoods in an internal compact Hausdorff space

To shrink the neighbourhood `U` of `x`, take an internal cover by `U` and the open
sets separated from `x`. A finite subcover allows one simultaneous refinement around
`x`. This avoids choosing an internal family of separating neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {X τ x y U : ZFSet.{u}}

/-- A finite list of conditions holding on neighbourhoods holds on one neighbourhood. -/
theorem IsTopology.finite_refine (ht : IsTopology M X τ) (hx : x ∈ X)
    {S : Set ZFSet.{u}} (hs : S.Finite) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : ∀ i ∈ S, ∃ W ∈ τ, x ∈ W ∧ ∀ z ∈ W, P i z) :
    ∃ W ∈ τ, x ∈ W ∧ ∀ z ∈ W, ∀ i ∈ S, P i z := by
  induction S, hs using Set.Finite.induction_on with
  | empty => exact ⟨X, ht.univ_open, hx, fun _ _ _ h ↦ (Set.notMem_empty _ h).elim⟩
  | @insert i S _ _ ih =>
    obtain ⟨U, hU, hxU, hu⟩ := h i (Set.mem_insert _ _)
    obtain ⟨V, hV, hxV, hv⟩ := ih fun j hj ↦ h j (Set.mem_insert_of_mem _ hj)
    refine ⟨_, ht.inter hU hV, ZFSet.mem_inter.mpr ⟨hxU, hxV⟩, fun z hz j hj ↦ ?_⟩
    rcases Set.mem_insert_iff.mp hj with rfl | hj
    · exact hu z (ZFSet.mem_inter.mp hz).1
    · exact hv z (ZFSet.mem_inter.mp hz).2 j hj

/-- A neighbourhood of `x` with closure contained in any given open neighbourhood. -/
theorem Compact.shrink (hc : Compact M X τ) (hτ : τ ∈ M) (ht : IsTopology M X τ)
    (hh : Hausdorff X τ) (hU : U ∈ τ) (hx : x ∈ U) :
    ∃ V ∈ τ, x ∈ V ∧ ∀ y ∈ X, Adherent τ V y → y ∈ U := by
  let 𝒰 := ZFSet.sep (fun W ↦ W = U ∨ ∃ V ∈ τ, x ∈ V ∧ ∀ z ∈ W, z ∉ V) τ
  have h𝒰 : 𝒰 ∈ powersetIn M τ := (mem_powersetIn hτ).mpr
    ⟨by unfold 𝒰; in_model, ZFSet.sep_subset⟩
  have hxX := ht.subset hU hx
  have hcov : Covers X 𝒰 := by
    intro y hy
    by_cases hyU : y ∈ U
    · exact ⟨U, ZFSet.mem_sep.mpr ⟨hU, .inl rfl⟩, hyU⟩
    obtain ⟨W, hW, hyW, V, hV, hxV, hs⟩ := hh y hy x hxX fun h ↦ hyU (h.symm ▸ hx)
    exact ⟨W, ZFSet.mem_sep.mpr ⟨hW, .inr ⟨V, hV, hxV, hs⟩⟩, hyW⟩
  obtain ⟨F, hF, hf⟩ := hc _ h𝒰 hcov
  have h𝒰M := trans (powersetIn_mem hτ) h𝒰
  have hs : ∀ W ∈ F, ∃ V ∈ τ, x ∈ V ∧ ∀ z ∈ V, W = U ∨ z ∉ W := by
    intro W hW
    rcases (ZFSet.mem_sep.mp (subset_of_mem_finSubsetsIn h𝒰M hF hW)).2 with rfl |
        ⟨V, hV, hxV, hd⟩
    · exact ⟨X, ht.univ_open, hxX, fun _ _ ↦ .inl rfl⟩
    · exact ⟨V, hV, hxV, fun z hz ↦ .inr fun h ↦ hd z h hz⟩
  obtain ⟨V, hV, hxV, hd⟩ := ht.finite_refine hxX (finite_of_mem_finSubsetsIn h𝒰M hF)
    (P := fun W z ↦ W = U ∨ z ∉ W) hs
  refine ⟨V, hV, hxV, fun y hy ha ↦ ?_⟩
  obtain ⟨W, hW, hyW⟩ := hf y hy
  obtain ⟨z, hzV, hzW⟩ := ha W
    (ZFSet.mem_sep.mp (subset_of_mem_finSubsetsIn h𝒰M hF hW)).1 hyW
  exact (Or.resolve_right (hd z hzV W hW) (not_not_intro hzW)) ▸ hyW

/-- Distinct points admit open neighbourhoods with disjoint closures. -/
theorem Compact.separate_closures (hc : Compact M X τ) (hτ : τ ∈ M)
    (ht : IsTopology M X τ) (hh : Hausdorff X τ) (hx : x ∈ X) (hy : y ∈ X) (hne : x ≠ y) :
    ∃ U ∈ τ, x ∈ U ∧ ∃ V ∈ τ, y ∈ V ∧ ∀ z ∈ X, Adherent τ U z → ¬ Adherent τ V z := by
  obtain ⟨A, hA, hxA, B, hB, hyB, hd⟩ := hh x hx y hy hne
  obtain ⟨U, hU, hxU, hu⟩ := hc.shrink hτ ht hh hA hxA
  obtain ⟨V, hV, hyV, hv⟩ := hc.shrink hτ ht hh hB hyB
  exact ⟨U, hU, hxU, V, hV, hyV, fun z hz ha hb ↦ hd z (hu z hz ha) (hv z hz hb)⟩

end TopologyByExample.Forcing.Internal
