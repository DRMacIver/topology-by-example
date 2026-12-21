/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalLayers

/-!
# Hausdorff trees of ordinal intervals

At a vertex the proper initial segments of its family of clopen tests
form an ordinal interval ending at the vertex. Distinct parents have
disjoint sets of children. A clopen cut on a single interval below its
endpoint therefore extends to the whole tree by taking subtrees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTree

open OrdinalLayers

/-- A clopen test on the original space. -/
abbrev Letter (X : Type) [TopologicalSpace X] := {s : Set X // IsClopen s}

/-- The underlying forest, with one root for each original point. -/
inductive Vertex (X : Type) [TopologicalSpace X]
  /-- Start with all clopen neighbourhoods of the point. -/
  | root (x : X)
  /-- Take the strict initial segment ending just before the given test. -/
  | child (p : Vertex X) (s : Letter X)

variable {X : Type} [TopologicalSpace X]

open Vertex

/-- The number of edges to the root. -/
def depth : Vertex X → ℕ
  | root _ => 0
  | child p _ => depth p + 1

open Classical in
/-- The available tests at a vertex. An unused letter gives an empty family. -/
def tests : Vertex X → Set (Set X)
  | root x => {s | IsClopen s ∧ x ∈ s}
  | child p s =>
    if h : s.val ∈ tests p then label ⟨tests p, ↑(⟨⟨s.val, h⟩⟩ : Test (tests p))⟩ else ∅

/-- Every available test is clopen. -/
theorem clopen (p : Vertex X) {s : Set X} (h : s ∈ tests p) : IsClopen s := by
  induction p with
  | root => exact h.1
  | child p a ih =>
    rw [tests] at h
    split at h
    · obtain ⟨j, _, rfl⟩ := h
      exact ih j.test.property
    · contradiction

/-- A letter indexing a proper point of the interval. -/
def letter (p : Vertex X) (t : Test (tests p)) : Letter X :=
  ⟨t.test.val, clopen p t.test.property⟩

private theorem inj (p : Vertex X) : Function.Injective (letter p) := by
  rintro ⟨a⟩ ⟨b⟩ h
  exact congrArg Test.mk (Subtype.ext (congrArg (fun u : Letter X ↦ u.val) h))

/-- The interval ends at its parent. -/
def branch (p : Vertex X) : WithTop (Test (tests p)) → Vertex X :=
  WithTop.recTopCoe p fun j ↦ child p (letter p j)

/-- The labels agree with those on the interval of the parent. -/
theorem tests_branch (p : Vertex X) (j : WithTop (Test (tests p))) :
    tests (branch p j) = label ⟨tests p, j⟩ := by
  induction j using WithTop.recTopCoe with
  | top => exact (label_top _).symm
  | coe j =>
    change tests (child p (letter p j)) = _
    rw [tests, dite_eq_left (show (letter p j).val ∈ tests p from j.test.property)]
    rfl

instance : TopologicalSpace (Vertex X) where
  IsOpen U := ∀ p, IsOpen (branch p ⁻¹' U)
  isOpen_univ := fun _ ↦ isOpen_univ
  isOpen_inter _ _ hu hv := fun p ↦ (hu p).inter (hv p)
  isOpen_sUnion S hs := by
    intro p
    rw [preimage_sUnion]
    exact isOpen_biUnion fun s h ↦ hs s h p

/-- Openness is tested on the intervals. -/
theorem open_iff {U : Set (Vertex X)} : IsOpen U ↔ ∀ p, IsOpen (branch p ⁻¹' U) := Iff.rfl

private theorem clopen_iff {U : Set (Vertex X)} :
    IsClopen U ↔ ∀ p, IsClopen (branch p ⁻¹' U) := by
  simp only [IsClopen, ← isOpen_compl_iff, open_iff, preimage_compl, forall_and]

open Classical in
private def cut (q : Vertex X) (S : Set (Letter X)) : Vertex X → Prop
  | root _ => False
  | child p s => if p = q then s ∈ S else cut q S p

private theorem cut_depth {p q : Vertex X} {S : Set (Letter X)} (h : cut q S p) :
    depth q < depth p := by
  induction p with
  | root => contradiction
  | child p s ih =>
    rw [cut] at h
    rw [depth]
    split at h
    · subst p
      exact Nat.lt_succ_self _
    · exact Nat.lt_succ_of_lt (ih h)

private theorem cut_at (q : Vertex X) (S : Set (Letter X)) :
    branch q ⁻¹' {p | cut q S p} = ((↑) : Test (tests q) → WithTop (Test (tests q))) ''
      (letter q ⁻¹' S) := by
  ext j
  induction j using WithTop.recTopCoe with
  | top =>
    have hn : ¬cut q S q := fun h ↦ (lt_irrefl _) (cut_depth h)
    simp [branch, hn]
  | coe j => simp [branch, cut]

private theorem cut_clopen (q : Vertex X) (S : Set (Letter X))
    (h : IsClopen (((↑) : Test (tests q) → WithTop (Test (tests q))) '' (letter q ⁻¹' S))) :
    IsClopen {p | cut q S p} := by
  apply clopen_iff.mpr
  intro p
  by_cases hp : p = q
  · subst p
    rwa [cut_at]
  have he : branch p ⁻¹' {v | cut q S v} = {_j | cut q S p} := by
    ext j
    induction j using WithTop.recTopCoe with
    | top => rfl
    | coe j => simp [branch, cut, hp]
  rw [he]
  by_cases hv : cut q S p <;> simp [hv, isClopen_empty, isClopen_univ]

private def source : Vertex X → X
  | root x => x
  | child v _ => source v

private theorem near (p : Vertex X) (U : Set (Vertex X)) (hu : IsOpen U) (hp : p ∈ U) :
    ∃ W : Set (Vertex X), IsClopen W ∧ p ∈ W ∧ ∀ q ∈ W, depth q ≤ depth p → q ∈ U := by
  classical
  cases p with
  | root x =>
    refine ⟨source ⁻¹' {x}, clopen_iff.mpr ?_, rfl, ?_⟩
    · intro p
      have he : branch p ⁻¹' (source ⁻¹' {x}) = {_j | source p = x} := by
        ext j
        induction j using WithTop.recTopCoe with
        | top => rfl
        | coe => rfl
      rw [he]
      by_cases h : source p = x <;> simp [h, isClopen_empty, isClopen_univ]
    · rintro (y | ⟨p, a⟩) hq h
      · exact (show y = x from hq).symm ▸ hp
      · simp [depth] at h
  | child p a =>
    suffices ∃ S : Set (Letter X), a ∈ S ∧ (∀ b ∈ S, child p b ∈ U) ∧
        IsClopen (((↑) : Test (tests p) → WithTop (Test (tests p))) '' (letter p ⁻¹' S)) by
      obtain ⟨S, hs, hsub, hc⟩ := this
      refine ⟨_, cut_clopen p S hc, by simp [cut, hs], ?_⟩
      rintro (x | ⟨q, b⟩) hq h
      · contradiction
      change cut p S (child q b) at hq
      rw [cut] at hq
      split at hq
      · subst q
        exact hsub b hq
      · exact ((Nat.not_lt_of_le (Nat.le_of_succ_le_succ h)) (cut_depth hq)).elim
    by_cases ha : a ∈ range (letter p)
    · obtain ⟨t, rfl⟩ := ha
      have : ZeroDimensionalSpace (WithTop (Test (tests p))) := zero_order
      obtain ⟨B, hB, ht, hsub⟩ := exists_isClopen_mem_of_isOpen
        (((open_iff.mp hu) p).sdiff (isClosed_singleton (X := WithTop (Test (tests p))) (x := ⊤)))
        (show (↑t : WithTop (Test (tests p))) ∈ _ from ⟨hp, WithTop.coe_ne_top⟩)
      let f : Test (tests p) → WithTop (Test (tests p)) := (↑)
      refine ⟨letter p '' (f ⁻¹' B), ⟨t, ht, rfl⟩, ?_, ?_⟩
      · rintro _ ⟨j, hj, rfl⟩
        exact (hsub hj).1
      rw [preimage_image_eq _ (inj p)]
      convert hB using 1
      change f '' (f ⁻¹' B) = B
      rw [image_preimage_eq_of_subset]
      exact fun j hj ↦ WithTop.ne_top_iff_exists.mp (show j ≠ ⊤ from (hsub hj).2) |>.imp
        fun _ h ↦ h
    · refine ⟨{a}, rfl, by simpa using hp, ?_⟩
      rw [preimage_eq_empty_iff.mpr ?_, image_empty]
      · exact isClopen_empty
      · exact disjoint_singleton_left.mpr ha

private theorem branch_inj (p : Vertex X) : Function.Injective (branch p) := by
  have ne (s : Letter X) : child p s ≠ p := by
    intro h
    have he := congrArg depth h
    simp [depth] at he
  intro a b
  induction a using WithTop.recTopCoe <;> induction b using WithTop.recTopCoe
  · exact fun _ ↦ rfl
  · exact fun h ↦ (ne _ h.symm).elim
  · exact fun h ↦ (ne _ h).elim
  · exact fun h ↦ congrArg _ (inj _ (Vertex.child.inj h).2)

instance : T1Space (Vertex X) := by
  constructor
  intro p
  refine isOpen_compl_iff.mp (open_iff.mpr fun q ↦ ?_)
  rw [preimage_compl]
  exact (show (branch q ⁻¹' {p}).Subsingleton from fun _ ha _ hb ↦
    branch_inj q ((mem_singleton_iff.mp ha).trans (mem_singleton_iff.mp hb).symm)
    ).finite.isClosed.isOpen_compl

instance : T2Space (Vertex X) := by
  have aux (p q : Vertex X) (hne : p ≠ q) (h : depth q ≤ depth p) :
      ∃ s t : Set (Vertex X), IsOpen s ∧ IsOpen t ∧ p ∈ s ∧ q ∈ t ∧ Disjoint s t := by
    obtain ⟨W, hw, hp, hq⟩ := near p {q}ᶜ isOpen_compl_singleton hne
    exact ⟨W, Wᶜ, hw.isOpen, hw.isClosed.isOpen_compl, hp,
      fun hx ↦ hq q hx h rfl, disjoint_compl_right⟩
  constructor
  intro p q hne
  rcases le_total (depth q) (depth p) with h | h
  · exact aux p q hne h
  obtain ⟨s, t, hs, ht, hq, hp, hd⟩ := aux q p hne.symm h
  exact ⟨t, s, ht, hs, hp, hq, hd.symm⟩

/-- Each level of the forest has a base of clopen sets. -/
theorem zero_level (n : ℕ) : ZeroDimensionalSpace {p : Vertex X | depth p = n} := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
  rintro p U hp ⟨V, hv, rfl⟩
  obtain ⟨W, hw, hpw, hsub⟩ := near p.val V hv hp
  exact ⟨_, hw.preimage continuous_subtypeVal, hpw, fun q hq ↦
    hsub q.val hq (le_of_eq (q.property.trans p.property.symm))⟩

end TopologyByExample.OrdinalTree
