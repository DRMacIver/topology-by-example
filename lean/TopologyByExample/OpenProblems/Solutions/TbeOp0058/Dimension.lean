/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0058.Triple
public import TopologyByExample.OpenProblems.Solutions.TbeOp0058.OrderTwo
public import Mathlib.Topology.ShrinkingLemma

/-!
# Arbitrarily fine closed covers of a dendroid with no triple intersections

Remove each triple intersection in turn, shrinking the three sets over the
closed part left uncovered by all other members. A final shrinking gives a
closed cover whose interiors still cover the space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Metric
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058

variable {X ι : Type} [MetricSpace X] {u : ι → Set X}

private theorem remove_triple (hX : IsDendroid X) (hu : ∀ i, IsOpen (u i))
    (hcov : ∀ x, ∃ i, x ∈ u i) {a b c : ι} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    ∃ v : ι → Set X, (∀ i, IsOpen (v i)) ∧ (∀ i, v i ⊆ u i) ∧
      (∀ x, ∃ i, x ∈ v i) ∧ ∀ x ∈ v a, x ∈ v b → x ∉ v c := by
  classical
  let Z := (⋃ i ∈ ({a, b, c} : Set ι)ᶜ, u i)ᶜ
  have hz : IsClosed Z := (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hu i).isClosed_compl
  have hsub : Z ⊆ u a ∪ u b ∪ u c := by
    intro x hx
    obtain ⟨i, hi⟩ := hcov x
    have : i ∈ ({a, b, c} : Set ι) := by
      by_contra hn
      exact hx (mem_iUnion₂.mpr ⟨i, hn, hi⟩)
    simp only [mem_insert_iff, mem_singleton_iff] at this
    rcases this with rfl | rfl | rfl
    · exact .inl (.inl hi)
    · exact .inl (.inr hi)
    · exact .inr hi
  obtain ⟨A, B, C, hA, hB, hC, ha, hb, hc, hcov', hdis⟩ :=
    shrink_triple hX (hu a) (hu b) (hu c) hz hsub
  let v (i : ι) := if i = a then A else if i = b then B else if i = c then C else u i
  have va : v a = A := by simp [v]
  have vb : v b = B := by simp [v, hab.symm]
  have vc : v c = C := by simp [v, hac.symm, hbc.symm]
  refine ⟨v, ?_, ?_, ?_, by rw [va, vb, vc]; exact hdis⟩
  · intro i
    dsimp [v]
    split_ifs <;> first | assumption | exact hu i
  · intro i
    dsimp [v]
    split_ifs with hi hi' hi''
    · exact hi.symm ▸ ha
    · exact hi'.symm ▸ hb
    · exact hi''.symm ▸ hc
    · exact Subset.rfl
  · intro x
    by_cases hx : x ∈ Z
    · rcases hcov' hx with (hx | hx) | hx
      · exact ⟨a, va.symm ▸ hx⟩
      · exact ⟨b, vb.symm ▸ hx⟩
      · exact ⟨c, vc.symm ▸ hx⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (not_not.mp hx)
    simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or] at hi
    exact ⟨i, by simpa [v, hi.1, hi.2.1, hi.2.2] using hxi⟩

private theorem remove_triples (hX : IsDendroid X) (hu : ∀ i, IsOpen (u i))
    (hcov : ∀ x, ∃ i, x ∈ u i) (s : Finset (ι × ι × ι)) :
    ∃ v : ι → Set X, (∀ i, IsOpen (v i)) ∧ (∀ i, v i ⊆ u i) ∧ (∀ x, ∃ i, x ∈ v i) ∧
      ∀ t ∈ s, ∀ x, x ∈ v t.1 → x ∈ v t.2.1 → x ∈ v t.2.2 →
        t.1 ≠ t.2.1 → t.1 ≠ t.2.2 → t.2.1 = t.2.2 := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨u, hu, fun _ ↦ Subset.rfl, hcov, by simp⟩
  | @insert t s _ ih =>
    obtain ⟨v, hv, hs, hc, horder⟩ := ih
    by_cases h : t.1 ≠ t.2.1 ∧ t.1 ≠ t.2.2 ∧ t.2.1 ≠ t.2.2
    · obtain ⟨w, hw, hwv, hwc, hd⟩ := remove_triple hX hv hc h.1 h.2.1 h.2.2
      refine ⟨w, hw, fun i ↦ (hwv i).trans (hs i), hwc, ?_⟩
      intro r hr x hx hy hz
      rcases Finset.mem_insert.mp hr with rfl | hr
      · exact (hd x hx hy hz).elim
      exact horder r hr x (hwv _ hx) (hwv _ hy) (hwv _ hz)
    · refine ⟨v, hv, hs, hc, ?_⟩
      intro r hr x hx hy hz
      rcases Finset.mem_insert.mp hr with rfl | hr
      · intro hab hac
        exact by_contra (fun hbc ↦ h ⟨hab, hac, hbc⟩)
      exact horder r hr x hx hy hz

/-- Every finite open cover of a dendroid has a pointwise shrinking of
multiplicity at most two. -/
theorem shrink_orderTwo [Finite ι] (hX : IsDendroid X) (hu : ∀ i, IsOpen (u i))
    (hcov : ∀ x, ∃ i, x ∈ u i) :
    ∃ v : ι → Set X, (∀ i, IsOpen (v i)) ∧ (∀ i, v i ⊆ u i) ∧
      (∀ x, ∃ i, x ∈ v i) ∧ OrderTwo v := by
  let : Fintype ι := Fintype.ofFinite ι
  obtain ⟨v, hv, hs, hc, horder⟩ := remove_triples hX hu hcov Finset.univ
  exact ⟨v, hv, hs, hc, fun x a b c ↦ horder (a, b, c) (Finset.mem_univ _) x⟩

/-- Dendroids have arbitrarily fine finite closed covers of multiplicity
at most two with interiors covering the space. -/
theorem fine_orderTwo (hX : IsDendroid X) {δ : ℝ} (hδ : 0 < δ) :
    ∃ (ι : Type) (_ : Finite ι) (F : ι → Set X), (∀ i, IsClosed (F i)) ∧
      (∀ x, ∃ i, x ∈ interior (F i)) ∧ (∀ i, ∀ x ∈ F i, ∀ y ∈ F i, dist x y < δ) ∧
      OrderTwo F := by
  let : CompactSpace X := hX.1.1.2.1
  obtain ⟨s, hsub⟩ := isCompact_univ.elim_finite_subcover (fun x : X ↦ ball x (δ / 3))
    (fun _ ↦ isOpen_ball) (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_ball_self (by positivity)⟩)
  let u (i : s) := ball i.val (δ / 3)
  have hcov : ∀ x, ∃ i, x ∈ u i := by
    intro x
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hsub (mem_univ x))
    exact ⟨⟨i, hi⟩, hxi⟩
  obtain ⟨v, hv, hs, hc, horder⟩ := shrink_orderTwo hX (fun _ ↦ isOpen_ball) hcov
  obtain ⟨w, hw, hwo, hwv⟩ := exists_iUnion_eq_closure_subset hv (fun _ ↦ toFinite _)
    (eq_univ_of_forall fun x ↦ mem_iUnion.mpr (hc x))
  refine ⟨s, inferInstance, fun i ↦ closure (w i), fun _ ↦ isClosed_closure, ?_, ?_, ?_⟩
  · intro x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, w i by rw [hw]; trivial)
    exact ⟨i, (hwo i).subset_interior_closure hi⟩
  · intro i x hx y hy
    have hx' : dist x i.val < δ / 3 := hs i (hwv i hx)
    have hy' : dist y i.val < δ / 3 := hs i (hwv i hy)
    linarith [dist_triangle_right x y i.val]
  · intro x i j k hi hj hk
    exact horder x i j k (hwv i hi) (hwv j hj) (hwv k hk)

end TopologyByExample.OpenProblems.Solutions.TbeOp0058
