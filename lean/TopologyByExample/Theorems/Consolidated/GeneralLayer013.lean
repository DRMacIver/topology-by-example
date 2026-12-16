/-
Copyright (c) 2026 Deklan Webster, Evgenii Pavlov, David R. MacIver,
  Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Evgenii Pavlov, David R. MacIver, Lucas Wiman
-/
module

import Mathlib.Algebra.Module.CharacterModule
public import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Data.Finset.Max
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.DiscreteSubset
import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.AddCircle.Real
public import Mathlib.Topology.Instances.Matrix
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Sets.VietorisTopology
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.SeqCompactNonUrysohn
public import TopologyByExample.Spaces.SparseTwin032
public import TopologyByExample.Spaces.SparseTwin043
import TopologyByExample.Theorems.CompactAbelian.PeterWeyl
public import TopologyByExample.Theorems.Consolidated.MooreLSpace
import all TopologyByExample.Theorems.Consolidated.TbeOp0322
public import TopologyByExample.Theorems.DeLaVega.Traces
public import TopologyByExample.Theorems.IndecomposableInverseLimits
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin067
public import TopologyByExample.Theorems.SparseTwin089

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer013`

DAG-level domain-clustered bundle of 14 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: ClosedEmbedding/UnitaryDetector.lean
section _Consolidated_001

/-!
# Finite unitary representations separating points

Use Deklan Webster's Peter–Weyl argument from TBE-OP-0322 up to the invariant
finite-dimensional subspace. In an orthonormal basis of this space, the
restrictions of the left translations are unitary matrices whose coefficients
depend continuously on the group element.

This adaptation was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.ClosedEmbedding

open TbeOp0322 MeasureTheory Module ContinuousLinearMap
open scoped ComplexInnerProductSpace

private theorem restrict_unitary {K E : Type} [Group K] [TopologicalSpace K]
    [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    (π : K →* (E →L[ℂ] E)) (hc : ∀ v, Continuous fun a ↦ π a v)
    (hn : ∀ a v, ‖π a v‖ = ‖v‖) (V : Submodule ℂ E) [FiniteDimensional ℂ V]
    (hi : ∀ a, ∀ u ∈ V, π a u ∈ V)
    (x : K) {u : E} (hu : u ∈ V) (hm : π x u ≠ u) :
    ∃ (n : ℕ) (ρ : K →* Matrix.unitaryGroup (Fin n) ℂ), Continuous ρ ∧ ρ x ≠ 1 := by
  let f : K →* (V →ₗ[ℂ] V) :=
    { toFun := fun a ↦ ((π a).restrict (hi a)).toLinearMap
      map_one' := by
        ext v : 1
        apply Subtype.ext
        change π 1 v.val = v.val
        rw [map_one, one_apply_eq_self]
      map_mul' := by
        intro a b
        ext v : 1
        apply Subtype.ext
        change π (a * b) v.val = π a (π b v.val)
        rw [map_mul, mul_apply_eq_comp] }
  let b := stdOrthonormalBasis ℂ V
  let M := LinearMap.toMatrixOrthonormal b
  have unit (a : K) : M (f a) ∈ Matrix.unitaryGroup (Fin (finrank ℂ V)) ℂ := by
    let e : V ≃ₗᵢ[ℂ] V :=
      { toLinearMap := f a
        invFun := f a⁻¹
        left_inv := fun v ↦ by simp [← mul_apply_eq_comp, ← map_mul]
        right_inv := fun v ↦ by simp [← mul_apply_eq_comp, ← map_mul]
        norm_map' := fun v ↦ hn a v.val }
    exact e.toMatrix_mem_unitaryGroup b b
  let ρ : K →* Matrix.unitaryGroup (Fin (finrank ℂ V)) ℂ :=
    { toFun := fun a ↦ ⟨M (f a), unit a⟩
      map_one' := Subtype.ext (by change M (f 1) = 1; rw [map_one, map_one])
      map_mul' := fun a c ↦ Subtype.ext (by
        change M (f (a * c)) = M (f a) * M (f c)
        rw [map_mul, map_mul]) }
  refine ⟨_, ρ, Continuous.subtype_mk (continuous_matrix fun i j ↦ ?_) _, ?_⟩
  · change Continuous fun a ↦ LinearMap.toMatrixOrthonormal b (f a) i j
    simp only [LinearMap.toMatrixOrthonormal_apply_apply]
    exact continuous_const.inner ((hc (b j).val).subtype_mk _)
  intro he
  have h : M (f x) = 1 := congrArg Subtype.val he
  have hf := M.injective (h.trans (map_one M).symm)
  exact hm (congrArg Subtype.val (DFunLike.congr_fun hf (⟨u, hu⟩ : V)))

/-- Every nonidentity element of a compact Hausdorff group is detected by
a finite-dimensional continuous unitary representation. -/
public theorem unitary_detector {K : Type} [Group K] [TopologicalSpace K]
    [IsTopologicalGroup K] [CompactSpace K] [T2Space K] (x : K) (hx : x ≠ 1) :
    ∃ (n : ℕ) (ρ : K →* Matrix.unitaryGroup (Fin n) ℂ), Continuous ρ ∧ ρ x ≠ 1 := by
  let : MeasurableSpace K := borel K
  have : BorelSpace K := ⟨rfl⟩
  let μ : Measure K := Measure.haar
  obtain ⟨v, hv⟩ := moved_regular μ x hx
  obtain ⟨T, hc, hs, hn, ht⟩ := compact_commutant μ _ (sub_ne_zero.mpr hv)
  obtain ⟨V, _, hi, u, hu, hm⟩ := moved_space (translation μ) (translation_star μ)
    T hc hs ht x v hn
  exact restrict_unitary (translation μ) (continuous_translation μ) (translation_norm μ)
    V hi x hu hm

end TopologyByExample.OpenProblems.Solutions.ClosedEmbedding

end _Consolidated_001

-- Source: DowkerAlephTwo/Ordinals.lean
section _Consolidated_002

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.DowkerAlephTwo.Ordinals`
-/

end _Consolidated_002

-- Source: Kulesza/Defs.lean
section _Consolidated_003

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.Kulesza.Defs`
-/

end _Consolidated_003

-- Source: Kulesza/Orderable.lean
section _Consolidated_004

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.Kulesza.Orderable`
-/

end _Consolidated_004

-- Source: Prodanov/Character.lean
section _Consolidated_005

/-!
# Separating a point near a compact subgroup

A continuous character on a compact abelian subgroup K separates a
given nonzero point from zero. On a subgroup lying sufficiently near
K, choosing a nearby point of K gives an approximate character.

To correct a circle-valued map f of defect at most ε ≤ 1/12, replace
f(x) by the half of f(2x) nearest f(x). This moves each value by at
most ε/2. The new defect has norm at most 5ε/2 by the triangle
inequality, and twice that defect is the old defect at doubled inputs.
Since doubling is exact on norms up to 1/4, the new error is at most
ε/2. Iteration and compactness give a homomorphism within ε of f.
Divisibility extends it to the whole group. Only the original
character on K needs to be continuous.

This proof was developed by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology
open scoped Pointwise
namespace TopologyByExample.OpenProblems.Solutions.Prodanov
local notation "T" => AddCircle (1 : ℝ)

private theorem lift_norm (x : T) : ∃ r : ℝ, (r : T) = x ∧ |r| = ‖x‖ := by
  obtain ⟨x⟩ := x
  refine ⟨x - round x, ?_, UnitAddCircle.norm_eq.symm⟩
  change ((x - ↑(round x) : ℝ) : T) = (x : T)
  simp

private theorem half (x : T) : ∃ y : T, y + y = x ∧ ‖y‖ = ‖x‖ / 2 := by
  obtain ⟨r, hr, he⟩ := lift_norm x
  refine ⟨↑(r / 2), ?_, ?_⟩
  · rw [← AddCircle.coe_add, add_halves, hr]
  · rw [(AddCircle.norm_coe_eq_abs_iff 1 one_ne_zero).mpr, abs_div, he,
      abs_of_pos (by norm_num : (0 : ℝ) < 2)]
    rw [abs_div, he]
    have h := AddCircle.norm_le_half_period 1 (x := x) one_ne_zero
    norm_num at h ⊢
    linarith

private theorem double (x : T) (hx : ‖x‖ ≤ 1 / 4) : ‖x + x‖ = ‖x‖ + ‖x‖ := by
  obtain ⟨r, hr, he⟩ := lift_norm x
  conv_lhs => rw [← hr, ← AddCircle.coe_add]
  rw [(AddCircle.norm_coe_eq_abs_iff 1 one_ne_zero).mpr]
  · rw [← two_mul, abs_mul, he,
      abs_of_pos (by norm_num : (0 : ℝ) < 2), two_mul]
  · rw [← two_mul, abs_mul, he]
    norm_num
    linarith

variable {X : Type} [AddCommGroup X]

private def approx (f : X → T) (ε : ℝ) : Prop :=
  ∀ x y, ‖f (x + y) - f x - f y‖ ≤ ε

private theorem improve (f : X → T) {ε : ℝ} (he : ε ≤ 1 / 12) (hf : approx f ε) :
    ∃ g : X → T, approx g (ε / 2) ∧ ∀ x, ‖g x - f x‖ ≤ ε / 2 := by
  choose d hd hn using fun x ↦ half (f (x + x) - f x - f x)
  let g (x : X) := f x + d x
  have hl (x) : ‖d x‖ ≤ ε / 2 := by rw [hn]; exact div_le_div_of_nonneg_right (hf x x) (by norm_num)
  have hg (x) : g x + g x = f (x + x) := by
    unfold g
    rw [add_add_add_comm, hd]
    abel
  refine ⟨g, ?_, fun x ↦ by simpa only [g, add_sub_cancel_left] using hl x⟩
  intro x y
  let a := g (x + y) - g x - g y
  have ha : ‖a‖ ≤ 1 / 4 := by
    have h : a = f (x + y) - f x - f y + d (x + y) - d x - d y := by unfold a g; abel
    rw [h]
    apply (norm_sub_le _ _).trans
    have hm := norm_add_le (f (x + y) - f x - f y) (d (x + y))
    have hs := norm_sub_le (f (x + y) - f x - f y + d (x + y)) (d x)
    linarith [hf x y, hl (x + y), hl x, hl y]
  have hb : a + a = f (x + x + (y + y)) - f (x + x) - f (y + y) := by
    rw [← add_add_add_comm x y x y, ← hg, ← hg, ← hg]
    unfold a
    abel
  have hi := hf (x + x) (y + y)
  rw [← hb, double _ ha] at hi
  change ‖a‖ ≤ ε / 2
  linarith

private theorem correct (f : X → T) {ε : ℝ} (hε : 0 < ε) (he : ε ≤ 1 / 12)
    (hf : approx f ε) : ∃ g : X →+ T, ∀ x, ‖g x - f x‖ ≤ ε := by
  let a (n : ℕ) := ε * (1 / 2 : ℝ) ^ n
  have ha (n) : a n ≤ ε := mul_le_of_le_one_right hε.le (pow_le_one₀ (by norm_num) (by norm_num))
  have hp (n) : 0 < a n := by unfold a; positivity
  have hnext (n) : a (n + 1) = a n / 2 := by unfold a; rw [pow_succ]; ring
  have good (n) : ∃ g : X → T, approx g (a n) ∧ ∀ x, ‖g x - f x‖ ≤ ε - a n := by
    induction n with
    | zero => exact ⟨f, by simpa [a] using hf, fun x ↦ by simp [a]⟩
    | succ n ih =>
      obtain ⟨g, hg, h⟩ := ih
      obtain ⟨u, hu, hd⟩ := improve g ((ha n).trans he) hg
      rw [hnext]
      refine ⟨u, hu, fun x ↦ ?_⟩
      exact (norm_sub_le_norm_sub_add_norm_sub (u x) (g x) (f x)).trans
        (by linarith [hd x, h x])
  let S (n : ℕ) := {g : X → T | approx g (a n) ∧ ∀ x, ‖g x - f x‖ ≤ ε}
  have hc (n) : IsClosed (S n) := by
    simp only [S, approx, ofPred_and, ofPred_forall]
    exact (isClosed_iInter fun x ↦ isClosed_iInter fun y ↦ isClosed_le
      (((continuous_apply (A := fun _ : X ↦ T) (x + y)).sub (continuous_apply x)).sub
        (continuous_apply y)).norm
      continuous_const).inter (isClosed_iInter fun x ↦ isClosed_le
        ((continuous_apply x).sub continuous_const).norm continuous_const)
  have hs (n) : S (n + 1) ⊆ S n := fun g h ↦
    ⟨fun x y ↦ (h.1 x y).trans (by rw [hnext]; linarith [hp n]), h.2⟩
  have hn (n) : (S n).Nonempty := by
    obtain ⟨g, hg, h⟩ := good n
    exact ⟨g, hg, fun x ↦ (h x).trans (by linarith [hp n])⟩
  obtain ⟨g, hg⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed S
    hs hn (hc 0).isCompact hc
  rw [mem_iInter] at hg
  have ht : Tendsto a atTop (𝓝 0) := by
    simpa [a] using (tendsto_pow_atTop_nhds_zero_of_lt_one
      (show (0 : ℝ) ≤ 1 / 2 by norm_num) (by norm_num)).const_mul ε
  refine ⟨AddMonoidHom.mk' g ?_, (hg 0).2⟩
  intro x y
  have h := ge_of_tendsto' ht (fun n ↦ (hg n).1 x y)
  exact sub_eq_iff_eq_add'.mp (sub_eq_zero.mp (norm_le_zero_iff.mp h))

private theorem separates [TopologicalSpace X] [IsTopologicalAddGroup X] [CompactSpace X]
    [T2Space X] (x : X) (hx : x ≠ 0) :
    ∃ f : X →+ T, Continuous f ∧ f x ≠ 0 := by
  have : T2Space (Multiplicative X) := (inferInstance : T2Space X)
  obtain ⟨g, hg⟩ := CompactAbelian.compactAbelianCharsSeparate (Multiplicative X)
    inferInstance inferInstance inferInstance (Multiplicative.ofAdd x) (fun h ↦ hx h)
  let e := AddCircle.homeomorphCircle (show (1 : ℝ) ≠ 0 from one_ne_zero)
  let f (y : X) := e.symm (g (Multiplicative.ofAdd y))
  have hf (y) : (f y).toCircle = g (Multiplicative.ofAdd y) := by
    rw [← AddCircle.homeomorphCircle_apply one_ne_zero]
    exact e.apply_symm_apply _
  have add (y z) : f (y + z) = f y + f z := by
    apply AddCircle.injective_toCircle one_ne_zero
    rw [AddCircle.toCircle_add, hf, hf, hf]
    exact map_mul g (Multiplicative.ofAdd y) (Multiplicative.ofAdd z)
  refine ⟨AddMonoidHom.mk' f add, e.symm.continuous.comp g.continuous, ?_⟩
  intro h
  change f x = 0 at h
  apply hg
  rw [← hf, h, AddCircle.toCircle_zero]

/-- Separate a relative neighbourhood of the chosen point from zero by a homomorphism. -/
public theorem character (X : Type) [AddCommGroup X] [TopologicalSpace X] [IsTopologicalAddGroup X]
    [T2Space X] (K : AddSubgroup X) (hK : IsCompact (K : Set X))
    (H : ℕ → AddSubgroup X) (_hH : Antitone H) (_hin : ∀ n, K ≤ H n)
    (hclose : ∀ U ∈ 𝓝 (0 : X), ∃ n, (H n : Set X) ⊆ U + (K : Set X))
    (x : X) (hx : x ∈ K) (hx0 : x ≠ 0) :
    ∃ (j : ℕ) (U : Set X) (χ : X →+ AddCircle (1 : ℝ)) (V : Set (AddCircle (1 : ℝ))),
      U ∈ 𝓝 x ∧ V ∈ 𝓝 0 ∧ ∀ y ∈ H j, y ∈ U → χ y ∉ V := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let z : K := ⟨x, hx⟩
  obtain ⟨φ, hφ, hz⟩ := separates z (fun h ↦ hx0 (congrArg Subtype.val h))
  let ε := ‖φ z‖ / 10
  have he : 0 < ε := div_pos (norm_pos_iff.mpr hz) (by norm_num)
  have hε : ε ≤ 1 / 12 := by
    have hu := AddCircle.norm_le_half_period 1 (x := φ z) one_ne_zero
    norm_num at hu
    unfold ε
    linarith
  have hnear : {y : K | ‖φ y‖ < ε} ∈ 𝓝 (0 : K) := by
    have ht : ‖φ 0‖ < ε := by rw [map_zero, norm_zero]; exact he
    exact hφ.norm.continuousAt.preimage_mem_nhds (Iio_mem_nhds ht)
  obtain ⟨U, hU, hu⟩ := (mem_nhds_subtype (K : Set X) 0 _).mp hnear
  change U ∈ 𝓝 (0 : X) at hU
  obtain ⟨V, hV, hv⟩ := exists_nhds_zero_quarter hU
  let W := V ∩ (-V)
  have hw : W ∈ 𝓝 (0 : X) := by
    refine inter_mem hV ?_
    exact (continuous_neg.continuousAt (x := (0 : X))).preimage_mem_nhds
      (show V ∈ 𝓝 (-(0 : X)) by simpa using hV)
  obtain ⟨j, hj⟩ := hclose W hw
  have hsel (y : H j) : ∃ k : K, y.val - k.val ∈ W := by
    obtain ⟨a, ha, b, hb, h⟩ := hj y.property
    refine ⟨⟨b,hb⟩, ?_⟩
    change y.val - b ∈ W
    rwa [← h, add_sub_cancel_right]
  choose p hp using hsel
  let f (y : H j) := φ (p y)
  have hf : approx f ε := by
    intro a b
    have m : (p (a + b) - p a - p b : K).val ∈ U := by
      have h := hv (hp a).1 (hp b).1 (show -((a + b).val - (p (a + b)).val) ∈ V from
        (hp (a + b)).2) (mem_of_mem_nhds hV)
      convert h using 1
      simp only [AddSubgroup.coe_sub, AddSubgroup.coe_add]
      abel
    have h : ‖φ (p (a + b) - p a - p b)‖ < ε := hu m
    simpa only [map_sub, f] using h.le
  obtain ⟨g, hg⟩ := correct f he hε hf
  obtain ⟨χ, hχ⟩ := (Module.Baer.of_divisible T).extension_property_addMonoidHom
    (H j).subtype Subtype.val_injective g
  refine ⟨j, {y | y - x ∈ W}, χ, Metric.ball 0 ε, ?_, Metric.ball_mem_nhds _ he, ?_⟩
  · exact (continuous_id.sub continuous_const).continuousAt.preimage_mem_nhds
      (show W ∈ 𝓝 (id x - x) by simpa)
  intro y hy hyw h
  let v : H j := ⟨y, hy⟩
  have hm : (p v - z : K).val ∈ U := by
    have hh := hv (show -(v.val - (p v).val) ∈ V from (hp v).2)
      (show v.val - z.val ∈ V from (show y - x ∈ W from hyw).1)
      (mem_of_mem_nhds hV) (mem_of_mem_nhds hV)
    convert hh using 1
    rw [AddSubgroup.coe_sub]
    abel
  have hd : ‖φ (p v - z)‖ < ε := hu hm
  rw [map_sub] at hd
  have h1 : ‖g v‖ < ε := by
    rw [← hχ]
    change ‖χ y‖ < ε
    simpa using (Metric.mem_ball.mp h)
  have h2 : ‖g v - φ (p v)‖ ≤ ε := hg v
  rw [norm_sub_rev] at h2 hd
  have h5 := norm_sub_norm_le (φ (p v)) (g v)
  have h6 := norm_sub_norm_le (φ z) (φ (p v))
  unfold ε at *
  linarith

end TopologyByExample.OpenProblems.Solutions.Prodanov

end _Consolidated_005

-- Source: T2NotUrysohnSeqCompact.lean
section _Consolidated_006

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.SeqCompactNonUrysohn`
-/

end _Consolidated_006

-- Source: TbeOp0080/Traces.lean
section _Consolidated_007

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.DeLaVega.Traces`
-/

end _Consolidated_007

-- Source: TbeOp0532/Markers.lean
section _Consolidated_008

/-!
# Isolated points in a first-countable compact space

The outer copy of the interval in its Alexandroff duplicate supplies a family of clopen
singletons indexed by the countable ordinals.

This file was written by Codex (OpenAI’s AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal
open scoped Cardinal Ordinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0532.Markers

/-- The isolated copy of the interval in its Alexandroff duplicate supplies the markers. -/
theorem exists_markers : ∃ (D : Type) (_ : TopologicalSpace D),
    CompactSpace D ∧ T2Space D ∧ FirstCountableTopology D ∧
      ∃ m : OmegaOne → D, Function.Injective m ∧ ∀ a, IsClopen ({m a} : Set D) := by
  have hcard : #OmegaOne ≤ #unitInterval := by
    rw [mk_unitInterval]
    change #(ω₁ : Ordinal.{0}).ToType ≤ _
    rw [mk_toType, Ordinal.card_omega]
    exact aleph_one_le_continuum
  obtain ⟨e : OmegaOne ↪ unitInterval⟩ := hcard
  refine ⟨AlexandroffDuplicate unitInterval, inferInstance, inferInstance, inferInstance,
    inferInstance, fun a ↦ AlexandroffDuplicate.outer (e a), ?_, ?_⟩
  · exact fun _ _ h ↦ e.injective (AlexandroffDuplicate.outer_inj.mp h)
  · exact fun a ↦ AlexandroffDuplicate.isClopen_singleton_outer (e a)

end TopologyByExample.OpenProblems.Solutions.TbeOp0532.Markers

end

end _Consolidated_008

-- Source: TbeOp0831/Coloring.lean
section _Consolidated_009

/-!
# A rectangular coloring for the function space example

The argument uses the walks of A. Rinot, *Complicated colorings*, Math. Res. Lett.
21 (2014), 1367–1388, §3 (read in the author's preprint). Since only ω₁ colors
are needed, we select a maximizing pair of labels directly. Its second label
belongs to a prescribed stationary set. This avoids the full sequence decomposition
principle used for the stronger coloring in that paper.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Order Cardinal TopologyByExample.DowkerAlephTwo

namespace TopologyByExample.OpenProblems.TierA.Op0831

section Stationary

variable {α β : Type} [LinearOrder α] [WellFoundedLT α]

/-- Restrict a stationary set by fewer than `cof α` choices of data. -/
theorem stationary_fiber {S : Set α} (hc : ℵ₀ < cof α) (hS : IsStationary S)
    (f : α → β) (hb : #β < cof α) :
    ∃ b : β, IsStationary {a | a ∈ S ∧ f a = b} := by
  apply (isStationary_iUnion_iff hc.ne' (lift_lt.mpr hb)).mp
  exact hS.mono fun a ha ↦ mem_iUnion.mpr ⟨f a, ha, rfl⟩

omit [WellFoundedLT α] in
/-- Small families of points are bounded. -/
theorem exists_bound_of_lt_cof {s : Set α} (h : #s < cof α) : ∃ a, ∀ x ∈ s, x < a := by
  by_contra! hf
  exact (h.trans_le (cof_le (show IsCofinal s from hf))).false

omit [WellFoundedLT α] in
/-- Pick a point of a stationary set strictly above an arbitrary bound. -/
theorem stationary_above [NoMaxOrder α] {s : Set α} (hs : IsStationary s) (a : α) :
    ∃ x ∈ s, a < x := by
  obtain ⟨b, hb⟩ := exists_gt a
  obtain ⟨x, hx, hbx⟩ := hs.isCofinal b
  exact ⟨x, hx, hb.trans_le hbx⟩

/-- Ulam's matrix gives stationary fibers on either successor cardinal. -/
private theorem levels [NoMaxOrder α] [Nonempty α] {S : Set α}
    (hc : ℵ₀ < cof α) (hS : IsStationary S)
    (e : ∀ a : α, Iio a ↪ β) (hb : #β < cof α) (hl : ℵ₁ ≤ cof α) :
    ∃ p : α → Omega1, ∀ i, IsStationary {a | a ∈ S ∧ p a = i} := by
  classical
  let A (a : α) (b : β) : Set α :=
    {x | x ∈ S ∧ ∃ h : a < x, e x ⟨a, h⟩ = b}
  have hA (a : α) : ∃ b : β, IsStationary (A a b) := by
    apply (isStationary_iUnion_iff hc.ne' (lift_lt.mpr hb)).mp
    intro C hC
    obtain ⟨x, hx, hxC, hax⟩ := hS (hC.inter_Ioi a)
    exact ⟨x, mem_iUnion.mpr ⟨e x ⟨a, hax⟩, hx, hax, rfl⟩, hxC⟩
  choose r hr using hA
  obtain ⟨b, hb'⟩ := stationary_fiber hc IsStationary.univ r hb
  obtain ⟨g⟩ := (le_def _ _).mp
    (mk_omega1.le.trans (hl.trans (cof_le hb'.isCofinal)))
  let B (i : Omega1) := A (g i).val b
  have hs (i : Omega1) : IsStationary (B i) := by
    have hi : r (g i).val = b := (g i).property.2
    simpa only [B, hi] using hr (g i).val
  let p (x : α) : Omega1 := if h : ∃ i, x ∈ B i then h.choose
    else Classical.choice (Cardinal.nonempty_ord_toType (aleph_pos 1).ne')
  refine ⟨p, fun i ↦ (hs i).mono ?_⟩
  intro x hx
  refine ⟨hx.1, ?_⟩
  have h : ∃ i, x ∈ B i := ⟨i, hx⟩
  rw [show p x = h.choose by simp only [p, h, ↓reduceDIte]]
  obtain ⟨_, h₁, he₁⟩ := h.choose_spec
  obtain ⟨_, h₂, he₂⟩ := hx
  exact g.injective (Subtype.ext (congrArg (fun z : Iio x ↦ z.val)
    ((e x).injective (he₁.trans he₂.symm))))

variable [IsRegularCardinalOrder α]

private theorem thin_finset {S : Set α} (hc : ℵ₀ < cof α) (hS : IsStationary S)
    (f : α → Finset α) (hlt : ∀ a ∈ S, ∀ x ∈ f a, x < a)
    (n : ℕ) (hn : ∀ a ∈ S, (f a).card = n) :
    ∃ r : Finset α, IsStationary {a | a ∈ S ∧ f a = r} := by
  induction n generalizing S f with
  | zero =>
    exact ⟨∅, hS.mono fun a ha ↦ ⟨ha, Finset.card_eq_zero.mp (hn a ha)⟩⟩
  | succ n ih =>
    let g (a : α) := if h : (f a).Nonempty then h.choose else a
    have hg (a : α) (ha : a ∈ S) : g a ∈ f a := by
      have h := Finset.card_pos.mp ((Nat.succ_pos n).trans_eq (hn a ha).symm)
      simpa only [g, h, ↓reduceDIte] using h.choose_spec
    obtain ⟨b, hb⟩ := exists_isStationary_preimage_singleton (f := g) hc.ne' hS
      (fun a ha ↦ hlt a ha _ (hg a ha))
    have hm (a : α) (ha : a ∈ S ∩ g ⁻¹' {b}) : b ∈ f a :=
      (show g a = b from ha.2) ▸ hg a ha.1
    obtain ⟨r, hr⟩ := ih hb (fun a ↦ (f a).erase b)
      (fun a ha x hx ↦ hlt a ha.1 x (Finset.mem_erase.mp hx).2)
      (fun a ha ↦ by rw [Finset.card_erase_of_mem (hm a ha), hn a ha.1, Nat.add_sub_cancel])
    refine ⟨insert b r, hr.mono fun a ha ↦ ⟨ha.1.1, ?_⟩⟩
    rw [← ha.2, Finset.insert_erase (hm a ha.1)]

/-- A finite set of ordinals indexed by `a` has a fixed part below `a` on a stationary set. -/
theorem stationary_root {S : Set α} (hc : ℵ₀ < cof α) (hS : IsStationary S) (f : α → Finset α) :
    ∃ r : Finset α, IsStationary {a | a ∈ S ∧ (f a).filter (· < a) = r} := by
  let g (a : α) := (f a).filter (· < a)
  obtain ⟨n, hn⟩ := stationary_fiber hc hS (fun a ↦ (g a).card) (mk_nat.trans_lt hc)
  obtain ⟨r, hr⟩ := thin_finset hc hn g (fun _ _ _ hx ↦ (Finset.mem_filter.mp hx).2)
    n (fun _ ha ↦ ha.2)
  exact ⟨r, hr.mono fun _ ha ↦ ⟨ha.1.1, ha.2⟩⟩

end Stationary

/-- Cofinality of the label set. -/
theorem cof_omega1 : cof Omega1 = ℵ₁ :=
  (Ordinal.cof_toType _).trans isRegular_aleph_one.cof_ord

/-- The label set has uncountable cofinality. -/
theorem aleph0_lt_cof_omega1 : ℵ₀ < cof Omega1 := aleph0_lt_aleph_one.trans_eq cof_omega1.symm

/-- The labels form a nonempty type. -/
scoped instance : Nonempty Omega1 := Cardinal.nonempty_ord_toType (aleph_pos 1).ne'

/-- The ordering of labels has regular cardinal order type. -/
scoped instance : IsRegularCardinalOrder Omega1 where
  type_lt_le_ord_cof := by rw [cof_omega1, Ordinal.type_toType]

/-- There is no last label. -/
scoped instance : NoMaxOrder Omega1 where
  exists_gt a := by
    by_contra! h
    have hc := cof_eq_one_iff.mpr (show ∃ x : Omega1, IsTop x from ⟨a, h⟩)
    exact (aleph0_lt_cof_omega1.trans_le (hc.le.trans one_le_aleph0)).false

private def num (y : Omega1) : Iio y ↪ ℕ :=
  ((le_def _ _).mp ((le_aleph0_iff_set_countable.mpr (countable_Iio_omega1 y)).trans_eq
    mk_nat.symm)).some

private theorem has_num {x y : Omega1} (h : x < y) :
    ∃ n : ℕ, ∃ z : Iio y, x ≤ z.val ∧ num y z = n :=
  ⟨_, ⟨x, h⟩, le_rfl, rfl⟩

/-- Least code in the interval from the first label up to the second. -/
private def score (x y : Omega1) : ℕ := by
  classical
  exact if h : x < y then Nat.find (has_num h) else 0

private theorem score_spec {x y : Omega1} (h : x < y) :
    ∃ z : Iio y, x ≤ z.val ∧ num y z = score x y := by
  classical
  simp only [score, h, ↓reduceDIte]
  exact Nat.find_spec (has_num h)

private theorem score_mono {x y z : Omega1} (h : x ≤ y) (h' : y < z) :
    score x z ≤ score y z := by
  classical
  obtain ⟨a, hya, ha⟩ := score_spec h'
  have hx := h.trans_lt h'
  rw [show score x z = Nat.find (has_num hx) by simp only [score, hx, ↓reduceDIte]]
  exact Nat.find_min' _ ⟨a, h.trans hya, ha⟩

private def low (y : Omega1) (n : ℕ) : Finset Omega1 :=
  (((Set.finite_Iic n).preimage (num y).injective.injOn).image Subtype.val).toFinset

private theorem low_mem {y : Omega1} {n : ℕ} (z : Iio y) (h : num y z ≤ n) :
    z.val ∈ low y n := by
  rw [low, Set.Finite.mem_toFinset]
  exact ⟨z, h, rfl⟩

private def height (s : Finset Omega1) : ℕ := (s ×ˢ s).sup fun p ↦ score p.1 p.2

private theorem le_height {x y : Omega1} {s : Finset Omega1} (hx : x ∈ s) (hy : y ∈ s) :
    score x y ≤ height s :=
  Finset.le_sup (f := fun p : Omega1 × Omega1 ↦ score p.1 p.2)
    (Finset.mem_product.mpr (show (x, y).1 ∈ s ∧ (x, y).2 ∈ s from ⟨hx, hy⟩))

private theorem exists_peak (s : Finset Omega1) (hs : s.Nonempty) :
    ∃ y ∈ s, ∃ x ∈ s, height s ≤ score x y := by
  obtain ⟨⟨x, y⟩, h, e⟩ := Finset.exists_mem_eq_sup (s ×ˢ s) (hs.product hs)
    (fun p ↦ score p.1 p.2)
  exact ⟨y, (Finset.mem_product.mp h).2, x, (Finset.mem_product.mp h).1, e.le⟩

private def peak (s : Finset Omega1) : Omega1 :=
  if h : s.Nonempty then (exists_peak s h).choose else Classical.choice inferInstance

/-- A prescribed second label can be made the unique maximizing one even after
discarding all but a marked label from each of the two finite sets. -/
private theorem peak_pair (H : Omega1 → Finset Omega1) (hH : ∀ i, i ∈ H i)
    {S : Set Omega1} (hS : IsStationary S) :
    ∃ i j : Omega1, i < j ∧ j ∈ S ∧
      ∀ s : Finset Omega1, i ∈ s → j ∈ s → s ⊆ H i ∪ H j → peak s = j := by
  obtain ⟨m, hm⟩ := stationary_fiber aleph0_lt_cof_omega1 hS
    (fun i ↦ height (H i)) (mk_nat.trans_lt aleph0_lt_cof_omega1)
  obtain ⟨r₀, hr₀⟩ := stationary_root aleph0_lt_cof_omega1 hm H
  let K (i : Omega1) := H i ∪ low i m
  obtain ⟨r, hr⟩ := stationary_root aleph0_lt_cof_omega1 hr₀ K
  obtain ⟨i, hi⟩ := hr.nonempty
  obtain ⟨b, hb⟩ := exists_bound_of_lt_cof
    ((lt_aleph0_iff_set_finite.mpr (K i).finite_toSet).trans aleph0_lt_cof_omega1)
  obtain ⟨j, hj, hbj⟩ := stationary_above hr b
  have hbelow (x) (hx : x ∈ H i) : x < j := (hb x (Finset.mem_union.mpr (.inl hx))).trans hbj
  have hij := hbelow i (hH i)
  have hsmall {x} (hx : x ∈ K j) (hxj : x < j) : x < i := by
    have hrx : x ∈ r := hj.2 ▸ Finset.mem_filter.mpr ⟨hx, hxj⟩
    rw [← hi.2] at hrx
    exact (Finset.mem_filter.mp hrx).2
  have high : m < score i j := by
    by_contra! h
    obtain ⟨z, hiz, hz⟩ := score_spec hij
    exact (hsmall (Finset.mem_union.mpr (.inr (low_mem z (hz.le.trans h)))) z.property).not_ge hiz
  refine ⟨i, j, hij, hj.1.1.1, ?_⟩
  intro s hsi hsj hs
  have hne : s.Nonempty := ⟨i, hsi⟩
  have hp : peak s ∈ s ∧ ∃ x ∈ s, height s ≤ score x (peak s) := by
    simpa only [peak, hne, ↓reduceDIte] using (exists_peak s hne).choose_spec
  obtain ⟨hy, x, hx, hxy⟩ := hp
  let y := peak s
  have hgt : m < score x y := high.trans_le ((le_height hsi hsj).trans hxy)
  have hlt : x < y := by
    by_contra hn
    simp [score, hn] at hgt
  have hnot (l : Omega1) (hl : height (H l) = m) (hxl : x ∈ H l) (hyl : y ∈ H l) :
      False := hgt.not_ge ((le_height hxl hyl).trans_eq hl)
  have hroot {z : Omega1} (hz : z ∈ H j) (hzj : z < j) : z ∈ H i := by
    have hrz : z ∈ r₀ := by
      rw [← hj.1.2]
      exact Finset.mem_filter.mpr ⟨hz, hzj⟩
    rw [← hi.1.2] at hrz
    exact (Finset.mem_filter.mp hrz).1
  rcases Finset.mem_union.mp (hs hy) with hyi | hyj
  · rcases Finset.mem_union.mp (hs hx) with hxi | hxj
    · exact (hnot i hi.1.1.2 hxi hyi).elim
    · exact (hnot i hi.1.1.2 (hroot hxj (hlt.trans (hbelow y hyi))) hyi).elim
  · rcases Finset.mem_union.mp (hs hx) with hxi | hxj
    · rcases lt_trichotomy y j with hylt | he | hygt
      · exact (hnot i hi.1.1.2 hxi (hroot hyj hylt)).elim
      · exact he
      · exact (hgt.not_ge ((score_mono (hbelow x hxi).le hygt).trans
          ((le_height (hH j) hyj).trans_eq hj.1.1.2))).elim
    · exact (hnot j hj.1.1.2 hxj hyj).elim

/-- The number of labels is strictly below the cofinality of the set of columns. -/
theorem aleph_one_lt_cof_omega2 : ℵ₁ < cof Omega2 := (lt_succ _).trans_eq cof_omega2.symm

/-- Intersecting a stationary set of column indices with a club preserves stationarity. -/
theorem stationary_inter_club {S C : Set Omega2} (hs : IsStationary S) (hC : IsClub C) :
    IsStationary (S ∩ C) := by
  intro D hD
  obtain ⟨a, ha, haC, haD⟩ := hs (hC.inter aleph0_lt_cof_omega2.ne' hD)
  exact ⟨a, ⟨ha, haC⟩, haD⟩

/-- Closure under any given choice of a larger bound holds on a club. -/
private theorem closed_under (f : Omega2 → Omega2) : IsClub {a | ∀ b < a, f b < a} :=
  IsClub.diag (f := fun b ↦ Ioi (f b)) aleph0_lt_cof_omega2.ne' (fun _ ↦ isClub_Ioi _)

/-- A finite family of columns admits a common upper bound. -/
private theorem fin_bound (s : Finset Omega2) : ∃ b, ∀ x ∈ s, x < b :=
  exists_bound_of_lt_cof ((lt_aleph0_iff_set_finite.mpr s.finite_toSet).trans aleph0_lt_cof_omega2)

section Walks

variable (p : Omega2 → Omega1)

/-- The set of labels on the walk from `b` down to but excluding `a`. -/
private def tags (a : Omega2) : Omega2 → Finset Omega1 :=
  wellFounded_lt.fix fun b ih ↦
    if h : a < b then insert (p b) (ih (nxt a b) (nxt_lt h)) else ∅

private theorem tags_of_lt {a b : Omega2} (h : a < b) :
    tags p a b = insert (p b) (tags p a (nxt a b)) := by
  rw [tags, WellFounded.fix_eq, dite_eq_left h]

private theorem tags_self (a : Omega2) : tags p a a = ∅ := by
  rw [tags, WellFounded.fix_eq, dite_eq_right (lt_irrefl a)]

private theorem split_tags {δ : Omega2} (hd : δ ∈ E) (b : Omega2) (hb : δ ≤ b) :
    ∃ c < δ, ∀ a, c < a → a < δ → tags p a b = tags p a δ ∪ tags p δ b := by
  induction b using WellFoundedLT.induction with
  | _ b ih =>
    rcases hb.lt_or_eq with h | rfl
    · obtain ⟨u, hu, hs⟩ := nxt_stable hd h
      obtain ⟨v, hv, hv'⟩ := ih (nxt δ b) (nxt_lt h) (le_nxt h)
      refine ⟨max u v, max_lt hu hv, ?_⟩
      intro a ha haδ
      rw [tags_of_lt p (haδ.trans h), tags_of_lt p h,
        hs a (max_lt_iff.mp ha).1 haδ.le, hv' a (max_lt_iff.mp ha).2 haδ,
        Finset.union_insert]
    · obtain ⟨u, hu⟩ := exists_lt_of_mem_E hd
      exact ⟨u, hu, fun a _ _ ↦ by rw [tags_self, Finset.union_empty]⟩

private theorem split_family {δ : Omega2} (hd : δ ∈ E) (s : Finset Omega2)
    (hs : ∀ b ∈ s, δ < b) :
    ∃ c < δ, ∀ b ∈ s, ∀ a, c < a → a < δ → tags p a b = tags p a δ ∪ tags p δ b := by
  choose u hu hu' using fun b : s ↦ split_tags p hd b (hs b b.property).le
  obtain ⟨c, hc', h⟩ := exists_bound_of_mem_E hd (countable_range u)
    (by rintro _ ⟨b, rfl⟩; exact hu b)
  exact ⟨c, hc', fun b hb a ha haδ ↦ hu' ⟨b, hb⟩ a
    ((h _ (mem_range_self (⟨b, hb⟩ : s))).trans ha) haδ⟩

/-- Above the central point, the walks from a common block can all be made to
visit the same prescribed label. -/
private theorem right_blocks (hp : ∀ i, IsStationary {a | a ∈ E ∧ p a = i})
    (X : Omega2 → Finset Omega2) (hX : ∀ a, ∀ b ∈ X a, a < b) :
    ∃ ζ : Omega2, ∀ ε, ζ < ε → ∀ i, ∃ b, ε < b ∧ ∀ y ∈ X b, i ∈ tags p ε y := by
  classical
  choose! u hu hu' using fun a (ha : a ∈ E) ↦ split_family p ha (X a) (hX a)
  choose g hg using fun i ↦ exists_isStationary_preimage_singleton (f := u) aleph0_lt_cof_omega2.ne'
    (hp i) (fun _ h ↦ hu _ h.1)
  obtain ⟨ζ, hζ⟩ := exists_bound_of_lt_cof
    (mk_range_le.trans_lt (mk_omega1.trans_lt aleph_one_lt_cof_omega2) : #(range g) < cof Omega2)
  refine ⟨ζ, fun ε hε i ↦ ?_⟩
  obtain ⟨b, ⟨⟨hb, hpb⟩, hub⟩, heb⟩ := stationary_above (hg i) ε
  have hue : u b < ε := (show u b = g i from hub).trans_lt ((hζ _ (mem_range_self i)).trans hε)
  refine ⟨b, heb, fun y hy ↦ ?_⟩
  rw [hu' b hb y hy ε hue heb, tags_of_lt p heb, hpb]
  exact Finset.mem_union.mpr (.inl (Finset.mem_insert_self _ _))

private theorem center (hp : ∀ i, IsStationary {a | a ∈ E ∧ p a = i})
    (X : Omega2 → Finset Omega2) (hX : ∀ a, ∀ b ∈ X a, a < b) (ζ : Omega2) :
    ∃ ε ∈ E, ζ < ε ∧ ∀ j, ∀ c < ε, ∃ a, c < a ∧ a < ε ∧
      ∀ x ∈ X a, x < ε ∧ j ∈ tags p x ε := by
  choose f hf using fun a ↦ fin_bound (X a)
  choose g hg hg' using fun i c ↦
    stationary_above (stationary_inter_club (hp i) (closed_under f)) c
  have hD : IsClub (⋂ i, {a | ∀ b < a, g i b < a}) :=
    IsClub.iInter aleph0_lt_cof_omega2.ne'
      (lift_lt.mpr (mk_omega1.trans_lt aleph_one_lt_cof_omega2))
      (fun i ↦ closed_under (g i))
  obtain ⟨ε, ⟨hε, hDε⟩, hζ⟩ := stationary_above (stationary_inter_club isStationary_E hD) ζ
  refine ⟨ε, hε, hζ, fun j c hc' ↦ ?_⟩
  let δ := g j c
  have hδε : δ < ε := mem_iInter.mp hDε j c hc'
  obtain ⟨⟨hδ, hpδ⟩, hfδ⟩ := hg j c
  obtain ⟨u, hu, hs⟩ := split_tags p hδ ε hδε.le
  obtain ⟨a, ha, ha'⟩ := exists_bound_of_mem_E hδ (countable_singleton (max c u))
    (by simpa only [Set.forall_mem_singleton] using max_lt (hg' j c) hu)
  obtain ⟨hca, hua⟩ := max_lt_iff.mp (ha' _ (mem_singleton _))
  refine ⟨a, hca, ha.trans hδε, fun x hx ↦ ?_⟩
  have hxδ : x < δ := (hf _ x hx).trans (hfδ _ ha)
  refine ⟨hxδ.trans hδε, ?_⟩
  rw [hs x (hua.trans (hX a x hx)) hxδ, tags_of_lt p hxδ, hpδ]
  exact Finset.mem_union.mpr (.inl (Finset.mem_insert_self _ _))

end Walks

/-- A walk coloring constant on some ordered pair of finite blocks, for each
prescribed color. The blocks need only occur arbitrarily high in ω₂. -/
private theorem rectangles :
    ∃ c : Omega2 → Omega2 → Omega1, ∀ (X : Omega2 → Finset Omega2),
      (∀ a, ∀ b ∈ X a, a < b) → ∀ k, ∃ a b,
        a < b ∧ (∀ x ∈ X a, x < b) ∧ ∀ x ∈ X a, ∀ y ∈ X b, c x y = k := by
  obtain ⟨p, hp⟩ := levels aleph0_lt_cof_omega2 isStationary_E code
    (mk_omega1.trans_lt aleph_one_lt_cof_omega2) aleph_one_lt_cof_omega2.le
  obtain ⟨q, hq⟩ := levels aleph0_lt_cof_omega1 IsStationary.univ num
    (mk_nat.trans_lt aleph0_lt_cof_omega1) cof_omega1.ge
  refine ⟨fun x y ↦ q (peak (tags p x y)), ?_⟩
  intro X hX k
  obtain ⟨ζ, hζ⟩ := right_blocks p hp X hX
  obtain ⟨ε, hε, hζε, hleft⟩ := center p hp X hX ζ
  choose b hb hb' using hζ ε hζε
  choose t ht ht' using fun i ↦ split_family p hε (X (b i))
    (fun y hy ↦ (hb i).trans (hX _ y hy))
  have hl (j : Omega1) : ∃ a, a < ε ∧ ∀ x ∈ X a, x < ε ∧ j ∈ tags p x ε ∧
      ∀ i < j, t i < x := by
    obtain ⟨u, hu, hu'⟩ := exists_bound_of_mem_E hε ((countable_Iio_omega1 j).image t)
      (by rintro _ ⟨i, -, rfl⟩; exact ht i)
    obtain ⟨a, ha, h, ha'⟩ := hleft j u hu
    exact ⟨a, h, fun x hx ↦ ⟨(ha' x hx).1, (ha' x hx).2,
        fun i hi ↦ (hu' _ ⟨i, hi, rfl⟩).trans (ha.trans (hX a x hx))⟩⟩
  choose a ha ha' using hl
  let H (i : Omega1) := insert i ((X (a i)).biUnion (fun x ↦ tags p x ε) ∪
    (X (b i)).biUnion (fun y ↦ tags p ε y))
  obtain ⟨i, j, hij, hj, hpeak⟩ := peak_pair H (fun i ↦ Finset.mem_insert_self _ _) (hq k)
  refine ⟨a j, b i, (ha j).trans (hb i), fun x hx ↦ ((ha' j x hx).1.trans (hb i)), ?_⟩
  intro x hx y hy
  obtain ⟨hxε, hjx, htix⟩ := ha' j x hx
  change q (peak (tags p x y)) = k
  rw [ht' i y hy x (htix i hij) hxε]
  suffices peak (tags p x ε ∪ tags p ε y) = j by rw [this]; exact hj.2
  refine hpeak _ (Finset.mem_union.mpr (.inr (hb' i y hy)))
    (Finset.mem_union.mpr (.inl hjx)) ?_
  intro z hz
  rcases Finset.mem_union.mp hz with hz | hz
  · exact Finset.mem_union.mpr (.inr (Finset.mem_insert_of_mem
      (Finset.mem_union.mpr (.inl (Finset.mem_biUnion.mpr ⟨x, hx, hz⟩)))))
  · exact Finset.mem_union.mpr (.inl (Finset.mem_insert_of_mem
      (Finset.mem_union.mpr (.inr (Finset.mem_biUnion.mpr ⟨y, hy, hz⟩)))))

/-- A finite rectangle coloring on ω₂ with ω₁ colors. -/
theorem exists_coloring :
    ∃ c : Omega2 → Omega2 → Omega1, ∀ {S : Set Omega2}, IsStationary S →
      ∀ (F : Omega2 → Finset Omega2), (∀ a ∈ S, ∀ x ∈ F a, a ≤ x) →
      ∀ k, ∃ u ∈ S, ∃ t ∈ S, u < t ∧ (∀ x ∈ F u, x < t) ∧
        ∀ x ∈ F u, ∀ y ∈ F t, c x y = k := by
  obtain ⟨c, hc'⟩ := rectangles
  refine ⟨c, ?_⟩
  intro S hS F hF k
  choose g hg hg' using stationary_above hS
  let X (a : Omega2) := insert (g a) (F (g a))
  have hX (a) (b) (h : b ∈ X a) : a < b := by
    rcases Finset.mem_insert.mp h with rfl | hb
    · exact hg' a
    · exact (hg' a).trans_le (hF _ (hg a) _ hb)
  obtain ⟨a, b, _, hlt, hrect⟩ := hc' X hX k
  exact ⟨g a, hg a, g b, hg b, (hlt _ (Finset.mem_insert_self _ _)).trans (hg' b),
    fun x hx ↦ (hlt x (Finset.mem_insert_of_mem hx)).trans (hg' b),
    fun x hx y hy ↦ hrect x (Finset.mem_insert_of_mem hx) y (Finset.mem_insert_of_mem hy)⟩

end TopologyByExample.OpenProblems.TierA.Op0831

end

end _Consolidated_009

-- Source: TbeOp1487/Core.lean
section _Consolidated_010

/-!
# Uniform simultaneous approximation after discarding one frequency

Write `circNorm x` for the distance from a real number `x` to the nearest integer. Let
`c : Fin M → ℝ` be linearly independent over `ℚ`, with `M ≥ 1`.

## Main results

* `exists_kroneckerIndependent_erase`: for every `t ≠ 0` one can discard a single index `j₀`
  so that `1` and the numbers `t * c j`, `j ≠ j₀`, are rationally independent. Indeed the integer
  relations between `1` and the `t * c j` form a group of rank at most one, because two such
  relations can be combined into a relation among the `c j` alone.
* `exists_uniform_bound`: for `ε > 0` and `T > 0` there is a bound `K` such that for all
  `t ∈ [T⁻¹, T]` and `s ∈ [0, T]` some natural number `k ≤ K` and some index `j₀` satisfy
  `circNorm ((k * t - s) * c j) < ε` for every `j ≠ j₀`.

## Proof

The pointwise statement is Kronecker's theorem applied to the family left after discarding
`j₀`. For fixed `k` and `j₀` the condition is a finite conjunction of strict inequalities between
continuous functions of `(t, s)`, so it defines an open set; these open sets cover the compact
box `[T⁻¹, T] × [0, T]`, and the bound `K` is the largest `k` in a finite subcover. No
quantitative form of Kronecker's theorem is needed.

This file is part of our own argument for Open Problem 1.4.4 of Arhangel'skii and Tkachenko
(see `TopologyByExample.OpenProblems.Solutions.TbeOp1487`); it is not taken from a source and is not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1487

open TopologyByExample.OpenProblems.Solutions.MooreLSpace

/-- The distance from a real number to the nearest integer, as the norm in `ℝ ⧸ ℤ`. -/
def circNorm (x : ℝ) : ℝ := ‖(x : UnitAddCircle)‖

/-- The distance to the nearest integer is nonnegative. -/
theorem circNorm_nonneg (x : ℝ) : 0 ≤ circNorm x := norm_nonneg _

/-- The distance from `0` to the nearest integer is `0`. -/
theorem circNorm_zero : circNorm 0 = 0 := by simp [circNorm]

/-- The distance to the nearest integer is even. -/
theorem circNorm_neg (x : ℝ) : circNorm (-x) = circNorm x := by
  rw [circNorm, circNorm, AddCircle.coe_neg, norm_neg]

/-- The distance to the nearest integer is subadditive. -/
theorem circNorm_add_le (x y : ℝ) : circNorm (x + y) ≤ circNorm x + circNorm y := by
  rw [circNorm, circNorm, circNorm, AddCircle.coe_add]
  exact norm_add_le _ _

/-- The distance to the nearest integer is at most `1 / 2`. -/
theorem circNorm_le_half (x : ℝ) : circNorm x ≤ 1 / 2 := by
  have := AddCircle.norm_le_half_period (p := (1 : ℝ)) (x := (x : UnitAddCircle)) one_ne_zero
  simpa [circNorm] using this

/-- The distance to the nearest integer is at most the absolute value. -/
theorem circNorm_le_abs (x : ℝ) : circNorm x ≤ |x| := by
  rw [circNorm, UnitAddCircle.norm_eq]
  simpa using round_le x 0

/-- Subadditivity for differences. -/
theorem circNorm_sub_le (x y : ℝ) : circNorm (x - y) ≤ circNorm x + circNorm y := by
  simpa [sub_eq_add_neg, circNorm_neg] using circNorm_add_le x (-y)

/-- The distance to the nearest integer is `1`-Lipschitz. -/
theorem abs_circNorm_sub_circNorm_le (x y : ℝ) : |circNorm x - circNorm y| ≤ |x - y| := by
  rw [abs_sub_le_iff]
  constructor
  · have := circNorm_add_le (x - y) y
    rw [sub_add_cancel] at this
    linarith [circNorm_le_abs (x - y)]
  · have := circNorm_add_le (y - x) x
    rw [sub_add_cancel] at this
    linarith [circNorm_le_abs (y - x), abs_sub_comm x y]

/-- Near `0`, the distance to the nearest integer is the absolute value. -/
theorem circNorm_eq_abs {x : ℝ} (hx : |x| ≤ 1 / 2) : circNorm x = |x| := by
  rw [circNorm, AddCircle.norm_coe_eq_abs_iff (p := (1 : ℝ)) one_ne_zero]
  simpa using hx

/-- The distance to the nearest integer is continuous. -/
theorem continuous_circNorm : Continuous circNorm :=
  continuous_norm.comp (AddCircle.continuous_mk' (1 : ℝ))

/-- Atoms of the form `θ (κ j) + q j`, with `κ` injective, rational `q j`, and `1, θ k`
rationally independent, are rationally independent. -/
theorem linearIndependent_add_rat {M : ℕ} {θ : ℕ → ℝ}
    (hθ : LinearIndependent ℚ (Option.elim' (1 : ℝ) θ)) (κ : Fin M → ℕ)
    (hκ : Function.Injective κ) (q : Fin M → ℚ) :
    LinearIndependent ℚ (fun j ↦ θ (κ j) + q j) := by
  have h := hθ.comp (Option.map κ) (Option.map_injective hκ)
  rw [Fintype.linearIndependent_iff] at h ⊢
  intro g hg j
  have key := h (Option.elim' (∑ i, g i * q i) g) (by
    rw [Fintype.sum_option]
    simp only [Function.comp_apply, Option.map_none, Option.map_some, Option.elim'_none,
      Option.elim'_some, Rat.smul_def] at hg ⊢
    rw [← hg]
    push_cast
    rw [Finset.sum_mul, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    ring)
  simpa using key (some j)

/-- Rational independence rules out integer relations. -/
theorem eq_zero_of_sum_int_mul_eq_zero {ι : Type*} [Fintype ι] {c : ι → ℝ}
    (hc : LinearIndependent ℚ c) {m : ι → ℤ} (hm : ∑ j, (m j : ℝ) * c j = 0) : m = 0 := by
  rw [Fintype.linearIndependent_iff] at hc
  funext j
  have := hc (fun j ↦ (m j : ℚ)) (by simpa [Rat.smul_def] using hm) j
  simpa using this

section Erase

variable {M : ℕ}

/-- Extend an integer vector on the indices different from `j₀` by zero. -/
def extZero (j₀ : Fin M) (m : {j // j ≠ j₀} → ℤ) (j : Fin M) : ℤ :=
  if h : j ≠ j₀ then m ⟨j, h⟩ else 0

/-- A sum against the extension by zero is the sum over the remaining indices. -/
theorem sum_extZero (j₀ : Fin M) (m : {j // j ≠ j₀} → ℤ) (x : Fin M → ℝ) :
    ∑ j, (extZero j₀ m j : ℝ) * x j = ∑ j : {j // j ≠ j₀}, (m j : ℝ) * x j := by
  rw [← Fintype.sum_subtype_add_sum_subtype (fun j ↦ j ≠ j₀)]
  have h2 : ∑ j : {j // ¬ j ≠ j₀}, (extZero j₀ m j : ℝ) * x j = 0 := by
    refine Finset.sum_eq_zero fun j _ ↦ ?_
    simp [extZero, j.property]
  rw [h2, add_zero]
  refine Finset.sum_congr rfl fun j _ ↦ ?_
  simp [extZero, j.property]

/-- If the extension by zero vanishes, so does the vector. -/
theorem extZero_eq_zero_iff (j₀ : Fin M) (m : {j // j ≠ j₀} → ℤ) :
    extZero j₀ m = 0 → m = 0 := by
  intro h
  funext j
  have := congrFun h j.val
  simpa [extZero, j.property] using this

/-- After discarding one index, `1` and the numbers `t * c j` are rationally independent. -/
theorem exists_kroneckerIndependent_erase {c : Fin M → ℝ} (hc : LinearIndependent ℚ c)
    (hM : 0 < M) {t : ℝ} (ht : t ≠ 0) :
    ∃ j₀ : Fin M, KroneckerIndependent (fun j : {j // j ≠ j₀} ↦ t * c j) := by
  have rel : ∀ m : Fin M → ℤ, ∑ j, (m j : ℝ) * (t * c j) = 0 → m = 0 := by
    intro m hm
    apply eq_zero_of_sum_int_mul_eq_zero hc
    have : t * ∑ j, (m j : ℝ) * c j = 0 := by
      rw [Finset.mul_sum, ← hm]
      exact Finset.sum_congr rfl fun j _ ↦ by ring
    exact (mul_eq_zero.mp this).resolve_left ht
  by_cases hgood : KroneckerIndependent (fun j ↦ t * c j)
  · refine ⟨⟨0, hM⟩, fun m ⟨n, hn⟩ ↦ extZero_eq_zero_iff _ _ (hgood _ ⟨n, ?_⟩)⟩
    rw [sum_extZero]
    exact hn
  · simp only [KroneckerIndependent, not_forall] at hgood
    obtain ⟨k, ⟨n, hn⟩, hk⟩ := hgood
    obtain ⟨j₀, hj₀⟩ := Function.ne_iff.mp hk
    refine ⟨j₀, fun m ⟨n', hn'⟩ ↦ extZero_eq_zero_iff _ _ ?_⟩
    have hn'' : ∑ j, (extZero j₀ m j : ℝ) * (t * c j) = n' := by
      rw [sum_extZero (x := fun j ↦ t * c j)]
      exact hn'
    have hg := rel (fun j ↦ n' * k j - n * extZero j₀ m j) (by
      push_cast
      simp only [sub_mul, Finset.sum_sub_distrib, mul_assoc, ← Finset.mul_sum, hn, hn'']
      ring)
    have h0 : (n' : ℤ) = 0 := by
      have := congrFun hg j₀
      simp only [extZero, ne_eq, not_true_eq_false, dite_false, mul_zero, sub_zero,
        Pi.zero_apply, mul_eq_zero] at this
      exact this.resolve_right hj₀
    subst h0
    exact rel _ (by simpa using hn'')

end Erase

/-- **Uniform approximation.** For rationally independent `c : Fin M → ℝ` with `M ≥ 1`, every
`ε > 0` and `T > 0`, one bound `K` works for all `t ∈ [T⁻¹, T]` and `s ∈ [0, T]`, at the cost
of discarding one index `j₀` (depending on `t` and `s`). -/
theorem exists_uniform_bound {M : ℕ} {c : Fin M → ℝ} (hc : LinearIndependent ℚ c) (hM : 0 < M)
    {ε T : ℝ} (hε : 0 < ε) (hT : 0 < T) :
    ∃ K : ℕ, ∀ t ∈ Icc T⁻¹ T, ∀ s ∈ Icc (0 : ℝ) T, ∃ k ≤ K, ∃ j₀ : Fin M,
      ∀ j, j ≠ j₀ → circNorm ((k * t - s) * c j) < ε := by
  let U : ℕ × Fin M → Set (ℝ × ℝ) := fun p ↦
    {x | ∀ j, j ≠ p.2 → circNorm ((p.1 * x.1 - x.2) * c j) < ε}
  have hU : ∀ p, IsOpen (U p) := by
    intro p
    simp only [U, Set.ofPred_forall]
    refine isOpen_iInter_of_finite fun j ↦ isOpen_iInter_of_finite fun _ ↦ ?_
    exact isOpen_lt (continuous_circNorm.comp (by fun_prop)) continuous_const
  have hcov : Icc T⁻¹ T ×ˢ Icc (0 : ℝ) T ⊆ ⋃ p, U p := by
    rintro ⟨t, s⟩ ⟨ht, -⟩
    have htpos : 0 < t := lt_of_lt_of_le (inv_pos.mpr hT) ht.1
    obtain ⟨j₀, hj₀⟩ := exists_kroneckerIndependent_erase hc hM htpos.ne'
    obtain ⟨m, -, hm⟩ := exists_ge_mem_of_isOpen hj₀
      (Metric.isOpen_ball (x := fun j : {j // j ≠ j₀} ↦ ((s * c j : ℝ) : UnitAddCircle))
        (ε := ε)) (Metric.nonempty_ball.mpr hε) 0
    refine mem_iUnion.mpr ⟨(m, j₀), fun j hj ↦ ?_⟩
    have hi := (dist_pi_lt_iff hε).mp (Metric.mem_ball.mp hm) ⟨j, hj⟩
    rw [dist_eq_norm, ← AddCircle.coe_sub] at hi
    simp only [circNorm]
    convert hi using 3
    ring
  obtain ⟨F, hF⟩ := (isCompact_Icc.prod isCompact_Icc).elim_finite_subcover U hU hcov
  refine ⟨F.sup Prod.fst, fun t ht s hs ↦ ?_⟩
  obtain ⟨p, hpF, hp⟩ := mem_iUnion₂.mp (hF (mk_mem_prod ht hs))
  exact ⟨p.1, Finset.le_sup (f := Prod.fst) hpF, p.2, hp⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1487

end

end _Consolidated_010

-- Source: TbeOp1852/Bridge.lean
section _Consolidated_011

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.WellFilteredBridge`
-/

end _Consolidated_011

-- Source: TbeOp1984/HyperspaceLimits.lean
section _Consolidated_012

/-!
# Hyperspaces commute with sequential compact inverse limits

A compact set in the limit is determined by its coordinate images. Conversely, compatible
nonempty compact sets are precisely the coordinate images of their restricted inverse limit.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1984

open SequentialInverseLimit

/-- Sending a nonempty compact set to its continuous image. -/
def expMap {P Q : Type} [TopologicalSpace P] [TopologicalSpace Q] (f : C(P, Q)) :
    C(NonemptyCompacts P, NonemptyCompacts Q) :=
  ⟨NonemptyCompacts.map f f.continuous, f.continuous.nonemptyCompacts_map⟩

/-- The hyperspace map of a compact-to-Hausdorff surjection is surjective. -/
theorem surjective_expMap {P Q : Type} [TopologicalSpace P] [TopologicalSpace Q]
    [CompactSpace P] [T2Space Q] (f : C(P, Q)) (hf : Surjective f) : Surjective (expMap f) := by
  intro B
  let A : NonemptyCompacts P :=
    ⟨⟨f ⁻¹' (B : Set Q), (B.isCompact.isClosed.preimage f.continuous).isCompact⟩,
      B.nonempty.preimage hf⟩
  exact ⟨A, SetLike.coe_injective (image_preimage_eq _ hf)⟩

variable {P : ℕ → Type} [∀ n, TopologicalSpace (P n)]
variable (f : ∀ n, C(P (n + 1), P n))

private def imageFamily :
    C(NonemptyCompacts (Limit f), Limit (X := fun n => NonemptyCompacts (P n))
      (fun n => expMap (f n))) :=
  lift _ (fun n => expMap (projection f n)) fun n A =>
    SetLike.coe_injective (bonding_image_projection f (A : Set (Limit f)) n)

variable [∀ n, T2Space (P n)]

private theorem injective_imageFamily : Injective (imageFamily f) := by
  intro A B he
  have eqn (n : ℕ) : projection f n '' (A : Set (Limit f)) = projection f n '' B :=
    congrArg (fun u => ((projection (X := fun n => NonemptyCompacts (P n))
      (fun n => expMap (f n)) n u) : Set (P n))) he
  apply SetLike.ext
  intro x
  change x ∈ (A : Set (Limit f)) ↔ x ∈ (B : Set (Limit f))
  rw [mem_compact_iff_projections f A.isCompact,
    mem_compact_iff_projections f B.isCompact]
  simp_rw [eqn]

private theorem surjective_imageFamily : Surjective (imageFamily f) := by
  intro a
  let S (n : ℕ) := (a.val n : Set (P n))
  have he (n : ℕ) : f n '' S (n + 1) = S n :=
    congrArg SetLike.coe (a.property n)
  have hS (n : ℕ) : MapsTo (f n) (S (n + 1)) (S n) :=
    fun x hx => he n ▸ mem_image_of_mem _ hx
  let g := restrictBonding f S hS
  let j := restrictInclusion f S hS
  have hg (n : ℕ) : Surjective (g n) := by
    intro y
    have hy : y.val ∈ f n '' S (n + 1) := (he n).symm ▸ y.property
    obtain ⟨x, hx, hx'⟩ := hy
    exact ⟨⟨x, hx⟩, Subtype.ext hx'⟩
  let (n : ℕ) : CompactSpace (S n) := (a.val n).toCompactSpace
  let (n : ℕ) : Nonempty (S n) := (a.val n).toNonempty
  let A : NonemptyCompacts (Limit f) :=
    ⟨⟨range j, isCompact_range j.continuous⟩, range_nonempty _⟩
  refine ⟨A, Subtype.ext (funext fun n => SetLike.ext fun x => ?_)⟩
  change x ∈ projection f n '' range j ↔ x ∈ S n
  constructor
  · rintro ⟨_, ⟨z, rfl⟩, rfl⟩
    exact (z.val n).property
  · intro hx
    obtain ⟨z, hz⟩ := surjective_projection (X := fun n => S n) g hg n ⟨x, hx⟩
    exact ⟨j z, mem_range_self _, congrArg Subtype.val hz⟩

/-- The nonempty compact subsets of a compact Hausdorff inverse limit form the inverse
limit of the nonempty hyperspaces of its stages. -/
def expLimitHomeo [∀ n, CompactSpace (P n)] :
    NonemptyCompacts (Limit f) ≃ₜ
      Limit (X := fun n => NonemptyCompacts (P n)) (fun n => expMap (f n)) :=
  Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective (imageFamily f) ⟨injective_imageFamily f, surjective_imageFamily f⟩)
    (imageFamily f).continuous

end TopologyByExample.OpenProblems.Solutions.TbeOp1984

end

end _Consolidated_012

-- Source: TbeOp3680/Model.lean
section _Consolidated_013

/-!
# A compact scattered graph with odd-cycle approximations

Two discrete rays converge to a common end. Taking their product with a bit and alternating
that bit gives the horizontal base graph. A second pair of rays indexes its layers.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Function Filter Topology
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3680

/-- Two discrete rays with a common compactification point. -/
abbrev Ends := OnePoint (Bool × ℕ)

/-- The vertices of the horizontal base graph. -/
abbrev Base := Ends × Bool

/-- The space of vertices, including the isolated apex. -/
abbrev Vertex := (Ends × Base) ⊕ Unit

/-- The point of a given depth on a ray. -/
@[expose] def level (side : Bool) (n : ℕ) : Ends := (↑(side, n) : Ends)

/-- The simultaneous successor on the two rays, fixing infinity. -/
def nextLevel : Ends → Ends := OnePoint.map (fun p : Bool × ℕ => (p.1, p.2 + 1))

private theorem continuous_next : Continuous nextLevel := by
  apply OnePoint.continuous_map continuous_of_discreteTopology
  rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite]
  apply Injective.tendsto_cofinite
  rintro ⟨a, n⟩ ⟨b, m⟩ h
  simpa using h

/-- The alternating bit starting at false. -/
@[expose] def bit : ℕ → Bool
  | 0 => false
  | n + 1 => !(bit n)

/-- The alternating ray used in the finite odd walk. -/
@[expose] def ray (side : Bool) (n : ℕ) : Base := (level side n, bit n)

private def nextBase (b : Base) : Base := (nextLevel b.1, !b.2)

private theorem cb : Continuous nextBase :=
  (continuous_next.comp continuous_fst).prodMk (continuous_of_discreteTopology.comp continuous_snd)

/-- The base edges in one orientation. The two special origins are joined. -/
def baseEdges : Set (Base × Base) :=
  range (fun b => (b, nextBase b)) ∪ {(ray false 0, ray true 0)}

private theorem compact_base : IsCompact baseEdges :=
  (isCompact_range (continuous_id.prodMk cb)).union isCompact_singleton

/-- Each alternating ray follows base edges. -/
theorem ray_edge (s : Bool) (n : ℕ) : (ray s n, ray s (n + 1)) ∈ baseEdges :=
  Or.inl ⟨ray s n, rfl⟩

/-- The edge between the two initial points of the rays. -/
theorem bridge_edge : (ray false 0, ray true 0) ∈ baseEdges := Or.inr rfl

/-- A base vertex at a specified level of the graph. -/
@[expose] def layer (l : Ends) (b : Base) : Vertex := .inl (l, b)

/-- The vertex joined to the entire top level. -/
def apex : Vertex := .inr ()

private def diagonalMap (p : Ends × (Base × Base)) : Vertex × Vertex :=
  (layer p.1 p.2.1, layer (nextLevel p.1) p.2.2)

private def floorMap (p : Base × Base) : Vertex × Vertex :=
  (layer (level false 0) p.1, layer (level false 0) p.2)

private def capMap (b : Base) : Vertex × Vertex := (layer (level true 0) b, apex)

private theorem cdiag : Continuous diagonalMap := by
  unfold diagonalMap layer
  exact (continuous_inl.comp (continuous_fst.prodMk (continuous_fst.comp continuous_snd))).prodMk
    (continuous_inl.comp ((continuous_next.comp continuous_fst).prodMk
      (continuous_snd.comp continuous_snd)))

private theorem cfloor : Continuous floorMap := by unfold floorMap layer; fun_prop

private theorem ccap : Continuous capMap := by unfold capMap layer; fun_prop

private def bands : Set (Vertex × Vertex) :=
  diagonalMap '' (univ ×ˢ baseEdges) ∪ diagonalMap '' (univ ×ˢ (Prod.swap '' baseEdges))

private def core : Set (Vertex × Vertex) :=
  (bands ∪ floorMap '' baseEdges) ∪ range capMap

/-- The closed undirected graph of two stacks of layers and an isolated apex vertex. -/
def graph : Set (Vertex × Vertex) := core ∪ Prod.swap '' core

/-- The edge relation is closed, since its defining families are compact. -/
theorem closed_graph : IsClosed graph := by
  have h₁ : IsCompact bands := ((isCompact_univ.prod compact_base).image cdiag).union
    ((isCompact_univ.prod (compact_base.image continuous_swap)).image cdiag)
  have h₂ : IsCompact core := (h₁.union (compact_base.image cfloor)).union (isCompact_range ccap)
  exact (h₂.union (h₂.image continuous_swap)).isClosed

/-- Each base edge lies in the bottom level. -/
theorem floor_edge {a b : Base} (h : (a, b) ∈ baseEdges) :
    (layer (level false 0) a, layer (level false 0) b) ∈ graph :=
  Or.inl (Or.inl (Or.inr ⟨(a, b), h, rfl⟩))

/-- The two cross edges above each base edge. -/
theorem band_edges {a b : Base} (h : (a, b) ∈ baseEdges) (s : Bool) (n : ℕ) :
    (layer (level s n) a, layer (level s (n + 1)) b) ∈ graph ∧
    (layer (level s n) b, layer (level s (n + 1)) a) ∈ graph :=
  ⟨Or.inl (Or.inl (Or.inl (Or.inl ⟨(level s n, a, b), ⟨mem_univ _, h⟩, rfl⟩))),
   Or.inl (Or.inl (Or.inl (Or.inr
     ⟨(level s n, b, a), ⟨mem_univ _, ⟨(a, b), h, rfl⟩⟩, rfl⟩)))⟩

/-- All vertices of the final level are adjacent to the apex. -/
theorem apex_edge (b : Base) : (layer (level true 0) b, apex) ∈ graph :=
  Or.inl (Or.inr ⟨b, rfl⟩)

private def baseColor (b : Base) : Bool := b.1.elim b.2 fun p => if p.1 then !b.2 else b.2

private theorem base_proper {a b : Base} (h : (a, b) ∈ baseEdges) : baseColor a ≠ baseColor b := by
  have hn (c : Base) : baseColor c ≠ baseColor (nextBase c) := by
    rcases c with ⟨l, d⟩
    induction l using OnePoint.rec with
    | infty => cases d <;> decide
    | coe l =>
      rcases l with ⟨s, n⟩
      cases s <;> cases d <;> first | exact Bool.false_ne_true | exact Bool.false_ne_true.symm
  rcases h with ⟨c, hc⟩ | hc
  · exact (Prod.mk.inj hc).1 ▸ (Prod.mk.inj hc).2 ▸ hn c
  · change (a, b) = (ray false 0, ray true 0) at hc
    rw [(Prod.mk.inj hc).1, (Prod.mk.inj hc).2]
    decide

private def rawColor (l : Ends) (b : Base) : Bool :=
  l.elim (baseColor b) fun p => if p.1 then bit p.2 else baseColor b

private def coloring : Vertex → Bool := Sum.elim (fun p => rawColor p.1 p.2) (fun _ => true)

private theorem diagonal_proper {a b : Base} (h : baseColor a ≠ baseColor b) (l : Ends) :
    rawColor l a ≠ rawColor (nextLevel l) b := by
  induction l using OnePoint.rec with
  | infty => exact h
  | coe l =>
    rcases l with ⟨s, n⟩
    cases s
    · exact h
    · change bit n ≠ !(bit n)
      cases bit n <;> decide

/-- There is an abstract bipartition of the vertex set. -/
theorem graph_bipartite : ∃ c : Vertex → Bool, ∀ x y, (x, y) ∈ graph → c x ≠ c y := by
  have hcore {z} (hz : z ∈ core) : coloring z.1 ≠ coloring z.2 := by
    rcases hz with ((h | h) | h) | h
    · obtain ⟨⟨l, a, b⟩, ⟨_, h⟩, rfl⟩ := h
      exact diagonal_proper (base_proper h) l
    · obtain ⟨⟨l, _, _⟩, ⟨_, ⟨⟨a, b⟩, h, he⟩⟩, rfl⟩ := h
      cases he
      exact diagonal_proper (base_proper h).symm l
    · obtain ⟨⟨a, b⟩, h, rfl⟩ := h
      exact base_proper h
    · obtain ⟨b, rfl⟩ := h
      exact Bool.false_ne_true
  refine ⟨coloring, fun x y h => ?_⟩
  rcases h with h | ⟨z, h, he⟩
  · exact hcore h
  · cases he
    exact (hcore h).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp3680

end

end _Consolidated_013

-- Source: TbeOp4248/CountableSpreadBound.lean
section _Consolidated_014

/-!
# Hausdorff spaces of countable spread have at most `2 ^ 2 ^ ℵ₀` points

If `X` is a Hausdorff space in which every discrete subset is countable, then
`#X ≤ 2 ^ 2 ^ ℵ₀`. This is the countable case of the bound `|X| ≤ 2 ^ 2 ^ s(X)`.

## Proof

* **Covering lemma.** If every point `x` of a set `S` lies in an open set `U x`, there is a
  countable `C ⊆ S` with `S ⊆ closure C ∪ ⋃ y ∈ C, U y`. Otherwise one chooses, by recursion
  along `ω₁`, points `x_a ∈ S` outside the closure of the earlier points and outside the sets
  `U` of the earlier points. The set `U x_a \ closure {x_b : b < a}` isolates `x_a` among all
  chosen points, so they form an uncountable discrete set.
* **Small closures.** The closure of a countable set `D` has at most `2 ^ 2 ^ ℵ₀` points: a point
  is determined by the traces on `D` of its open neighbourhoods.
* **Small pseudobases.** Every point `x` is the intersection of at most `2 ^ 2 ^ ℵ₀` open sets:
  separate each `y ≠ x` from `x` by disjoint open sets `V y ∋ y` and `W y ∋ x`, apply the covering
  lemma to `{x}ᶜ` and the sets `V y`, and take the sets `W y` (`y ∈ C`) together with the
  complements of the points of `closure C`.
* **Closing off.** A set `H` of size at most `2 ^ 2 ^ ℵ₀` containing a given point is closed
  under countably many operations of arity `ℕ`, each producing at most `2 ^ 2 ^ ℵ₀` points
  (an `ω₁`-indexed union of stages). We close under closures of countable sets and under the
  choice of a point outside `closure D ∪ ⋃ₙ Gₙ` for countable `D ⊆ H` and members `Gₙ` of the
  pseudobases of points of `D`.
* **`H` is everything.** Given `p ∉ H`, pick for each `x ∈ H` a pseudobase member `G x ∌ p`.
  The covering lemma gives countable `C ⊆ H` with `H ⊆ closure C ∪ ⋃ y ∈ C, G y`; neither side
  contains `p`, so `H` contains a point outside the right-hand side, which is absurd.

## References

The bound `|X| ≤ 2 ^ 2 ^ s(X)` for Hausdorff spaces is due to A. Hajnal and I. Juhász,
*Discrete subspaces of topological spaces*, Indag. Math. 29 (1967) (not read here). The argument
above is a self-contained closing-off proof, outlined by an AI model (OpenAI's Codex, GPT-6.2
Astra) and checked by the agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology Cardinal Order Function

namespace TopologyByExample.CardinalFunctions.CountableSpread

universe u

section ClosingOff

variable {X : Type u}

/-- One closing-off step: add the point `x₀` and every `F s` with `s` valued in `P`. -/
def step (F : (ℕ → X) → Set X) (x₀ : X) (P : Set X) : Set X :=
  insert x₀ (P ∪ ⋃ s : ℕ → P, F fun n => (s n).val)

/-- The stages of the closing-off construction, indexed by the countable ordinals. -/
def stages (F : (ℕ → X) → Set X) (x₀ : X) :
    SuccessorStages.Stage.{u} ℵ₀ → Set X :=
  wellFounded_lt.fix fun a old => step F x₀ (⋃ b : Iio a, old b.val b.property)

/-- The recursive equation of the stages. -/
theorem stages_eq (F : (ℕ → X) → Set X) (x₀ : X) (a : SuccessorStages.Stage.{u} ℵ₀) :
    stages F x₀ a = step F x₀ (⋃ b : Iio a, stages F x₀ b.val) := by
  rw [stages, WellFounded.fix_eq]

/-- Closing off under operations of arity `ℕ`: if `μ ^ ℵ₀ = μ` and each `F s` has at most `μ`
points, some set of at most `μ` points containing `x₀` is closed under `F`. -/
theorem exists_closed_under {μ : Cardinal.{u}} (hμ : ℵ₀ ≤ μ) (hμω : μ ^ ℵ₀ = μ)
    (F : (ℕ → X) → Set X) (hF : ∀ s, #(F s) ≤ μ) (x₀ : X) :
    ∃ H : Set X, x₀ ∈ H ∧ #H ≤ μ ∧ ∀ s : ℕ → X, (∀ n, s n ∈ H) → F s ⊆ H := by
  have hstep : ∀ P : Set X, #P ≤ μ → #(step F x₀ P) ≤ μ := by
    intro P hP
    have harrow : #(ℕ → P) ≤ μ := by
      simp only [mk_arrow, lift_uzero, mk_nat, lift_aleph0]
      rw [← hμω]
      exact power_le_power_right hP
    have hU : #(⋃ s : ℕ → P, F fun n => (s n).val) ≤ μ :=
      (mk_iUnion_le _).trans ((mul_le_mul' harrow (ciSup_le' fun s => hF _)).trans
        (mul_eq_self hμ).le)
    calc
      #(step F x₀ P) ≤ #(P ∪ ⋃ s : ℕ → P, F fun n => (s n).val : Set X) + 1 := mk_insert_le
      _ ≤ (#P + #(⋃ s : ℕ → P, F fun n => (s n).val)) + 1 := add_le_add (mk_union_le _ _) le_rfl
      _ ≤ (μ + μ) + 1 := add_le_add (add_le_add hP hU) le_rfl
      _ = μ := by rw [add_eq_self hμ, add_one_eq hμ]
  have hstages : ∀ a, #(stages F x₀ a) ≤ μ := by
    intro a
    induction a using
        (wellFounded_lt : WellFounded ((· < ·) : SuccessorStages.Stage.{u} ℵ₀ → _ → Prop)).induction
        with
    | h a ih =>
      rw [stages_eq]
      apply hstep
      calc
        #(⋃ b : Iio a, stages F x₀ b.val) ≤ #(Iio a) * ⨆ b : Iio a, #(stages F x₀ b.val) :=
          mk_iUnion_le _
        _ ≤ μ * μ := mul_le_mul' ((SuccessorStages.cardinal_Iio_le a).trans hμ)
          (ciSup_le' fun b => ih b.val b.property)
        _ = μ := mul_eq_self hμ
  have hω₁ : #(SuccessorStages.Stage.{u} ℵ₀) ≤ μ := by
    rw [SuccessorStages.cardinal_stage]
    refine succ_le_of_lt ((cantor ℵ₀).trans_le ?_)
    rw [← hμω]
    exact power_le_power_right (ofNat_le_aleph0.trans hμ)
  refine ⟨⋃ a, stages F x₀ a, ?_, ?_, ?_⟩
  · obtain ⟨a⟩ := SuccessorStages.nonempty_stage (le_refl (ℵ₀ : Cardinal.{u}))
    refine mem_iUnion.2 ⟨a, ?_⟩
    rw [stages_eq]
    exact mem_insert _ _
  · exact (mk_iUnion_le _).trans ((mul_le_mul' hω₁ (ciSup_le' hstages)).trans
      (mul_eq_self hμ).le)
  · intro s hs
    choose g hg using fun n => mem_iUnion.1 (hs n)
    obtain ⟨a, ha⟩ := SuccessorStages.exists_strict_upper_bound
      (le_refl (ℵ₀ : Cardinal.{u})) (ι := ULift.{u} ℕ) (by simp) fun n => g n.down
    let t : ℕ → ⋃ b : Iio a, stages F x₀ b.val :=
      fun n => ⟨s n, mem_iUnion.2 ⟨⟨g n, ha ⟨n⟩⟩, hg n⟩⟩
    intro y hy
    refine mem_iUnion.2 ⟨a, ?_⟩
    rw [stages_eq]
    exact mem_insert_of_mem _ (Or.inr (mem_iUnion.2 ⟨t, hy⟩))

end ClosingOff

variable {X : Type u} [TopologicalSpace X]

section Cover

variable (S : Set X) (U : X → Set X)

/-- The points of `S` neither in the closure of `P` nor in a set `U y` with `y ∈ P`. -/
def uncovered (P : Set X) : Set X := S \ (closure P ∪ ⋃ y ∈ P, U y)

/-- The `ω₁`-sequence choosing at each stage an uncovered point, when there is one. -/
def coverSeq [Nonempty X] : SuccessorStages.Stage.{u} ℵ₀ → X :=
  wellFounded_lt.fix fun a old =>
    Classical.epsilon (· ∈ uncovered S U (range fun b : Iio a => old b.val b.property))

/-- The recursive equation of `coverSeq`. -/
theorem coverSeq_eq [Nonempty X] (a : SuccessorStages.Stage.{u} ℵ₀) :
    coverSeq S U a = Classical.epsilon (· ∈ uncovered S U (coverSeq S U '' Iio a)) := by
  rw [coverSeq, WellFounded.fix_eq, image_eq_range]

end Cover

/-- **Covering lemma.** In a space whose discrete subsets are countable, if each point `x` of `S`
lies in an open set `U x`, then `S ⊆ closure C ∪ ⋃ y ∈ C, U y` for some countable `C ⊆ S`. -/
theorem exists_countable_cover (hs : ∀ D : Set X, IsDiscrete D → D.Countable)
    (S : Set X) (U : X → Set X) (hU : ∀ x ∈ S, IsOpen (U x) ∧ x ∈ U x) :
    ∃ C ⊆ S, C.Countable ∧ S ⊆ closure C ∪ ⋃ y ∈ C, U y := by
  by_contra hcon
  have hne : ∀ C ⊆ S, C.Countable → (uncovered S U C).Nonempty := by
    intro C hCS hC
    by_contra h
    refine hcon ⟨C, hCS, hC, fun x hx => ?_⟩
    by_contra hx'
    exact h ⟨x, hx, hx'⟩
  obtain ⟨x₀, hx₀⟩ := hne ∅ (empty_subset _) countable_empty
  have : Nonempty X := ⟨x₀⟩
  set f := coverSeq S U with hf
  have hcount : ∀ a, (f '' Iio a).Countable := fun a =>
    (le_aleph0_iff_set_countable.1 (SuccessorStages.cardinal_Iio_le a)).image f
  have hmem : ∀ a, f a ∈ uncovered S U (f '' Iio a) := by
    intro a
    induction a using
        (wellFounded_lt : WellFounded ((· < ·) : SuccessorStages.Stage.{u} ℵ₀ → _ → Prop)).induction
        with
    | h a ih =>
      have hsub : f '' Iio a ⊆ S := by
        rintro _ ⟨b, hb, rfl⟩
        exact (ih b hb).1
      rw [hf, coverSeq_eq]
      exact Classical.epsilon_spec (hne _ hsub (hcount a))
  have hlt : ∀ a b, b < a → f b ≠ f a := by
    intro a b hba he
    exact (hmem a).2 (Or.inl (subset_closure ⟨b, hba, he⟩))
  have hinj : Injective f := by
    intro a b he
    rcases lt_trichotomy a b with h | h | h
    · exact absurd he (hlt b a h)
    · exact h
    · exact absurd he.symm (hlt a b h)
  have hdisc : IsDiscrete (range f) := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ ⟨a, rfl⟩
    refine ⟨U (f a) \ closure (f '' Iio a), ((hU _ (hmem a).1).1).sdiff isClosed_closure, ?_⟩
    ext z
    simp only [mem_inter_iff, mem_sdiff, mem_range, mem_singleton_iff]
    constructor
    · rintro ⟨⟨hzU, hzc⟩, b, rfl⟩
      rcases lt_trichotomy b a with h | h | h
      · exact absurd (subset_closure (mem_image_of_mem f h)) hzc
      · rw [h]
      · exact absurd (mem_biUnion (mem_image_of_mem f h) hzU) fun h' => (hmem b).2 (Or.inr h')
    · rintro rfl
      exact ⟨⟨(hU _ (hmem a).1).2, (hmem a).2 ∘ Or.inl⟩, a, rfl⟩
  have hle : #(SuccessorStages.Stage.{u} ℵ₀) ≤ ℵ₀ := by
    rw [← mk_range_eq f hinj]
    exact le_aleph0_iff_set_countable.2 (hs _ hdisc)
  rw [SuccessorStages.cardinal_stage] at hle
  exact (lt_succ (ℵ₀ : Cardinal.{u})).not_ge hle

/-- In a Hausdorff space the closure of a countable set has at most `2 ^ 2 ^ ℵ₀` points. -/
theorem mk_closure_le [T2Space X] {D : Set X} (hD : D.Countable) :
    #(closure D) ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ := by
  let φ : closure D → Set (Set D) :=
    fun x => {A | ∃ V : Set X, IsOpen V ∧ x.val ∈ V ∧ Subtype.val ⁻¹' V = A}
  have hφ : Injective φ := by
    intro x y hxy
    by_contra hne
    obtain ⟨V, W, hV, hW, hxV, hyW, hVW⟩ := t2_separation (Subtype.coe_ne_coe.2 hne)
    have hmem : Subtype.val ⁻¹' V ∈ φ y := by
      rw [← hxy]
      exact ⟨V, hV, hxV, rfl⟩
    obtain ⟨V', hV', hyV', hpre⟩ := hmem
    obtain ⟨d, ⟨hdV', hdW⟩, hdD⟩ :=
      mem_closure_iff.1 y.property (V' ∩ W) (hV'.inter hW) ⟨hyV', hyW⟩
    have hdV : (⟨d, hdD⟩ : D) ∈ Subtype.val ⁻¹' V := hpre ▸ hdV'
    exact disjoint_left.1 hVW hdV hdW
  calc
    #(closure D) ≤ #(Set (Set D)) := mk_le_of_injective hφ
    _ = (2 : Cardinal.{u}) ^ (2 : Cardinal.{u}) ^ #D := by rw [mk_set, mk_set]
    _ ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ := power_le_power_left two_ne_zero
      (power_le_power_left two_ne_zero (le_aleph0_iff_set_countable.2 hD))

/-- In a Hausdorff space whose discrete subsets are countable, every point `x` has a family of at
most `2 ^ 2 ^ ℵ₀` open neighbourhoods whose intersection is `{x}`. -/
theorem exists_pseudobase [T2Space X] (hs : ∀ D : Set X, IsDiscrete D → D.Countable) (x : X) :
    ∃ N : Set (Set X), #N ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ ∧ (∀ G ∈ N, IsOpen G ∧ x ∈ G) ∧
      ∀ z, z ≠ x → ∃ G ∈ N, z ∉ G := by
  have hμ : (ℵ₀ : Cardinal.{u}) ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ := (cantor _).le.trans (cantor _).le
  choose! V W hV hW hyV hxW hVW using fun (y : X) (hy : y ≠ x) => t2_separation hy
  obtain ⟨C, hCS, hC, hcov⟩ :=
    exists_countable_cover hs {x}ᶜ V fun y hy => ⟨hV y hy, hyV y hy⟩
  refine ⟨W '' C ∪ (fun p => ({p}ᶜ : Set X)) '' (closure C \ {x}), ?_, ?_, ?_⟩
  · calc
      _ ≤ #(W '' C) + #((fun p => ({p}ᶜ : Set X)) '' (closure C \ {x})) := mk_union_le _ _
      _ ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ + 2 ^ (2 : Cardinal) ^ ℵ₀ := add_le_add
          (mk_image_le.trans ((le_aleph0_iff_set_countable.2 hC).trans hμ))
          (mk_image_le.trans ((mk_le_mk_of_subset sdiff_subset).trans (mk_closure_le hC)))
      _ = 2 ^ (2 : Cardinal) ^ ℵ₀ := add_eq_self hμ
  · rintro G (⟨y, hy, rfl⟩ | ⟨p, ⟨-, hpx⟩, rfl⟩)
    · exact ⟨hW y (hCS hy), hxW y (hCS hy)⟩
    · exact ⟨isOpen_compl_singleton, fun h => hpx (mem_singleton_iff.2 h).symm⟩
  · intro z hz
    rcases hcov (show z ∈ ({x}ᶜ : Set X) from hz) with hz' | hz'
    · exact ⟨{z}ᶜ, Or.inr ⟨z, ⟨hz', hz⟩, rfl⟩, fun h => h rfl⟩
    · obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.1 hz'
      exact ⟨W y, Or.inl ⟨y, hy, rfl⟩, disjoint_left.1 (hVW y (hCS hy)) hzy⟩

/-- **Countable spread bound.** A Hausdorff space in which every discrete subset is countable has
at most `2 ^ 2 ^ ℵ₀` points. -/
theorem mk_le_two_pow_two_pow_aleph0 [T2Space X]
    (hs : ∀ D : Set X, IsDiscrete D → D.Countable) : #X ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ := by
  classical
  rcases isEmpty_or_nonempty X with hX | ⟨⟨x₀⟩⟩
  · simp
  have hμ : (ℵ₀ : Cardinal.{u}) ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ := (cantor _).le.trans (cantor _).le
  have hμω : ((2 : Cardinal.{u}) ^ (2 : Cardinal.{u}) ^ ℵ₀) ^ ℵ₀ = 2 ^ (2 : Cardinal) ^ ℵ₀ := by
    rw [← power_mul, Cardinal.mul_eq_left ((cantor _).le) ((cantor _).le) aleph0_ne_zero]
  choose N hNcard hNopen hNsep using exists_pseudobase hs
  let out : (s : ℕ → X) → (∀ n, N (s n)) → X := fun s W =>
    if h : (closure (range s) ∪ ⋃ n, (W n).val)ᶜ.Nonempty then h.choose else x₀
  have hout : ∀ s W, (closure (range s) ∪ ⋃ n, (W n).val)ᶜ.Nonempty →
      out s W ∉ closure (range s) ∪ ⋃ n, (W n).val := by
    intro s W h
    simp only [out, dite_eq_left h]
    exact h.choose_spec
  let F : (ℕ → X) → Set X := fun s => closure (range s) ∪ range (out s)
  have hF : ∀ s, #(F s) ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ := by
    intro s
    have hpi : #(∀ n, N (s n)) ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ := by
      rw [mk_pi, ← hμω]
      calc
        prod (fun n => #(N (s n))) ≤ prod fun _ : ℕ => 2 ^ (2 : Cardinal) ^ ℵ₀ :=
          prod_le_prod _ _ fun n => hNcard (s n)
        _ = _ := by simp [prod_const]
    calc
      #(F s) ≤ #(closure (range s)) + #(range (out s)) := mk_union_le _ _
      _ ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ + 2 ^ (2 : Cardinal) ^ ℵ₀ :=
        add_le_add (mk_closure_le (countable_range s)) (mk_range_le.trans hpi)
      _ = 2 ^ (2 : Cardinal) ^ ℵ₀ := add_eq_self hμ
  obtain ⟨H, hx₀H, hHcard, hHF⟩ := exists_closed_under hμ hμω F hF x₀
  suffices hH : H = Set.univ by
    rw [← mk_univ, ← hH]
    exact hHcard
  refine eq_univ_of_forall fun p => ?_
  by_contra hp
  choose! G hGN hpG using fun x (hx : x ∈ H) => hNsep x p fun h => hp (h ▸ hx)
  obtain ⟨C, hCH, hC, hcov⟩ :=
    exists_countable_cover hs H G fun x hx => hNopen x _ (hGN x hx)
  obtain ⟨s, hs⟩ := (hC.insert x₀).exists_eq_range (insert_nonempty _ _)
  have hsH : ∀ n, s n ∈ H := fun n => insert_subset hx₀H hCH (hs ▸ mem_range_self n)
  let W : ∀ n, N (s n) := fun n => ⟨G (s n), hGN _ (hsH n)⟩
  have hFH := hHF s hsH
  have hpout : p ∉ closure (range s) ∪ ⋃ n, (W n).val := by
    rintro (h | h)
    · exact hp (hFH (Or.inl h))
    · obtain ⟨n, hn⟩ := mem_iUnion.1 h
      exact hpG _ (hsH n) hn
  have hq := hout s W ⟨p, hpout⟩
  apply hq
  rcases hcov (hFH (Or.inr (mem_range_self W))) with h | h
  · exact Or.inl (closure_mono (hs ▸ subset_insert _ _) h)
  · obtain ⟨y, hy, hyG⟩ := mem_iUnion₂.1 h
    have hy' : y ∈ range s := hs ▸ mem_insert_of_mem x₀ hy
    obtain ⟨n, rfl⟩ := hy'
    exact Or.inr (mem_iUnion.2 ⟨n, hyG⟩)

end TopologyByExample.CardinalFunctions.CountableSpread

end

end _Consolidated_014
