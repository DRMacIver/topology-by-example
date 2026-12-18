/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.CWComplexExclusions
public import Mathlib.Topology.Algebra.Module.FiniteDimension
public import Mathlib.LinearAlgebra.Dimension.Finite
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# Recognising finite-dimensional real vector spaces

An independent family embeds a cube as a closed subspace. This bounds the
algebraic dimension in terms of the covering dimension, without a norm or
local convexity assumption on the vector topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Module Cardinal

namespace TopologyByExample.VectorRecognition

variable {X : Type*} [TopologicalSpace X]

section Linear

variable [AddCommGroup X] [Module ℝ X] [IsTopologicalAddGroup X] [ContinuousSMul ℝ X]
  [T0Space X]

/-- Independent vectors give a closed copy of a cube. -/
theorem rank_lt_succ {n : ℕ} (h : CoveringDimLe X n) :
    Module.rank ℝ X < ↑(n + 1 : ℕ) := by
  by_contra! hle
  obtain ⟨v, hv⟩ := exists_linearIndependent_of_le_rank hle
  let f : (Fin (n + 1) → unitInterval) → X := fun t ↦ ∑ i, (t i : ℝ) • v i
  have hc : Continuous f := by unfold f; fun_prop
  have hi : Function.Injective f := by
    intro s t he
    exact funext fun i ↦ Subtype.ext ((Fintype.linearIndependent_iffₛ.mp hv)
      (fun j ↦ (s j : ℝ)) (fun j ↦ (t j : ℝ)) he i)
  exact PolishSpaces.not_coveringDimLe_fin_unitInterval n
    (PolishSpaces.coveringDimLe_of_isClosedEmbedding (hc.isClosedEmbedding hi) h)

/-- A finite upper bound for the covering dimension also bounds the linear dimension. -/
theorem finite_of_coveringDimLe {n : ℕ} (h : CoveringDimLe X n) :
    FiniteDimensional ℝ X ∧ Module.finrank ℝ X ≤ n := by
  have hr := rank_lt_succ h
  have hf := Module.rank_lt_aleph0_iff.mp (hr.trans Cardinal.natCast_lt_aleph0)
  exact ⟨hf, Nat.le_of_lt_succ (FiniteDimensional.finrank_lt_iff_rank_lt.mpr hr)⟩

/-- Coordinates in a finite basis are global Euclidean coordinates. -/
theorem euclidean [FiniteDimensional ℝ X] :
    Nonempty (X ≃ₜ (Fin (Module.finrank ℝ X) → ℝ)) :=
  ⟨(Module.finBasis ℝ X).equivFun.toContinuousLinearEquiv.toHomeomorph⟩

end Linear

variable [T0Space X] [h : RealVectorTopologySpace X]

/-- The one-dimensional nontrivial case is the real line. -/
theorem line [Nontrivial X] [DimAtMostOneSpace X] : Nonempty (X ≃ₜ ℝ) := by
  obtain ⟨a, b, c, d⟩ := h.out
  obtain ⟨hf, hle⟩ := finite_of_coveringDimLe (DimAtMostOneSpace.out (X := X))
  have he : Module.finrank ℝ X = Module.finrank ℝ ℝ := by
    rw [Module.finrank_self]
    exact le_antisymm hle (Module.finrank_pos (R := ℝ) (M := X))
  exact ⟨(LinearEquiv.ofFinrankEq _ _ he).toContinuousLinearEquiv.toHomeomorph⟩

/-- A finite covering dimension gives global Euclidean coordinates. -/
theorem of_finite [FiniteDimensionalSpace X] : ∃ n : ℕ, Nonempty (X ≃ₜ (Fin n → ℝ)) := by
  obtain ⟨a, b, c, d⟩ := h.out
  obtain ⟨_, hn⟩ := FiniteDimensionalSpace.out (X := X)
  have := (finite_of_coveringDimLe hn).1
  exact ⟨_, euclidean⟩

/-- Local compactness gives global Euclidean coordinates by Riesz's theorem. -/
theorem of_localCompact [WeaklyLocallyCompactSpace X] :
    ∃ n : ℕ, Nonempty (X ≃ₜ (Fin n → ℝ)) := by
  obtain ⟨a, b, c, d⟩ := h.out
  have : FiniteDimensional ℝ X := FiniteDimensional.of_locallyCompactSpace ℝ
  exact ⟨_, euclidean⟩

omit [T0Space X] h in
private theorem manifold {n : ℕ} (e : X ≃ₜ (Fin n → ℝ)) : LocalModels.Manifold false X :=
  (LocalModels.manifold_iff e).mpr
    ⟨⟨n, LocalModels.self⟩, inferInstance, inferInstance⟩

/-- The locally compact case is a second-countable manifold without boundary. -/
theorem manifold_of_localCompact [WeaklyLocallyCompactSpace X] :
    LocalModels.Manifold false X := by
  obtain ⟨_, ⟨e⟩⟩ := of_localCompact (X := X)
  exact manifold e

/-- The finite covering dimension case is a second-countable manifold without boundary. -/
theorem manifold_of_finite [FiniteDimensionalSpace X] : LocalModels.Manifold false X := by
  obtain ⟨_, ⟨e⟩⟩ := of_finite (X := X)
  exact manifold e

private theorem refineBall {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {d m : ℕ} (hd : CoveringDimLe (Metric.closedBall (0 : E) 1) d)
    (U : Fin m → Set E) (ho : ∀ i, IsOpen (U i)) (hu : (⋃ i, U i) = Set.univ)
    (r : ℝ) (hr : 0 < r) :
    ∃ V : Fin m → Set E, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧
      ∀ x : E, ‖x‖ < r → (∃ i, x ∈ V i) ∧ {i | x ∈ V i}.ncard ≤ d + 1 := by
  let e : E ≃ₜ E := Homeomorph.smulOfNeZero r hr.ne'
  let B := Metric.closedBall (0 : E) 1
  let f : B → E := e ∘ Subtype.val
  have hf : Continuous f := e.continuous.comp continuous_subtypeVal
  obtain ⟨W, hW, hsub, hcov, hord⟩ := hd m (fun i ↦ f ⁻¹' U i)
    (fun i ↦ (ho i).preimage hf) (by rw [← preimage_iUnion, hu, preimage_univ])
  choose A ha he using fun i ↦ isOpen_induced_iff.mp (hW i)
  let V := fun i ↦ e.symm ⁻¹' A i ∩ U i
  refine ⟨V, fun i ↦ ((ha i).preimage e.symm.continuous).inter (ho i),
    fun _ ↦ inter_subset_right, fun x hx ↦ ?_⟩
  have hy : e.symm x ∈ B := by
    rw [Metric.mem_closedBall, dist_zero_right]
    change ‖r⁻¹ • x‖ ≤ 1
    rw [norm_smul, norm_inv, Real.norm_eq_abs, abs_of_pos hr, inv_mul_le_iff₀ hr, mul_one]
    exact hx.le
  let y : B := ⟨e.symm x, hy⟩
  have hxy : f y = x := e.apply_symm_apply x
  constructor
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ y : y ∈ ⋃ i, W i)
    have hi' : f y ∈ U i := hsub i hi
    rw [← he] at hi
    exact ⟨i, hi, hxy ▸ hi'⟩
  · refine (Set.ncard_le_ncard ?_ (Set.toFinite _)).trans (hord y)
    intro i hi
    change y ∈ W i
    rw [← he]
    exact hi.1

/-- Finite-dimensional Euclidean space has finite covering dimension.
Refine the cover separately on open shells of width two using a larger closed
ball. No point lies in more than two shells. -/
theorem finite_euclidean (n : ℕ) : FiniteDimensionalSpace (Fin n → ℝ) := by
  obtain ⟨d, hd⟩ := (CWComplexes.finiteDimensional_closedBall_fin n).out
  refine ⟨2 * d + 1, fun m U ho hu ↦ ?_⟩
  choose V hV hsub hball using fun k : ℕ ↦ refineBall hd U ho hu (k + 1) (by positivity)
  let S (k : ℕ) := {x : Fin n → ℝ | (k : ℝ) < ‖x‖ + 1 ∧ ‖x‖ < k + 1}
  have hopen (k : ℕ) : IsOpen (S k) :=
    (isOpen_lt continuous_const (continuous_norm.add continuous_const)).inter
      (isOpen_lt continuous_norm continuous_const)
  let W (i : Fin m) := ⋃ k : ℕ, S k ∩ V k i
  have hs (x : Fin n → ℝ) : x ∈ S ⌊‖x‖⌋₊ :=
    ⟨(Nat.floor_le (norm_nonneg x)).trans_lt (lt_add_one _), Nat.lt_floor_add_one _⟩
  refine ⟨W, fun i ↦ isOpen_iUnion fun k ↦ (hopen k).inter (hV k i),
    fun i ↦ iUnion_subset fun k ↦ inter_subset_right.trans (hsub k i),
    eq_univ_of_forall (fun x ↦ ?_), fun x ↦ ?_⟩
  · obtain ⟨i, hi⟩ := (hball _ x (hs x).2).1
    exact mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨_, hs x, hi⟩⟩
  let j := ⌊‖x‖⌋₊
  have h1 : (j : ℝ) ≤ ‖x‖ := Nat.floor_le (norm_nonneg x)
  have h2 : ‖x‖ < (j : ℝ) + 1 := Nat.lt_floor_add_one _
  have h3 : ‖x‖ < ((j + 1 : ℕ) : ℝ) + 1 := by push_cast; linarith
  refine (Set.ncard_le_ncard ?_ (Set.toFinite _)).trans
    ((Set.ncard_union_le _ _).trans ((Nat.add_le_add
      (hball j x h2).2 (hball (j + 1) x h3).2).trans (by omega)))
  intro i hi
  obtain ⟨k, hk, hv⟩ := mem_iUnion.mp hi
  have hl : j < k + 1 := by exact_mod_cast h1.trans_lt hk.2
  have hr : k < j + 2 := by
    have : (k : ℝ) < (j : ℝ) + 2 := by linarith [hk.1]
    exact_mod_cast this
  rcases (show k = j ∨ k = j + 1 by omega) with rfl | rfl
  · exact Or.inl hv
  · exact Or.inr hv

/-- A locally compact T₀ vector space has finite covering dimension. -/
theorem finite_of_localCompact [WeaklyLocallyCompactSpace X] : FiniteDimensionalSpace X := by
  obtain ⟨n, ⟨e⟩⟩ := of_localCompact (X := X)
  obtain ⟨d, hd⟩ := (finite_euclidean n).out
  exact ⟨d, Homeomorph.coveringDimLe_of_homeomorph e.symm hd⟩

end TopologyByExample.VectorRecognition
