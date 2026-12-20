/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.Theorems.TinyBundle010

/-!
# Three formulations of the bounded square question

The union of two bounded sets on the coordinate axes is bounded, and its square
projects onto a set containing their product. To change from functional to feeble
boundedness we use locally finite sums as in the library's pseudocompactness proof.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.ParatopologicalBoundedProducts

open Set Topology QagtPartQ1 RecentProgress3Part2

/-- The product question reduces to a square by placing the two sets on the axes. -/
theorem binary_iff :
    ArhangelskiiTkachenkoGroups2.BinaryProductBoundedSetsParatopologicalGroups ↔
      SanchisParatopGroupSquareBoundedSubset := by
  constructor
  · intro h G _ _ A ht hg ha
    exact h G G A A hg ht ha hg ht ha
  intro h G H _ _ _ _ A B hg ht ha hh hs hb
  let U : Set (G × H) := ((fun x : G ↦ (x, 1)) '' A) ∪ ((fun y : H ↦ (1, y)) '' B)
  have hu : IsBoundedSubset U := by
    intro f
    obtain ⟨M, hm⟩ := ha ⟨fun x ↦ f (x, 1), f.continuous.comp
      (continuous_id.prodMk continuous_const)⟩
    obtain ⟨N, hn⟩ := hb ⟨fun y ↦ f (1, y), f.continuous.comp
      (continuous_const.prodMk continuous_id)⟩
    refine ⟨max M N, ?_⟩
    rintro _ (⟨x, hx, rfl⟩ | ⟨y, hy, rfl⟩)
    · exact (hm x hx).trans (le_max_left ..)
    · exact (hn y hy).trans (le_max_right ..)
  let : ContinuousMul G := ⟨hg⟩
  let : ContinuousMul H := ⟨hh⟩
  intro f
  obtain ⟨M, hm⟩ := h _ U inferInstance continuous_mul hu
    ⟨fun p ↦ f (p.1.1, p.2.2), f.continuous.comp
      (continuous_fst.fst.prodMk continuous_snd.snd)⟩
  refine ⟨M, ?_⟩
  rintro ⟨x, y⟩ ⟨hx, hy⟩
  exact hm ((x, 1), (1, y)) ⟨Or.inl ⟨x, hx, rfl⟩, Or.inr ⟨y, hy, rfl⟩⟩

/-- Functional boundedness and feeble boundedness agree in completely regular spaces. -/
theorem feeble_iff {X : Type} [TopologicalSpace X] [CompletelyRegularSpace X] (B : Set X) :
    IsFeeblyBounded B ↔ IsBoundedSubset B := by
  classical
  constructor
  · intro h f
    let U (n : ℕ) := {x : X | (n : ℝ) < |f x|}
    have ho (n : ℕ) : IsOpen (U n) := isOpen_lt continuous_const f.continuous.abs
    have hl : LocallyFinite U := by
      intro x
      obtain ⟨m, hm⟩ := exists_nat_gt |f x|
      refine ⟨{z | |f z| < (m : ℝ)},
        (isOpen_lt f.continuous.abs continuous_const).mem_nhds hm, (finite_Iio m).subset ?_⟩
      rintro n ⟨z, hz, hz'⟩
      have hnm : (n : ℝ) < m := lt_trans hz hz'
      exact Nat.cast_lt.mp hnm
    by_contra hn
    push Not at hn
    apply infinite_univ (α := ℕ)
    apply (h _ U ho hl).subset
    intro n _
    obtain ⟨x, hx, hy⟩ := hn n
    exact ⟨x, hx, hy⟩
  intro h ι U ho hU
  by_contra hi
  let e := Set.Infinite.natEmbedding _ hi
  have hne (n : ℕ) : (B ∩ U (e n)).Nonempty := (e n).property
  choose x hx using hne
  have hex (n : ℕ) := CompletelyRegularSpace.completely_regular_isOpen (x n) (U (e n))
    (ho _) (hx n).2
  choose g hg hgx hgone using hex
  let f : ℕ → X → ℝ := fun n z ↦ (n : ℝ) * (1 - (g n z : ℝ))
  have hf : ∀ n, Continuous (f n) := fun n ↦
    continuous_const.mul (continuous_const.sub (continuous_subtypeVal.comp (hg n)))
  have hnonneg (n : ℕ) (z : X) : 0 ≤ f n z :=
    mul_nonneg (Nat.cast_nonneg n) (sub_nonneg.2 (g n z).property.2)
  have hsupport (n : ℕ) : Function.support (f n) ⊆ U (e n) := by
    intro z hz
    by_contra hn
    have he := hgone n hn
    apply hz
    simp [f, he]
  have hlf : LocallyFinite (fun n ↦ Function.support (f n)) :=
    (hU.comp_injective (Subtype.val_injective.comp e.injective)).subset hsupport
  let F : C(X, ℝ) := ⟨fun z ↦ ∑ᶠ n, f n z, continuous_finsum hf hlf⟩
  obtain ⟨M, hM⟩ := h F
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hle : f n (x n) ≤ F (x n) :=
    single_le_finsum n (hlf.point_finite (x n)) (fun k ↦ hnonneg k (x n))
  have heq : f n (x n) = n := by simp [f, hgx]
  rw [heq] at hle
  exact hn.not_ge (hle.trans ((le_abs_self _).trans (hM _ (hx n).1)))

/-- The feebly bounded product question is the same bounded square question. -/
theorem feeble_product_iff :
    TkachenkoProductFeeblyBoundedTychonoffParatopGroups ↔
      SanchisParatopGroupSquareBoundedSubset := by
  rw [← binary_iff]
  constructor
  · intro h G H _ _ _ _ A B hg ht ha hh hs hb
    exact (feeble_iff _).mp (h G H A B hg ht hh hs ((feeble_iff _).mpr ha)
      ((feeble_iff _).mpr hb))
  intro h G H _ _ _ _ A B hg ht hh hs ha hb
  exact (feeble_iff _).mpr (h G H A B hg ht ((feeble_iff _).mp ha) hh hs
    ((feeble_iff _).mp hb))

end TopologyByExample.OpenProblems.Resolved.ParatopologicalBoundedProducts
