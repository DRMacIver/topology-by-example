/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaPseudoradial
public import TopologyByExample.Theorems.FiniteDimensionalFilterLimits

/-!
# Simultaneous limits and pseudoradiality

Under PFA with continuum ℵ₂, failure of pseudoradiality in a countably tight
compactly generated space gives a proper filter with an infinite right separated
sequence of limits. For a finite-dimensional R₀ space this is impossible.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Cardinal

universe u v

namespace TopologyByExample.PfaPseudoradial

open SetTheory

variable {K : Type u} [TopologicalSpace K] {X : Type u} [TopologicalSpace X] {g : K → X}

namespace Conditions

/-- Suppose every image point of a condition is a cluster point of `F`.
After refining the condition, the neighbourhoods of any one image point
can be added to `F` while preserving clustering at all the others. -/
theorem refine_cluster [CompactSpace K] [CountablyTightSpace X] (hPFA : PFA)
    (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) (hg : Continuous g) (C : Conditions.{u, v} g)
    {p : C.P} {F : Filter X} (hF : ∀ a ∈ C.st p, ClusterPt (g a) F) :
    ∃ q ≤ p, ∀ a ∈ C.st q, ∀ b ∈ C.st q, ClusterPt (g b) (𝓝 (g a) ⊓ F) := by
  by_contra! hn
  apply C.false_of_separated hPFA hc hg (A := {x | ClusterPt x F}) (p₀ := p)
  unfold Separated
  intro q hq
  obtain ⟨a, ha, b, hb, h⟩ := hn q hq
  rw [clusterPt_iff_nonempty] at h
  push Not at h
  obtain ⟨U, hu, T, ht, hdis⟩ := h
  obtain ⟨V, hv, S, hs, rfl⟩ := mem_inf_iff.mp ht
  obtain ⟨W, hw, hwo, haw⟩ := mem_nhds_iff.mp hv
  obtain ⟨Z, hz, hzo, hbz⟩ := mem_nhds_iff.mp hu
  refine ⟨a, ha, b, hb, hF a (C.anti hq ha), hF b (C.anti hq hb), W, Z, hwo, haw, hzo, hbz, ?_⟩
  intro x hx hxw hxz
  obtain ⟨y, ⟨hyw, hyz⟩, hys⟩ := clusterPt_iff_nonempty.mp hx
    ((hwo.inter hzo).mem_nhds ⟨hxw, hxz⟩) hs
  exact (show (U ∩ (V ∩ S)).Nonempty from ⟨y, hz hyz, hw hyw, hys⟩).ne_empty hdis

/-- The descending construction keeps all remaining image points as cluster points
while forcing convergence to one new point at each step. -/
theorem simultaneous_limits [CompactSpace K] [CountablyTightSpace X] (hPFA : PFA)
    (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) (hg : Continuous g) (C : Conditions.{u, v} g)
    [Nonempty C.P] :
    ∃ F : Filter X, F.NeBot ∧ ∃ x : ℕ → X, (∀ i, F ≤ 𝓝 (x i)) ∧
      ∀ i, ∃ U, IsOpen U ∧ x i ∈ U ∧ ∀ j > i, x j ∉ U := by
  let S := {t : C.P × Filter X // ∀ a ∈ C.st t.1, ClusterPt (g a) t.2}
  let s₀ : S := ⟨(Classical.arbitrary C.P, ⊤), fun _ _ ↦ ClusterPt.of_nhds_le le_top⟩
  have step (s : S) : ∃ (t : S) (x : X) (U : Set X), t.val.1 ≤ s.val.1 ∧
      t.val.2 ≤ s.val.2 ∧ t.val.2 ≤ 𝓝 x ∧ IsOpen U ∧ x ∈ U ∧
      (∀ b ∈ C.st t.val.1, g b ∉ U) ∧ x ∈ g '' C.st s.val.1 := by
    obtain ⟨q, hq, h⟩ := C.refine_cluster hPFA hc hg s.property
    obtain ⟨a, ha⟩ := C.nonempty q
    obtain ⟨U, hu, hau, r, hr, hrU⟩ := C.escape q a ha
    refine ⟨⟨(r, 𝓝 (g a) ⊓ s.val.2), ?_⟩, g a, U, hr.trans hq, inf_le_right,
      inf_le_left, hu, hau, hrU, a, C.anti hq ha, rfl⟩
    exact fun b hb ↦ h a ha b (C.anti hr hb)
  choose next x U hle hsub hx hopen hmem hout hin using step
  let s (n : ℕ) : S := Nat.rec s₀ (fun _ r ↦ next r) n
  have hp : Antitone fun n ↦ (s n).val.1 := antitone_nat_of_succ_le fun n ↦ hle _
  have hf : Antitone fun n ↦ (s n).val.2 := antitone_nat_of_succ_le fun n ↦ hsub _
  refine ⟨⨅ n, (s n).val.2, iInf_neBot_of_directed' hf.directed_ge ?_, x ∘ s,
    fun n ↦ (iInf_le (fun i ↦ (s i).val.2) (n + 1)).trans (hx _), ?_⟩
  · intro n
    obtain ⟨a, ha⟩ := C.nonempty (s n).val.1
    exact ((s n).property a ha).neBot.mono inf_le_right
  · intro n
    refine ⟨U (s n), hopen _, hmem _, fun j hj ↦ ?_⟩
    obtain ⟨a, ha, he⟩ := hin (s j)
    rw [Function.comp_apply, ← he]
    exact hout (s n) a (C.anti (hp (Nat.succ_le_of_lt hj)) ha)

end Conditions

/-- Under PFA and `𝔠 = ℵ₂`, failure of pseudoradiality yields a right separated
sequence of limits of a single proper filter. -/
theorem many_limits [CompactlyGeneratedSpace X] [CountablyTightSpace X] (hPFA : PFA)
    (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) (hn : ¬ RadialMore.Pseudo X) :
    ∃ F : Filter X, F.NeBot ∧ ∃ x : ℕ → X, (∀ i, F ≤ 𝓝 (x i)) ∧
      ∀ i, ∃ U, IsOpen U ∧ x i ∈ U ∧ ∀ j > i, x j ∉ U := by
  by_contra h
  refine hn ⟨fun B hB ↦ CompactlyGeneratedSpace.isClosed' fun K _ _ _ g hg ↦ ?_⟩
  by_contra hnc
  obtain ⟨C, hC⟩ := exists_conditions hPFA hg hB hnc
  exact h (C.simultaneous_limits hPFA hc hg)

/-- In finite dimension, R₀ suffices to rule out the simultaneous limits. -/
theorem finite_dimension [CompactlyGeneratedSpace X] [CountablyTightSpace X]
    [FiniteDimensionalSpace X] [R0Space X] (hPFA : PFA)
    (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) : RadialMore.Pseudo X := by
  by_contra hn
  obtain ⟨F, hF, x, hx, hsep⟩ := many_limits hPFA hc hn
  let A (i : ℕ) := closure ({x i} : Set X)
  have hdis {i j : ℕ} (hij : i < j) : Disjoint (A i) (A j) := by
    obtain ⟨U, hu, hi, hj⟩ := hsep i
    refine disjoint_left.mpr fun y hiy hjy ↦ hj j hij ?_
    exact (specializes_iff_mem_closure.mpr hjy).mem_open hu
      ((specializes_iff_mem_closure.mpr hiy).symm.mem_open hu hi)
  have hd {i j : ℕ} (hij : i ≠ j) : Disjoint (A i) (A j) :=
    (lt_or_gt_of_ne hij).elim hdis fun h ↦ (hdis h).symm
  have hinj : Function.Injective A := fun i j h ↦ by
    by_contra hne
    exact disjoint_left.mp (hd hne) (show x i ∈ A i from subset_closure rfl)
      (show x i ∈ A j from h ▸ (show x i ∈ A i from subset_closure rfl))
  apply (infinite_range_of_injective hinj)
  apply TailDimension.disjoint_finite (F := F)
  · rintro _ ⟨i, rfl⟩
    exact ⟨x i, hx i, rfl⟩
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
    exact hd fun h ↦ hij (congrArg A h)

end TopologyByExample.PfaPseudoradial
