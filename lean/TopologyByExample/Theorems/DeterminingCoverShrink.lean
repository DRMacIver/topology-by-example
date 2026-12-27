/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeterminingCoverBasic

/-!
# Closed selections along shrinking neighbourhoods

A sequence of closed sets bounded termwise by shrinking closed
neighbourhoods of a point cannot have a missing limit elsewhere.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DeterminingCover

universe u

variable {X : Type u} [TopologicalSpace X]

theorem shrink [RegularSpace X] {x : X} (hx : IsGδ ({x} : Set X)) :
    ∃ V : ℕ → Set X, Antitone V ∧ (∀ n, V n ∈ 𝓝 x ∧ IsClosed (V n)) ∧
      ∀ y, (∀ n, y ∈ V n) → y = x := by
  obtain ⟨U, hu, he⟩ := hx.eq_iInter_nat
  have hm : x ∈ ⋂ n, U n := he.symm ▸ mem_singleton _
  choose F hf hc hs using fun n ↦ exists_mem_nhds_isClosed_subset
    ((hu n).mem_nhds (mem_iInter.mp hm n))
  let V (n : ℕ) := ⋂ i ≤ n, F i
  refine ⟨V, ?_, ?_, ?_⟩
  · intro n m h y hy
    exact mem_iInter₂.mpr fun i hi ↦ mem_iInter₂.mp hy i (hi.trans h)
  · intro n
    exact ⟨(biInter_mem (finite_Iic n)).mpr fun i _ ↦ hf i,
      isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ hc _⟩
  intro y hy
  change y ∈ ({x} : Set X)
  rw [he]
  exact mem_iInter.mpr fun n ↦ hs n (mem_iInter₂.mp (hy n) n le_rfl)

/-- Initial finite union of a selection. -/
def initial (B : ℕ → Set X) (n : ℕ) := ⋃ i < n, B i

theorem initial_closed {B : ℕ → Set X} (hc : ∀ n, IsClosed (B n)) (n : ℕ) :
    IsClosed (initial B n) :=
  (finite_Iio n).isClosed_biUnion (fun i _ ↦ hc i)

theorem closure_selection {B V : ℕ → Set X} {x : X}
    (hc : ∀ n, IsClosed (B n)) (h : ∀ n, B n ⊆ V n)
    (hv : Antitone V) (hf : ∀ n, IsClosed (V n)) (hx : ∀ y, (∀ n, y ∈ V n) → y = x) :
    closure (⋃ n, B n) ⊆ insert x (⋃ n, B n) := by
  intro y hy
  apply or_iff_not_imp_right.mpr
  intro hn
  apply hx
  intro n
  have hs : (⋃ i, B i) ⊆ initial B n ∪ V n := by
    intro z hz
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    rcases lt_or_ge i n with hlt | hge
    · exact Or.inl (mem_iUnion₂.mpr ⟨i, hlt, hi⟩)
    exact Or.inr (hv hge (h i hi))
  have hm := closure_minimal hs ((initial_closed hc n).union (hf n)) hy
  apply hm.resolve_left
  intro hi
  obtain ⟨i, -, hb⟩ := mem_iUnion₂.mp hi
  exact hn (mem_iUnion.mpr ⟨i, hb⟩)

end TopologyByExample.DeterminingCover
