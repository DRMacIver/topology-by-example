/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlexandroffDuplicate
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Topology.Separation.GDelta

/-!
# A compact extension of a duplicate by a fan point

Adjoin one point to the Alexandroff duplicate of Cantor space. A neighbourhood
of the new point contains tails of continuum many disjoint sequences from the
isolated layer. The point has countable pseudocharacter and π-character, but
diagonalization rules out a local base of size at most continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.DuplicateFan

open AlexandroffDuplicate

/-- Cantor space. -/
abbrev C := ℕ → Bool

/-- The compact first-countable part of the extension. -/
abbrev Y := AlexandroffDuplicate C

/-- Adjoin a point to the duplicate. -/
inductive Space where
  /-- The new point. -/
  | apex
  /-- A point of the original duplicate. -/
  | incl (y : Y)

open Space

/-- A family of disjoint sequences of indices. -/
def code : C × ℕ ↪ C :=
  Classical.choice (show #(C × ℕ) ≤ #C by
    rw [mk_prod, lift_id, lift_id, mk_nat, mk_mul_aleph0_eq])

/-- The isolated point with given column and index. -/
def leaf (x : C) (n : ℕ) : Space := incl (outer (code (x, n)))

private theorem leaf_index {x y : C} {n m : ℕ} (h : leaf x n = leaf y m) : n = m :=
  congrArg Prod.snd (code.injective (outer_inj.mp (incl.inj h)))

/-- A basic neighbourhood of the new point includes a tail in every column. -/
def tail (f : C → ℕ) : Set Space :=
  {z | z = apex ∨ ∃ x n, f x ≤ n ∧ leaf x n = z}

private theorem leaf_mem {f : C → ℕ} {x : C} {n : ℕ} (hn : f x ≤ n) :
    leaf x n ∈ tail f := Or.inr ⟨x, n, hn, rfl⟩

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (incl ⁻¹' U) ∧ (apex ∈ U → ∃ f, tail f ⊆ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨fun _ ↦ 0, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun h ↦ ?_⟩
    obtain ⟨f, hf⟩ := hU.2 h.1
    obtain ⟨g, hg⟩ := hV.2 h.2
    refine ⟨fun x ↦ max (f x) (g x), ?_⟩
    rintro _ (rfl | ⟨x, n, hn, rfl⟩)
    · exact h
    exact ⟨hf (leaf_mem (max_le_iff.mp hn).1), hg (leaf_mem (max_le_iff.mp hn).2)⟩
  isOpen_sUnion T ht := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (ht U hu).1
    intro h
    obtain ⟨U, hu, ha⟩ := mem_sUnion.mp h
    obtain ⟨f, hf⟩ := (ht U hu).2 ha
    exact ⟨f, hf.trans (subset_sUnion_of_mem hu)⟩

private theorem open_tail (f : C → ℕ) : IsOpen (tail f) := by
  refine ⟨isOpen_iff_forall_mem_open.mpr ?_, fun _ ↦ ⟨f, Subset.rfl⟩⟩
  rintro y (h | ⟨x, n, hn, he⟩)
  · contradiction
  obtain rfl := incl.inj he
  exact ⟨_, singleton_subset_iff.mpr (leaf_mem hn), isOpen_singleton_outer _, rfl⟩

private theorem cont_incl : Continuous incl :=
  continuous_def.mpr fun _ h ↦ h.1

private theorem open_incl : IsOpenMap incl := by
  intro U hu
  refine ⟨?_, ?_⟩
  · rwa [preimage_image_eq _ (show Function.Injective incl from fun _ _ ↦ incl.inj)]
  rintro ⟨_, _, h⟩
  contradiction

instance : Nontrivial Space :=
  ⟨⟨apex, leaf (fun _ ↦ true) 0, by simp [leaf]⟩⟩

instance : CompactSpace Space := by
  have he : (Set.univ : Set Space) = insert apex (range incl) := by
    ext z
    cases z <;> simp
  exact isCompact_univ_iff.mp (he.symm ▸ (isCompact_range cont_incl).insert apex)

private theorem avoids (y : Y) : ∃ k : ℕ, incl y ∉ tail (fun _ ↦ k) := by
  by_cases h : ∃ x n, leaf x n = incl y
  · obtain ⟨x, n, he⟩ := h
    refine ⟨n + 1, ?_⟩
    rintro (h | ⟨z, m, hm, he'⟩)
    · contradiction
    exact Nat.not_succ_le_self n ((leaf_index (he'.trans he.symm)) ▸ hm)
  refine ⟨0, ?_⟩
  rintro (h' | ⟨x, n, _, he⟩)
  · contradiction
  exact h ⟨x, n, he⟩

instance : T1Space Space where
  t1 z := by
    rw [← isOpen_compl_iff]
    cases z with
    | apex =>
      have h : range incl = ({apex} : Set Space)ᶜ := by
        ext z
        cases z <;> simp
      rw [← h, ← image_univ]
      exact open_incl _ isOpen_univ
    | incl y =>
      obtain ⟨k, hk⟩ := avoids y
      refine ⟨?_, fun _ ↦ ⟨_, subset_compl_comm.mp (singleton_subset_iff.mpr hk)⟩⟩
      have h : incl ⁻¹' ({incl y} : Set Space)ᶜ = {y}ᶜ := by ext; simp
      rw [h]
      exact isClosed_singleton.isOpen_compl

/-- All points are countable intersections of open sets. -/
theorem gdelta : ∀ z : Space, IsGδ ({z} : Set Space) := by
  rintro (_ | y)
  · refine isGδ_iff_eq_iInter_nat.mpr
      ⟨fun n ↦ tail (fun _ ↦ n), fun _ ↦ open_tail _, ?_⟩
    ext z
    cases z with
    | apex => exact iff_of_true rfl (mem_iInter.mpr fun _ ↦ Or.inl rfl)
    | incl y =>
      obtain ⟨k, hk⟩ := avoids y
      exact iff_of_false (by simp) (fun h ↦ hk (mem_iInter.mp h k))
  obtain ⟨U, hu, he⟩ := (IsGδ.singleton y).eq_iInter_nat
  refine isGδ_iff_eq_iInter_nat.mpr ⟨fun n ↦ incl '' U n, fun n ↦ open_incl _ (hu n), ?_⟩
  ext z
  cases z with
  | apex => simp
  | incl t =>
    have h : t = y ↔ ∀ n, t ∈ U n := by
      rw [← mem_singleton_iff, he, mem_iInter]
    simpa using h

instance : CountablePiCharacter Space := by
  constructor
  rintro (_ | y)
  · let x : C := fun _ ↦ true
    refine ⟨_, ⟨?_, ?_⟩, countable_range (fun n ↦ ({leaf x n} : Set Space))⟩
    · rintro _ ⟨n, rfl⟩
      refine ⟨?_, singleton_nonempty _⟩
      simpa [leaf] using open_incl _ (isOpen_singleton_outer (code (x, n)))
    intro U hu ha
    obtain ⟨f, hf⟩ := hu.2 ha
    exact ⟨_, mem_range_self (f x), singleton_subset_iff.mpr (hf (leaf_mem le_rfl))⟩
  obtain ⟨B, ⟨ho, hb⟩, hc⟩ := (CountablePiCharacter.of_first (X := Y)).out y
  refine ⟨_, ⟨?_, ?_⟩, hc.image (Set.image incl)⟩
  · rintro _ ⟨b, h, rfl⟩
    exact ⟨open_incl _ (ho b h).1, (ho b h).2.image incl⟩
  intro U hu hy
  obtain ⟨b, h, hs⟩ := hb (incl ⁻¹' U) hu.1 hy
  exact ⟨_, mem_image_of_mem _ h, image_subset_iff.mpr hs⟩

/-- The columns can defeat every proposed base of size at most continuum. -/
theorem large : ¬WeightAtMostContinuum Space := by
  classical
  intro h
  obtain ⟨B, hb, hc⟩ := h.out
  have hC : #C = 𝔠 := by
    rw [C, mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0]
  obtain ⟨e⟩ := hc.trans_eq hC.symm
  have he (x : C) : ∃ n, ∀ b : B, e b = x → apex ∈ b.val → leaf x n ∈ b.val := by
    by_cases h : ∃ b : B, e b = x ∧ apex ∈ b.val
    · obtain ⟨b, rfl, ha⟩ := h
      obtain ⟨f, hf⟩ := (hb.isOpen b.property).2 ha
      refine ⟨f (e b), fun c h _ ↦ ?_⟩
      obtain rfl := e.injective h
      exact hf (leaf_mem le_rfl)
    exact ⟨0, fun b he ha ↦ (h ⟨b, he, ha⟩).elim⟩
  choose n hn using he
  let g := fun x ↦ n x + 1
  obtain ⟨b, hB, ha, hs⟩ := hb.exists_subset_of_mem_open
    (show apex ∈ tail g from Or.inl rfl) (open_tail _)
  let x := e ⟨b, hB⟩
  rcases hs (hn x ⟨b, hB⟩ rfl ha) with h | ⟨y, m, hm, he⟩
  · contradiction
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj (code.injective (outer_inj.mp (incl.inj he)))
  exact Nat.not_succ_le_self _ hm

end TopologyByExample.DuplicateFan
