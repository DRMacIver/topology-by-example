/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemBasic

/-!
# Disjoint tails and their restrictions

A system of cutoffs may be restricted to a subset of the tips.
One extra ladder can be added by shrinking the other tails.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems.Data

open Set Space

variable {I N : Type} (A : Data I N)

/-- The tails of the ladders indexed by the chosen set are pairwise disjoint. -/
def Cuts (S : Set I) (f : I → ℕ) : Prop :=
  ∀ i ∈ S, ∀ j ∈ S, ∀ n ≥ f i, ∀ m ≥ f j, A.s i n = A.s j m → i = j

/-- Each chosen ladder can be shortened by finitely many rungs to give disjoint tails. -/
def Separated (S : Set I) : Prop := ∃ f, A.Cuts S f

variable {A} {S T : Set I} {f g : I → ℕ}

theorem Cuts.mono (h : A.Cuts S f) (ht : T ⊆ S) : A.Cuts T f :=
  fun i hi j hj ↦ h i (ht hi) j (ht hj)

theorem Cuts.increase (h : A.Cuts S f) (hg : f ≤ g) : A.Cuts S g :=
  fun i hi j hj n hn m hm ↦ h i hi j hj n ((hg i).trans hn) m ((hg j).trans hm)

theorem Separated.mono (h : A.Separated S) (ht : T ⊆ S) : A.Separated T :=
  h.imp fun _ hf ↦ hf.mono ht

theorem Separated.insert (h : A.Separated S) (a : I) : A.Separated (insert a S) := by
  classical
  obtain ⟨f, hf⟩ := h
  have avoid (i : I) : ∃ k, i ≠ a → ∀ n ≥ k, A.s i n ∉ range (A.s a) := by
    by_cases hi : i = a
    · exact ⟨0, fun h ↦ (h hi).elim⟩
    exact (A.apart hi).imp fun _ h _ ↦ h
  choose k hk using avoid
  refine ⟨fun i ↦ max (f i) (k i), ?_⟩
  rintro i (rfl | hi) j (rfl | hj) n hn m hm he
  · rfl
  · exact Classical.byContradiction fun h ↦
      hk j (Ne.symm h) m ((le_max_right _ _).trans hm) ⟨n, he⟩
  · exact Classical.byContradiction fun h ↦
      hk i h n ((le_max_right _ _).trans hn) ⟨m, he.symm⟩
  exact hf i hi j hj n ((le_max_left _ _).trans hn) m ((le_max_left _ _).trans hm) he

theorem Separated.union_finite (h : A.Separated S) (ht : T.Finite) :
    A.Separated (S ∪ T) := by
  induction T, ht using Set.Finite.induction_on with
  | empty => exact (union_empty S).symm ▸ h
  | @insert a t _ _ ih =>
    rw [union_insert]
    exact ih.insert a

theorem Cuts.disjoint {i j : I} (h : A.Cuts S f) (hi : i ∈ S) (hj : j ∈ S)
    (hne : i ≠ j) : Disjoint (A.basic i (f i)) (A.basic j (f j)) := by
  apply disjoint_left.mpr
  rintro (a | u) hp hq
  · exact hne ((tip_mem_basic.mp hp).symm.trans (tip_mem_basic.mp hq))
  obtain ⟨n, hn, rfl⟩ := node_mem_basic.mp hp
  obtain ⟨m, hm, he⟩ := node_mem_basic.mp hq
  exact hne (h i hi j hj n hn m hm he.symm)

end TopologyByExample.LadderSystems.Data
