/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiMonotoneComplete
public import TopologyByExample.Theorems.PiPartialShrink

/-!
# Removing partial shrinkings to bound the iterated cuts

At each stage a closed partial shrinking bounds the ranks of centers left
in the inverse stars. Expanding these pieces leaves a closed subspace on
which all iterated cuts are bounded.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.MonotoneCover

universe u

variable {X ι : Type u} [TopologicalSpace X] [LinearOrder ι] [WellFoundedLT ι]

/-- Closed pieces of the indicated open cover, with no coverage requirement. -/
abbrev Pieces (U : ι → Set X) := {F : ι → Set X // ∀ i, IsClosed (F i) ∧ F i ⊆ U i}

/-- A rank which bounds nearby ranks at the specified depth. -/
abbrev RankAt (W : X → ℕ → Set X) (j : ℕ) :=
  {f : X → ι // ∀ x y, y ∈ W x j → f y ≤ f x}

private theorem step {U : ι → Set X} {W : X → ℕ → Set X}
    (ha : ∀ x, Antitone (W x))
    (cross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)
    (j : ℕ) (f : RankAt (ι := ι) W j) (F : Pieces U)
    (hb : ∀ x, ∃ n i, ∀ y, (∀ k, y ∉ F.val k) → x ∈ W y n → f.val y ≤ i) :
    ∃ g : RankAt (ι := ι) W (j + 1), ∀ x, ∃ n, ∀ y, (∀ k, y ∉ F.val k) →
      x ∈ W y n → f.val y ≤ g.val x := by
  classical
  let S (x : X) := {i | f.val x ≤ i ∧ ∃ n, ∀ y, (∀ k, y ∉ F.val k) →
    x ∈ W y n → f.val y ≤ i}
  have hs (x : X) : (S x).Nonempty := by
    obtain ⟨n, i, hi⟩ := hb x
    exact ⟨max (f.val x) i, le_max_left _ _, n,
      fun y hy h ↦ (hi y hy h).trans (le_max_right _ _)⟩
  have wf : WellFounded ((· < ·) : ι → ι → Prop) := (inferInstance : WellFoundedLT ι)
  let g (x : X) := wf.min (S x) (hs x)
  have hg (x : X) : g x ∈ S x := wf.min_mem _ _
  refine ⟨⟨g, ?_⟩, fun x ↦ (hg x).2⟩
  intro x y hy
  have hy' := f.property x y (ha x (Nat.le_succ j) hy)
  obtain ⟨hx, n, hn⟩ := hg x
  apply le_of_not_gt
  apply wf.not_lt_min (S y)
  refine ⟨hy'.trans hx, n + 1, fun z hz hyz ↦ ?_⟩
  rcases cross y x z j n hy hyz with h | h
  · exact hn z hz h
  exact (f.property x z h).trans hx

/-- Iterating the rank step leaves a closed remainder with bounded cuts. -/
theorem residual [NormalSpace X] (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (W : X → ℕ → Set X) (r : X → ι) (ha : ∀ x, Antitone (W x))
    (cross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)
    (hr : ∀ x y, y ∈ W x 0 → r y ≤ r x)
    (h : ∀ j (f : RankAt (ι := ι) W j), ∃ F : Pieces U, ∀ x, ∃ n i, ∀ y,
      (∀ k, y ∉ F.val k) → x ∈ W y n → f.val y ≤ i) :
    ∃ (F : ℕ → Pieces U) (R : Set X), IsClosed R ∧
      (∀ x, x ∉ R → ∃ n i, x ∈ (F n).val i) ∧
      ∀ j (x : R), BddAbove (D (fun y : R ↦ r y) (fun y n ↦ Subtype.val ⁻¹' W y.val n) j x) := by
  classical
  choose A hA using h
  choose advance hn using fun j f ↦ step ha cross j f (A j f) (hA j f)
  let b : ∀ j, RankAt (ι := ι) W j := Nat.rec ⟨r, hr⟩ advance
  let G (n : ℕ) := A n (b n)
  choose V hv hgv hvu using fun n i ↦ normal_exists_closure_subset
    ((G n).property i).1 (ho i) ((G n).property i).2
  let R := (⋃ n, ⋃ i, V n i)ᶜ
  refine ⟨fun n ↦ ⟨fun i ↦ closure (V n i), fun i ↦ ⟨isClosed_closure, hvu n i⟩⟩, R,
    (isOpen_iUnion fun n ↦ isOpen_iUnion (hv n)).isClosed_compl, ?_, ?_⟩
  · intro x hx
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp (not_not.mp hx)
    exact ⟨n, i, subset_closure hi⟩
  let Y (y : R) (n : ℕ) := (Subtype.val : R → X) ⁻¹' W y.val n
  suffices aux : ∀ j (x : R), D (fun y : R ↦ r y) Y j x ⊆ Iic ((b j).val x) from
    fun j x ↦ ⟨_, aux j x⟩
  intro j
  induction j with
  | zero => intro x; rw [D_zero]; exact subset_rfl
  | succ j ih =>
    intro x i hi
    obtain ⟨n, hbound⟩ := hn j (b j) x
    obtain ⟨y, hy, hiy⟩ := D_succ_iff.mp hi n
    exact (show i ≤ (b j).val y from ih y hiy).trans (hbound y
      (fun k hk ↦ y.property (mem_iUnion₂.mpr ⟨j, k, hgv j k hk⟩)) hy)

end TopologyByExample.MonotoneCover
