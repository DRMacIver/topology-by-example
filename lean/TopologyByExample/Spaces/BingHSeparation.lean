/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingHBasic
public import Mathlib.Topology.Separation.GDelta

/-!
# Separation and perfectness of Bing's Example H

Parity coordinates separate arbitrary partitions of the distinguished points.
The remaining points split into countably many closed discrete height levels.
Consequently every subset, and in particular every closed subset, is G-delta.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BingExampleH

/-- A basic neighbourhood preserves every specified parity coordinate. -/
theorem basic_parity (x : Space) (a : Finset Coord × ℕ) {y : Space}
    (hy : y ∈ basic x a) {q : Coord} (hq : q ∈ a.1) : y.value q % 2 = x.value q % 2 := by
  classical
  by_cases hx : x ∈ range point
  · rw [basic, ite_eq_left hx] at hy
    rcases hy with he | hy
    · exact congrArg (fun z : Space ↦ z.value q % 2) he
    · exact hy.2 q hq
  · rw [basic_other hx] at hy
    exact congrArg (fun z : Space ↦ z.value q % 2) hy

/-- Every fixed parity coordinate is clopen. -/
theorem isClopen_parity (q : Coord) (k : ℕ) : IsClopen {x : Space | x.value q % 2 = k} := by
  classical
  constructor
  · apply isOpen_compl_iff.1
    apply isOpen_iff_mem_nhds.2
    intro x hx
    refine (nhds_basis x).mem_iff.2 ⟨({q}, 0), trivial, ?_⟩
    intro y hy he
    exact hx ((basic_parity x ({q}, 0) hy (Finset.mem_singleton_self q)).symm.trans he)
  · apply isOpen_iff_mem_nhds.2
    intro x hx
    refine (nhds_basis x).mem_iff.2 ⟨({q}, 0), trivial, ?_⟩
    intro y hy
    exact (basic_parity x ({q}, 0) hy (Finset.mem_singleton_self q)).trans hx

/-- The clopen set whose parity at a label subset is one. -/
def yes (q : Coord) : Set Space := {x | x.value q % 2 = 1}

/-- The parity-one coordinate set is clopen. -/
theorem isClopen_yes (q : Coord) : IsClopen (yes q) := isClopen_parity q 1

@[simp]
theorem point_mem_yes (r : ℝ) (q : Coord) : point r ∈ yes q ↔ r ∈ q := by
  classical
  by_cases h : r ∈ q <;> simp [yes, point, h]

instance : CompletelyNormalSpace Space := by
  refine ⟨fun {s t} hst hts ↦ SeparatedNhds.disjoint_nhdsSet ?_⟩
  let H := yes (point ⁻¹' s)
  have hH : IsClopen H := isClopen_yes _
  have hd : Disjoint s t := hst.mono_left subset_closure
  refine ⟨(H \ closure t) ∪ (s \ range point), (Hᶜ \ closure s) ∪ (t \ range point),
    (hH.isOpen.sdiff isClosed_closure).union (isOpen_of_disjoint_principals disjoint_sdiff_left),
    (hH.isClosed.isOpen_compl.sdiff isClosed_closure).union
      (isOpen_of_disjoint_principals disjoint_sdiff_left), ?_, ?_, ?_⟩
  · intro x hx
    by_cases h : x ∈ range point
    · obtain ⟨r, rfl⟩ := h
      exact Or.inl ⟨(point_mem_yes _ _).2 hx, disjoint_left.1 hts hx⟩
    · exact Or.inr ⟨hx, h⟩
  · intro x hx
    by_cases h : x ∈ range point
    · obtain ⟨r, rfl⟩ := h
      exact Or.inl ⟨fun hh ↦ disjoint_left.1 hd ((point_mem_yes _ _).1 hh) hx,
        disjoint_left.1 hst.symm hx⟩
    · exact Or.inr ⟨hx, h⟩
  · apply disjoint_left.2
    intro x h₁ h₂
    rcases h₁ with h₁ | h₁ <;> rcases h₂ with h₂ | h₂
    · exact h₂.1 h₁.1
    · exact h₁.2 (subset_closure h₂.1)
    · exact h₂.2 (subset_closure h₁.1)
    · exact disjoint_left.1 hd h₁.1 h₂.1

instance : T1Space Space := by
  refine ⟨fun x ↦ ?_⟩
  apply isOpen_compl_iff.1
  apply isOpen_iff_mem_nhds.2
  intro y hy
  by_cases hyp : y ∈ range point
  · obtain ⟨p, rfl⟩ := hyp
    refine (nhds_point p).mem_iff.2 ⟨(∅, x.value ∅), trivial, ?_⟩
    intro z hz hzx
    obtain rfl : z = x := hzx
    rcases hz with he | hh
    · exact hy he.symm
    · have := hh.1 ∅
      omega
  · refine (nhds_basis y).mem_iff.2 ⟨(∅, 0), trivial, ?_⟩
    rw [basic_other hyp]
    exact singleton_subset_iff.2 hy

/-- The distinguished evaluations are a discrete subspace. -/
theorem isDiscrete_principals : IsDiscrete (range point) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.2
  rintro _ ⟨p, rfl⟩
  refine ⟨basic (point p) (∅, 0), isOpen_basic _ _, ?_⟩
  ext x
  constructor
  · rintro ⟨hx, q, rfl⟩
    rw [basic_point] at hx
    exact (point_mem_spike_iff _ _ _ _).1 hx
  · rintro rfl
    exact ⟨mem_basic_self _ _, mem_range_self p⟩

/-- A bounded empty-coordinate height level, excluding distinguished points. -/
def level (n : ℕ) : Set Space := {x | x ∉ range point ∧ x.value ∅ ≤ n}

/-- A height level consists of isolated points. -/
theorem isDiscrete_level (n : ℕ) : IsDiscrete (level n) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.2
  intro x hx
  exact ⟨{x}, isOpen_singleton_of_not_principal hx.1,
    inter_eq_left.2 (singleton_subset_iff.2 hx)⟩

/-- A height level is closed. -/
theorem isClosed_level (n : ℕ) : IsClosed (level n) := by
  apply isOpen_compl_iff.1
  apply isOpen_iff_mem_nhds.2
  intro x hx
  by_cases hxp : x ∈ range point
  · obtain ⟨p, rfl⟩ := hxp
    refine (nhds_point p).mem_iff.2 ⟨(∅, n), trivial, ?_⟩
    intro y hy hyl
    rcases hy with he | hh
    · exact hyl.1 (he ▸ mem_range_self p)
    · have := hh.1 ∅
      have := hyl.2
      omega
  · refine (nhds_basis x).mem_iff.2 ⟨(∅, 0), trivial, ?_⟩
    rw [basic_other hxp]
    exact singleton_subset_iff.2 hx

/-- Every subset of Example H is a countable intersection of open sets. -/
theorem isGδ_set (s : Set Space) : IsGδ s := by
  let F (n : ℕ) := (sᶜ ∩ range point) ∪ (sᶜ ∩ level n)
  have hc (n : ℕ) : IsClosed (F n) :=
    (isClosed_of_subset_discrete_closed inter_subset_right isDiscrete_principals
      isClosed_principals).union
      (isClosed_of_subset_discrete_closed inter_subset_right
        (isDiscrete_level n) (isClosed_level n))
  have he : s = ⋂ n, (F n)ᶜ := by
    ext x
    constructor
    · intro hx
      exact mem_iInter.2 fun _ h ↦ h.elim (fun h ↦ h.1 hx) (fun h ↦ h.1 hx)
    · intro hx
      by_contra hxs
      by_cases hxp : x ∈ range point
      · exact mem_iInter.1 hx 0 (Or.inl ⟨hxs, hxp⟩)
      · exact mem_iInter.1 hx (x.value ∅) (Or.inr ⟨hxs, hxp, le_rfl⟩)
  rw [he]
  exact IsGδ.iInter_of_isOpen fun n ↦ (hc n).isOpen_compl

instance : PerfectlyNormalSpace Space where
  closed_gdelta := fun {_} _ ↦ isGδ_set _

instance : ScatteredSpace Space := by
  apply scatteredSpace_iff_exists_isolated.2
  intro s hs
  by_cases h : s ⊆ range point
  · obtain ⟨x, hx⟩ := hs
    obtain ⟨U, hU, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.1 isDiscrete_principals x (h hx)
    have hxU : x ∈ U := (show x ∈ U ∩ range point from he ▸ mem_singleton x).1
    exact ⟨x, hx, U, hU.mem_nhds hxU, he ▸ inter_subset_inter_right _ h⟩
  · obtain ⟨x, hx, hM⟩ := not_subset.1 h
    exact ⟨x, hx, {x}, (isOpen_singleton_of_not_principal hM).mem_nhds rfl, inter_subset_left⟩

end TopologyByExample.BingExampleH
