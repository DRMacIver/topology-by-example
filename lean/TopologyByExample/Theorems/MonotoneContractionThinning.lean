/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Separation.Regular

/-!
# Thinning a countably compact set at a closure point

Given countably many closed sets, we can retain a countably compact
subset with the same point in its closure that lies on one side of each
closed set. Every closed set missing the point is avoided.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MonotoneContraction

variable {Y : Type*} [TopologicalSpace Y] {C A : Set Y} {p : Y}

/-- A relatively closed part of a countably compact set is countably compact. -/
theorem compact_inter_closed (hc : IsCountablyCompact C) (ha : IsClosed A) :
    IsCountablyCompact (C ∩ A) := by
  refine IsCountablyCompact.of_seq_clusterPt fun x hx ↦ ?_
  obtain ⟨z, hz, hcl⟩ := hc.seq_clusterPt x (hx.mono fun _ h ↦ h.1)
  exact ⟨z, ⟨hz, ha.mem_of_mapClusterPt hcl (hx.mono fun _ h ↦ h.2)⟩, hcl⟩

/-- Intersecting with a neighbourhood preserves the closure point. -/
theorem mem_closure_inter (hp : p ∈ closure C) (ha : A ∈ 𝓝 p) :
    p ∈ closure (C ∩ A) := by
  refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
  obtain ⟨x, ⟨hx, hx'⟩, hxc⟩ := mem_closure_iff_nhds.mp hp _ (inter_mem hv ha)
  exact ⟨x, hx, hxc, hx'⟩

variable [RegularSpace Y]

/-- Decreasing countable intersections of relatively closed sets preserve
a common closure point in a regular ambient space. -/
theorem mem_closure_inter_iInter (hc : IsCountablyCompact C)
    {D : ℕ → Set Y} (hd : ∀ n, IsClosed (D n)) (hm : Antitone D)
    (hp : ∀ n, p ∈ closure (C ∩ D n)) :
    p ∈ closure (C ∩ ⋂ n, D n) := by
  refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
  obtain ⟨K, hk, hk', hkv⟩ := exists_mem_nhds_isClosed_subset hv
  have h (n) := mem_closure_iff_nhds.mp (hp n) K hk
  choose x hx using h
  obtain ⟨z, hz, hcl⟩ :=
    hc.seq_clusterPt x (Eventually.of_forall fun n ↦ (hx n).2.1)
  refine ⟨z, hkv (hk'.mem_of_mapClusterPt hcl
    (Eventually.of_forall fun n ↦ (hx n).1)), hz, mem_iInter.mpr fun n ↦ ?_⟩
  exact (hd n).mem_of_mapClusterPt hcl
    ((eventually_ge_atTop n).mono fun i hi ↦ hm hi (hx i).2.2)

private theorem decide_closed (hp : p ∈ closure (C ∩ A)) (ha : IsClosed A)
    {F : Set Y} (hf : IsClosed F) :
    ∃ B ⊆ A, IsClosed B ∧ p ∈ closure (C ∩ B) ∧
      (C ∩ B ⊆ F ∨ ∀ x ∈ C ∩ B, x ∉ F) := by
  by_cases h : p ∈ closure ((C ∩ A) ∩ F)
  · exact ⟨A ∩ F, inter_subset_left, ha.inter hf, by rwa [← inter_assoc],
      Or.inl fun _ hx ↦ hx.2.2⟩
  obtain ⟨K, hk, hkc, hs⟩ :=
    exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds h)
  refine ⟨A ∩ K, inter_subset_left, ha.inter hkc, ?_, Or.inr ?_⟩
  · rw [← inter_assoc]
    exact mem_closure_inter hp hk
  · intro x hx hxf
    exact hs hx.2.2 (subset_closure ⟨⟨hx.1, hx.2.1⟩, hxf⟩)

/-- Decide membership in every closed set of one sequence and avoid every
closed set of another, retaining countable compactness and the closure point. -/
theorem thin (hc : IsCountablyCompact C) (hp : p ∈ closure C)
    {F E : ℕ → Set Y} (hf : ∀ n, IsClosed (F n)) (he : ∀ n, IsClosed (E n))
    (hn : ∀ n, p ∉ E n) :
    ∃ D ⊆ C, IsCountablyCompact D ∧ p ∈ closure D ∧
      (∀ n, D ⊆ F n ∨ ∀ x ∈ D, x ∉ F n) ∧ (∀ n, ∀ x ∈ D, x ∉ E n) := by
  let State := {A : Set Y // IsClosed A ∧ p ∈ closure (C ∩ A)}
  have step (n : ℕ) (a : State) :
      ∃ b : State, b.val ⊆ a.val ∧
        (C ∩ b.val ⊆ F n ∨ ∀ x ∈ C ∩ b.val, x ∉ F n) ∧ b.val ⊆ (E n)ᶜ := by
    obtain ⟨B, hb, hbc, hbp, hbd⟩ := decide_closed a.property.2 a.property.1 (hf n)
    obtain ⟨K, hk, hkc, hs⟩ :=
      exists_mem_nhds_isClosed_subset ((he n).isOpen_compl.mem_nhds (hn n))
    have hpk : p ∈ closure (C ∩ (B ∩ K)) := by
      rw [← inter_assoc]
      exact mem_closure_inter hbp hk
    refine ⟨⟨B ∩ K, hbc.inter hkc, hpk⟩, inter_subset_left.trans hb, ?_,
      inter_subset_right.trans hs⟩
    exact hbd.imp (fun h _ hx ↦ h ⟨hx.1, hx.2.1⟩)
      (fun h x hx ↦ h x ⟨hx.1, hx.2.1⟩)
  choose next hnext using step
  let a : ℕ → State := Nat.rec ⟨univ, isClosed_univ, by simpa using hp⟩ next
  let D (n) := (a n).val
  have hd (n) : IsClosed (D n) := (a n).property.1
  have hm : Antitone D := antitone_nat_of_succ_le fun n ↦ (hnext n (a n)).1
  refine ⟨C ∩ ⋂ n, D n, inter_subset_left,
    compact_inter_closed hc (isClosed_iInter hd),
    mem_closure_inter_iInter hc hd hm (fun n ↦ (a n).property.2), ?_, ?_⟩
  · intro n
    have hs : C ∩ ⋂ n, D n ⊆ C ∩ D (n + 1) :=
      inter_subset_inter_right _ (iInter_subset D (n + 1))
    exact (hnext n (a n)).2.1.imp (fun h ↦ hs.trans h) (fun h x hx ↦ h x (hs hx))
  · exact fun n _ hx ↦ (hnext n (a n)).2.2 (mem_iInter.mp hx.2 (n + 1))

end TopologyByExample.MonotoneContraction
