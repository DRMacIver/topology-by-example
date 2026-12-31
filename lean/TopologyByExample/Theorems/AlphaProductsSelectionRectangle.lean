/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsSelectionCovers
import all TopologyByExample.Theorems.TinyBundle030

/-!
# A continuity criterion for semitopological groups

Choose translations approaching the identity through the neighbourhood
covers and test them at the previously chosen points. The obstruction
to finding an open rectangle would give a triangular array with conflicting
cluster values. Together with the density theorem for neighbourhood
assignments this supplies the hypotheses of Reznichenko's criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Pointwise

namespace TopologyByExample.Alpha.SemitopologicalGroups

open SeparateContinuity

variable {G : Type*} [TopologicalSpace G] [Group G] [SeparatelyContinuousMul G]

/-- Each nonempty open set contains the product of an open neighbourhood
of the identity and a nonempty open set. -/
theorem ClusterCovers.rectangle [RegularSpace G] (h : ClusterCovers G)
    (A : Set G) (ha : IsOpen A) (hn : A.Nonempty) :
    ∃ W V : Set G, IsOpen W ∧ W.Nonempty ∧ W ⊆ A ∧ IsOpen V ∧ (1 : G) ∈ V ∧ V * W ⊆ A := by
  classical
  obtain ⟨D, hd, U, hu, hc⟩ := h
  obtain ⟨B, hb, hnb, hba⟩ := exists_open_nonempty_closure_subset ha hn
  obtain ⟨C, hc', hnc, hcb⟩ := exists_open_nonempty_closure_subset hb hnb
  by_contra bad
  have fail (W V : Set G) (hw : IsOpen W) (hw' : W.Nonempty) (hwc : W ⊆ C)
      (hv : IsOpen V) (hv' : (1 : G) ∈ V) :
      ∃ a ∈ V, a ∈ D ∧ ∃ b ∈ W, b ∈ D ∧ a * b ∉ closure B := by
    have hfail : ¬ V * W ⊆ A :=
      fun h ↦ bad ⟨W, V, hw, hw', hwc.trans (subset_closure.trans
        (hcb.trans (subset_closure.trans hba))), hv, hv', h⟩
    obtain ⟨_, ⟨x, hx, y, hy, rfl⟩, hxy⟩ := not_subset.mp hfail
    obtain ⟨a, ⟨hav, hay⟩, had⟩ := hd.inter_open_nonempty _
      (hv.inter (isClosed_closure.isOpen_compl.preimage (continuous_mul_const y)))
      ⟨x, hx, show x * y ∉ closure B from fun h ↦ hxy (hba h)⟩
    obtain ⟨b, ⟨hbw, hab⟩, hbd⟩ := hd.inter_open_nonempty _
      (hw.inter (isClosed_closure.isOpen_compl.preimage (continuous_const_mul a)))
      ⟨y, hy, show a * y ∉ closure B from hay⟩
    exact ⟨a, hav, had, b, hbw, hbd, hab⟩
  let S := {W : Set G // IsOpen W ∧ W.Nonempty ∧ W ⊆ C} × Finset C
  have step (n : ℕ) (s : S) : ∃ (t : S) (a b : G) (z : C),
      a ∈ D ∧ (∀ i ≤ n, a ∈ U i 1) ∧ (∀ y ∈ s.2, a * y.val ∈ C) ∧
      b ∈ D ∧ b ∈ s.1.val ∧ z.val = b ∧ z ∈ t.2 ∧ s.2 ⊆ t.2 ∧
      t.1.val ⊆ s.1.val ∧ t.1.val ⊆ U n b ∧ ∀ y ∈ t.1.val, a * y ∉ closure B := by
    let V := (⋂ i ∈ Finset.range (n + 1), interior (U i 1)) ∩
      ⋂ y ∈ s.2, {x | x * y.val ∈ C}
    have hv : IsOpen V := (isOpen_biInter_finset fun i _ ↦ isOpen_interior).inter
      (isOpen_biInter_finset fun y _ ↦ hc'.preimage (continuous_mul_const y.val))
    have h1 : 1 ∈ V := ⟨mem_iInter₂.mpr fun i _ ↦ mem_interior_iff_mem_nhds.mpr (hu i 1),
      mem_iInter₂.mpr fun y _ ↦ by simp⟩
    obtain ⟨a, haV, had, b, hbw, hbd, hab⟩ :=
      fail _ _ s.1.property.1 s.1.property.2.1 s.1.property.2.2 hv h1
    let z : C := ⟨b, s.1.property.2.2 hbw⟩
    let W := s.1.val ∩ (interior (U n b) ∩ {y | a * y ∉ closure B})
    have hw : IsOpen W := s.1.property.1.inter
      (isOpen_interior.inter (isClosed_closure.isOpen_compl.preimage (continuous_const_mul a)))
    have hn : W.Nonempty := ⟨b, hbw, mem_interior_iff_mem_nhds.mpr (hu n b), hab⟩
    exact ⟨(⟨W, hw, hn, inter_subset_left.trans s.1.property.2.2⟩, insert z s.2), a, b, z,
      had, fun i hi ↦ interior_subset (mem_iInter₂.mp haV.1 i (Finset.mem_range.mpr
        (Nat.lt_succ_of_le hi))), mem_iInter₂.mp haV.2, hbd, hbw, rfl,
      Finset.mem_insert_self _ _, Finset.subset_insert _ _, inter_subset_left,
      fun _ h ↦ interior_subset h.2.1, fun _ h ↦ h.2.2⟩
  choose next a b z hs using step
  let s : ℕ → S := Nat.rec (⟨C, hc', hnc, Subset.rfl⟩, ∅) next
  have H (n) := hs n (s n)
  have hW : Antitone (fun n ↦ (s n).1.val) :=
    antitone_nat_of_succ_le fun n ↦ (H n).2.2.2.2.2.2.2.2.1
  have hF : Monotone (fun n ↦ (s n).2) :=
    monotone_nat_of_le_succ fun n ↦ (H n).2.2.2.2.2.2.2.1
  obtain ⟨x, hx⟩ := hc (fun n ↦ a n (s n)) (fun n ↦ (H n).1) fun i ↦
    ⟨1, (eventually_ge_atTop i).mono fun n hn ↦ (H n).2.1 i hn⟩
  obtain ⟨y, hy⟩ := hc (fun n ↦ b n (s n)) (fun n ↦ (H n).2.2.2.1) fun i ↦
    ⟨b i (s i), (eventually_ge_atTop (i + 1)).mono fun n hn ↦
      (H i).2.2.2.2.2.2.2.2.2.1 (hW hn (H n).2.2.2.2.1)⟩
  have low : x * y ∈ closure C := by
    refine HomeoGroups.closed_cluster (s := (x * ·) ⁻¹' closure C) hy
      (isClosed_closure.preimage (continuous_const_mul x)) 0 fun n _ ↦ ?_
    refine HomeoGroups.closed_cluster (s := (· * b n (s n)) ⁻¹' closure C) hx
      (isClosed_closure.preimage (continuous_mul_const (b n (s n)))) (n + 1) fun m hm ↦ ?_
    have h' := (H m).2.2.1 _ (hF hm (H n).2.2.2.2.2.2.1)
    rw [(H n).2.2.2.2.2.1] at h'
    exact subset_closure h'
  have high : x * y ∉ B := by
    refine HomeoGroups.closed_cluster (s := (· * y) ⁻¹' Bᶜ) hx
      (hb.isClosed_compl.preimage (continuous_mul_const y)) 0 fun n _ ↦ ?_
    refine HomeoGroups.closed_cluster (s := (a n (s n) * ·) ⁻¹' Bᶜ) hy
      (hb.isClosed_compl.preimage (continuous_const_mul (a n (s n)))) (n + 1) fun m hm ↦ ?_
    exact fun h ↦ (H n).2.2.2.2.2.2.2.2.2.2 _ (hW hm (H m).2.2.2.2.1) (subset_closure h)
  exact high (hcb low)

/-- Reznichenko's criterion now gives both group operations. -/
theorem ClusterCovers.topological [RegularSpace G] (h : ClusterCovers G) :
    IsTopologicalGroup G :=
  isTopologicalGroup_of_deltaNonmeager h.delta h.rectangle

/-- In particular, the Čech-complete case needs no sequential hypothesis. -/
theorem topological_of_cech [h : CechCompleteSpace G] : IsTopologicalGroup G := by
  have := h.t35
  exact ClusterCovers.of_cech.topological

end TopologyByExample.Alpha.SemitopologicalGroups
