/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClopenBoxes.BoxBases

/-!
# Refining boxes under finite substitutions

Order the alphabet by natural number labels. Shrink each side of a box
so that replacing any earlier coordinates by lower labels can only
enlarge that side.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ClopenBoxes

variable {R : Type} (e : R ↪ ℕ)

/-- Largest label in the initial segment of length j. -/
def bound (x : Space R) (j : ℕ) := (Finset.range j).sup (fun k ↦ e (x k))

theorem le_bound {x : Space R} {j k : ℕ} (h : k < j) : e (x k) ≤ bound e x j :=
  Finset.le_sup (f := fun i ↦ e (x i)) (Finset.mem_range.mpr h)

/-- Leave the tail fixed and do not increase the maximum label before j. -/
def Earlier (x : Space R) (j : ℕ) : Set (Space R) :=
  {z | bound e z j ≤ bound e x j ∧ ∀ k ≥ j, z k = x k}

theorem earlier_finite (x : Space R) (j : ℕ) : (Earlier e x j).Finite := by
  let f (z : Earlier e x j) (k : Fin j) : Fin (bound e x j + 1) :=
    ⟨e (z.val k.val), Nat.lt_succ_of_le ((le_bound e k.isLt).trans z.property.1)⟩
  have hf : Injective f := by
    intro z w h
    apply Subtype.ext
    funext k
    rcases lt_or_ge k j with hk | hk
    · exact e.injective (congrArg Fin.val (congrFun h ⟨k, hk⟩))
    · exact (z.property.2 k hk).trans (w.property.2 k hk).symm
  exact Set.finite_coe_iff.mp (Finite.of_injective f hf)

/-- A common level for the shrunk box and all earlier substitutions. -/
def level (r : Space R → ℕ → ℕ) (x : Space R) (j : ℕ) :=
  (earlier_finite e x j).toFinset.sup (fun z ↦ r z j)

theorem level_ge (r : Space R → ℕ → ℕ) (x : Space R) (j : ℕ) :
    r x j ≤ level e r x j :=
  Finset.le_sup (f := fun z ↦ r z j) ((earlier_finite e x j).mem_toFinset.mpr
    ⟨le_rfl, fun _ _ ↦ rfl⟩)

theorem level_le (r : Space R → ℕ → ℕ) {x z : Space R} {j : ℕ}
    (hz : z ∈ Earlier e x j) : level e r z j ≤ level e r x j := by
  apply Finset.sup_mono
  intro y hy
  have h := (earlier_finite e z j).mem_toFinset.mp hy
  exact (earlier_finite e x j).mem_toFinset.mpr
    ⟨h.1.trans hz.1, fun k hk ↦ (h.2 k hk).trans (hz.2 k hk)⟩

variable [TopologicalSpace R] (b : Bases R) (r : Space R → ℕ → ℕ)

/-- A side of the refined box. -/
def side (x : Space R) (j : ℕ) : Set R := b.B (x j) (level e r x j)

/-- The refined box. -/
def piece (x : Space R) : Set (Space R) := box (side e b r x)

theorem piece_clopen (x : Space R) : IsClopen (piece e b r x) :=
  clopen_box fun _ ↦ b.clopen _ _

theorem mem_piece (x : Space R) : x ∈ piece e b r x := fun _ ↦ b.centre _ _

theorem piece_subset (x : Space R) :
    piece e b r x ⊆ box (fun j ↦ b.B (x j) (r x j)) :=
  fun _ h j ↦ (b.basis (x j)).antitone (level_ge e r x j) (h j)

/-- A family closed under changing finitely many coordinates. -/
def Saturated (S : Set (Space R)) : Prop :=
  ∀ x ∈ S, ∀ z : Space R, (∀ᶠ k in atTop, z k = x k) → z ∈ S

theorem missed {S : Set (Space R)} (hs : Saturated S) {x y : Space R} (hx : x ∈ S)
    (hy : y ∉ ⋃ z ∈ S, piece e b r z) (m : ℕ) :
    (∃ j ≥ m, y j ∉ side e b r x j) ∨
      ∃ j, e (x j) ≤ bound e y (j+1) ∧ y j ∉ side e b r x j := by
  classical
  by_contra! h
  let D := {j | y j ∉ side e b r x j}
  have hf : D.Finite := (finite_lt_nat m).subset fun j hj ↦
    lt_of_not_ge fun hle ↦ hj (h.1 j hle)
  have hn : D.Nonempty := by
    by_contra hn
    exact hy (mem_biUnion hx (show y ∈ piece e b r x from fun j ↦
      by_contra fun hh ↦ hn ⟨j, hh⟩))
  let k := hf.toFinset.max' (hf.toFinset_nonempty.mpr hn)
  have hk : k ∈ D := hf.mem_toFinset.mp (Finset.max'_mem _ _)
  have hmax (j) (hj : j ∈ D) : j ≤ k := Finset.le_max' _ _ (hf.mem_toFinset.mpr hj)
  have hl : bound e y (k+1) ≤ e (x k) := (lt_of_not_ge fun hle ↦ hk (h.2 k hle)).le
  let z : Space R := fun j ↦ if j ≤ k then y j else x j
  have he : ∀ j > k, z j = x j := fun _ hj ↦ ite_eq_right (not_le.mpr hj)
  have hz : z ∈ S := hs _ hx _ ((eventually_gt_atTop k).mono he)
  apply hy
  refine mem_biUnion hz (show y ∈ piece e b r z from ?_)
  intro j
  rcases le_or_gt j k with hj | hj
  · unfold side
    rw [show z j = y j from ite_eq_left hj]
    exact b.centre _ _
  · have hsub : z ∈ Earlier e x j := by
      refine ⟨Finset.sup_le_iff.mpr ?_, fun i hi ↦ he i (hj.trans_le hi)⟩
      intro i hi
      rcases le_or_gt i k with hi' | hi'
      · rw [show z i = y i from ite_eq_left hi']
        exact (le_bound e (Nat.lt_succ_of_le hi')).trans (hl.trans (le_bound e hj))
      · rw [he i hi']
        exact le_bound e (Finset.mem_range.mp hi)
    have hmem : y j ∈ side e b r x j :=
      by_contra fun hh ↦ hj.not_ge (hmax j hh)
    unfold side
    rw [he j hj]
    exact (b.basis _).antitone (level_le e r hsub) hmem

end TopologyByExample.OpenProblems.Resolved.ClopenBoxes
