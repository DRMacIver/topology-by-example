/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCovers
public import Mathlib.Analysis.Real.Cardinality

/-!
# Finite sets of signed labels with ranks

A neighbourhood permits adding labels at later ranks, while forbidding
finitely many real numbers on the positive side. The sets of points
with ranks bounded by a fixed number are closed discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.SignedRanks

/-- A real may occur on at most one of the two sides. -/
@[ext]
structure Space where
  /-- The ranks and real labels on the positive side. -/
  pos : Set (ℕ × ℝ)
  /-- The ranks and real labels on the negative side. -/
  neg : Set (ℕ × ℝ)
  fp : pos.Finite
  fn : neg.Finite
  sep : Disjoint (Prod.snd '' pos) (Prod.snd '' neg)

/-- Positive labels, without ranks. -/
def Space.labels (x : Space) : Set ℝ := Prod.snd '' x.pos

/-- The point with no labels. -/
def root : Space := ⟨∅, ∅, finite_empty, finite_empty, by simp⟩

instance : Nonempty Space := ⟨root⟩

/-- The extension cone allowing new entries only beyond rank n. -/
def cone (x : Space) (n : ℕ) : Set Space :=
  {y | x.pos ⊆ y.pos ∧ x.neg ⊆ y.neg ∧
    (∀ a ∈ y.pos, a.1 ≤ n → a ∈ x.pos) ∧
    (∀ a ∈ y.neg, a.1 ≤ n → a ∈ x.neg)}

/-- The additional requirement that certain positive labels be avoided. -/
def basic (x : Space) (n : ℕ) (E : Set ℝ) : Set Space :=
  {y ∈ cone x n | Disjoint E y.labels}

theorem mem_cone (x : Space) (n : ℕ) : x ∈ cone x n :=
  ⟨subset_rfl, subset_rfl, fun _ h _ ↦ h, fun _ h _ ↦ h⟩

theorem cone_mono {x : Space} {n m : ℕ} (h : n ≤ m) : cone x m ⊆ cone x n :=
  fun _ hy ↦ ⟨hy.1, hy.2.1, fun a ha hl ↦ hy.2.2.1 a ha (hl.trans h),
    fun a ha hl ↦ hy.2.2.2 a ha (hl.trans h)⟩

theorem cone_trans {x y : Space} {n : ℕ} (h : y ∈ cone x n) : cone y n ⊆ cone x n :=
  fun _ hz ↦ ⟨h.1.trans hz.1, h.2.1.trans hz.2.1,
    fun a ha hl ↦ h.2.2.1 a (hz.2.2.1 a ha hl) hl,
    fun a ha hl ↦ h.2.2.2 a (hz.2.2.2 a ha hl) hl⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ (n : ℕ) (E : Set ℝ), E.Finite ∧ Disjoint E x.labels ∧ basic x n E ⊆ U
  isOpen_univ x _ := ⟨0, ∅, finite_empty, (by simp), subset_univ _⟩
  isOpen_inter A B ha hb x hx := by
    obtain ⟨n, E, hE, he, hu⟩ := ha x hx.1
    obtain ⟨m, F, hF, hf, hv⟩ := hb x hx.2
    refine ⟨max n m, E ∪ F, hE.union hF, disjoint_union_left.mpr ⟨he, hf⟩, ?_⟩
    rintro y ⟨hy, hd⟩
    exact ⟨hu ⟨cone_mono (le_max_left _ _) hy, (disjoint_union_left.mp hd).1⟩,
      hv ⟨cone_mono (le_max_right _ _) hy, (disjoint_union_left.mp hd).2⟩⟩
  isOpen_sUnion C h x hx := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    obtain ⟨n, E, hE, he, hv⟩ := h _ hu x hx
    exact ⟨n, E, hE, he, hv.trans (subset_sUnion_of_mem hu)⟩

theorem open_basic (x : Space) (n : ℕ) {E : Set ℝ} (he : E.Finite) : IsOpen (basic x n E) :=
  fun _ hy ↦ ⟨n, E, he, hy.2, fun _ hz ↦ ⟨cone_trans hy.1 hz.1, hz.2⟩⟩

theorem open_cone (x : Space) (n : ℕ) : IsOpen (cone x n) :=
  fun _ hy ↦ ⟨n, ∅, finite_empty, (by simp), fun _ hz ↦ cone_trans hy hz.1⟩

/-- All ranks bounded by n. -/
def level (n : ℕ) : Set Space :=
  {x | ∀ a ∈ x.pos ∪ x.neg, a.1 ≤ n}

theorem bounded (x : Space) : ∃ n, x ∈ level n := by
  obtain ⟨n, hn⟩ := ((x.fp.union x.fn).image Prod.fst).bddAbove
  exact ⟨n, fun _ h ↦ hn (mem_image_of_mem _ h)⟩

theorem eq_of_bounded {x y : Space} {n : ℕ} (hy : y ∈ level n)
    (h : y ∈ cone x n) : y = x :=
  Space.ext
    (Subset.antisymm (fun a ha ↦ h.2.2.1 a ha (hy _ (.inl ha))) h.1)
    (Subset.antisymm (fun a ha ↦ h.2.2.2 a ha (hy _ (.inr ha))) h.2.1)

/-- Each point has a neighbourhood meeting a given bounded level
only at that point, if at all. -/
theorem sigmaClosedDiscrete : SigmaClosedDiscreteSpace Space := by
  refine ⟨⟨level, eq_univ_of_forall fun x ↦ mem_iUnion.mpr (bounded x), fun n ↦ ⟨?_, ?_⟩⟩⟩
  · refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)
    exact Filter.mem_of_superset ((open_cone x n).mem_nhds (mem_cone _ _))
      fun y hy h ↦ hx (eq_of_bounded h hy ▸ h)
  · refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
      ⟨_, open_cone x n, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨mem_cone _ _, hx⟩)⟩
    exact fun _ hy ↦ eq_of_bounded hy.2 hy.1

end TopologyByExample.SignedRanks
