/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompleteErdosTruncation
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.LocallyFinite

/-!
# Diagonal obstructions to countable clopen algebra pi-bases

A continuous height admitting nonempty clopen patches arbitrarily far up
inside every nonempty clopen defeats any countable proposed clopen pi-base.
Complete dyadic Erdős space already satisfies this criterion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped lp

namespace TopologyByExample

/-- Arbitrarily high clopen patches defeat a countable clopen algebra pi-base. -/
theorem exists_clopen_avoiding_countable_refinement {X : Type*} [TopologicalSpace X]
    (h : X → ℝ) (hh : Continuous h) (a : X)
    (hpatch : ∀ U : Set X, IsClopen U → U.Nonempty → ∀ R : ℝ,
      ∃ W : Set X, IsClopen W ∧ W.Nonempty ∧ W ⊆ U ∧ ∀ x ∈ W, R < h x)
    (H : ℕ → Set X) (hH : ∀ n, IsClopen (H n)) (hne : ∀ n, (H n).Nonempty) :
    ∃ U : Set X, IsClopen U ∧ U.Nonempty ∧ ∀ n, ¬H n ⊆ U := by
  choose W hW hWn hWH hWh using fun n ↦ hpatch (H n) (hH n) (hne n) (n + h a)
  have hloc : LocallyFinite W := by
    intro x
    obtain ⟨N, hN⟩ := exists_nat_gt (h x + 1 - h a)
    refine ⟨h ⁻¹' Iio (h x + 1),
      (isOpen_Iio.preimage hh).mem_nhds (by simp), ?_⟩
    apply (finite_lt_nat N).subset
    intro n hn
    obtain ⟨y, hyW, hyh⟩ := hn
    have hny := hWh n y hyW
    have hnN : (n : ℝ) < N := by
      change h y < h x + 1 at hyh
      linarith
    exact_mod_cast hnN
  let V := ⋃ n, W n
  have hV : IsClopen V :=
    ⟨hloc.isClosed_iUnion (fun n ↦ (hW n).isClosed), isOpen_iUnion fun n ↦ (hW n).isOpen⟩
  refine ⟨Vᶜ, hV.compl, ⟨a, ?_⟩, ?_⟩
  · intro ha
    obtain ⟨n, hn⟩ := mem_iUnion.mp ha
    have hh := hWh n a hn
    have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg _
    linarith
  · intro n hsub
    obtain ⟨x, hx⟩ := hWn n
    exact hsub (hWH n hx) (mem_iUnion.mpr ⟨n, hx⟩)

namespace CompleteErdosSpace

/-- The finite rational coordinate vector, regarded as a Hilbert vector. -/
def finiteVector (s : Finset ℕ) (v : s → ℚ) : ℓ²(ℕ, ℝ) :=
  ∑ i : s, lp.single 2 i.val (v i : ℝ)

/-- The finite-vector map is continuous. -/
theorem continuous_finiteVector (s : Finset ℕ) : Continuous (finiteVector s) := by
  apply continuous_finsetSum
  intro i _
  exact (lp.isometry_single (p := 2) i.val).continuous.comp
    (Rat.continuous_coe_real.comp (continuous_apply i))

/-- The finite coordinate map into a finite product of rationals. -/
def finiteCoordinates (s : Finset ℕ) (x : CompleteErdosSpace) : s → ℚ :=
  fun i ↦ ErdosSpace.coordinate (inclusion x) i.val

/-- Finite rational coordinate maps are continuous. -/
theorem continuous_finiteCoordinates (s : Finset ℕ) : Continuous (finiteCoordinates s) := by
  apply continuous_pi
  intro i
  apply Rat.isEmbedding_coe_real.isInducing.continuous_iff.mpr
  simpa only [Function.comp_def, finiteCoordinates, ErdosSpace.coordinate_cast] using
    (ErdosSpace.continuous_coordinate i.val).comp isometry_inclusion.continuous

/-- Reassembling finite coordinates gives the corresponding finite Hilbert sum. -/
theorem finiteVector_finiteCoordinates (s : Finset ℕ) (x : CompleteErdosSpace) :
    finiteVector s (finiteCoordinates s x) = ∑ i ∈ s, lp.single 2 i (x.val i) := by
  simp only [finiteVector, finiteCoordinates, ErdosSpace.coordinate_cast]
  exact Finset.sum_coe_sort s (fun i ↦ lp.single 2 i (x.val i))

/-- A finite coordinate vector cannot have larger norm than the whole vector. -/
theorem norm_finiteVector_le (s : Finset ℕ) (x : CompleteErdosSpace) :
    ‖finiteVector s (finiteCoordinates s x)‖ ≤ ‖x.val‖ := by
  rw [finiteVector_finiteCoordinates]
  apply lp.norm_mono (by norm_num : (2 : ENNReal) ≠ 0)
  intro i
  simp only [lp.coeFn_sum, Finset.sum_apply, lp.single_apply]
  by_cases hi : i ∈ s <;> simp [hi]

/-- A large norm is witnessed by a clopen finite-coordinate condition. -/
theorem exists_clopen_norm_gt {x : CompleteErdosSpace} {R : ℝ} (hx : R < ‖x.val‖) :
    ∃ W : Set CompleteErdosSpace, IsClopen W ∧ x ∈ W ∧ ∀ y ∈ W, R < ‖y.val‖ := by
  have hlim := (continuous_norm.tendsto x.val).comp
    (lp.hasSum_single (p := 2) (by norm_num) x.val)
  obtain ⟨s, hs⟩ := (hlim.eventually (Ioi_mem_nhds hx)).exists
  let V : Set (s → ℚ) := {v | R < ‖finiteVector s v‖}
  have hV : IsOpen V := isOpen_lt continuous_const (continuous_finiteVector s).norm
  have hxV : finiteCoordinates s x ∈ V := by
    change R < ‖finiteVector s (finiteCoordinates s x)‖
    rwa [finiteVector_finiteCoordinates]
  have : CompletelyRegularSpace ℚ := inferInstance
  have : CompletelyRegularSpace (s → ℚ) := inferInstance
  have : Countable (s → ℚ) := inferInstance
  have : ZeroDimensionalSpace (s → ℚ) := inferInstance
  obtain ⟨U, hU, hxU, hUV⟩ := exists_isClopen_mem_of_isOpen hV hxV
  refine ⟨finiteCoordinates s ⁻¹' U, hU.preimage (continuous_finiteCoordinates s), hxU, ?_⟩
  intro y hy
  exact (hUV hy).trans_le (norm_finiteVector_le s y)

/-- Every nonempty clopen contains a nonempty clopen patch of arbitrarily large norm. -/
theorem exists_high_clopen_patch (U : Set CompleteErdosSpace) (hU : IsClopen U)
    (hne : U.Nonempty) (R : ℝ) :
    ∃ W : Set CompleteErdosSpace, IsClopen W ∧ W.Nonempty ∧ W ⊆ U ∧
      ∀ x ∈ W, R < ‖x.val‖ := by
  obtain ⟨x, hx, hnorm⟩ := exists_norm_gt_of_isClopen hU hne R
  obtain ⟨W, hW, hxW, hWh⟩ := exists_clopen_norm_gt hnorm
  exact ⟨U ∩ W, hU.inter hW, ⟨x, hx, hxW⟩, inter_subset_left, fun _ h ↦ hWh _ h.2⟩

/-- No sequence of nonempty clopen sets refines every nonempty clopen of complete Erdős space. -/
theorem no_countable_clopen_pi_base (H : ℕ → Set CompleteErdosSpace)
    (hH : ∀ n, IsClopen (H n)) (hne : ∀ n, (H n).Nonempty) :
    ∃ U : Set CompleteErdosSpace, IsClopen U ∧ U.Nonempty ∧ ∀ n, ¬H n ⊆ U :=
  exists_clopen_avoiding_countable_refinement (fun x ↦ ‖x.val‖)
    continuous_subtypeVal.norm 0 exists_high_clopen_patch H hH hne

end CompleteErdosSpace

namespace CompleteErdosInfinity

/-- The puncture of the dispersion extension is homeomorphic to complete Erdős space. -/
def punctureHomeomorph : CompleteErdosSpace ≃ₜ {z : CompleteErdosInfinity // z ≠ point} where
  toFun x := ⟨ofErdos x, ofErdos_ne_point x⟩
  invFun := punctureRecover
  left_inv _ := ofErdos_injective (ofErdos_punctureRecover _)
  right_inv z := Subtype.ext (ofErdos_punctureRecover z)
  continuous_toFun := continuous_ofErdos.subtype_mk _
  continuous_invFun := continuous_punctureRecover

/-- The puncture of the Polish dispersion extension has no countable clopen algebra pi-base. -/
theorem puncture_no_countable_clopen_pi_base
    (H : ℕ → Set {z : CompleteErdosInfinity // z ≠ point})
    (hH : ∀ n, IsClopen (H n)) (hne : ∀ n, (H n).Nonempty) :
    ∃ U : Set {z : CompleteErdosInfinity // z ≠ point},
      IsClopen U ∧ U.Nonempty ∧ ∀ n, ¬H n ⊆ U := by
  let e := punctureHomeomorph
  obtain ⟨U, hU, hUn, hUH⟩ := CompleteErdosSpace.no_countable_clopen_pi_base
    (fun n ↦ e ⁻¹' H n) (fun n ↦ (hH n).preimage e.continuous)
    (fun n ↦ (hne n).preimage e.surjective)
  refine ⟨e.symm ⁻¹' U, hU.preimage e.symm.continuous, hUn.preimage e.symm.surjective, ?_⟩
  intro n hsub
  apply hUH n
  intro x hx
  have h := hsub hx
  simpa only [mem_preimage, e.symm_apply_apply] using h

end CompleteErdosInfinity

end TopologyByExample
