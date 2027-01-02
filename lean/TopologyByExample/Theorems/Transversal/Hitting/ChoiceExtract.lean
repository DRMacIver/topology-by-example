/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.Choices
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Extracting forbidden choices from converging rows

After deleting finitely many points from each row, each point belongs to
only finitely many rows. A neighbourhood gives a family of partial functions,
each choosing at most one missed point per row. Evading all these functions
is equivalent to convergence of the union of the chosen sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha.RowGraphs

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X}

/-- Enumerate a cofinite part of each row, keeping each point in only finitely many rows. -/
private theorem enumerate_rows (hs : Rows x s) :
    ∃ e : ℕ → ℕ → X, (∀ n, Injective (e n)) ∧ (∀ n, range (e n) ⊆ s n) ∧
      (∀ n, (s n \ range (e n)).Finite) ∧ (∀ y, {n | y ∈ range (e n)}.Finite) := by
  obtain ⟨code, hi⟩ := countable_iff_exists_injOn.mp (countable_iUnion fun n ↦ (hs n).1)
  let t (n : ℕ) := {y ∈ s n | n ≤ code y}
  have sub (n : ℕ) : t n ⊆ s n := fun _ hy ↦ hy.1
  have fin (n : ℕ) : (s n \ t n).Finite := by
    refine (finite_Iio n).of_injOn ?_ (hi.mono (sdiff_subset.trans (subset_iUnion s n)))
    exact fun _ hy ↦ lt_of_not_ge fun h ↦ hy.2 ⟨hy.1, h⟩
  have ex (n : ℕ) : ∃ g : ℕ → X, Injective g ∧ range g = t n := by
    have : Countable (t n) := ((hs n).1.mono (sub n)).to_subtype
    have : Infinite (t n) :=
      ((hs n).2.1.inter_of_finite_sdiff (fin n)).mono inter_subset_right |>.to_subtype
    obtain ⟨g⟩ : Nonempty (ℕ ≃ t n) := nonempty_equiv_of_countable
    exact ⟨Subtype.val ∘ g, Subtype.val_injective.comp g.injective, by
      rw [g.surjective.range_comp, Subtype.range_coe]⟩
  choose e he hr using ex
  refine ⟨e, he, fun n ↦ (hr n).symm ▸ sub n, fun n ↦ (hr n).symm ▸ fin n, fun y ↦ ?_⟩
  exact (finite_Iic (code y)).subset fun n hn ↦ (show y ∈ t n from hr n ▸ hn).2

/-- Partial functions selecting only points outside a common neighbourhood. -/
private def missed (x : X) (e : ℕ → ℕ → X) : Set (ℕ → ℕ) :=
  {f | ∃ U ∈ 𝓝 x, ∀ n k, f n = k + 1 → e n k ∉ U}

/-- Finitely many exceptional rows contribute only finitely many exceptional points,
and conversely by the finite incidence condition. -/
private theorem evades_missed (hs : Rows x s) {e : ℕ → ℕ → X}
    (sub : ∀ n, range (e n) ⊆ s n) (inc : ∀ y, {n | y ∈ range (e n)}.Finite)
    (S : ℕ → Set ℕ) :
    Evades (missed x e) S ↔ Converges x (⋃ n, e n '' S n) := by
  constructor
  · intro h U hu
    let D := {n | ∃ k ∈ S n, e n k ∉ U}
    choose! k hk using fun n (hn : n ∈ D) ↦ hn
    let f := D.indicator fun n ↦ k n + 1
    have hf : f ∈ missed x e := by
      refine ⟨U, hu, fun n i hi ↦ ?_⟩
      by_cases hn : n ∈ D
      · rw [show f n = k n + 1 from indicator_of_mem hn _] at hi
        exact Nat.succ.inj hi ▸ (hk n hn).2
      rw [show f n = 0 from indicator_of_notMem hn _] at hi
      exact (Nat.succ_ne_zero i hi.symm).elim
    have hd : D.Finite :=
      (h f hf).subset fun n hn ↦ ⟨k n, (hk n hn).1, indicator_of_mem hn _⟩
    refine (hd.biUnion (t := fun n ↦ s n \ U) fun n _ ↦ (hs n).2.2 U hu).subset ?_
    rintro y ⟨hy, hyu⟩
    obtain ⟨n, k, hk, rfl⟩ := mem_iUnion.mp hy
    exact mem_iUnion₂.mpr ⟨n, ⟨k, hk, hyu⟩, sub n (mem_range_self k), hyu⟩
  rintro ha f ⟨U, hu, hf⟩
  refine ((ha U hu).biUnion (t := fun y ↦ {n | y ∈ range (e n)}) fun y _ ↦ inc y).subset ?_
  rintro n ⟨k, hk, he⟩
  exact mem_iUnion₂.mpr ⟨e n k, ⟨mem_iUnion.mpr ⟨n, mem_image_of_mem _ hk⟩, hf n k he⟩,
    mem_range_self k⟩

/-- Every array, allowing overlaps, admits a presentation with the same cofinite
and infinite capture ideals. Deleting finitely many points per row may lose hits. -/
theorem extract (hs : Rows x s) :
    ∃ (F : Set (ℕ → ℕ)) (T' : Set (Set ℕ)), T' ⊆ rowIdeal .hit x s ∧
      Presents F (rowIdeal .cofinite x s) (rowIdeal .infinite x s) T' := by
  obtain ⟨e, hi, sub, fin, inc⟩ := enumerate_rows hs
  have le (q : Portion) : permits q (missed x e) ⊆ rowIdeal q x s := by
    rintro E ⟨S, hS, ht⟩
    refine ⟨_, (evades_missed hs sub inc S).mp hS, fun n hn ↦ ?_⟩
    apply Portion.Takes.mono _ (subset_iUnion (fun i ↦ e i '' S i) n)
    have h := ht n hn
    have hsub : e n '' S n ⊆ s n := (image_subset_range _ _).trans (sub n)
    cases q <;> simp only [Portion.Takes, univ_inter, inter_eq_self_of_subset_right hsub] at h ⊢
    · have hf := h.image (e n)
      rw [image_sdiff (hi n), image_univ] at hf
      exact ((fin n).union hf).subset (sdiff_triangle ..)
    · exact h.image (hi n).injOn
    · exact h.image _
  have pull {A : Set X} (ha : Converges x A) : Evades (missed x e) (fun n ↦ e n ⁻¹' A) :=
    (evades_missed hs sub inc _).mpr (ha.subset (iUnion_subset fun _ ↦ image_preimage_subset _ _))
  refine ⟨_, _, le .hit, Subset.antisymm (le .cofinite) ?_, Subset.antisymm (le .infinite) ?_,
    rfl⟩
  · rintro E ⟨A, ha, ht⟩
    refine ⟨_, pull ha, fun n hn ↦ ?_⟩
    have hf : (s n \ A).Finite := ht n hn
    exact (hf.preimage (hi n).injOn).subset fun k hk ↦ ⟨sub n (mem_range_self k), hk.2⟩
  rintro E ⟨A, ha, ht⟩
  refine ⟨_, pull ha, fun n hn ↦ ?_⟩
  have h : (s n ∩ A).Infinite := ht n hn
  rw [Portion.Takes, univ_inter]
  apply Set.Infinite.preimage'
  refine (h.sdiff (fin n)).mono ?_
  rintro y ⟨⟨hy, hyA⟩, hn⟩
  exact ⟨hyA, by_contra fun h' ↦ hn ⟨hy, h'⟩⟩

end TopologyByExample.Alpha.RowGraphs
