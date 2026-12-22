/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerProductHeight
import Mathlib.Order.Interval.Finset.Basic

/-!
# Small families of pointwise bounds for Menger spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.SelectionPrinciples.Miller

open CoverGames Cardinal Set

variable {X : Type u} [TopologicalSpace X]

private def grow (f : ℕ → ℕ) (n : ℕ) := max n ((Finset.range (n + 1)).sup f)

private theorem grow_ge (f : ℕ → ℕ) (n : ℕ) : n ≤ grow f n := le_max_left _ _

private theorem le_grow (f : ℕ → ℕ) (n : ℕ) : f n ≤ grow f n :=
  (Finset.le_sup (f := f) (Finset.mem_range.mpr (Nat.lt_succ_self n))).trans (le_max_right _ _)

private theorem grow_mono (f : ℕ → ℕ) : Monotone (grow f) :=
  fun _ _ h ↦ max_le_max h (Finset.sup_mono (Finset.range_mono (Nat.succ_le_succ h)))

private theorem grow_open {h : X → ℕ → ℕ} (ho : ∀ i, OpenSublevels (fun x ↦ h x i))
    (n : ℕ) : OpenSublevels fun x ↦ grow (h x) n := by
  intro m
  have he : {x | grow (h x) n ≤ m} =
      {_x : X | n ≤ m} ∩ ⋂ i ∈ Finset.range (n + 1), {x | h x i ≤ m} := by
    ext x
    simp only [grow, mem_ofPred_eq, max_le_iff, Finset.sup_le_iff, mem_inter_iff, mem_iInter]
  rw [he]
  exact isOpen_const.inter (isOpen_biInter_finset fun i _ ↦ ho i m)

private theorem const_open (i : ℕ) : OpenSublevels (fun _ : X ↦ i) :=
  fun _ ↦ isOpen_const

private theorem blocks (hw : Wins .point .fin .sequence X) (H : X → ℕ → ℕ)
    (ho : ∀ i, OpenSublevels fun x ↦ H x i) (hm : ∀ x, Monotone (H x))
    (hl : ∀ x n, n ≤ H x n) (f : ℕ → ℕ) :
    ∃ a : Set ℕ, (∀ x k, ∃ n ≥ k, Disjoint (Icc n (H x n)) a) ∧
      ∀ k, ∃ n ≥ k, Icc n (f n) ⊆ a := by
  let g := grow f
  have hgm : Monotone g := grow_mono _
  let T (x : X) (j : ℕ) := g (H x j) + 1
  have ht (x : X) : Monotone (T x) := fun _ _ h ↦ Nat.succ_le_succ (hgm (hm x h))
  have hto (j : ℕ) : OpenSublevels fun x ↦ T x j := by
    apply (ho j).eval (v := fun _ i ↦ g i + 1) (fun _ ↦ const_open _)
    exact fun _ _ _ h ↦ Nat.succ_le_succ (hgm h)
  let u (x : X) (n i : ℕ) := (T x)^[i] n
  have hs (x : X) (n i : ℕ) : u x n (i + 1) = T x (u x n i) :=
    Function.iterate_succ_apply' _ _ _
  have huo (n i : ℕ) : OpenSublevels fun x ↦ u x n i := by
    induction i with
    | zero => exact const_open n
    | succ i ih =>
      simp only [hs]
      exact ih.eval hto ht
  obtain ⟨s₀, hs₀⟩ := exists_larger_often hw (fun x n ↦ u x n (n + 1))
    (fun n ↦ huo n (n + 1))
  let s := grow s₀
  let a := ⋃ i, Icc (s i) (g (s i))
  refine ⟨a, fun x k ↦ ?_, fun k ↦ ⟨s k, grow_ge _ _,
    (Icc_subset_Icc_right (le_grow f (s k))).trans (subset_iUnion (fun i ↦ Icc (s i) (g (s i))) k)⟩⟩
  obtain ⟨n, hn, hsn⟩ := hs₀ x k
  by_contra! h
  have hu (i) : k ≤ u x n i := by
    induction i with
    | zero => exact hn
    | succ i ih =>
      rw [hs]
      exact ((ih.trans (hl x _)).trans (grow_ge f _)).trans (Nat.le_succ _)
  have hstep (i) : ∃ l, u x n i ≤ g (s l) ∧ s l ≤ H x (u x n i) := by
    obtain ⟨v, ⟨hv, hv'⟩, ha⟩ := not_disjoint_iff.mp (h _ (hu i))
    obtain ⟨l, h₁, h₂⟩ := mem_iUnion.mp ha
    exact ⟨l, hv.trans h₂, h₁.trans hv'⟩
  have hcross (i) : g (s i) < u x n (i + 1) := by
    induction i with
    | zero =>
      obtain ⟨l, -, hb⟩ := hstep 0
      rw [hs]
      exact Nat.lt_succ_of_le (hgm ((grow_mono s₀ (Nat.zero_le l)).trans hb))
    | succ i ih =>
      obtain ⟨l, he, hb⟩ := hstep (i + 1)
      have hil : i < l := lt_of_not_ge fun hli ↦
        ih.not_ge (he.trans (hgm (grow_mono s₀ hli)))
      rw [hs]
      exact Nat.lt_succ_of_le (hgm ((grow_mono s₀ hil).trans hb))
  exact (hcross n).not_ge ((le_of_lt hsn).trans ((le_grow s₀ n).trans (grow_ge f (s n))))

private theorem exists_shift {b : Set ℕ} (hb : b.Infinite) :
    ∃ t : ℕ → ℕ, Monotone t ∧ (∀ n, n ≤ t n) ∧ ∀ n, t n ∈ b := by
  classical
  have h (n : ℕ) : ∃ i, i ∈ b ∧ n ≤ i := by
    obtain ⟨i, hi, hni⟩ := hb.exists_gt n
    exact ⟨i, hi, hni.le⟩
  refine ⟨fun n ↦ Nat.find (h n), fun m n hmn ↦ ?_, fun n ↦ (Nat.find_spec (h n)).2,
    fun n ↦ (Nat.find_spec (h n)).1⟩
  exact Nat.find_min' (h m) ⟨(Nat.find_spec (h n)).1, hmn.trans (Nat.find_spec (h n)).2⟩

/-- Under the reaping and grouping assumptions, the heights of all points
of a Menger space are pointwise bounded by members of a family of size ≤ ℵ₁. -/
theorem exists_pointwise_bounds (hr : MillerReaping) (hg : MillerGrouping)
    (hw : Wins .point .fin .sequence X) (h : X → ℕ → ℕ)
    (ho : ∀ n, OpenSublevels fun x ↦ h x n) :
    ∃ F : Set (ℕ → ℕ), #F ≤ ℵ₁ ∧ ∀ x, ∃ f ∈ F, ∀ n, h x n ≤ f n := by
  obtain ⟨B, hB, hi, hR⟩ := hr
  choose t hm hl ht using fun b : B ↦ exists_shift (hi _ b.property)
  let H (b : B) (x : X) (n : ℕ) := grow (h x) (t b n)
  let D (b : B) := {a : Set ℕ | ∀ x k, ∃ n ≥ k, Disjoint (Icc n (H b x n)) a}
  have hD (d : Set (Set ℕ)) (hd : d ∈ range D) (f : ℕ → ℕ) :
      ∃ a ∈ d, ∀ k, ∃ n ≥ k, Icc n (f n) ⊆ a := by
    obtain ⟨b, rfl⟩ := hd
    exact blocks hw (H b) (fun i ↦ grow_open ho _)
      (fun x ↦ (grow_mono (h x)).comp (hm b)) (fun x n ↦ (hl b n).trans (grow_ge _ _)) f
  obtain ⟨c, hc, ha⟩ := hg (range D) (mk_range_le.trans hB) hD
  obtain ⟨r, -, hrl, hrc⟩ := exists_shift hc
  refine ⟨range (fun b ↦ r ∘ t b), mk_range_le.trans hB, fun x ↦ ?_⟩
  let good := {i | grow (h x) i < r i}
  obtain ⟨b, hb, hh⟩ := hR good
  let p : B := ⟨b, hb⟩
  rcases hh with hgood | hbad
  · refine ⟨_, mem_range_self p, fun n ↦ ?_⟩
    exact (le_grow (h x) n).trans ((grow_mono (h x) (hl p n)).trans
      (show grow (h x) (t p n) < r (t p n) from hgood (ht p n)).le)
  obtain ⟨a, hmiss, k, htail⟩ := ha _ (mem_range_self p)
  obtain ⟨n, hn, hdis⟩ := hmiss x k
  have hle := (hl p n).trans (hrl _)
  have hgt : H p x n < r (t p n) := by
    apply lt_of_not_ge
    intro hle'
    exact disjoint_left.mp hdis ⟨hle, hle'⟩ (htail _ (hrc _) (hn.trans hle))
  exact (disjoint_left.mp hbad (ht p n) hgt).elim

end TopologyByExample.SelectionPrinciples.Miller
