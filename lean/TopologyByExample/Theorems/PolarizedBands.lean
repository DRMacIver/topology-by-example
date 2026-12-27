/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolarizedBasic
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# A three-color obstruction to polarized rectangles

Label a row with a finite band of natural numbers and a column with a
single index. Both strict colors are unavoidable when the labels are
unbounded on every ω-subcover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PolarizedCovers

open CoverGames

variable {X : Type*} [TopologicalSpace X] {U V : Set (Set X)}

/-- No ω-subcover has bounded labels. -/
def Escapes (U : Set (Set X)) (f : Set X → ℕ) : Prop :=
  ∀ A ⊆ U, Legal .omega A → ∀ n : ℕ, ∃ u ∈ A, n < f u

private theorem forbid (a b : Fin 3) (h₀ : 0 = a ∨ 0 = b) (h₁ : 1 = a ∨ 1 = b) :
    ¬ (2 = a ∨ 2 = b) := by
  revert a b
  decide

/-- The right-hand indices must avoid every band kept on the left. -/
theorem avoid_bands (h : Polarized X) (hu : Legal .omega U) (hv : Legal .omega V)
    {l t : Set X → ℕ} (hl : Escapes U l) (ht : Escapes V t) (r : Set X → ℕ) :
    ∃ A ⊆ U, Legal .omega A ∧ ∃ B ⊆ V, Legal .omega B ∧
      ∀ u ∈ A, ∀ v ∈ B, l u ≤ t v → r u < t v := by
  let c (u v : Set X) : Fin 3 :=
    if t v < l u then 0 else if r u < t v then 1 else 2
  obtain ⟨A, B, a, b, hA, ha, hB, hb, hc⟩ := h 3 (by decide) _ hu _ hv c
  obtain ⟨v, hv'⟩ := hb.1
  obtain ⟨u, hu', hj⟩ := hl A hA ha (t v)
  have h₀ : 0 = a ∨ 0 = b := by simpa only [c, ite_eq_left hj] using hc u hu' v hv'
  obtain ⟨w, hw, hk⟩ := ht B hB hb (max (l u) (r u))
  have hm := not_lt_of_ge ((le_max_left ..).trans hk.le)
  have hn := lt_of_le_of_lt (le_max_right ..) hk
  have h₁ : 1 = a ∨ 1 = b := by
    simpa only [c, ite_eq_right hm, ite_eq_left hn] using hc u hu' w hw
  refine ⟨A, hA, ha, B, hB, hb, ?_⟩
  intro x hx y hy hxy
  by_contra hn'
  apply forbid a b h₀ h₁
  simpa only [c, ite_eq_right hxy.not_gt, ite_eq_right hn'] using hc x hx y hy

/-- Finite fibers ensure unbounded labels on ω-subcovers. -/
theorem escapes_blocks (M : ℕ → Set (Set X)) (hf : ∀ n, (M n).Finite)
    {f : Set X → ℕ} (hl : ∀ u ∈ U, u ∈ M (f u)) : Escapes U f := by
  intro A hs ha n
  by_contra! h
  apply (legal_iff.mp ha).2.infinite
  exact ((finite_Iic n).biUnion fun i _ ↦ hf i).subset fun u hu ↦
    mem_iUnion₂.mpr ⟨f u, h u hu, hl u (hs hu)⟩

/-- A polarized space admits a split into two ω-covers for every sequence
of finite blocks forming an ω-cover. -/
theorem Polarized.splits (h : Polarized X) : Splits X := by
  intro M hf hl
  choose! f hF using fun u (hu : u ∈ ⋃ n, M n) ↦ mem_iUnion.mp hu
  have he := escapes_blocks M hf hF
  obtain ⟨A, hs, ha, B, ht, hb, hc⟩ := avoid_bands h hl hl he he f
  refine ⟨f '' A, ?_, ?_⟩
  · intro F hFin
    obtain ⟨u, hu, hFu⟩ := ha.2.2.2 F hFin
    exact ⟨u, mem_iUnion₂.mpr ⟨f u, mem_image_of_mem f hu, hF _ (hs hu)⟩, hFu⟩
  · intro F hFin
    obtain ⟨v, hv, hFv⟩ := hb.2.2.2 F hFin
    refine ⟨v, mem_iUnion₂.mpr ⟨f v, ?_, hF _ (ht hv)⟩, hFv⟩
    rintro ⟨u, hu, hu'⟩
    exact (hc u hu v hv hu'.le).ne hu'

end TopologyByExample.PolarizedCovers
