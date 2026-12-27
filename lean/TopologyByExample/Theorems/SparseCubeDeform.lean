/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubeCountability
public import TopologyByExample.Theorems.SparseCubePathTimes
public import Mathlib.Topology.Homotopy.Basic

/-!
# Detecting relative contractions by the coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.SparseCube

namespace Model

open scoped unitInterval

variable {X D Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [Zero Y] [T1Space Y]
    [TopologicalSpace Z] [SeparableSpace Z] (M : Model X D Y)

/-- A separable source uses only countably many coordinates. -/
theorem support_of_map (p : C(Z, X)) :
    ∃ S : Set D, S.Countable ∧ ∀ z, support (M.f (p z)) ⊆ S := by
  obtain ⟨A, ha, hd⟩ := exists_countable_dense Z
  obtain ⟨S, hs, h⟩ := M.common (ha.image p)
  exact ⟨S, hs, fun z ↦ h _ (image_closure_subset_closure_image p.continuous
    (mem_image_of_mem p (hd z)))⟩

/-- Speeding up the later contractions keeps positive times in the
finite support subspace, with no uniformity assumption on the homotopies. -/
theorem contract {x : X} (hx : M.f x = 0) {A : Set Z} {p : C(Z, X)}
    (h : ∀ i, (ContinuousMap.comp (⟨_, M.eval i⟩ : C(X, Y)) p).HomotopicRel
      (ContinuousMap.const _ 0) A) :
    p.HomotopicRel (ContinuousMap.const _ x) A := by
  classical
  obtain ⟨S, hs, hu⟩ := M.support_of_map p
  have := hs.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat S
  let H := fun i ↦ (h i).some
  let g (u : I × Z) (i : D) := if hi : i ∈ S then
      H i (speed (e ⟨i, hi⟩) u.1, u.2) else M.f (p u.2) i
  have hg : Continuous g := by
    apply continuous_pi
    intro i
    by_cases hi : i ∈ S
    · simp only [g, dite_eq_left hi]
      exact (H i).continuous.comp
        (((continuous_speed _).comp continuous_fst).prodMk continuous_snd)
    simp only [g, dite_eq_right hi]
    exact (M.eval i).comp (p.continuous.comp continuous_snd)
  have h0 (z) : g (0, z) = M.f (p z) := by
    funext i
    by_cases hi : i ∈ S <;> simp [g, hi]
  have h1 (z) : g (1, z) = M.f x := by
    rw [hx]
    funext i
    by_cases hi : i ∈ S
    · simp [g, hi]
    simp [g, hi, notMem_support.mp (mt (@hu z i) hi)]
  have hm (u : I × Z) : g u ∈ range M.f := by
    rcases u with ⟨t, z⟩
    by_cases ht : t = 0
    · exact ⟨p z, by rw [ht, h0]⟩
    apply M.finite
    have hr := ((speed_finite t ht).preimage he.injOn).image Subtype.val
    refine hr.subset fun i hi ↦ ?_
    by_cases hiS : i ∈ S
    · refine ⟨⟨i, hiS⟩, fun ht ↦ hi ?_, rfl⟩
      simp [g, hiS, show speed (e ⟨i, hiS⟩) t = 1 from ht]
    exact (hi (by simp [g, hiS, notMem_support.mp (mt (@hu z i) hiS)])).elim
  choose q hq using hm
  have hc : Continuous q := M.embedding.isInducing.continuous_iff.mpr
    (show Continuous (M.f ∘ q) from (funext hq : M.f ∘ q = g) ▸ hg)
  refine ⟨⟨⟨⟨q, hc⟩, fun z ↦ M.embedding.injective ((hq _).trans (h0 z)),
    fun z ↦ M.embedding.injective ((hq _).trans (h1 z))⟩, fun t z hz ↦ ?_⟩⟩
  change q (t, z) = p z
  apply M.embedding.injective
  rw [hq]
  funext i
  by_cases hi : i ∈ S
  · simp only [g, dite_eq_left hi]
    exact (H i).prop _ z hz
  exact dite_eq_right hi

end Model

end TopologyByExample.SparseCube
