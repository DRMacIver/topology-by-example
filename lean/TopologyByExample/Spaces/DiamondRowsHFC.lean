/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsPatterns

/-!
# Weak hereditary final covering and the strong pattern test

The simultaneous condition implies the weak and strong HFCw tests of
§4 of the second version of Tsaban's 2026 preprint on the D-space problem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.DiamondRows

open Tsaban

variable {X : Set Cantor} {m : ℕ} {F : Set (Fin m → Ω)}

/-- The same countable subfamily works for every single-row pattern. -/
theorem CoversPatterns.weak (h : CoversPatterns X F) :
    ∃ G ⊆ F, G.Countable ∧ ∀ b : Fin m → Bool, (X \ cylUnion b G).Countable := by
  obtain ⟨E, he, G, hg, hc, hp⟩ := h
  refine ⟨G, hg, hc, fun b ↦ he.mono ?_⟩
  intro y hy
  by_contra hn
  obtain ⟨s, hs, h⟩ := hp {y} (singleton_subset_iff.mpr ⟨hy.1, hn⟩)
    (finite_singleton _) (fun _ ↦ b)
  exact hy.2 (mem_biUnion hs (h y rfl))

/-- Given an uncountable family of finite pattern requests with pairwise
disjoint domains, one tuple satisfies uncountably many requests. -/
theorem CoversPatterns.strong (h : CoversPatterns X F) {I : Type} [Uncountable I]
    (A : I → Set Cantor) (ha : ∀ i, A i ⊆ X) (hf : ∀ i, (A i).Finite)
    (hd : Pairwise fun i j ↦ Disjoint (A i) (A j))
    (u : I → Cantor → Fin m → Bool) :
    ∃ s ∈ F, ¬ {i | ∀ y ∈ A i, y ∈ cyl (u i y) s}.Countable := by
  obtain ⟨E, he, G, hg, hc, hp⟩ := h
  have hs (y : Cantor) : {i | y ∈ A i}.Subsingleton := by
    intro i hi j hj
    exact Classical.byContradiction fun hn ↦ disjoint_left.mp (hd hn) hi hj
  by_contra! hn
  have bad := he.biUnion fun y _ ↦ (hs y).countable
  have good := hc.biUnion fun s hs ↦ hn s (hg hs)
  have hu : ¬ (univ : Set I).Countable := not_countable_univ
  refine hu ((bad.union good).mono fun i _ ↦ ?_)
  by_cases h : ∃ y ∈ E, y ∈ A i
  · obtain ⟨y, hy, hy'⟩ := h
    exact Or.inl (mem_biUnion hy hy')
  obtain ⟨s, hs, hh⟩ := hp (A i) (fun y hy ↦ ⟨ha i hy, fun he ↦ h ⟨y, he, hy⟩⟩)
    (hf i) (u i)
  exact Or.inr (mem_biUnion hs hh)

/-- Every uncountable subset attains a prescribed bit in all but countably
many columns. -/
theorem Simultaneous.missing (h : Simultaneous X) {A : Set Cantor} (ha : A ⊆ X)
    (hu : ¬ A.Countable) (b : Bool) :
    {i : Ω | ∀ y ∈ A, y i ≠ b}.Countable := by
  let B : Set Ω := {i : Ω | ∀ y ∈ A, y i ≠ b}
  let f : Ω → Fin 1 → Ω := fun i _ ↦ i
  have hi : Function.Injective f := fun _ _ he ↦ congrFun he 0
  have hd : PairwiseDisjointTuples (f '' B) := by
    rintro _ ⟨i, -, rfl⟩ _ ⟨j, -, rfl⟩ hn
    apply disjoint_left.mpr
    rintro _ ⟨_, rfl⟩ ⟨k, he⟩
    exact hn (congrArg f (show j = i from he).symm)
  by_contra hn
  have hc : ¬ (f '' B).Countable := fun h ↦ hn ((h.preimage hi).mono (subset_preimage_image f B))
  obtain ⟨G, hg, -, hb⟩ := (h (by decide : 0 < 1) (f '' B) hc
    (fun _ _ ↦ Function.injective_of_subsingleton _) hd).weak
  have hc' : (X \ cylUnion (fun _ ↦ b) G).Countable := hb _
  refine hu (hc'.mono ?_)
  intro y hy
  refine ⟨ha hy, fun hm ↦ ?_⟩
  obtain ⟨s, hs, he⟩ := mem_iUnion₂.mp hm
  obtain ⟨i, hi, rfl⟩ := hg hs
  exact hi y hy (he 0)

end TopologyByExample.DiamondRows
