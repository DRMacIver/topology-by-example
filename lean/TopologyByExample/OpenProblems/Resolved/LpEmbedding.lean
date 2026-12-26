/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import Mathlib.Topology.DenseEmbedding
import TopologyByExample.Theorems.CpInterpolation
import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblems
import Mathlib.Combinatorics.Colex
import Mathlib.Topology.Compactification.StoneCech

/-!
# Closed copies of finite powers in the dual space `L_p(X)`

For a finite index set a tuple of points of `X` is sent to the sum of the evaluations at its
entries, with different powers of two as coefficients. This is a closed embedding of the finite
power of `X` in `L_p(X)`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.LpEmbedding

open TkachukCpOpenProblems

variable {X : Type} [TopologicalSpace X]

private theorem exists_function [T35Space X] {s : Set X} (hs : s.Finite) (v : X → ℝ) :
    ∃ f : CpSpace X, ∀ x ∈ s, f.val x = v x := by
  obtain ⟨g, hg⟩ := PointwiseFunctionSpace.exists_interpolant hs v
  exact ⟨⟨g.toFun, g.toContinuousMap.continuous⟩, hg⟩

/-- The functional given by finitely many points with coefficients. -/
@[expose] def comb {ι : Type} [Fintype ι] (c : ι → ℝ) (y : ι → X) : LpSpace X :=
  ⟨⟨fun f ↦ ∑ i, c i * f.val (y i), continuous_finsetSum _ fun i _ ↦ continuous_const.mul
    ((continuous_apply (y i)).comp
      (continuous_subtypeVal : Continuous (Subtype.val : {f : X → ℝ // Continuous f} → X → ℝ)))⟩,
    fun f g ↦ by simp only [mul_add, Finset.sum_add_distrib],
    fun a f ↦ by simp only [Finset.mul_sum, mul_left_comm]⟩

theorem inducing_val : IsInducing fun ℓ : LpSpace X ↦ ℓ.val.val :=
  (IsInducing.mk rfl : IsInducing (Subtype.val :
    {f : CpSpace X → ℝ // Continuous f} → CpSpace X → ℝ)).comp (IsInducing.mk rfl)

theorem continuous_comb {ι : Type} [Fintype ι] (c : ι → ℝ) :
    Continuous (comb c : (ι → X) → LpSpace X) :=
  inducing_val.continuous_iff.2 <| continuous_pi fun f ↦ continuous_finsetSum _ fun i _ ↦
    continuous_const.mul (f.property.comp (continuous_apply i))

/-- A continuous linear functional vanishes on the functions vanishing on some finite set. -/
private theorem exists_support (ℓ : LpSpace X) :
    ∃ F : Finset X, ∀ f : CpSpace X, (∀ x ∈ F, f.val x = 0) → ℓ.val.val f = 0 := by
  have hz : ℓ.val.val ⟨fun _ ↦ 0, continuous_const⟩ = 0 := by
    have := ℓ.property.2 0 ⟨fun _ ↦ 0, continuous_const⟩
    simpa only [zero_mul] using this
  obtain ⟨F, u, hu, hF⟩ := Solutions.TbeOp3534.exists_finset_of_isOpen
    (O := ℓ.val.val ⁻¹' Metric.ball 0 1) (Metric.isOpen_ball.preimage ℓ.val.property)
    (f := ⟨fun _ ↦ 0, continuous_const⟩)
    (show ℓ.val.val _ ∈ Metric.ball 0 1 by rw [hz]; exact Metric.mem_ball_self one_pos)
  refine ⟨F, fun f hf ↦ ?_⟩
  by_contra hne
  have h1 := hF ⟨fun t ↦ (ℓ.val.val f)⁻¹ * f.val t, continuous_const.mul f.property⟩ fun x hx ↦ by
    simpa only [hf x hx, mul_zero] using (hu x hx).2
  have h1 : ℓ.val.val ⟨fun t ↦ (ℓ.val.val f)⁻¹ * f.val t, continuous_const.mul f.property⟩ ∈
      Metric.ball 0 1 := h1
  rw [ℓ.property.2, inv_mul_cancel₀ hne] at h1
  simp only [Metric.mem_ball, dist_zero_right, norm_one, lt_irrefl] at h1

section Weights

variable {ι : Type} [Fintype ι]

/-- Coefficients for which different subsets have different sums. -/
@[expose] noncomputable def weight (i : ι) : ℝ := 2 ^ (Fintype.equivFin ι i : ℕ)

private theorem weight_sum_injective {s t : Finset ι}
    (h : ∑ i ∈ s, weight i = ∑ i ∈ t, weight i) : s = t := by
  have hinj : Function.Injective fun i : ι ↦ (Fintype.equivFin ι i : ℕ) :=
    Fin.val_injective.comp (Fintype.equivFin ι).injective
  have h1 (s : Finset ι) : ((∑ k ∈ s.map ⟨_, hinj⟩, 2 ^ k : ℕ) : ℝ) = ∑ i ∈ s, weight i := by
    simp only [Finset.sum_map, Nat.cast_sum, Nat.cast_pow, Nat.cast_ofNat, weight,
      Function.Embedding.coeFn_mk]
  rw [← h1, ← h1, Nat.cast_inj] at h
  exact Finset.map_injective _ (Finset.geomSum_injective le_rfl h)

theorem comb_injective [T35Space X] :
    Function.Injective (comb weight : (ι → X) → LpSpace X) := by
  classical
  intro y z h
  funext i
  obtain ⟨f, hf⟩ := exists_function (s := range y ∪ range z)
    ((finite_range y).union (finite_range z)) fun x ↦ if x = y i then 1 else 0
  have h1 : ∑ j, weight j * f.val (y j) = ∑ j, weight j * f.val (z j) :=
    congrFun (congrArg (fun ℓ : LpSpace X ↦ ℓ.val.val) h) f
  simp only [fun j ↦ hf (y j) (Or.inl (mem_range_self j)),
    fun j ↦ hf (z j) (Or.inr (mem_range_self j)), mul_ite, mul_one, mul_zero,
    ← Finset.sum_filter] at h1
  have h2 := weight_sum_injective h1
  have h3 : i ∈ Finset.univ.filter fun j ↦ y j = y i :=
    Finset.mem_filter.2 ⟨Finset.mem_univ i, rfl⟩
  rw [h2] at h3
  exact (Finset.mem_filter.1 h3).2.symm

/-- Limits of tuples along which the functionals converge pointwise have entries in `X`. -/
private theorem exists_limit (𝒱 : Ultrafilter (ι → X)) {p : ι → StoneCech X}
    (hp : ∀ i, Tendsto (fun y : ι → X ↦ stoneCechUnit (y i)) 𝒱 (𝓝 (p i))) (ℓ : CpSpace X → ℝ)
    {F : Finset X} (hF : ∀ f : CpSpace X, (∀ x ∈ F, f.val x = 0) → ℓ f = 0)
    (hℓ : ∀ f : CpSpace X, Tendsto (fun y : ι → X ↦ ∑ j, weight j * f.val (y j)) 𝒱 (𝓝 (ℓ f)))
    (i : ι) : ∃ x, stoneCechUnit x = p i := by
  by_contra! hne
  let E : Set (StoneCech X) := stoneCechUnit '' (F : Set X) ∪ {q | q ∈ range p ∧ q ≠ p i}
  have hE : E.Finite := (F.finite_toSet.image _).union
    ((finite_range p).subset fun q hq ↦ hq.1)
  have hdis : Disjoint E {p i} := disjoint_singleton_right.2 fun h ↦ by
    rcases h with ⟨x, -, hx⟩ | h
    · exact hne x hx
    · exact h.2 rfl
  obtain ⟨g, hg0, hg1, -⟩ :=
    exists_continuous_zero_one_of_isClosed hE.isClosed isClosed_singleton hdis
  let f : CpSpace X := ⟨fun x ↦ g (stoneCechUnit x), g.continuous.comp continuous_stoneCechUnit⟩
  have h0 : ℓ f = 0 := hF f fun x hx ↦ hg0 (Or.inl ⟨x, hx, rfl⟩)
  have h2 : Tendsto (fun y : ι → X ↦ ∑ j, weight j * f.val (y j)) 𝒱
      (𝓝 (∑ j, weight j * g (p j))) :=
    tendsto_finsetSum _ fun j _ ↦ tendsto_const_nhds.mul
      ((g.continuous.tendsto (p j)).comp (hp j))
  have h3 := tendsto_nhds_unique (hℓ f) h2
  have h4 : ∀ j, 0 ≤ weight j * g (p j) := fun j ↦ by
    refine mul_nonneg (pow_nonneg zero_le_two _) ?_
    by_cases h : p j = p i
    · rw [h, hg1 rfl]
      exact zero_le_one
    · exact (hg0 (Or.inr ⟨mem_range_self j, h⟩)).ge
  have h5 := (Finset.sum_eq_zero_iff_of_nonneg fun j _ ↦ h4 j).1 (h3.symm.trans h0) i
    (Finset.mem_univ i)
  rw [hg1 rfl, Pi.one_apply, mul_one] at h5
  exact pow_ne_zero _ two_ne_zero h5

private theorem exists_lim {K : Type} [TopologicalSpace K] [CompactSpace K] (𝒲 : Ultrafilter K) :
    ∃ p, (𝒲 : Filter K) ≤ 𝓝 p :=
  let ⟨p, _, hp⟩ := isCompact_univ.ultrafilter_le_nhds 𝒲 (by simp)
  ⟨p, hp⟩

private theorem exists_tendsto [T35Space X] (𝒱 : Ultrafilter (ι → X)) (ℓ : CpSpace X → ℝ)
    {F : Finset X} (hF : ∀ f : CpSpace X, (∀ x ∈ F, f.val x = 0) → ℓ f = 0)
    (hℓ : ∀ f : CpSpace X, Tendsto (fun y : ι → X ↦ ∑ j, weight j * f.val (y j)) 𝒱 (𝓝 (ℓ f))) :
    ∃ x : ι → X, Tendsto id (𝒱 : Filter (ι → X)) (𝓝 x) := by
  choose p hp using fun i ↦ exists_lim (𝒱.map fun y ↦ stoneCechUnit (y i))
  choose x hx using exists_limit 𝒱 hp ℓ hF hℓ
  refine ⟨x, tendsto_pi_nhds.2 fun i ↦ ?_⟩
  have : IsInducing (stoneCechUnit : X → StoneCech X) := isEmbedding_stoneCechUnit.isInducing
  refine this.tendsto_nhds_iff.2 ?_
  rw [hx]
  exact hp i

theorem isClosedMap_comb [T35Space X] : IsClosedMap (comb weight : (ι → X) → LpSpace X) := by
  intro K hK
  refine isClosed_of_closure_subset fun ℓ hℓ ↦ ?_
  obtain ⟨𝒰, hK𝒰, h𝒰⟩ := mem_closure_iff_ultrafilter.1 hℓ
  obtain ⟨𝒱, hKV, rfl⟩ : ∃ 𝒱 : Ultrafilter (ι → X), K ∈ 𝒱 ∧ 𝒱.map (comb weight) = 𝒰 :=
    ⟨.ofComapInfPrincipal hK𝒰, Ultrafilter.ofComapInfPrincipal_mem hK𝒰,
      Ultrafilter.ofComapInfPrincipal_eq_of_map hK𝒰⟩
  have hlim : Tendsto (comb weight) (𝒱 : Filter (ι → X)) (𝓝 ℓ) := h𝒰
  have : T2Space (LpSpace X) :=
    have : T2Space (CpSpace (CpSpace X)) := inferInstanceAs (T2Space {f : CpSpace X → ℝ //
      Continuous f})
    inferInstance
  obtain ⟨F, hF⟩ := exists_support ℓ
  obtain ⟨x, hx⟩ := exists_tendsto 𝒱 ℓ.val.val hF fun f ↦
    (((continuous_apply f).comp inducing_val.continuous).tendsto ℓ).comp hlim
  exact ⟨x, hK.mem_of_tendsto hx hKV,
    tendsto_nhds_unique (((continuous_comb _).tendsto x).comp hx) hlim⟩

theorem isClosedEmbedding_comb [T35Space X] :
    IsClosedEmbedding (comb weight : (ι → X) → LpSpace X) :=
  .of_continuous_injective_isClosedMap (continuous_comb _) comb_injective isClosedMap_comb

end Weights

end TopologyByExample.OpenProblems.Resolved.LpEmbedding

end
