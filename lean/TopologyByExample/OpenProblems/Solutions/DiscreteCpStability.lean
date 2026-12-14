/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
/-!
# Stability of the discrete natural numbers

The pointwise function space on ℕ is Baire. On ℕ × OnePoint ℕ, bounding the values on
one compact slice gives a countable closed cover. Spikes at isolated points show that each
member of the cover has empty interior. This distinguishes the two function spaces.
On the other hand, adjoining a subspace to ℕ by disjoint union preserves its homeomorphism type.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Filter Function Topology TopologicalSpace
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.TkachukCpVol4

namespace TopologyByExample.OpenProblems.Solutions.DiscreteCpStability
private abbrev Y := ℕ × OnePoint ℕ
private def discCp : CpSpace ℕ ≃ₜ (ℕ → ℝ) where
  toFun := Subtype.val
  invFun f := ⟨f, continuous_of_discreteTopology⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_subtypeVal
  continuous_invFun := continuous_id.subtype_mk _

private def F (n : ℕ) : Set (CpSpace Y) :=
  {f | ∀ k : OnePoint ℕ, f.val (0, k) ≤ n}

private theorem closedF (n : ℕ) : IsClosed (F n) := by
  rw [show F n = ⋂ k : OnePoint ℕ, {f : CpSpace Y | f.val (0, k) ≤ n} by
    ext f
    simp [F]]
  apply isClosed_iInter
  intro k
  exact isClosed_le ((continuous_apply (A := fun _ : Y ↦ ℝ) (0, k)).comp
    (show Continuous (fun f : CpSpace Y ↦ f.val) from continuous_subtypeVal)) continuous_const

private theorem coverF : ⋃ n, F n = univ := by
  apply eq_univ_of_forall
  intro f
  have h : Continuous (fun k : OnePoint ℕ ↦ f.val (0, k)) :=
    f.property.comp (continuous_const.prodMk continuous_id)
  obtain ⟨b, hb⟩ := (isCompact_range h).bddAbove
  obtain ⟨n, hn⟩ := exists_nat_ge b
  exact mem_iUnion.mpr ⟨n, fun k ↦ (hb (mem_range_self k)).trans hn⟩

private noncomputable def spike (f : CpSpace Y) (n k : ℕ) : CpSpace Y := by
  classical
  let s : Set (OnePoint ℕ) := {↑k}
  have ho : IsOpen s := by
    simpa [s] using OnePoint.isOpen_image_coe.mpr (isOpen_discrete ({k} : Set ℕ))
  have hc : IsClopen (Prod.snd ⁻¹' s : Set Y) :=
    (show IsClopen s from ⟨isClosed_singleton, ho⟩).preimage continuous_snd
  exact ⟨(Prod.snd ⁻¹' s).piecewise (fun _ ↦ (n : ℝ) + 1) f.val,
    continuous_piecewise (by simp [hc.frontier_eq]) continuousOn_const f.property.continuousOn⟩

private theorem escapes (f : CpSpace Y) (n k : ℕ) : spike f n k ∉ F n := by
  intro h
  have := h (↑k)
  norm_num [spike, Set.piecewise] at this

private theorem spikes_tend (f : CpSpace Y) (n : ℕ) : Tendsto (spike f n) atTop (𝓝 f) := by
  apply tendsto_subtype_rng.mpr
  apply tendsto_pi_nhds.mpr
  intro x
  apply tendsto_const_nhds.congr'
  obtain ⟨i, y⟩ := x
  induction y using OnePoint.rec with
  | infty => exact Eventually.of_forall fun k ↦ by simp [spike, Set.piecewise]
  | coe j =>
    filter_upwards [eventually_gt_atTop j] with k hk
    simp [spike, Set.piecewise, Nat.ne_of_lt hk]

/-- The discrete natural numbers fail S-stability. -/
public theorem nat_not_sStable : ¬ IsSStable ℕ := by
  rintro ⟨e, _, _⟩
  let : BaireSpace {f : ℕ → ℝ // Continuous f} := discCp.isOpenEmbedding.baireSpace
  let : BaireSpace (CpSpace Y) := e.symm.isOpenEmbedding.baireSpace
  let : Nonempty (CpSpace Y) := ⟨⟨fun _ ↦ 0, continuous_const⟩⟩
  obtain ⟨n, f, hf⟩ := nonempty_interior_of_iUnion_of_closed closedF coverF
  obtain ⟨k, hk⟩ := ((spikes_tend f n).eventually (mem_interior_iff_mem_nhds.mp hf)).exists
  exact escapes f n k hk

/-- The discrete natural numbers refute the metrizable assertion of TBE-OP-1114. -/
public theorem op1114 : ¬ InfiniteMetrizableIsSStable :=
  fun h ↦ nat_not_sStable (h ℕ inferInstance inferInstance inferInstance)

/-- Adjoining any closed subspace to the discrete natural numbers preserves linear equivalence. -/
public theorem nat_lStable : IsLStable ℕ := by
  intro A _
  obtain ⟨e⟩ : Nonempty ((ℕ ⊕ A) ≃ ℕ) := nonempty_equiv_of_countable
  let h : CpSpace ℕ ≃ₜ CpSpace (ℕ ⊕ A) :=
    { toFun := fun f ↦ ⟨f.val ∘ e, continuous_of_discreteTopology⟩
      invFun := fun g ↦ ⟨g.val ∘ e.symm, continuous_of_discreteTopology⟩
      left_inv := fun f ↦ by apply Subtype.ext; funext x; simp
      right_inv := fun g ↦ by apply Subtype.ext; funext x; simp
      continuous_toFun := (continuous_pi fun x ↦
        (continuous_apply (A := fun _ : ℕ ↦ ℝ) (e x)).comp
          (show Continuous (fun f : CpSpace ℕ ↦ f.val) from continuous_subtypeVal)).subtype_mk _
      continuous_invFun := (continuous_pi fun x ↦
        (continuous_apply (A := fun _ : ℕ ⊕ A ↦ ℝ) (e.symm x)).comp
          (show Continuous (fun g : CpSpace (ℕ ⊕ A) ↦ g.val) from
            continuous_subtypeVal)).subtype_mk _ }
  exact ⟨h, fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl⟩

/-- The discrete natural numbers refute the general assertion of TBE-OP-3545. -/
public theorem op3545 : ¬ InfiniteLStableIsSStable :=
  fun h ↦ nat_not_sStable (h ℕ inferInstance inferInstance nat_lStable)

end TopologyByExample.OpenProblems.Solutions.DiscreteCpStability
