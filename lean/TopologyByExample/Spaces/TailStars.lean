/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.StarCovering
public import TopologyByExample.Theorems.WeaklyLindelof
public import Mathlib.Analysis.Real.Cardinality

/-!
# Stars arranged in tails

Two points have full star in every open cover. At the additional limit point
each neighbourhood includes an entire level of uncountably many isolated points,
which obstructs local Lindelöfness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.TailStars

/-- An isolated point and its companion at each index, with one limit point. -/
inductive Space
  | dot : ℕ × ℝ → Space
  | tip : ℕ × ℝ → Space
  | apex : Space

open Space

instance : Nontrivial Space := ⟨apex, dot (0, 0), by simp⟩

instance : TopologicalSpace Space where
  IsOpen U :=
    (∀ i, tip i ∈ U → dot (0, 0) ∈ U ∧ dot i ∈ U) ∧
    (apex ∈ U → ∃ n : ℕ, ∀ m ≥ n, ∀ t, dot (m, t) ∈ U)
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨fun i hi ↦ ⟨⟨(hu.1 i hi.1).1, (hv.1 i hi.2).1⟩,
      (hu.1 i hi.1).2, (hv.1 i hi.2).2⟩, fun hq ↦ ?_⟩
    obtain ⟨n, hn⟩ := hu.2 hq.1
    obtain ⟨m, hm⟩ := hv.2 hq.2
    exact ⟨max n m, fun k hk t ↦ ⟨hn k (le_of_max_le_left hk) t, hm k (le_of_max_le_right hk) t⟩⟩
  isOpen_sUnion 𝒰 h := by
    constructor
    · intro i hi
      obtain ⟨U, hu, hi⟩ := mem_sUnion.mp hi
      obtain ⟨hz, hd⟩ := (h U hu).1 i hi
      exact ⟨mem_sUnion.mpr ⟨U, hu, hz⟩, mem_sUnion.mpr ⟨U, hu, hd⟩⟩
    · intro hq
      obtain ⟨U, hu, hq⟩ := mem_sUnion.mp hq
      obtain ⟨n, hn⟩ := (h U hu).2 hq
      exact ⟨n, fun m hm t ↦ mem_sUnion.mpr ⟨U, hu, hn m hm t⟩⟩

private theorem open_dot (i : ℕ × ℝ) : IsOpen ({dot i} : Set Space) :=
  ⟨by simp, by simp⟩

/-- The isolated points belong to every dense set and suffice for openness. -/
theorem submaximal : SubmaximalSpace Space := by
  intro A ha
  have hd i := ha.mem_of_isOpen_singleton (open_dot i)
  exact ⟨fun i _ ↦ ⟨hd _, hd i⟩, fun _ ↦ ⟨0, fun _ _ _ ↦ hd _⟩⟩

/-- Each member covering a companion also meets the distinguished isolated point. -/
theorem stronglyStarCompact : StarCover.StronglyStarCompact Space := by
  intro 𝒰 ho hu
  have pair (i : ℕ × ℝ) : ∃ V ∈ 𝒰, tip i ∈ V ∧ dot i ∈ V ∧ dot (0, 0) ∈ V := by
    obtain ⟨V, hv, hi⟩ := StarCover.covered hu (tip i)
    exact ⟨V, hv, hi, ((ho V hv).1 i hi).symm⟩
  refine ⟨{apex, dot (0, 0)}, (finite_singleton _).insert _, eq_univ_of_forall ?_⟩
  rintro (i | i | _)
  · obtain ⟨V, hv, -, hi, hz⟩ := pair i
    exact StarCover.mem_star.mpr ⟨V, hv, hi, dot (0, 0), by simp, hz⟩
  · obtain ⟨V, hv, hi, -, hz⟩ := pair i
    exact StarCover.mem_star.mpr ⟨V, hv, hi, dot (0, 0), by simp, hz⟩
  · obtain ⟨V, hv, hq⟩ := StarCover.covered hu apex
    exact StarCover.mem_star.mpr ⟨V, hv, hq, apex, by simp, hq⟩

private def cover (n : ℕ) : Option (ℕ × ℝ) → Set Space
  | some i => {tip i, dot i, dot (0, 0)}
  | none => insert apex (dot '' {i | n < i.1})

private theorem cover_open (n : ℕ) (i : Option (ℕ × ℝ)) : IsOpen (cover n i) := by
  cases i with
  | some i =>
    refine ⟨fun j hj ↦ ?_, by simp [cover]⟩
    simp [cover] at hj
    simp [cover, hj]
  | none =>
    exact ⟨by simp [cover], fun _ ↦ ⟨n + 1, fun m hm t ↦
      Or.inr ⟨(m, t), hm, rfl⟩⟩⟩

private theorem covered (n : ℕ) : ∀ x, ∃ i, x ∈ cover n i := by
  rintro (i | i | _)
  · exact ⟨some i, by simp [cover]⟩
  · exact ⟨some i, by simp [cover]⟩
  · exact ⟨none, by simp [cover]⟩

private theorem miss (n : ℕ) {S : Set (Option (ℕ × ℝ))} (hs : S.Countable)
    (hh : ∀ t, dot (n, t) ∈ ⋃ i ∈ S, cover n i) : False := by
  let f : Option (ℕ × ℝ) → ℝ := fun i ↦ (i.getD (0, 0)).2
  apply not_countable_univ (α := ℝ)
  refine ((hs.image f).insert 0).mono fun t _ ↦ ?_
  obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (hh t)
  cases i with
  | none => simp [cover] at h
  | some i =>
    rcases h with h | h | h
    · cases h
    · cases Space.dot.inj h
      exact Or.inr ⟨_, hi, rfl⟩
    · exact Or.inl (congrArg Prod.snd (Space.dot.inj h))

/-- No countable subfamily of the level-zero cover has dense union. -/
theorem not_weaklyLindelof : ¬ WeaklyLindelofSpace Space := by
  intro h
  obtain ⟨S, hs, hd⟩ := WeaklyLindelofSpace.elim (cover 0) (cover_open 0) (covered 0)
  exact miss 0 hs fun t ↦ hd.mem_of_isOpen_singleton (open_dot (0, t))

/-- The apex has no Lindelöf neighbourhood. -/
theorem not_locallyLindelof : ¬ LocallyLindelofSpace Space := by
  intro h
  obtain ⟨K, hk, hl⟩ := h.out apex
  obtain ⟨V, hv, ho, hq⟩ := mem_nhds_iff.mp hk
  obtain ⟨n, hn⟩ := ho.2 hq
  obtain ⟨S, hs, hh⟩ := hl.elim_countable_subcover (cover n) (cover_open n)
    fun x _ ↦ mem_iUnion.mpr (covered n x)
  exact miss n hs fun t ↦ hh (hv (hn n le_rfl t))

end TopologyByExample.TailStars
