/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Semicontinuity.Hemicontinuity
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Point-finite covers and the interval selection test for normality

Point-finite open covers always have finite subcovers in countably
compact spaces. The existence of continuous selections with a very
simple real-valued constraint, however, already implies normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.Banach

variable {X ι : Type*} [TopologicalSpace X]

/-- A point-finite open cover of a countably compact space has a
finite subcover. -/
theorem exists_finite_of_pointFinite_cover [CountablyCompactSpace X] {U : ι → Set X}
    (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i)
    (hf : ∀ x, {i | x ∈ U i}.Finite) :
    ∃ t : Set ι, t.Finite ∧ ∀ x, ∃ i ∈ t, x ∈ U i := by
  by_contra! h
  let S := {s : Set ι // s.Finite}
  choose a ha using fun s : S ↦ h s.val s.property
  let step (s : S) : S := ⟨s.val ∪ {i | a s ∈ U i}, s.property.union (hf _)⟩
  let s (n : ℕ) := Nat.rec (motive := fun _ ↦ S) ⟨∅, finite_empty⟩ (fun _ ↦ step) n
  have hs : Monotone (fun n ↦ (s n).val) :=
    monotone_nat_of_le_succ fun _ ↦ subset_union_left
  let u (n : ℕ) := a (s n)
  obtain ⟨p, -, hp⟩ :=
    (CountablyCompactSpace.isCountablyCompact_univ (E := X)).seq_clusterPt u
      (Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨i, hi⟩ := hc p
  have hhit (n : ℕ) : ∃ m ≥ n, u m ∈ U i := by
    have hcl := mapClusterPt_atTop_iff_forall_mem_closure.mp hp n
    obtain ⟨_, hm, m, hnm, rfl⟩ := mem_closure_iff.mp hcl _ (ho i) hi
    exact ⟨m, hnm, hm⟩
  obtain ⟨m, -, hm⟩ := hhit 0
  obtain ⟨k, hk, hk'⟩ := hhit (m + 1)
  exact ha (s k) i (hs hk (show i ∈ (s (m + 1)).val from Or.inr hm)) hk'

/-- If every closed convex interval field admitting the constant `1`
off the fibres containing `0` has a continuous selection, then the
domain is normal. Only three intervals are needed in the test. -/
theorem normalSpace_of_real_interval_selection
    (h : ∀ F : X → Set ℝ, LowerHemicontinuous F →
      (∀ x, F x = {0} ∨ F x = {1} ∨ F x = Icc 0 1) →
      ∃ g : X → ℝ, Continuous g ∧ ∀ x, g x ∈ F x) : NormalSpace X := by
  classical
  constructor
  intro A B hA hB hd
  let F (x : X) : Set ℝ := if x ∈ A then {0} else if x ∈ B then {1} else Icc 0 1
  have h₀ (x : X) (hx : x ∉ B) : 0 ∈ F x := by
    unfold F
    rw [ite_eq_right hx]
    split <;> simp
  have h₁ (x : X) (hx : x ∉ A) : 1 ∈ F x := by
    unfold F
    rw [ite_eq_right hx]
    split <;> simp
  have hl : LowerHemicontinuous F := by
    rw [lowerHemicontinuous_iff_isOpen_inter_nonempty]
    intro U _
    rw [isOpen_iff_forall_mem_open]
    rintro x ⟨y, hy, hyU⟩
    by_cases hx : x ∈ A
    · have hy' : y = 0 := by simpa [F, hx] using hy
      subst y
      exact ⟨Bᶜ, fun z hz ↦ ⟨0, h₀ z hz, hyU⟩, hB.isOpen_compl, disjoint_left.mp hd hx⟩
    by_cases hx' : x ∈ B
    · have hy' : y = 1 := by simpa [F, hx, hx'] using hy
      subst y
      exact ⟨Aᶜ, fun z hz ↦ ⟨1, h₁ z hz, hyU⟩, hA.isOpen_compl, hx⟩
    refine ⟨Aᶜ ∩ Bᶜ, fun z hz ↦ ⟨y, ?_, hyU⟩, hA.isOpen_compl.inter hB.isOpen_compl, hx, hx'⟩
    simpa only [F, ite_eq_right (show z ∉ A from hz.1), ite_eq_right (show z ∉ B from hz.2)]
      using (show y ∈ Icc (0 : ℝ) 1 by simpa only [F, ite_eq_right hx, ite_eq_right hx'] using hy)
  have hv (x : X) : F x = {0} ∨ F x = {1} ∨ F x = Icc 0 1 := by
    unfold F
    split
    · exact Or.inl rfl
    · split <;> simp
  obtain ⟨g, hg, hmem⟩ := h F hl hv
  refine ⟨{x | g x < 1 / 2}, {x | 1 / 2 < g x}, isOpen_lt hg continuous_const,
    isOpen_lt continuous_const hg, ?_, ?_, disjoint_left.mpr fun z hl hr ↦
      (show g z < 1 / 2 from hl).not_ge (show 1 / 2 < g z from hr).le⟩
  · intro x hx
    have he : g x = 0 := by simpa [F, hx] using hmem x
    change g x < 1 / 2
    rw [he]
    norm_num
  · intro x hx
    have he : g x = 1 := by simpa [F, hx, disjoint_right.mp hd hx] using hmem x
    change 1 / 2 < g x
    rw [he]
    norm_num

end TopologyByExample.Banach
