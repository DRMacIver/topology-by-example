/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UltrafilterRows.Topology
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Tactic.Linarith

/-!
# Small neighbourhoods for well-founded systems of rows

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterRows

noncomputable section

variable {X Y : Type*}

/-- Adjoin one limit point to compact pieces which eventually lie
inside each neighbourhood. -/
theorem compact_pieces [TopologicalSpace Y] {ι : Type*}
    (y : Y) (K : ι → Set Y) (hk : ∀ i, IsCompact (K i))
    (ht : ∀ V ∈ 𝓝 y, ∀ᶠ i in cofinite, K i ⊆ V) :
    IsCompact (insert y (⋃ i, K i)) := by
  classical
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hc (mem_insert _ _))
  let s := {i | ¬ K i ⊆ U j}
  have hs : s.Finite := ht _ ((ho j).mem_nhds hj)
  have hks : IsCompact (⋃ i ∈ s, K i) := hs.isCompact_biUnion fun i _ ↦ hk i
  have hsub : (⋃ i ∈ s, K i) ⊆ ⋃ i, U i := by
    exact (iUnion₂_subset fun i _ ↦ (subset_iUnion K i).trans (subset_insert _ _)).trans hc
  obtain ⟨t, ht⟩ := hks.elim_finite_subcover U ho hsub
  refine ⟨insert j t, ?_⟩
  rw [Finset.set_biUnion_insert]
  rintro x (rfl | hx)
  · exact Or.inl hj
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  by_cases h : K i ⊆ U j
  · exact Or.inl (h hi)
  exact Or.inr (ht (mem_iUnion₂.mpr ⟨i, h, hi⟩))

variable [MetricSpace Y] (f : X → ℕ × ℕ → X) (e : X → Y)

/-- The entries other than the point itself may only point backwards
in a well-founded relation. -/
def Earlier (f : X → ℕ × ℕ → X) : Prop :=
  WellFounded (fun y x ↦ y ≠ x ∧ ∃ p, f x p = y)

/-- The whole array at each point converges in the coordinate space. -/
def Approaches (f : X → ℕ × ℕ → X) (e : X → Y) : Prop :=
  ∀ x, Tendsto (e ∘ f x) cofinite (𝓝 (e x))

/-- Every open neighbourhood contains a countable open neighbourhood
with compact coordinate image. -/
theorem support (hw : Earlier f) (hi : Function.Injective e) (ht : Approaches f e)
    (x : X) {U : Set (Space f)} (hu : IsOpen U) (hx : (coord f).symm x ∈ U) :
    ∃ V : Set (Space f), IsOpen V ∧ (coord f).symm x ∈ V ∧ V ⊆ U ∧
      V.Countable ∧ IsCompact ((e ∘ coord f) '' V) := by
  classical
  induction x using WellFounded.induction hw generalizing U with
  | h x ih =>
    let a := (coord f).symm
    let c := e ∘ coord f
    have hc : Continuous c := continuous f e ht
    have piece (p : ℕ × ℕ) :
        ∃ W : Set (Space f), IsOpen W ∧ W ⊆ U ∧ W.Countable ∧ IsCompact (c '' W) ∧
          (a (f x p) ∈ U → f x p ≠ x → a (f x p) ∈ W) ∧
          c '' W ⊆ Metric.ball (e x) (2 * dist (e (f x p)) (e x)) := by
      let B := Metric.ball (e x) (2 * dist (e (f x p)) (e x))
      by_cases h : a (f x p) ∈ U ∧ f x p ≠ x
      · have hb : c (a (f x p)) ∈ B := by
          change dist (e (f x p)) (e x) < _
          linarith [dist_pos.mpr (hi.ne h.2)]
        obtain ⟨W, ho, ha, hs, hn, hk⟩ := ih (f x p) ⟨h.2, p, rfl⟩
          (hu.inter ((Metric.isOpen_ball (x := e x) (ε := 2 * dist (e (f x p)) (e x))).preimage hc))
          ⟨h.1, hb⟩
        exact ⟨W, ho, hs.trans inter_subset_left, hn, hk, fun _ _ ↦ ha,
          image_subset_iff.mpr (hs.trans inter_subset_right)⟩
      · exact ⟨∅, isOpen_empty, empty_subset _, countable_empty, by rw [image_empty]; exact
          isCompact_empty, fun ha hb ↦ (h ⟨ha, hb⟩).elim, by rw [image_empty]; exact empty_subset _⟩
    choose W ho hs hn hk ha hb using piece
    let V := insert (a x) (⋃ p, W p)
    have hv : IsOpen V := by
      apply (open_iff f _).mpr
      intro y hmem i
      rcases mem_insert_iff.mp hmem with heq | hy
      · subst y
        refine (((open_iff f _).mp hu _ hx i)).mono fun n h ↦ ?_
        by_cases he : f x (i, n) = x
        · exact Or.inl (congrArg a he)
        exact Or.inr (mem_iUnion.mpr ⟨(i, n), ha _ h he⟩)
      · obtain ⟨p, hp⟩ := mem_iUnion.mp hy
        exact ((open_iff f _).mp (ho p) _ hp i).mono fun n h ↦
          Or.inr (mem_iUnion.mpr ⟨p, h⟩)
    refine ⟨V, hv, mem_insert _ _, insert_subset hx (iUnion_subset hs),
      (countable_iUnion hn).insert _, ?_⟩
    change IsCompact (c '' insert (a x) (⋃ p, W p))
    rw [image_insert_eq, image_iUnion]
    refine compact_pieces _ _ hk fun O hO ↦ ?_
    obtain ⟨ε, hε, hsε⟩ := Metric.mem_nhds_iff.mp hO
    filter_upwards [Metric.tendsto_nhds.mp (ht x) (ε / 2) (by linarith)] with p hp
    change dist (e (f x p)) (e x) < ε / 2 at hp
    have hp' : 2 * dist (e (f x p)) (e x) ≤ ε := by linarith
    exact (hb p).trans ((Metric.ball_subset_ball hp').trans hsε)

end

end TopologyByExample.UltrafilterRows
