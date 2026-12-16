/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Logic.Equiv.Nat
public import Mathlib.Topology.Algebra.InfiniteSum.Constructions
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.MetricSpace.Perfect
public import TopologyByExample.Spaces.CompleteErdosTruncation
public import TopologyByExample.Spaces.ErdosDimension
public import TopologyByExample.Spaces.SparseTwin013
public import TopologyByExample.Spaces.SparseTwin030
public import TopologyByExample.Theorems.SparseTwin022

/-!
# `TopologyByExample.Spaces.ErdosProfile`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.ErdosSquare
section _Consolidated_001

/-!
# Coordinate splitting for complete Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology Equiv
open scoped ENNReal

namespace TopologyByExample.CompleteErdos

/-- Restrict an ℓ² sequence along an injection of its coordinates. -/
def restrictLinear {α β : Type*} (f : α → β) (hf : Function.Injective f) :
    lp (fun _ : β ↦ ℝ) 2 →ₗ[ℝ] lp (fun _ : α ↦ ℝ) 2 where
  toFun x := ⟨fun i ↦ x (f i), memℓp_gen
    (((lp.memℓp x).summable (by norm_num)).comp_injective hf)⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- Coordinate restriction cannot increase the norm. -/
theorem norm_restrictLinear_le {α β : Type*} (f : α → β) (hf : Function.Injective f)
    (x : lp (fun _ : β ↦ ℝ) 2) : ‖restrictLinear f hf x‖ ≤ ‖x‖ := by
  apply lp.norm_le_of_tsum_le (by norm_num) (norm_nonneg _)
  rw [lp.norm_rpow_eq_tsum (by norm_num)]
  exact (((lp.memℓp x).summable (by norm_num)).comp_injective hf).tsum_le_tsum_of_inj
    f hf (fun _ _ ↦ by positivity) (fun _ ↦ le_rfl)
    ((lp.memℓp x).summable (by norm_num))

/-- Coordinate restriction as a continuous linear map. -/
def restrictCLM {α β : Type*} (f : α → β) (hf : Function.Injective f) :
    lp (fun _ : β ↦ ℝ) 2 →L[ℝ] lp (fun _ : α ↦ ℝ) 2 :=
  (restrictLinear f hf).mkContinuous 1 (fun x ↦ by
    simpa using norm_restrictLinear_le f hf x)

/-- Joining two square-summable sequences on a disjoint sum of indices. -/
def joinLinear : Ambient × Ambient →ₗ[ℝ] lp (fun _ : ℕ ⊕ ℕ ↦ ℝ) 2 where
  toFun x := ⟨Sum.elim x.1 x.2, memℓp_gen (Summable.sum _
    ((lp.memℓp x.1).summable (by norm_num))
    ((lp.memℓp x.2).summable (by norm_num)))⟩
  map_add' x y := by apply lp.ext; funext i; cases i <;> rfl
  map_smul' r x := by apply lp.ext; funext i; cases i <;> rfl

/-- The squared norm of a joined sequence is the sum of the squared norms. -/
theorem norm_join_sq (x : Ambient × Ambient) :
    ‖joinLinear x‖ ^ 2 = ‖x.1‖ ^ 2 + ‖x.2‖ ^ 2 := by
  have h : (∑' i, ‖(joinLinear x) i‖ ^ (2 : ℝ≥0∞).toReal) =
      (∑' i, ‖x.1 i‖ ^ (2 : ℝ≥0∞).toReal) +
      (∑' i, ‖x.2 i‖ ^ (2 : ℝ≥0∞).toReal) :=
    Summable.tsum_sum ((lp.memℓp x.1).summable (by norm_num))
      ((lp.memℓp x.2).summable (by norm_num))
  rw [← lp.norm_rpow_eq_tsum (by norm_num),
    ← lp.norm_rpow_eq_tsum (by norm_num), ← lp.norm_rpow_eq_tsum (by norm_num)] at h
  simpa only [ENNReal.toReal_ofNat, Real.rpow_two] using h

/-- Joining is bounded for the usual maximum norm on the product. -/
theorem norm_join_le (x : Ambient × Ambient) : ‖joinLinear x‖ ≤ 2 * ‖x‖ := by
  have h := norm_join_sq x
  have h₁ := norm_fst_le x
  have h₂ := norm_snd_le x
  have h₀ := norm_nonneg (joinLinear x)
  have h₃ := norm_nonneg x.1
  have h₄ := norm_nonneg x.2
  have h₅ := norm_nonneg x
  nlinarith [sq_nonneg (‖x‖ - ‖x.1‖), sq_nonneg (‖x‖ - ‖x.2‖)]

/-- Joining as a continuous linear map. -/
def joinCLM : Ambient × Ambient →L[ℝ] lp (fun _ : ℕ ⊕ ℕ ↦ ℝ) 2 :=
  joinLinear.mkContinuous 2 norm_join_le

/-- Merge two sequences using the standard even/odd bijection. -/
def mergeCLM : Ambient × Ambient →L[ℝ] Ambient :=
  (restrictCLM natSumNatEquivNat.symm natSumNatEquivNat.symm.injective).comp joinCLM

/-- The first coordinate subsequence. -/
def leftCLM : Ambient →L[ℝ] Ambient :=
  restrictCLM (fun i ↦ natSumNatEquivNat (Sum.inl i))
    (natSumNatEquivNat.injective.comp Sum.inl_injective)

/-- The second coordinate subsequence. -/
def rightCLM : Ambient →L[ℝ] Ambient :=
  restrictCLM (fun i ↦ natSumNatEquivNat (Sum.inr i))
    (natSumNatEquivNat.injective.comp Sum.inr_injective)

/-- Complete Erdős space is homeomorphic to its square. -/
def squareHomeomorph : CompleteErdos ≃ₜ CompleteErdos × CompleteErdos where
  toFun x := (⟨leftCLM x.val, fun i ↦ x.property _⟩,
    ⟨rightCLM x.val, fun i ↦ x.property _⟩)
  invFun x := ⟨mergeCLM (x.1.val, x.2.val), by
    intro i
    change Sum.elim x.1.val x.2.val (natSumNatEquivNat.symm i) ∈ coordinates
    cases natSumNatEquivNat.symm i with
    | inl j => exact x.1.property j
    | inr j => exact x.2.property j⟩
  left_inv x := by
    apply Subtype.ext
    apply lp.ext
    funext i
    change Sum.elim (fun j ↦ x.val (natSumNatEquivNat (Sum.inl j)))
      (fun j ↦ x.val (natSumNatEquivNat (Sum.inr j))) (natSumNatEquivNat.symm i) = x.val i
    have h := natSumNatEquivNat.apply_symm_apply i
    cases he : natSumNatEquivNat.symm i <;> simpa [he] using congrArg x.val h
  right_inv x := by
    apply Prod.ext <;> apply Subtype.ext <;> apply lp.ext <;> funext i
    · change Sum.elim x.1.val x.2.val
        (natSumNatEquivNat.symm (natSumNatEquivNat (Sum.inl i))) = x.1.val i
      simp
    · change Sum.elim x.1.val x.2.val
        (natSumNatEquivNat.symm (natSumNatEquivNat (Sum.inr i))) = x.2.val i
      simp
  continuous_toFun := ((leftCLM.continuous.comp continuous_subtypeVal).subtype_mk _).prodMk
    ((rightCLM.continuous.comp continuous_subtypeVal).subtype_mk _)
  continuous_invFun := continuous_induced_rng.mpr (mergeCLM.continuous.comp
    ((continuous_subtypeVal.comp continuous_fst).prodMk
      (continuous_subtypeVal.comp continuous_snd)))

end TopologyByExample.CompleteErdos

end
end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.ErdosNonSigmaCompact
section _Consolidated_002

/-!
# Compact subsets of complete Erdős space have empty interior

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Filter Topology Metric
open scoped ENNReal

namespace TopologyByExample.CompleteErdos

/-- Inserting a reciprocal at a zero coordinate changes distance by exactly that reciprocal. -/
theorem dist_insertReciprocal (x : CompleteErdos) (i : ℕ) (hi : x.val i = 0) (n : ℕ) :
    dist (insertReciprocal x i hi n) x = 1 / ((n : ℝ) + 1) := by
  rw [Subtype.dist_eq, dist_eq_norm]
  simp [insertReciprocal, lp.norm_single (by norm_num : (0 : ℝ≥0∞) < 2),
    abs_of_nonneg (by positivity : 0 ≤ (n : ℝ) + 1)]

/-- A compact metric set cannot contain an infinite uniformly separated sequence. -/
theorem no_compact_separated_sequence {X : Type*} [MetricSpace X] {K : Set X}
    (hK : IsCompact K) (u : ℕ → X) (hu : ∀ n, u n ∈ K) (ε : ℝ) (hε : 0 < ε)
    (hsep : ∀ n m, n ≠ m → ε ≤ dist (u n) (u m)) : False := by
  obtain ⟨z, _, φ, hφ, hz⟩ := hK.tendsto_subseq hu
  have hd : Tendsto (fun n ↦ dist (u (φ n)) (u (φ (n + 1)))) atTop (𝓝 (0 : ℝ)) := by
    simpa only [Function.comp_apply, dist_self] using
      hz.dist (hz.comp (tendsto_add_atTop_nat 1))
  have hle : ε ≤ 0 := ge_of_tendsto hd
    (.of_forall fun n ↦ hsep (φ n) (φ (n + 1)) (ne_of_lt (hφ (Nat.lt_succ_self n))))
  exact (not_le_of_gt hε) hle

/-- Every compact subset has empty interior. -/
theorem interior_eq_empty_of_isCompact {K : Set CompleteErdos} (hK : IsCompact K) :
    interior K = ∅ := by
  by_contra hne
  obtain ⟨x, hx, hxK⟩ := dense_finiteStages.exists_mem_open isOpen_interior
    (Set.ne_empty_iff_nonempty.mp hne)
  obtain ⟨N, hN⟩ := mem_iUnion.mp hx
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp (isOpen_interior.mem_nhds hxK)
  obtain ⟨k, hk⟩ : ∃ k : ℕ, 1 / ((k : ℝ) + 1) < ε :=
    ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually_lt_const hε).exists
  let u : ℕ → CompleteErdos := fun n ↦ insertReciprocal x (N + n)
    (hN (N + n) (Nat.le_add_right N n)) k
  have huK : ∀ n, u n ∈ K := by
    intro n
    apply interior_subset
    apply hball
    change dist (insertReciprocal x (N + n) _ k) x < ε
    rw [dist_insertReciprocal]
    exact hk
  have hsep : ∀ n m, n ≠ m → 1 / ((k : ℝ) + 1) ≤ dist (u n) (u m) := by
    intro n m hnm
    have h := lp.norm_apply_le_norm (by norm_num : (2 : ℝ≥0∞) ≠ 0)
      ((u n).val - (u m).val) (N + n)
    have hn : (u n).val (N + n) = 1 / ((k : ℝ) + 1) := insertReciprocal_at _ _ _ _
    have hm : (u m).val (N + n) = 0 := by
      rw [insertReciprocal_away _ _ _ _ _ (by omega)]
      exact hN _ (by omega)
    simpa only [Subtype.dist_eq, dist_eq_norm, lp.coeFn_sub, Pi.sub_apply, hn, hm,
      sub_zero, Real.norm_eq_abs, abs_of_pos (by positivity : 0 < 1 / ((k : ℝ) + 1))] using h
  exact no_compact_separated_sequence hK u huK (1 / ((k : ℝ) + 1))
    (by positivity) hsep

/-- Complete Erdős space is not σ-compact. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace CompleteErdos := by
  intro h
  let := h
  obtain ⟨n, hn⟩ := nonempty_interior_of_iUnion_of_closed
    (fun n ↦ (isCompact_compactCovering CompleteErdos n).isClosed)
    (iUnion_compactCovering CompleteErdos)
  rw [interior_eq_empty_of_isCompact (isCompact_compactCovering CompleteErdos n)] at hn
  exact Set.not_nonempty_empty hn

end TopologyByExample.CompleteErdos

end
end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.ErdosProfile
section _Consolidated_003

/-!
# The property profile of complete Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.CompleteErdos

/-- The coordinate map into the product of the coordinate alphabet. -/
def coordinateMap (x : CompleteErdos) : ℕ → coordinates := fun i ↦ ⟨x.val i, x.property i⟩

/-- The coordinate map is continuous, though it does not induce the norm topology. -/
theorem continuous_coordinateMap : Continuous coordinateMap :=
  continuous_pi fun i ↦ (continuous_coordinate i).subtype_mk _

/-- The coordinate map is injective. -/
theorem coordinateMap_injective : Function.Injective coordinateMap := by
  intro x y h
  apply Subtype.ext
  apply lp.ext
  funext i
  exact congrArg Subtype.val (congrFun h i)

instance : TotallySeparatedSpace CompleteErdos := by
  have : ZeroDimensionalSpace coordinates := countable_coordinates.zeroDimensionalSpace
  exact totallySeparatedSpace_of_injective continuous_coordinateMap coordinateMap_injective

/-- Complete Erdős space has cardinality continuum. -/
theorem cardinal_mk : #CompleteErdos = 𝔠 := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  obtain ⟨f, _, _, hf⟩ := (PerfectSpace.univ_perfect (α := CompleteErdos)).exists_nat_bool_injection
    (show (univ : Set CompleteErdos).Nonempty from Set.univ_nonempty)
  have h := Cardinal.mk_le_of_injective hf
  simpa [Cardinal.mk_arrow] using h

/-- Complete Erdős space has no isolated points. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint CompleteErdos := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  exact not_isOpen_singleton x hx

end TopologyByExample.CompleteErdos

end
end
end _Consolidated_003
