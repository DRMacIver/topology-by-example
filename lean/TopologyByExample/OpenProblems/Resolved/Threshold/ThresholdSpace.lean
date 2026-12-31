/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Threshold.ThresholdStrategy

/-!
# A finite sum of spaces with one nonisolated point

At a point indexed by a colour, basic neighbourhoods omit finitely many
ordinals and finitely many rows of that colour.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Threshold

open OrdinalCombinatorics Opit2Ch01To17 Order

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {q : ℕ}

/-- Each colour has one nonisolated point and a copy of the countable ordinals. -/
inductive Point (c : Ω → Ω → Fin q) where
  /-- An isolated ordinal. -/
  | low (i : Fin q) (x : Ω)
  /-- The point attached to the ordinals of one summand. -/
  | tip (i : Fin q)

open Point

variable {c : Ω → Ω → Fin q}

/-- Basic neighbourhoods indexed by finite requests. -/
def around (p : Point c) (F : Finset Ω) : Set (Point c) :=
  match p with
  | low i x => {low i x}
  | tip i => {r | match r with
    | low j y => j = i ∧ ∀ b ∈ F, Allowed c i b y
    | tip j => j = i}

@[simp] theorem tip_mem (j i : Fin q) (F : Finset Ω) :
    (tip j : Point c) ∈ around (tip i) F ↔ j = i := Iff.rfl

@[simp] theorem low_mem (j i : Fin q) (x : Ω) (F : Finset Ω) :
    (low j x : Point c) ∈ around (tip i) F ↔ j = i ∧ ∀ b ∈ F, Allowed c i b x :=
  Iff.rfl

theorem mem_around (p : Point c) (F : Finset Ω) : p ∈ around p F := by
  cases p <;> rfl

theorem around_anti (p : Point c) {F G : Finset Ω} (h : F ⊆ G) :
    around p G ⊆ around p F := by
  cases p with
  | low => exact Subset.rfl
  | tip i =>
    rintro (⟨j, x⟩ | ⟨j⟩) hx
    · exact ⟨hx.1, fun b hb ↦ hx.2 b (h hb)⟩
    · exact hx

instance : TopologicalSpace (Point c) where
  IsOpen U := ∀ i, tip i ∈ U → ∃ F, around (tip i) F ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨∅, subset_univ _⟩
  isOpen_inter U V hu hv := by
    classical
    intro i hi
    obtain ⟨F, hf⟩ := hu i hi.1
    obtain ⟨G, hg⟩ := hv i hi.2
    exact ⟨F ∪ G, subset_inter ((around_anti _ Finset.subset_union_left).trans hf)
      ((around_anti _ Finset.subset_union_right).trans hg)⟩
  isOpen_sUnion S hs := by
    rintro i ⟨U, hu, hi⟩
    obtain ⟨F, hf⟩ := hs U hu i hi
    exact ⟨F, hf.trans (subset_sUnion_of_mem hu)⟩

theorem around_open (p : Point c) (F : Finset Ω) : IsOpen (around p F) := by
  intro i hi
  cases p with
  | low => cases hi
  | tip j =>
    obtain rfl : i = j := hi
    exact ⟨_, Subset.rfl⟩

instance : T1Space (Point c) := by
  constructor
  intro p
  rw [← isOpen_compl_iff]
  intro i hi
  cases p with
  | low j x =>
    refine ⟨{x}, fun z hz he ↦ ?_⟩
    obtain rfl : z = low j x := he
    exact (hz.2 x (Finset.mem_singleton_self _)).1 rfl
  | tip j =>
    refine ⟨∅, fun z hz he ↦ ?_⟩
    obtain rfl : z = tip j := he
    exact hi (congrArg tip (show j = i from hz).symm)

theorem around_closed (p : Point c) (F : Finset Ω) : IsClosed (around p F) := by
  cases p with
  | low => exact isClosed_singleton
  | tip i =>
    rw [← isOpen_compl_iff]
    intro j hj
    refine ⟨∅, ?_⟩
    rintro (⟨k, x⟩ | ⟨k⟩) hk h
    · exact hj (hk.1.symm.trans h.1 : j = i)
    · exact hj ((show k = j from hk).symm.trans h : j = i)

theorem around_nhds (p : Point c) (F : Finset Ω) : around p F ∈ 𝓝 p :=
  (around_open p F).mem_nhds (mem_around p F)

theorem exists_around {p : Point c} {U : Set (Point c)} (hu : U ∈ 𝓝 p) :
    ∃ F, around p F ⊆ U := by
  cases p with
  | low => exact ⟨∅, singleton_subset_iff.mpr (mem_of_mem_nhds hu)⟩
  | tip i =>
    obtain ⟨V, hv, ho, hi⟩ := mem_nhds_iff.mp hu
    obtain ⟨F, hf⟩ := ho i hi
    exact ⟨F, hf.trans hv⟩

instance : RegularSpace (Point c) := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro p U hu
  obtain ⟨F, hf⟩ := exists_around hu
  exact ⟨_, around_nhds p F, around_closed p F, hf⟩

theorem pi_nhds {n : ℕ} (p : Fin n → Point c) (F : Finset Ω) :
    {y | ∀ i, y i ∈ around (p i) F} ∈ 𝓝 p := by
  have h := set_pi_mem_nhds (x := p) (s := fun i ↦ around (p i) F)
    (finite_univ (α := Fin n)) fun i _ ↦ around_nhds (p i) F
  exact mem_of_superset h fun _ hy i ↦ hy i (mem_univ _)

theorem pi_contains {n : ℕ} {p : Fin n → Point c} {U} (hu : U ∈ 𝓝 p) :
    ∃ F, ∀ y, (∀ i, y i ∈ around (p i) F) → y ∈ U := by
  classical
  rw [nhds_pi, Filter.mem_pi'] at hu
  obtain ⟨I, t, ht, hs⟩ := hu
  choose f hf using fun i ↦ exists_around (ht i)
  refine ⟨Finset.univ.biUnion f, fun y hy ↦ hs fun i _ ↦ hf i ?_⟩
  exact around_anti _ (Finset.subset_biUnion_of_mem f (Finset.mem_univ i)) (hy i)

end TopologyByExample.OpenProblems.Resolved.Threshold
