/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Data.Fin.Tuple.Basic

/-!
# A lower bound on covering dimension from cocountable neighbourhoods

Distinguish a finite list of points by a cofinite cover. In a shrinking
of this cover each point still lies in its own member. When all but one
of the points have only cocountable neighbourhoods, common intersection
is forced as soon as the remaining point has no countable neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.CoveringDimLe

variable {X : Type*} [TopologicalSpace X] [T1Space X] {n : ℕ}

/-- A cover forcing multiplicity n + 2 from n + 1 points having only
cocountable neighbourhoods and one further point with large neighbourhoods. -/
theorem obstruction (hd : CoveringDimLe X n) (p : Fin (n + 2) → X) (hi : Injective p)
    (hc : ∀ i ≠ 0, ∀ U : Set X, IsOpen U → p i ∈ U → Uᶜ.Countable)
    (hl : ∀ U : Set X, IsOpen U → p 0 ∈ U → ¬ U.Countable) : False := by
  let U (i : Fin (n + 2)) := ⋂ j ∈ ({i}ᶜ : Set (Fin (n + 2))), ({p j} : Set X)ᶜ
  have ho (i) : IsOpen (U i) :=
    (toFinite _).isOpen_biInter fun _ _ ↦ isClosed_singleton.isOpen_compl
  have hu : (⋃ i, U i) = univ := by
    apply iUnion_eq_univ_iff.mpr
    intro y
    by_cases hy : y ∈ range p
    · obtain ⟨i, rfl⟩ := hy
      exact ⟨i, mem_iInter₂.mpr fun j hj he ↦ hj (hi (Eq.symm he))⟩
    · exact ⟨0, mem_iInter₂.mpr fun j _ he ↦ hy ⟨j, Eq.symm he⟩⟩
  obtain ⟨V, hv, hs, hcov, hord⟩ := hd _ U ho hu
  have hp (i) : p i ∈ V i := by
    obtain ⟨j, hj⟩ := iUnion_eq_univ_iff.mp hcov (p i)
    have he : i = j := by
      by_contra hne
      exact mem_iInter₂.mp (hs j hj) i hne rfl
    exact he.symm ▸ hj
  apply hl _ (hv 0) (hp 0)
  refine ((to_countable {i : Fin (n + 2) | i ≠ 0}).biUnion
    fun i hi ↦ hc i hi _ (hv i) (hp i)).mono ?_
  intro x hx
  by_contra hn
  have he : {i | x ∈ V i} = univ := by
    apply eq_univ_of_forall
    intro i
    by_cases h : i = 0
    · exact h.symm ▸ hx
    exact by_contra fun h' ↦ hn (mem_iUnion₂.mpr ⟨i, h, h'⟩)
  have hle := hord x
  rw [he, ncard_univ, Nat.card_fin] at hle
  omega

/-- With no nonempty countable open sets, covering dimension bounds the number
of points having only cocountable neighbourhoods. -/
theorem encard_le_of_cocountable (hd : CoveringDimLe X n) {C : Set X}
    (hc : ∀ a ∈ C, ∀ U : Set X, IsOpen U → a ∈ U → Uᶜ.Countable)
    (large : ∀ U : Set X, IsOpen U → U.Nonempty → ¬ U.Countable) :
    C.encard ≤ n := by
  by_contra! h
  have hs : ((n + 1 : ℕ) : ℕ∞) ≤ C.encard := by
    rcases C.finite_or_infinite with hf | hi
    · rw [← hf.cast_ncard_eq, Nat.cast_lt] at h
      rw [← hf.cast_ncard_eq, Nat.cast_le]
      exact h
    rw [hi.encard_eq]
    exact le_top
  obtain ⟨f, hf, hfi⟩ := (le_encard_iff_exists_fin_injective C (n + 1)).mp hs
  obtain ⟨x, hx⟩ : ∃ x, x ∉ range f := by
    by_contra! ht
    exact large univ isOpen_univ ⟨f 0, trivial⟩ ((countable_range _).mono fun y _ ↦ ht y)
  refine hd.obstruction (Fin.cons x f) (Fin.cons_injective_of_injective hx hfi)
    (fun i hi ↦ ?_) (fun U ho hu ↦ large U ho ⟨_, hu⟩)
  obtain ⟨i, rfl⟩ := Fin.exists_succ_eq_of_ne_zero hi
  rw [Fin.cons_succ]
  exact hc _ (hf i)

end TopologyByExample.CoveringDimLe
