/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.CpDevelopable
public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
public import TopologyByExample.Theorems.VolterraSpaces
public import Mathlib.Analysis.Real.Cardinality

/-!
# Finite positive and countable negative labels

A point can record countably many exclusions on its negative side. Its own
neighbourhood base requires only finitely many further exclusions at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SignedExtensions

/-- A partial assignment of signs to real numbers. -/
structure Space where
  /-- Positively labelled numbers. -/
  pos : Set ℝ
  /-- Negatively labelled numbers. -/
  neg : Set ℝ
  /-- Only finitely many numbers are positive. -/
  fp : pos.Finite
  /-- Only countably many numbers are negative. -/
  cn : neg.Countable
  /-- Each labelled number has only one sign. -/
  sep : Disjoint neg pos

/-- The empty assignment. -/
def root : Space := ⟨∅, ∅, finite_empty, countable_empty, by simp⟩

instance : Nontrivial Space := by
  let z : Space := ⟨{0}, ∅, finite_singleton _, countable_empty, by simp⟩
  exact ⟨root, z, fun he ↦ (singleton_nonempty (0 : ℝ)).ne_empty (congrArg Space.pos he.symm)⟩

/-- Extend both signs and refrain from putting any label of E on the positive side. -/
def basic (x : Space) (E : Set ℝ) : Set Space :=
  {y | x.pos ⊆ y.pos ∧ x.neg ⊆ y.neg ∧ Disjoint E y.pos}

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ E : Set ℝ, E.Finite ∧ Disjoint E x.pos ∧ basic x E ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨∅, finite_empty, by simp, subset_univ _⟩
  isOpen_inter U V hu hv x hx := by
    obtain ⟨E, he, he', hs⟩ := hu x hx.1
    obtain ⟨F, hf, hf', ht⟩ := hv x hx.2
    refine ⟨E ∪ F, he.union hf, disjoint_union_left.mpr ⟨he', hf'⟩, ?_⟩
    rintro y ⟨hp, hn, hd⟩
    exact ⟨hs ⟨hp, hn, (disjoint_union_left.mp hd).1⟩,
      ht ⟨hp, hn, (disjoint_union_left.mp hd).2⟩⟩
  isOpen_sUnion S h x hx := by
    obtain ⟨U, hu, hxU⟩ := hx
    obtain ⟨E, he, hd, hs⟩ := h U hu x hxU
    exact ⟨E, he, hd, hs.trans (subset_sUnion_of_mem hu)⟩

/-- Basic sets with finitely many exclusions are open. -/
theorem open_basic (x : Space) {E : Set ℝ} (he : E.Finite) : IsOpen (basic x E) := by
  rintro y ⟨hp, hn, hd⟩
  exact ⟨E, he, hd, fun z hz ↦ ⟨hp.trans hz.1, hn.trans hz.2.1, hz.2.2⟩⟩

/-- The negative labels can simultaneously record all exclusions in a Gδ. -/
theorem almostP : AlmostPSpace Space := by
  intro A ha hn
  obtain ⟨U, ho, rfl⟩ := ha.eq_iInter_nat
  obtain ⟨x, hx⟩ := hn
  choose E he hd hs using fun n ↦ ho n x (mem_iInter.mp hx n)
  let z : Space := ⟨x.pos, x.neg ∪ ⋃ n, E n, x.fp,
    x.cn.union (countable_iUnion fun n ↦ (he n).countable),
    disjoint_union_left.mpr ⟨x.sep, disjoint_iUnion_left.mpr hd⟩⟩
  refine ⟨z, interior_maximal ?_ (open_basic z finite_empty) ⟨Subset.rfl, Subset.rfl, by simp⟩⟩
  rintro y ⟨hp, hn, -⟩
  refine mem_iInter.mpr fun n ↦ hs n ⟨hp, subset_union_left.trans hn, ?_⟩
  exact y.sep.mono_left (((subset_iUnion E n).trans subset_union_right).trans hn)

/-- Forbid all new positive labels used by earlier selections. -/
theorem strict : StrictlyFrechetUrysohn Space := by
  intro A x h
  let D := {E : Set ℝ // E.Finite ∧ Disjoint E x.pos}
  choose y hy ha using fun n (E : D) ↦ mem_closure_iff.mp (h n) _
    (open_basic x E.property.1) ⟨Subset.rfl, Subset.rfl, E.property.2⟩
  let next (n : ℕ) (E : D) : D :=
    ⟨E.val ∪ ((y n E).pos \ x.pos), E.property.1.union (y n E).fp.sdiff,
      disjoint_union_left.mpr ⟨E.property.2, disjoint_sdiff_left⟩⟩
  let avoid : ℕ → D := Nat.rec ⟨∅, finite_empty, by simp⟩ next
  have hm : Monotone (fun n ↦ (avoid n).val) :=
    monotone_nat_of_le_succ fun _ ↦ subset_union_left
  let a (n : ℕ) := y n (avoid n)
  refine ⟨a, fun n ↦ ha _ _, tendsto_nhds.mpr ?_⟩
  intro U hu hx
  obtain ⟨E, hE, hd, hs⟩ := hu x hx
  have omit_label (r : ℝ) (hr : r ∈ E) : ∀ᶠ n in atTop, r ∉ (a n).pos := by
    by_cases hb : ∃ i, r ∈ (a i).pos
    · obtain ⟨i, hi⟩ := hb
      have hr' : r ∈ (avoid (i+1)).val :=
        Or.inr ⟨hi, disjoint_left.mp hd hr⟩
      exact (eventually_ge_atTop (i+1)).mono fun n hn ↦
        disjoint_left.mp (hy n (avoid n)).2.2 (hm hn hr')
    exact Eventually.of_forall (not_exists.mp hb)
  filter_upwards [(eventually_all_finite hE).mpr omit_label] with n he
  exact hs ⟨(hy n (avoid n)).1, (hy n (avoid n)).2.1, disjoint_left.mpr fun _ h ↦ he _ h⟩

/-- Every countable family of nonempty open sets permits some common positive label. -/
theorem not_countablePiCharacter : ¬ CountablePiCharacter Space := by
  intro h
  obtain ⟨B, hb, hc⟩ := h.out root
  choose x hx using fun U : B ↦ (hb.1 U U.property).2
  choose E he hd hs using fun U : B ↦ (hb.1 U U.property).1 _ (hx U)
  have := hc.to_subtype
  obtain ⟨r, hr⟩ := (ne_univ_iff_exists_notMem _).mp
    (show (⋃ U : B, (x U).neg ∪ E U) ≠ univ from fun heq ↦
      not_countable_univ (heq ▸ countable_iUnion fun U ↦ (x U).cn.union (he U).countable))
  obtain ⟨U, hu, hsub⟩ := hb.2 _ (open_basic root (finite_singleton r))
    ⟨Subset.rfl, Subset.rfl, by simp [root]⟩
  let V : B := ⟨U, hu⟩
  have hn : r ∉ (x V).neg := fun h ↦ hr (mem_iUnion.mpr ⟨V, .inl h⟩)
  have hf : r ∉ E V := fun h ↦ hr (mem_iUnion.mpr ⟨V, .inr h⟩)
  let z : Space := ⟨insert r (x V).pos, (x V).neg, (x V).fp.insert r, (x V).cn,
    disjoint_insert_right.mpr ⟨hn, (x V).sep⟩⟩
  have hz : z ∈ U := hs V ⟨subset_insert _ _, Subset.rfl, disjoint_insert_right.mpr ⟨hf, hd V⟩⟩
  exact disjoint_left.mp (hsub hz).2.2 (mem_singleton _) (mem_insert _ _)

end TopologyByExample.SignedExtensions
