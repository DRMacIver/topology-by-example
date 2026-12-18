/-
Copyright (c) 2026 Deklan Webster, Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Evgenii Pavlov, Lucas Wiman
-/
module

public import Mathlib.Algebra.Order.Group.End
public import Mathlib.Data.List.GetD
public import Mathlib.Topology.ClopenBox
import Mathlib.Topology.UniformSpace.Uniformizable
public import TopologyByExample.Spaces.VaughanSpace
public import TopologyByExample.Theorems.Consolidated.TbeOp0149
public import TopologyByExample.Theorems.Consolidated.TbeOp0322
public import TopologyByExample.Theorems.SparseTwin085
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.TinyBundle006
import TopologyByExample.Operators.OnePoint
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer014`

DAG-level domain-clustered bundle of 9 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: MinimalSequence/Packing.lean
section _Consolidated_001

/-!
# Bounding chains of connected normal subgroups

At each strict step, the distance to the previous subgroup takes every
sufficiently small positive value t. Translate a point realizing t by the
inverse of a nearest element of that subgroup. It now lies at distance t
from the identity and still at distance t from the subgroup. For any finite
chain we may use the same t throughout. Subtracting the identity operator
and scaling by 1/t gives a 1-separated set in the unit ball.

The Peter–Weyl argument below is adapted from Deklan Webster's
`TbeOp0322.PeterWeyl`, written with Codex. We need the norm bound for the
representation itself, which is private there.

The packing proof was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section
namespace TopologyByExample.OpenProblems.Solutions.MinimalSequence
open Set Function Filter Topology TopologicalSpace
open scoped Pointwise

variable {K : Type} [Group K] [TopologicalSpace K]

/-- At most n strict enlargements by closed connected normal subgroups. -/
def Rank : ℕ → Subgroup K → Prop
  | 0, N => ∀ A : Subgroup K, A.Normal → IsClosed (A : Set K) →
      IsPreconnected (A : Set K) → A ≤ N
  | n+1, N => ∀ A : Subgroup K, A.Normal → IsClosed (A : Set K) →
      IsPreconnected (A : Set K) → ¬ A ≤ N → Rank n (N ⊔ A)

section Packing

open Metric

variable {D : Type} [NormedRing D] [NormedAlgebra ℝ D]
  (ρ : K →* D) (hc : Continuous ρ) (hu : ∀ x, ‖ρ x‖ ≤ 1)

private def rescale (t : ℝ) (x : K) := t⁻¹ • (ρ x - 1)

omit [TopologicalSpace K] [NormedAlgebra ℝ D] in
include hu in
private theorem dist_shift (x y z : K) :
    dist (ρ (x * y)) (ρ (x * z)) ≤ dist (ρ y) (ρ z) := by
  rw [map_mul, map_mul, dist_eq_norm, dist_eq_norm, ← mul_sub]
  exact (norm_mul_le _ _).trans (mul_le_of_le_one_left (norm_nonneg _) (hu x))

omit [TopologicalSpace K] in
private theorem scaled_dist {t : ℝ} (ht : 0 < t) (x y : K)
    (h : t ≤ dist (ρ x) (ρ y)) :
    1 ≤ ‖rescale ρ t x - rescale ρ t y‖ := by
  rw [rescale, rescale, ← smul_sub, sub_sub_sub_cancel_right, norm_smul,
    Real.norm_eq_abs, abs_of_pos (inv_pos.mpr ht), le_inv_mul_iff₀ ht]
  simpa only [mul_one, dist_eq_norm] using h

variable [CompactSpace K]

include hc hu in
private theorem next_point (M A : Subgroup K) (hM : IsClosed (M : Set K))
    (hker : ρ.ker ≤ M) (hA : IsPreconnected (A : Set K)) (hne : ¬ A ≤ M) :
    ∀ᶠ t : ℝ in 𝓝[>] 0, ∃ x ∈ M ⊔ A, ‖rescale ρ t x‖ ≤ 2 ∧
      ∀ y ∈ M, 1 ≤ ‖rescale ρ t x - rescale ρ t y‖ := by
  obtain ⟨a, ha, ham⟩ := Set.not_subset.mp (show ¬ (A : Set K) ⊆ M from hne)
  let S := ρ '' (M : Set K)
  have hS : IsCompact S := hM.isCompact.image hc
  have h1 : ρ 1 ∈ S := ⟨1, M.one_mem, rfl⟩
  have ha' : ρ a ∉ S := by
    rintro ⟨m, hm, he⟩
    have h : m⁻¹ * a ∈ ρ.ker := by
      rw [MonoidHom.mem_ker, map_mul, ← he, ← map_mul, inv_mul_cancel, map_one]
    exact ham (by simpa only [SetLike.mem_coe, mul_inv_cancel_left] using M.mul_mem hm (hker h))
  have hd := (hS.isClosed.notMem_iff_infDist_pos ⟨_, h1⟩).mp ha'
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (gt_mem_nhds hd)]
    with t ht hta
  change (0 : ℝ) < t at ht
  obtain ⟨b, hb, he⟩ := hA.intermediate_value A.one_mem ha
    ((continuous_infDist_pt S).comp hc).continuousOn
    (show (infDist (ρ 1) S) ≤ t ∧ t ≤ infDist (ρ a) S from
      ⟨by rw [infDist_zero_of_mem h1]; exact ht.le, le_of_lt hta⟩)
  change infDist (ρ b) S = t at he
  obtain ⟨_, ⟨m, hm, rfl⟩, hm'⟩ := hS.exists_infDist_eq_dist ⟨_, h1⟩ (ρ b)
  refine ⟨m⁻¹ * b, (M ⊔ A).mul_mem ((show M ≤ M ⊔ A from le_sup_left) (M.inv_mem hm))
    ((show A ≤ M ⊔ A from le_sup_right) hb), ?_, ?_⟩
  · have h := dist_shift ρ hu m⁻¹ b m
    rw [inv_mul_cancel, map_one, ← hm', he, dist_eq_norm] at h
    rw [rescale, norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr ht),
      inv_mul_le_iff₀ ht]
    linarith
  · intro y hy
    apply scaled_dist ρ ht
    have h := dist_shift ρ hu m (m⁻¹ * b) y
    rw [mul_inv_cancel_left] at h
    rw [← he]
    exact (infDist_le_dist_of_mem (show ρ (m * y) ∈ S from ⟨_, M.mul_mem hm hy, rfl⟩)).trans h

private def Pack (M : Subgroup K) (k : ℕ) (t : ℝ) : Prop :=
  ∃ s : Finset D, s.card = k ∧ (∀ z ∈ s, ‖z‖ ≤ 2) ∧
    (∀ z ∈ s, ∀ w ∈ s, z ≠ w → 1 ≤ ‖z - w‖) ∧
    ∀ z ∈ s, ∀ y ∈ M, 1 ≤ ‖z - rescale ρ t y‖

variable [IsTopologicalGroup K] [T2Space K]

include hc hu in
private theorem pack_of_not_rank (n : ℕ) (M : Subgroup K) (hM : IsClosed (M : Set K))
    (hker : ρ.ker ≤ M) (h : ¬ Rank n M) : ∀ᶠ t : ℝ in 𝓝[>] 0, Pack ρ M (n+1) t := by
  classical
  induction n generalizing M with
  | zero =>
    rw [Rank] at h
    push Not at h
    obtain ⟨A, _, _, ha, hne⟩ := h
    filter_upwards [next_point ρ hc hu M A hM hker ha hne] with t hp
    obtain ⟨x, _, h1, h2⟩ := hp
    exact ⟨{rescale ρ t x}, by simp, by simpa, by simp, by simpa⟩
  | succ n ih =>
    rw [Rank] at h
    push Not at h
    obtain ⟨A, hAn, hac, ha, hne, hn⟩ := h
    have hs : IsClosed ((M ⊔ A : Subgroup K) : Set K) := by
      have he : ((M ⊔ A : Subgroup K) : Set K) = (M : Set K) * (A : Set K) := by
        ext
        exact Subgroup.mem_sup_of_normal_right
      rw [he]
      exact (hM.isCompact.mul hac.isCompact).isClosed
    filter_upwards [next_point ρ hc hu M A hM hker ha hne,
      ih _ hs (hker.trans le_sup_left) hn] with t hp hq
    obtain ⟨x, hx, h1, h2⟩ := hp
    obtain ⟨s, hcard, hb, hsep, hout⟩ := hq
    have hnot : rescale ρ t x ∉ s := by
      intro hz
      have hbad := hout _ hz _ hx
      norm_num at hbad
    refine ⟨insert (rescale ρ t x) s, by rw [Finset.card_insert_of_notMem hnot, hcard],
      ?_, ?_, ?_⟩
    · simpa only [Finset.forall_mem_insert] using And.intro h1 hb
    · intro z hz w hw hzw
      rcases Finset.mem_insert.mp hz with rfl | hz <;>
        rcases Finset.mem_insert.mp hw with rfl | hw
      · exact (hzw rfl).elim
      · rw [norm_sub_rev]
        exact hout _ hw _ hx
      · exact hout _ hz _ hx
      · exact hsep _ hz _ hw hzw
    · intro z hz y hy
      rcases Finset.mem_insert.mp hz with rfl | hz
      · exact h2 y hy
      · exact hout _ hz y ((show M ≤ M ⊔ A from le_sup_left) hy)

include hc hu in
private theorem rank_of_rep [FiniteDimensional ℝ D] :
    Rank (5 ^ Module.finrank ℝ D) ρ.ker := by
  by_contra h
  obtain ⟨t, s, hcard, hb, hsep, _⟩ :=
    (pack_of_not_rank ρ hc hu _ ρ.ker (isClosed_eq hc continuous_const) le_rfl h).exists
  have hle := Besicovitch.card_le_of_separated s hb hsep
  exact Nat.not_succ_le_self _ (hcard ▸ hle)

include hc hu in
private theorem kernel_of_rep (hfd : FiniteDimensional ℝ D) (x : K) (hx : ρ x ≠ 1) :
    ∃ (N : Subgroup K) (n : ℕ), N.Normal ∧ IsClosed (N : Set K) ∧
      IsGδ (N : Set K) ∧ x ∉ N ∧ Rank n N := by
  exact ⟨ρ.ker, _, inferInstance, isClosed_eq hc continuous_const,
    (isClosed_singleton (x := (1 : D))).isGδ.preimage hc,
    hx, rank_of_rep ρ hc hu⟩

end Packing

open TopologyByExample.OpenProblems.Solutions.TbeOp0322
open MeasureTheory Module Module.End
open scoped ComplexInnerProductSpace
open TopologyByExample.OpenProblems.Solutions.CompactAbelian

section Operator

variable {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
    [CompactSpace H] [T2Space H] [MeasurableSpace H] [BorelSpace H]
    (μ : Measure H) [μ.IsHaarMeasure]

private theorem moved_regular (x : H) (hx : x ≠ 1) :
    ∃ v, translation μ x v ≠ v := by
  obtain ⟨g, h1, hx', _⟩ := exists_continuous_zero_one_of_isClosed
    isClosed_singleton isClosed_singleton (disjoint_singleton.mpr hx)
  let f : C(H, ℂ) := ⟨fun a ↦ g a, Complex.continuous_ofReal.comp g.continuous⟩
  let v := ContinuousMap.toLp 2 μ ℂ f
  have he : ⇑v =ᵐ[μ] f := ContinuousMap.coeFn_toLp μ f
  refine ⟨v, fun h ↦ ?_⟩
  have hw := translation_ae μ x he
  rw [h] at hw
  have hf := Measure.eq_of_ae_eq (he.symm.trans hw) f.continuous
    (f.continuous.comp (continuous_const_mul _))
  have h0 : g x = 0 := h1 (mem_singleton _)
  have hu : g 1 = 1 := hx' (mem_singleton _)
  simpa [f, h0, hu] using congrFun hf x

variable [μ.InnerRegularCompactLTTop]

private def orbitVector (w : Lp ℂ 2 μ) : C(H, Lp ℂ 2 μ) :=
  ⟨fun y ↦ translation μ y w, continuous_translation μ w⟩

private def orbitOperator (w : Lp ℂ 2 μ) : Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ :=
  (ContinuousMap.toLp 2 μ ℂ).comp (evalCLM (orbitVector μ w))

private theorem orbit_nonzero (w : Lp ℂ 2 μ) (hw : w ≠ 0) :
    orbitOperator μ w w ≠ 0 := by
  intro h
  have hz : evalCLM (orbitVector μ w) w = 0 :=
    ContinuousMap.toLp_injective (p := 2) (𝕜 := ℂ) μ (h.trans (map_zero _).symm)
  have he := DFunLike.congr_fun hz 1
  change ⟪translation μ 1 w, w⟫ = 0 at he
  rw [map_one, one_apply_eq_self] at he
  exact hw (inner_self_eq_zero.mp he)

private theorem orbit_commute (w : Lp ℂ 2 μ) (a : H) :
    orbitOperator μ w * translation μ a = translation μ a * orbitOperator μ w := by
  ext v : 1
  apply Lp.ext
  have hv : ⇑(orbitOperator μ w v) =ᵐ[μ] ⇑(evalCLM (orbitVector μ w) v) :=
    ContinuousMap.coeFn_toLp μ _
  have ht := translation_ae μ a hv
  refine (ContinuousMap.coeFn_toLp (p := 2) (𝕜 := ℂ) μ
    (evalCLM (orbitVector μ w) (translation μ a v))).trans ?_
  refine EventuallyEq.trans (EventuallyEq.of_eq ?_) ht.symm
  funext b
  change ⟪translation μ b w, translation μ a v⟫ = ⟪translation μ (a⁻¹ * b) w, v⟫
  rw [map_mul, mul_apply_eq_comp, translation_inner μ a⁻¹, inv_inv]

private theorem compact_commutant (w : Lp ℂ 2 μ) (hw : w ≠ 0) :
    ∃ T : Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ, IsCompactOperator T ∧ IsSelfAdjoint T ∧
      T w ≠ 0 ∧ ∀ a, T * translation μ a = translation μ a * T := by
  let A := orbitOperator μ w
  have hc : IsCompactOperator A :=
    (isCompactOperator_evalCLM (orbitVector μ w)).clm_comp (ContinuousMap.toLp 2 μ ℂ)
  refine ⟨star A * A, hc.clm_comp (star A), ?_, ?_, ?_⟩
  · change star (star A * A) = star A * A
    rw [star_mul, star_star]
  · intro h
    apply orbit_nonzero μ w hw
    apply inner_self_eq_zero (𝕜 := ℂ) |>.mp
    change ⟪A w, A w⟫ = 0
    rw [← ContinuousLinearMap.adjoint_inner_right, ← ContinuousLinearMap.star_eq_adjoint,
      ← mul_apply_eq_comp, h, inner_zero_right]
  · intro a
    have ht : A * translation μ a⁻¹ = translation μ a⁻¹ * A := orbit_commute μ w _
    have he := congrArg star ht.symm
    rw [star_mul, star_mul, translation_star, inv_inv] at he
    rw [mul_assoc, show A * translation μ a = _ from orbit_commute μ w a,
      ← mul_assoc, he, mul_assoc]

end Operator

section Spectrum

variable {H E : Type} [Group H]
    [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

private theorem moved_space (π : H →* (E →L[ℂ] E)) (hu : ∀ a, star (π a) = π a⁻¹)
    (T : E →L[ℂ] E) (hc : IsCompactOperator T) (hs : IsSelfAdjoint T)
    (ht : ∀ a, T * π a = π a * T)
    (x : H) (v : E) (hv : T (π x v - v) ≠ 0) :
    ∃ V : Submodule ℂ E, FiniteDimensional ℂ V ∧ (∀ a, ∀ u ∈ V, π a u ∈ V) ∧
      ∃ u ∈ V, π x u ≠ u := by
  let w := π x v - v
  have moved : ∃ c : ℂ, c ≠ 0 ∧ ∃ u ∈ eigenspace (T : E →ₗ[ℂ] E) c, π x u ≠ u := by
    by_contra! he
    apply hv
    rw [← Submodule.mem_bot (R := ℂ),
      ← ContinuousLinearMap.orthogonalComplement_iSup_eigenspaces_eq_bot hc hs.isSymmetric,
      ← Submodule.iInf_orthogonal, Submodule.mem_iInf]
    intro c
    rw [Submodule.mem_orthogonal]
    intro u hu'
    have htu : T u = c • u := mem_eigenspace_iff.mp hu'
    change ⟪u, T w⟫ = 0
    rw [← ContinuousLinearMap.adjoint_inner_left, ← ContinuousLinearMap.star_eq_adjoint,
      show star T = T from hs, htu, inner_smul_left]
    rcases eq_or_ne c 0 with rfl | h
    · simp only [map_zero, zero_mul]
    have hinv : π x⁻¹ u = u := by
      calc
        π x⁻¹ u = π x⁻¹ (π x u) := by rw [he c h u hu']
        _ = u := by rw [← mul_apply_eq_comp, ← map_mul, inv_mul_cancel, map_one, one_apply_eq_self]
    rw [show w = π x v - v from rfl, inner_sub_right, ← ContinuousLinearMap.adjoint_inner_left,
      ← ContinuousLinearMap.star_eq_adjoint, hu, hinv, sub_self, mul_zero]
  obtain ⟨c, hne, u, hu, hm⟩ := moved
  refine ⟨eigenspace (T : E →ₗ[ℂ] E) c,
    ContinuousLinearMap.finite_dimensional_eigenspace hc c hne, ?_, u, hu, hm⟩
  intro a y hy
  have hy' : T y = c • y := mem_eigenspace_iff.mp hy
  apply mem_eigenspace_iff.mpr
  change T (π a y) = _
  rw [← mul_apply_eq_comp, ht, mul_apply_eq_comp, hy', map_smul]

omit [CompleteSpace E] in
private theorem restrict_space [TopologicalSpace H] (π : H →* (E →L[ℂ] E))
    (hc : ∀ v, Continuous fun a ↦ π a v) (hu' : ∀ a v, ‖π a v‖ = ‖v‖)
    (V : Submodule ℂ E) [FiniteDimensional ℂ V]
    (hi : ∀ a, ∀ u ∈ V, π a u ∈ V)
    (x : H) {u : E} (hu : u ∈ V) (hm : π x u ≠ u) :
    ∃ ρ : H →* (V →L[ℂ] V), Continuous ρ ∧ (∀ a, ‖ρ a‖ ≤ 1) ∧ ρ x ≠ 1 := by
  let ρ : H →* (V →L[ℂ] V) :=
    { toFun := fun a ↦ (π a).restrict (hi a)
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
  refine ⟨ρ, continuous_clm_apply.mpr (fun v ↦ (hc v.val).subtype_mk _), ?_, ?_⟩
  · intro a
    apply ContinuousLinearMap.opNorm_le_bound _ zero_le_one
    intro v
    rw [one_mul]
    exact (hu' a v.val).le
  exact fun he ↦ hm (congrArg Subtype.val (DFunLike.congr_fun he (⟨u, hu⟩ : V)))

end Spectrum

/-- Every nonidentity element is detected by a quotient with bounded rank. -/
theorem bounded_kernel [IsTopologicalGroup K] [CompactSpace K] [T2Space K]
    (x : K) (hx : x ≠ 1) :
    ∃ (N : Subgroup K) (n : ℕ), N.Normal ∧ IsClosed (N : Set K) ∧
      IsGδ (N : Set K) ∧ x ∉ N ∧ Rank n N := by
  let : MeasurableSpace K := borel K
  have : BorelSpace K := ⟨rfl⟩
  let μ : Measure K := Measure.haar
  obtain ⟨v, hv⟩ := moved_regular μ x hx
  obtain ⟨T, hc, hs, hn, ht⟩ := compact_commutant μ _ (sub_ne_zero.mpr hv)
  obtain ⟨V, _, hi, u, hu, hm⟩ := moved_space (translation μ) (translation_star μ)
    T hc hs ht x v hn
  obtain ⟨ρ, hr, hn', he⟩ := restrict_space (translation μ) (continuous_translation μ)
    (translation_norm μ) V hi x hu hm
  have hfd : FiniteDimensional ℝ (V →L[ℂ] V) := FiniteDimensional.trans ℝ ℂ _
  exact kernel_of_rep (D := V →L[ℂ] V) ρ hr hn' hfd x he

end TopologyByExample.OpenProblems.Solutions.MinimalSequence

end

end _Consolidated_001

-- Source: SakaiOrdinal.lean
section _Consolidated_002

/-!
# Realcompactness of Sakai's ordinal example

Sakai, *A monotonically retractable realcompact space which is not Lindelöf* (2018),
Proposition 2.2 constructs a variable-height subspace of the product of a second-countable
space with the first uncountable ordinal. We take the real line as the first factor.

To prove realcompactness, view the example inside the product with the compact ordinal
interval. The points outside the example are excluded by real zero sets. Adjoining the
reciprocals of the defining functions embeds the example as a closed subspace of a
realcompact product.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologyByExample
namespace TopologyByExample.OpenProblems.Solutions.SakaiOrdinal

/-- An arbitrary intersection of cozero sets in a realcompact space is realcompact. -/
theorem realcompact_iInter_cozero {X ι : Type*} [TopologicalSpace X] [RealcompactSpace X]
    (f : ι → X → ℝ) (hf : ∀ i, Continuous (f i)) :
    RealcompactSpace {x : X | ∀ i, f i x ≠ 0} := by
  let S := {x : X | ∀ i, f i x ≠ 0}
  let g (x : S) (i : ι) := (f i x.val)⁻¹
  let e (x : S) : X × (ι → ℝ) := (x.val, g x)
  have hg : Continuous g := continuous_pi fun i => ((hf i).comp continuous_subtypeVal).inv₀
    (fun x => x.property i)
  have he : IsEmbedding e :=
    .of_comp (continuous_subtypeVal.prodMk hg) continuous_fst IsEmbedding.subtypeVal
  apply RealcompactSpace.of_closedEmbedding (f := e)
  refine ⟨he, ?_⟩
  have h : range e = ⋂ i, {p : X × (ι → ℝ) | f i p.1 * p.2 i = 1} := by
    ext p
    simp only [mem_range, mem_iInter, mem_ofPred_eq]
    constructor
    · rintro ⟨x, rfl⟩ i
      exact mul_inv_cancel₀ (x.property i)
    · intro hp
      have hn (i : ι) : f i p.1 ≠ 0 := fun h => by simpa only [h, zero_mul, zero_ne_one] using hp i
      refine ⟨⟨p.1, hn⟩, Prod.ext rfl (funext fun i => ?_)⟩
      exact inv_eq_of_mul_eq_one_right (hp i)
  rw [h]
  exact isClosed_iInter fun i => isClosed_eq (((hf i).comp continuous_fst).mul
    ((continuous_apply i).comp continuous_snd)) continuous_const


/-- Sakai's variable-height subspace, with heights on the real line. -/
abbrev X (φ : ℝ → OmegaOne) := {p : ℝ × OmegaOne // p.2 ≤ φ p.1}

private abbrev M := ℝ × OnePoint OmegaOne

private def incl {φ : ℝ → OmegaOne} (x : X φ) : M :=
  (x.val.1, (x.val.2 : OnePoint OmegaOne))

private noncomputable def below (α : OmegaOne) : Set (OnePoint OmegaOne) :=
  (↑) '' Iic α

private theorem below_clopen (α : OmegaOne) : IsClopen (below α) :=
  ⟨((OmegaOne.isCompact_Iic α).image OnePoint.continuous_coe).isClosed,
    OnePoint.isOpenEmbedding_coe.isOpenMap _ (OmegaOne.isOpen_Iic α)⟩

private noncomputable def test (φ : ℝ → OmegaOne) (a : ℝ) (p : M) : ℝ := by
  classical
  exact if p.2 ∈ below (φ a) then 1 else p.1 - a

private theorem test_continuous (φ : ℝ → OmegaOne) (a : ℝ) : Continuous (test φ a) := by
  classical
  apply Continuous.if _ continuous_const (continuous_fst.sub continuous_const)
  have h : IsClopen {p : M | p.2 ∈ below (φ a)} := (below_clopen _).preimage continuous_snd
  simp only [isClopen_iff_frontier_eq_empty.mp h, mem_empty_iff_false, Pi.sub_apply,
      IsEmpty.forall_iff, implies_true]

/-- Sakai's domain is realcompact for any height function. -/
theorem realcompact (φ : ℝ → OmegaOne) : RealcompactSpace (X φ) := by
  classical
  have he : IsEmbedding (incl (φ := φ)) :=
    (IsEmbedding.id.prodMap OnePoint.isOpenEmbedding_coe.isEmbedding).comp IsEmbedding.subtypeVal
  have hr : range (incl (φ := φ)) = {p : M | ∀ i, test φ i p ≠ 0} := by
    ext p
    constructor
    · rintro ⟨x, rfl⟩ a
      by_cases ha : x.val.1 = a
      · have hm : (incl x).2 ∈ below (φ a) := ⟨x.val.2, ha ▸ x.property, rfl⟩
        simp only [test, hm, ↓reduceIte, ne_eq, one_ne_zero, not_false_eq_true]
      · rw [test]
        split_ifs
        · exact one_ne_zero
        · exact sub_ne_zero.mpr ha
    · intro hp
      have hm : p.2 ∈ below (φ p.1) := by
        by_contra hn
        exact hp p.1 (by simp only [test, hn, ↓reduceIte, sub_self])
      obtain ⟨α, hα, heq⟩ := hm
      exact ⟨⟨(p.1, α), hα⟩, Prod.ext rfl heq⟩
  have : RealcompactSpace (range (incl (φ := φ))) := by
    rw [hr]
    exact realcompact_iInter_cozero (test φ) (test_continuous φ)
  exact (Homeomorph.realcompactSpace_iff he.toHomeomorph).2 this

/-- A surjective height function forces the ordinal projection to be onto. -/
theorem not_lindelof (φ : ℝ → OmegaOne) (hφ : Surjective φ) : ¬ LindelofSpace (X φ) := by
  intro h
  let p (x : X φ) := x.val.2
  apply OmegaOne.not_lindelofSpace
  apply LindelofSpace.of_continuous_surjective (f := p) (continuous_snd.comp continuous_subtypeVal)
  intro α
  obtain ⟨a, rfl⟩ := hφ α
  exact ⟨⟨(a, φ a), le_rfl⟩, rfl⟩

/-- No CH assumption is needed to choose the height function. -/
theorem exists_height : ∃ φ : ℝ → OmegaOne, Surjective φ := by
  have h : Cardinal.mk OmegaOne ≤ Cardinal.mk ℝ := by
    change Cardinal.mk (Ordinal.omega 1 : Ordinal.{0}).ToType ≤ _
    rw [Cardinal.mk_toType, Ordinal.card_omega, Cardinal.mk_real]
    exact Cardinal.aleph_one_le_continuum
  obtain ⟨e⟩ := Cardinal.le_def _ _ |>.mp h
  exact ⟨invFun e, invFun_surjective e.injective⟩

end TopologyByExample.OpenProblems.Solutions.SakaiOrdinal

end

end _Consolidated_002

-- Source: TbeOp0793/Defs.lean
section _Consolidated_003

/-!
# P-sets and clopen separation

Shared notions for the formalization, in `TopologyByExample.OpenProblems.Solutions.TbeOp0793`,
of the separately continuous function of V. Mykhaylyuk and R. Pol on the product of a Baire
space and a compact space with no point of joint continuity.

P-sets are the library's `TopologyByExample.SpecialPoints.IsPSet` (the neighbourhood filter
`𝓝ˢ A` is closed under countable intersections). We record:

* `isPSet_iff`: `A` is a P-set if and only if every countable intersection of open sets
  containing `A` contains an open set containing `A`;
* `isPSet_empty`, `isPSet_union`, `isPSet_inter_isClopen`: closure properties used below;
* `HasFSep`: two disjoint countable unions of clopen sets are separated by a clopen set (a
  weak form of the `F`-space property, all that the construction uses).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.SpecialPoints

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0793

variable {Z : Type*} [TopologicalSpace Z]

/-- A set `A` is a P-set if and only if every countable intersection of open sets containing
`A` contains an open set containing `A`. -/
theorem isPSet_iff {A : Set Z} :
    IsPSet A ↔ ∀ G : ℕ → Set Z, (∀ n, IsOpen (G n)) → (∀ n, A ⊆ G n) →
      ∃ U, IsOpen U ∧ A ⊆ U ∧ U ⊆ ⋂ n, G n := by
  constructor
  · intro hA G hG hAG
    let : CountableInterFilter (𝓝ˢ A) := hA
    have hmem : (⋂ n, G n) ∈ 𝓝ˢ A :=
      countable_iInter_mem.2 fun n => (hG n).mem_nhdsSet.2 (hAG n)
    exact mem_nhdsSet_iff_exists.1 hmem
  · intro h
    refine ⟨fun S hS hSA => ?_⟩
    rcases S.eq_empty_or_nonempty with rfl | hne
    · simp only [sInter_empty, univ_mem]
    obtain ⟨f, rfl⟩ := hS.exists_eq_range hne
    have hO : ∀ n, ∃ O, IsOpen O ∧ A ⊆ O ∧ O ⊆ f n := fun n =>
      mem_nhdsSet_iff_exists.1 (hSA _ (mem_range_self n))
    choose O hOo hAO hOf using hO
    obtain ⟨U, hU, hAU, hUO⟩ := h O hOo hAO
    refine mem_nhdsSet_iff_exists.2 ⟨U, hU, hAU, fun x hx => ?_⟩
    rw [sInter_range]
    exact mem_iInter.2 fun n => hOf n (mem_iInter.1 (hUO hx) n)

/-- The empty set is a P-set. -/
theorem isPSet_empty : IsPSet (∅ : Set Z) :=
  isPSet_iff.2 fun _ _ _ => ⟨∅, isOpen_empty, subset_rfl, empty_subset _⟩

/-- The union of two P-sets is a P-set. -/
theorem isPSet_union {A B : Set Z} (hA : IsPSet A) (hB : IsPSet B) : IsPSet (A ∪ B) := by
  rw [isPSet_iff] at hA hB ⊢
  intro G hG hAB
  obtain ⟨U, hU, hAU, hUG⟩ := hA G hG fun n => subset_union_left.trans (hAB n)
  obtain ⟨V, hV, hBV, hVG⟩ := hB G hG fun n => subset_union_right.trans (hAB n)
  exact ⟨U ∪ V, hU.union hV, union_subset_union hAU hBV, union_subset hUG hVG⟩

/-- The intersection of a P-set with a clopen set is a P-set. -/
theorem isPSet_inter_isClopen {L C : Set Z} (hL : IsPSet L) (hC : IsClopen C) :
    IsPSet (L ∩ C) := by
  rw [isPSet_iff] at hL ⊢
  intro G hG hLG
  obtain ⟨U, hU, hLU, hUG⟩ := hL (fun n => G n ∪ Cᶜ)
    (fun n => (hG n).union hC.isClosed.isOpen_compl)
    (fun n x hx => by
      by_cases h : x ∈ C
      · exact Or.inl (hLG n ⟨hx, h⟩)
      · exact Or.inr h)
  refine ⟨U ∩ C, hU.inter hC.isOpen, fun x hx => ⟨hLU hx.1, hx.2⟩, fun x hx => ?_⟩
  refine mem_iInter.2 fun n => ?_
  rcases mem_iInter.1 (hUG hx.1) n with h | h
  · exact h
  · exact absurd hx.2 h

/-- A space has *clopen separation of countable clopen unions* if any two disjoint countable
unions of clopen sets are separated by a clopen set. -/
def HasFSep (Z : Type*) [TopologicalSpace Z] : Prop :=
  ∀ U V : ℕ → Set Z, (∀ n, IsClopen (U n)) → (∀ n, IsClopen (V n)) →
    Disjoint (⋃ n, U n) (⋃ n, V n) →
    ∃ W, IsClopen W ∧ (⋃ n, U n) ⊆ W ∧ Disjoint W (⋃ n, V n)

end TopologyByExample.OpenProblems.Solutions.TbeOp0793

end

end _Consolidated_003

-- Source: TbeOp1778/Fusion.lean
section _Consolidated_004

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.FitzpatrickZhouCdhMetric.Fusion`
-/

end _Consolidated_004

-- Source: TbeOp2007/SubmetrizableDieudonne.lean
section _Consolidated_005

/-!
# Tychonoff submetrizable spaces are Dieudonné complete

A space is *Dieudonné complete* if its topology is induced by a complete uniformity. We prove
that a completely regular space admitting a continuous injection into a metric space is
Dieudonné complete; in particular every completely regular submetrizable space is.

This is a standard fact, stated without proof for instance by F. Lin and C. Liu (*On
paratopological groups*, arXiv:1302.4190, after Corollary 3.9). The proof here is our own
write-up of a standard argument. Let `ι : X → M` be a continuous injection into a metric space
and `M̂` the completion of `M`. Embed `X` into the complete uniform space `M̂ × ℝ ^ C(X, ℝ)` by
`x ↦ (ι x, (f x)_f)`. The real coordinates alone already induce the topology of a completely
regular space, so the map is a topological embedding, and the uniformity pulled back along it
is compatible. It is complete as soon as the image is closed. Let `(y, g)` lie in the closure of
the image, and let `F` be the trace on `X` of the neighbourhood filter of `(y, g)`.

* If `y` is not of the form `ι x`, then `x ↦ 1 / d(ι x, y)` is a continuous real function
  which is unbounded along `F`, while its coordinate converges along `F`.
* If `y = ι x₀` but `g f ≠ f x₀` for some `f`, put `ε = |g f - f x₀| / 2`. Then
  `x ↦ max 0 (|f x - f x₀| - ε) / d(ι x, ι x₀)` vanishes near `x₀`, so it is continuous, and it
  is again unbounded along `F`.

Both cases are impossible, so `(y, g)` is the image of `x₀`.

## Main results

* `SubmetrizableDieudonne.exists_completeSpace_of_injective`: a completely regular space with a
  continuous injection into a metric space admits a compatible complete uniformity.
* `SubmetrizableDieudonne.exists_completeSpace`: the same for completely regular submetrizable
  spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.SubmetrizableDieudonne

universe u

/-- A real function tending to a finite limit along a nontrivial filter is not eventually
above every bound. -/
theorem false_of_tendsto_of_eventually_lt {X : Type*} {F : Filter X} [F.NeBot] {k : X → ℝ}
    {c : ℝ} (hk : Tendsto k F (𝓝 c)) (hR : ∀ R : ℝ, ∀ᶠ x in F, R < k x) : False := by
  have h1 : ∀ᶠ x in F, k x < c + 1 := hk (Iio_mem_nhds (lt_add_one c))
  obtain ⟨x, hx1, hx2⟩ := (h1.and (hR (c + 1))).exists
  exact lt_asymm hx1 hx2

/-- A quotient whose numerator stays above a positive constant and whose positive denominator
tends to `0` is eventually above every bound. -/
theorem eventually_lt_div {X : Type*} {F : Filter X} {n δ : X → ℝ} {a : ℝ} (ha : 0 < a)
    (hn : ∀ᶠ x in F, a < n x) (hδ : Tendsto δ F (𝓝 0)) (hpos : ∀ᶠ x in F, 0 < δ x) (R : ℝ) :
    ∀ᶠ x in F, R < n x / δ x := by
  have hb : (0 : ℝ) < |R| + 1 := by positivity
  filter_upwards [hn, hpos, hδ (Iio_mem_nhds (div_pos ha hb))] with x hnx hδx hδε
  have h1 : δ x * (|R| + 1) < a := (lt_div_iff₀ hb).1 hδε
  have h2 : |R| + 1 < a / δ x := (lt_div_iff₀ hδx).2 (by linarith)
  calc R ≤ |R| := le_abs_self R
    _ < |R| + 1 := lt_add_one _
    _ < a / δ x := h2
    _ ≤ n x / δ x := by gcongr

variable {X M : Type*} [TopologicalSpace X] [MetricSpace M]

/-- The embedding of `X` into the product of the completion of `M` with `ℝ ^ C(X, ℝ)`. -/
noncomputable def embed (ι : X → M) (x : X) : UniformSpace.Completion M × (C(X, ℝ) → ℝ) :=
  ((ι x : UniformSpace.Completion M), fun f ↦ f x)

variable {ι : X → M}

/-- The embedding is continuous. -/
theorem continuous_embed (hι : Continuous ι) : Continuous (embed ι) :=
  ((UniformSpace.Completion.continuous_coe M).comp hι).prodMk
    (continuous_pi fun f ↦ f.continuous)

/-- For a completely regular space the embedding induces the topology. -/
theorem induced_embed [CompletelyRegularSpace X] (hι : Continuous ι) :
    TopologicalSpace.induced (embed ι) inferInstance = ‹TopologicalSpace X› := by
  refine le_antisymm ?_ (continuous_iff_le_induced.1 (continuous_embed hι))
  rw [TopologicalSpace.le_def]
  intro s hs
  rw [isOpen_induced_iff]
  refine ⟨⋃ g ∈ {g : C(X, ℝ) | ∀ y, g y < 1 → y ∈ s}, {p | p.2 g < 1},
    isOpen_biUnion fun g _ ↦ isOpen_lt ((continuous_apply g).comp continuous_snd)
      continuous_const, ?_⟩
  ext y
  simp only [mem_preimage, mem_iUnion, mem_ofPred_eq, exists_prop, embed]
  constructor
  · rintro ⟨g, hg, hgy⟩
    exact hg y hgy
  · intro hy
    obtain ⟨f, hf, hfy, hf1⟩ :=
      CompletelyRegularSpace.completely_regular y sᶜ hs.isClosed_compl fun h ↦ h hy
    refine ⟨⟨fun z ↦ (f z : ℝ), continuous_subtypeVal.comp hf⟩, fun z hz ↦ ?_, by simp [hfy]⟩
    by_contra hzs
    have hfz : f z = 1 := hf1 hzs
    simp only [ContinuousMap.coe_mk, hfz, Icc.coe_one, lt_self_iff_false] at hz

/-- If `ι` is injective, the image of the embedding is closed. -/
theorem isClosed_range_embed (hι : Continuous ι) (hinj : Injective ι) :
    IsClosed (range (embed ι)) := by
  refine closure_subset_iff_isClosed.1 fun p hp ↦ ?_
  set F := comap (embed ι) (𝓝 p)
  have hF : F.NeBot := comap_neBot fun t ht ↦ by
    obtain ⟨_, htp, x, rfl⟩ := mem_closure_iff_nhds.1 hp t ht
    exact ⟨x, htp⟩
  have hΦ : Tendsto (embed ι) F (𝓝 p) := tendsto_comap
  have h1 : Tendsto (fun x ↦ (ι x : UniformSpace.Completion M)) F (𝓝 p.1) :=
    (continuous_fst.tendsto p).comp hΦ
  have h2 : ∀ f : C(X, ℝ), Tendsto f F (𝓝 (p.2 f)) := fun f ↦
    ((continuous_apply f).tendsto _).comp ((continuous_snd.tendsto p).comp hΦ)
  have hcι : Continuous fun x ↦ (ι x : UniformSpace.Completion M) :=
    (UniformSpace.Completion.continuous_coe M).comp hι
  by_cases hp1 : ∃ x₀, (ι x₀ : UniformSpace.Completion M) = p.1
  · obtain ⟨x₀, hx₀⟩ := hp1
    refine ⟨x₀, Prod.ext hx₀ (funext fun f ↦ ?_)⟩
    by_contra hne
    change f x₀ ≠ p.2 f at hne
    set ε := |p.2 f - f x₀| / 2 with hε_def
    have hε : 0 < ε := half_pos (abs_pos.2 (sub_ne_zero.2 (Ne.symm hne)))
    set n : X → ℝ := fun x ↦ max 0 (|f x - f x₀| - ε) with hn_def
    set δ : X → ℝ := fun x ↦ dist (ι x) (ι x₀) with hδ_def
    have hk : Continuous fun x ↦ n x / δ x := by
      refine continuous_iff_continuousAt.2 fun x ↦ ?_
      by_cases hx : x = x₀
      · subst hx
        have hc : Continuous fun y ↦ |f y - f x| := (f.continuous.sub continuous_const).abs
        have hO : IsOpen {y | |f y - f x| < ε} := isOpen_lt hc continuous_const
        refine (continuousAt_const : ContinuousAt (fun _ : X ↦ (0 : ℝ)) x).congr
          (Filter.eventuallyEq_of_mem (hO.mem_nhds (by simpa using hε)) fun y hy ↦ ?_)
        have hy' : |f y - f x| < ε := hy
        simp only [hn_def, max_eq_left (by linarith : |f y - f x| - ε ≤ 0), zero_div]
      · exact ((continuous_const.max ((f.continuous.sub continuous_const).abs.sub
          continuous_const)).continuousAt).div (hι.dist continuous_const).continuousAt
          (dist_ne_zero.2 (hinj.ne hx))
    have hn : ∀ᶠ x in F, ε / 2 < n x := by
      have ht : Tendsto (fun x ↦ |f x - f x₀| - ε) F (𝓝 (|p.2 f - f x₀| - ε)) :=
        (((h2 f).sub_const _).abs).sub_const _
      have hlt : ε / 2 < |p.2 f - f x₀| - ε := by linarith
      filter_upwards [ht (Ioi_mem_nhds hlt)] with x hx
      exact lt_of_lt_of_le hx (le_max_right _ _)
    have hδ : Tendsto δ F (𝓝 0) := by
      have := tendsto_iff_dist_tendsto_zero.1 (hx₀ ▸ h1)
      simpa only [hδ_def, UniformSpace.Completion.dist_eq] using this
    have hpos : ∀ᶠ x in F, 0 < δ x := hn.mono fun x hx ↦ dist_pos.2 fun h ↦ by
      have hx' : n x = 0 := by simp only [hn_def, hinj h, sub_self, abs_zero, zero_sub,
          Left.neg_nonpos_iff, hε.le, sup_of_le_left]
      linarith
    exact false_of_tendsto_of_eventually_lt (h2 ⟨_, hk⟩)
      (eventually_lt_div (half_pos hε) hn hδ hpos)
  · exfalso
    have hne : ∀ x, dist (ι x : UniformSpace.Completion M) p.1 ≠ 0 := fun x h ↦
      hp1 ⟨x, dist_eq_zero.1 h⟩
    have hk : Continuous fun x ↦ 1 / dist (ι x : UniformSpace.Completion M) p.1 :=
      continuous_const.div (hcι.dist continuous_const) hne
    refine false_of_tendsto_of_eventually_lt (h2 ⟨_, hk⟩) (eventually_lt_div one_half_pos
      (Eventually.of_forall fun _ ↦ one_half_lt_one) (tendsto_iff_dist_tendsto_zero.1 h1)
      (Eventually.of_forall fun x ↦ (dist_nonneg.lt_of_ne (hne x).symm)))

/-- **Tychonoff spaces with a continuous injection into a metric space are Dieudonné
complete.** -/
theorem exists_completeSpace_of_injective [CompletelyRegularSpace X] (hι : Continuous ι)
    (hinj : Injective ι) :
    ∃ u : UniformSpace X, u.toTopologicalSpace = ‹TopologicalSpace X› ∧ @CompleteSpace X u := by
  refine ⟨UniformSpace.comap (embed ι) inferInstance, ?_, ?_⟩
  · rw [UniformSpace.toTopologicalSpace_comap]
    exact induced_embed hι
  · let := UniformSpace.comap (embed ι) inferInstance
    exact (completeSpace_iff_isComplete_range (f := embed ι)
      (isUniformInducing_iff_uniformSpace.2 rfl)).2 (isClosed_range_embed hι hinj).isComplete

/-- A submetrizable space admits a continuous injection into a metric space. -/
theorem exists_metricSpace_injective {Y : Type u} [TopologicalSpace Y] [SubmetrizableSpace Y] :
    ∃ (N : Type u) (_ : MetricSpace N) (j : Y → N), Continuous j ∧ Injective j := by
  obtain ⟨t', hle, hmet⟩ := SubmetrizableSpace.exists_metrizable_le (X := Y)
  exact ⟨Y, @TopologicalSpace.metrizableSpaceMetric Y t' hmet, id, continuous_id_of_le hle,
    injective_id⟩

/-- **Tychonoff submetrizable spaces are Dieudonné complete.** -/
theorem exists_completeSpace {Y : Type u} [TopologicalSpace Y] [CompletelyRegularSpace Y]
    [SubmetrizableSpace Y] :
    ∃ u : UniformSpace Y, u.toTopologicalSpace = ‹TopologicalSpace Y› ∧ @CompleteSpace Y u := by
  obtain ⟨N, _, j, hj, hinj⟩ := exists_metricSpace_injective (Y := Y)
  exact exists_completeSpace_of_injective hj hinj

end TopologyByExample.OpenProblems.Solutions.SubmetrizableDieudonne

end

end _Consolidated_005

-- Source: TbeOp2212/Bernstein.lean
section _Consolidated_006

/-!
# Splitting compact connected subsets of a separable metric space

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2212

variable {M : Type} [MetricSpace M] [SecondCountableTopology M]

private theorem cardinal_preconnected {C : Set M} (hC : IsPreconnected C)
    (h : C.Nontrivial) : #C = continuum := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  obtain ⟨x, hx, y, hy, hxy⟩ := h
  let : PreconnectedSpace C := Subtype.preconnectedSpace hC
  let f : C → ℝ := fun z ↦ dist z.val x
  have hf : Continuous f := continuous_subtypeVal.dist continuous_const
  have h₀ : 0 ∈ range f := ⟨⟨x, hx⟩, dist_self x⟩
  have h₁ : dist y x ∈ range f := ⟨⟨y, hy⟩, rfl⟩
  have hi := (isPreconnected_range hf).Icc_subset h₀ h₁
  have hc : continuum ≤ #(range f) :=
    (mk_Icc_real (dist_pos.mpr hxy.symm)).symm ▸ mk_le_mk_of_subset hi
  exact hc.trans mk_range_le

/-- Some subset of a second-countable metric space splits every nondegenerate subcontinuum. -/
theorem exists_splitting_set (M : Type) [MetricSpace M] [SecondCountableTopology M] :
    ∃ S : Set M, ∀ C : Set M, IsCompact C → IsPreconnected C → C.Nontrivial →
      (C ∩ S).Nonempty ∧ (C ∩ Sᶜ).Nonempty := by
  classical
  let F := {K : NonemptyCompacts M // IsPreconnected (K : Set M) ∧ (K : Set M).Nontrivial}
  cases isEmpty_or_nonempty F with
  | inl hempty =>
    refine ⟨∅, fun C hK hC hn ↦ ?_⟩
    exact (hempty.false ⟨⟨⟨C, hK⟩, hn.nonempty⟩, hC, hn⟩).elim
  | inr hnon =>
    let := hnon
    have hcard : #F ≤ #BernsteinRecursion.Index := by
      rw [BernsteinRecursion.cardinal_index]
      exact cardinal_mk_le_continuum_of_secondCountable_t0
    obtain ⟨e⟩ := hcard
    let enum := Function.invFun e
    have hon : Function.Surjective enum := (Function.leftInverse_invFun e.injective).surjective
    let C (a : BernsteinRecursion.Index) : Set M := (enum a).val
    have hc (a) : #(C a) = continuum :=
      cardinal_preconnected (enum a).property.1 (enum a).property.2
    let p := BernsteinRecursion.pairs C hc
    refine ⟨range (fun a ↦ (p a).1), fun K hK hC hn ↦ ?_⟩
    let k : F := ⟨⟨⟨K, hK⟩, hn.nonempty⟩, hC, hn⟩
    obtain ⟨a, ha⟩ := hon k
    have he : C a = K := congrArg (fun t : F ↦ (t.val : Set M)) ha
    have hs := BernsteinRecursion.pairs_spec C hc a
    refine ⟨⟨(p a).1, he ▸ hs.1, ⟨a, rfl⟩⟩, (p a).2, he ▸ hs.2.1, ?_⟩
    exact fun h ↦ disjoint_left.1 (BernsteinRecursion.disjoint_ranges C hc) h ⟨a, rfl⟩

omit [SecondCountableTopology M] in
/-- A monochromatic compactum for a splitting set is totally disconnected. -/
theorem totallyDisconnected_of_splitting {S K : Set M} (hK : IsCompact K)
    (hs : ∀ C : Set M, IsCompact C → IsPreconnected C → C.Nontrivial →
      (C ∩ S).Nonempty ∧ (C ∩ Sᶜ).Nonempty) (hm : K ⊆ S ∨ K ⊆ Sᶜ) :
    TotallyDisconnectedSpace K := by
  rw [totallyDisconnectedSpace_iff_connectedComponent_subsingleton]
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK
  intro x
  by_contra h
  have hn := not_subsingleton_iff.mp h
  let A := Subtype.val '' connectedComponent x
  have hc : IsCompact A := isClosed_connectedComponent.isCompact.image continuous_subtypeVal
  have hp : IsPreconnected A :=
    isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn
  have ha : A.Nontrivial := hn.image Subtype.val_injective
  obtain ⟨⟨a, ⟨a', _, rfl⟩, ha⟩, ⟨b, ⟨b', _, rfl⟩, hb⟩⟩ := hs A hc hp ha
  exact hm.elim (fun H ↦ hb (H b'.property)) (fun H ↦ H a'.property ha)

end TopologyByExample.OpenProblems.Solutions.TbeOp2212

end

end _Consolidated_006

-- Source: TbeOp2408/Group.lean
section _Consolidated_007

/-!
# The order automorphisms of the rationals of the unit interval as a Polish group

Let `D` be the set of rational points of the open unit interval, viewed inside
`unitInterval`. The group `Aut` of order automorphisms of `D` carries the topology of pointwise
convergence on `D` with the discrete topology; we realise it as the topology induced by
`g ↦ (enc ∘ g, enc ∘ g⁻¹)` into `(D → ℕ) × (D → ℕ)` for an injection `enc : D → ℕ`. This is a
Polish topological group. Every `g : Aut` extends to an increasing homeomorphism `act g` of the
unit interval, giving continuous actions of `Aut` on `D` and on the unit interval, so `D` embeds
equivariantly into a compact metric `Aut`-space.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Filter Topology Function unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2408

/-- The rational points of the open unit interval, as a subset of `unitInterval`. -/
def D : Set I := {x | 0 < x ∧ x < 1 ∧ ∃ q : ℚ, (q : ℝ) = x}

/-- `D` is countable. -/
theorem countable_D : D.Countable := by
  refine ((countable_range ((↑) : ℚ → ℝ)).preimage Subtype.val_injective).mono ?_
  rintro x ⟨-, -, q, hq⟩
  exact ⟨q, hq⟩

/-- `D` is dense in the unit interval. -/
theorem dense_D : Dense D := by
  refine dense_of_exists_between fun a b hab ↦ ?_
  obtain ⟨q, haq, hqb⟩ := exists_rat_btwn (show (a : ℝ) < b from hab)
  have h0 : (0 : ℝ) < q := lt_of_le_of_lt a.property.1 haq
  have h1 : (q : ℝ) < 1 := lt_of_lt_of_le hqb b.property.2
  exact ⟨⟨q, h0.le, h1.le⟩, ⟨h0, h1, q, rfl⟩, haq, hqb⟩

/-- Points of `D` are positive. -/
theorem mem_D_pos {x : I} (hx : x ∈ D) : 0 < x := hx.1

/-- Points of `D` are less than `1`. -/
theorem mem_D_lt_one {x : I} (hx : x ∈ D) : x < 1 := hx.2.1

/-- `D` is countable, as a type. -/
instance : Countable D := countable_D.to_subtype

/-- `D` is nonempty. -/
instance : Nonempty D := dense_D.nonempty.to_subtype

/-- The group of order automorphisms of `D`. -/
abbrev Aut : Type := D ≃o D

/-- A fixed injection of `D` into `ℕ`. -/
def enc : D → ℕ := (Countable.exists_injective_nat D).choose

/-- `enc` is injective. -/
theorem enc_injective : Injective enc := (Countable.exists_injective_nat D).choose_spec

/-- A left inverse of `enc`. -/
def dec : ℕ → D := invFun enc

@[simp] theorem dec_enc (d : D) : dec (enc d) = d := leftInverse_invFun enc_injective d

/-- The coding map whose induced topology is the pointwise topology. -/
def code (g : Aut) : (D → ℕ) × (D → ℕ) := (enc ∘ g, enc ∘ g.symm)

/-- The topology of pointwise convergence on `Aut`, induced by `code`. -/
instance : TopologicalSpace Aut := TopologicalSpace.induced code inferInstance

/-- `code` is injective. -/
theorem code_injective : Injective code := by
  intro g h h
  ext d
  have := congr_fun (congr_arg Prod.fst h) d
  rw [enc_injective this]

/-- `code` is an embedding. -/
theorem isEmbedding_code : IsEmbedding code := ⟨⟨rfl⟩, code_injective⟩

/-- `code` is continuous. -/
theorem continuous_code : Continuous code := isEmbedding_code.continuous

/-- Evaluation at an index that depends continuously, through a discrete space, on the
parameter. -/
theorem continuous_apply_of_discrete {Z J ι β : Type*} [TopologicalSpace Z]
    [TopologicalSpace J] [DiscreteTopology J] [TopologicalSpace β] {f : Z → ι → β}
    {g : Z → J} (k : J → ι) (hf : Continuous f) (hg : Continuous g) :
    Continuous fun z ↦ f z (k (g z)) := by
  refine continuous_iff_continuousAt.2 fun z ↦ ?_
  have hev : ∀ᶠ w in 𝓝 z, g w = g z :=
    (hg.isOpen_preimage {g z} (isOpen_discrete _)).mem_nhds rfl
  refine ContinuousAt.congr (((continuous_apply (k (g z))).comp hf).continuousAt) ?_
  filter_upwards [hev] with w hw
  simp only [comp_apply, hw]

/-- The set of codes of automorphisms. -/
def codeSet : Set ((D → ℕ) × (D → ℕ)) :=
  {p | (∀ d, enc (dec (p.1 d)) = p.1 d) ∧ (∀ d, enc (dec (p.2 d)) = p.2 d) ∧
    (∀ d, p.2 (dec (p.1 d)) = enc d) ∧ (∀ d, p.1 (dec (p.2 d)) = enc d) ∧
    (∀ a b : D, a ≤ b → dec (p.1 a) ≤ dec (p.1 b)) ∧
    (∀ a b : D, a ≤ b → dec (p.2 a) ≤ dec (p.2 b))}

/-- The codes of automorphisms are exactly the points of `codeSet`. -/
theorem range_code : range code = codeSet := by
  ext p
  constructor
  · rintro ⟨g, rfl⟩
    refine ⟨fun d ↦ ?_, fun d ↦ ?_, fun d ↦ ?_, fun d ↦ ?_, fun a b hab ↦ ?_, fun a b hab ↦ ?_⟩
    · simp only [code, comp_apply, dec_enc]
    · simp only [code, comp_apply, dec_enc]
    · simp only [code, comp_apply, dec_enc, OrderIso.symm_apply_apply]
    · simp only [code, comp_apply, dec_enc, OrderIso.apply_symm_apply]
    · simpa only [code, comp_apply, dec_enc, OrderIsoClass.map_le_map_iff] using g.monotone hab
    · simpa only [code, comp_apply, dec_enc, OrderIsoClass.map_le_map_iff] using g.symm.monotone hab
  · rintro ⟨h1, h2, h3, h4, h5, h6⟩
    let e : D ≃ D :=
      { toFun := fun d ↦ dec (p.1 d)
        invFun := fun d ↦ dec (p.2 d)
        left_inv := fun d ↦ by simp only [h3, dec_enc]
        right_inv := fun d ↦ by simp [h4] }
    refine ⟨e.toOrderIso (fun a b h ↦ h5 a b h) (fun a b h ↦ h6 a b h), ?_⟩
    ext d
    · exact h1 d
    · exact h2 d

/-- `codeSet` is closed, each of its conditions involving finitely many coordinates. -/
theorem isClosed_codeSet : IsClosed codeSet := by
  have hc : ∀ d : D, Continuous fun p : (D → ℕ) × (D → ℕ) ↦ p.1 d := fun d ↦ by fun_prop
  have hc' : ∀ d : D, Continuous fun p : (D → ℕ) × (D → ℕ) ↦ p.2 d := fun d ↦ by fun_prop
  have hord : ∀ a b : D, ∀ f : (D → ℕ) × (D → ℕ) → D → ℕ, Continuous f →
      IsClosed (⋂ (_ : a ≤ b), {p | dec (f p a) ≤ dec (f p b)}) := fun a b f hf ↦
    isClosed_iInter fun _ ↦ (isClosed_discrete {x : ℕ × ℕ | dec x.1 ≤ dec x.2}).preimage
      (((continuous_apply a).comp hf).prodMk ((continuous_apply b).comp hf))
  simp only [codeSet, ofPred_and, ofPred_forall]
  refine IsClosed.inter (isClosed_iInter fun d ↦ isClosed_eq ?_ (hc d)) <|
    IsClosed.inter (isClosed_iInter fun d ↦ isClosed_eq ?_ (hc' d)) <|
    IsClosed.inter (isClosed_iInter fun d ↦ isClosed_eq ?_ continuous_const) <|
    IsClosed.inter (isClosed_iInter fun d ↦ isClosed_eq ?_ continuous_const) <|
    IsClosed.inter (isClosed_iInter fun a ↦ isClosed_iInter fun b ↦ hord a b _ continuous_fst)
      (isClosed_iInter fun a ↦ isClosed_iInter fun b ↦ hord a b _ continuous_snd)
  · exact (continuous_of_discreteTopology (f := fun n : ℕ ↦ enc (dec n))).comp (hc d)
  · exact (continuous_of_discreteTopology (f := fun n : ℕ ↦ enc (dec n))).comp (hc' d)
  · exact continuous_apply_of_discrete (f := fun p : (D → ℕ) × (D → ℕ) ↦ p.2) dec
      continuous_snd (hc d)
  · exact continuous_apply_of_discrete (f := fun p : (D → ℕ) × (D → ℕ) ↦ p.1) dec
      continuous_fst (hc' d)

/-- `Aut` is Polish: `code` is a closed embedding into a Polish space. -/
instance : PolishSpace Aut :=
  have : SecondCountableTopology (D → ℕ) := inferInstance
  have : TopologicalSpace.IsCompletelyMetrizableSpace (D → ℕ) := inferInstance
  have : PolishSpace ((D → ℕ) × (D → ℕ)) := inferInstance
  (IsClosedEmbedding.mk isEmbedding_code (range_code ▸ isClosed_codeSet)).polishSpace

/-- The inverse in `Aut` is the inverse order isomorphism. -/
theorem coe_inv (g : Aut) : ⇑g⁻¹ = g.symm := rfl

/-- Multiplication in `Aut` is composition. -/
theorem coe_mul (g h : Aut) : ⇑(g * h) = g ∘ h := rfl

/-- `Aut` is a topological group. -/
instance : IsTopologicalGroup Aut where
  continuous_mul := by
    refine continuous_induced_rng.2 ?_
    have : (code ∘ fun p : Aut × Aut ↦ p.1 * p.2) = fun p ↦
        ((fun d ↦ (code p.1).1 (dec ((code p.2).1 d))),
          (fun d ↦ (code p.2).2 (dec ((code p.1).2 d)))) := by
      funext p
      ext d <;> simp [code]
      rfl
    rw [this]
    have h1 : Continuous fun p : Aut × Aut ↦ code p.1 := continuous_code.comp continuous_fst
    have h2 : Continuous fun p : Aut × Aut ↦ code p.2 := continuous_code.comp continuous_snd
    refine Continuous.prodMk (continuous_pi fun d ↦ ?_) (continuous_pi fun d ↦ ?_)
    · exact continuous_apply_of_discrete dec (continuous_fst.comp h1)
        ((continuous_apply d).comp (continuous_fst.comp h2))
    · exact continuous_apply_of_discrete dec (continuous_snd.comp h2)
        ((continuous_apply d).comp (continuous_snd.comp h1))
  continuous_inv := by
    refine continuous_induced_rng.2 ?_
    have : (code ∘ fun g : Aut ↦ g⁻¹) = Prod.swap ∘ code := by
      funext g
      rfl
    rw [this]
    exact continuous_swap.comp continuous_code

/-- The basic open sets `{g | g p = q}` of the pointwise topology. -/
theorem isOpen_setOf_apply_eq (p q : D) : IsOpen {g : Aut | g p = q} := by
  have : {g : Aut | g p = q} = code ⁻¹' {x | x.1 p = enc q} := by
    ext g
    simp only [mem_ofPred_eq, mem_preimage, code, comp_apply]
    exact ⟨fun h ↦ h ▸ rfl, fun h ↦ enc_injective h⟩
  rw [this]
  exact ((isOpen_discrete {enc q}).preimage (by fun_prop)).preimage continuous_code

/-! ### The action on the unit interval -/

/-- The increasing homeomorphism of the unit interval extending `g`. -/
def act (g : Aut) : I → I := DendriteTheory.denseOrderExtension g

/-- `act g` extends `g`. -/
theorem act_apply (g : Aut) (d : D) : act g d = g d :=
  DendriteTheory.denseOrderExtension_apply g d

/-- `act g` is strictly increasing. -/
theorem strictMono_act (g : Aut) : StrictMono (act g) :=
  DendriteTheory.strictMono_denseOrderExtension g dense_D

/-- `act g` is continuous. -/
theorem continuous_act (g : Aut) : Continuous (act g) :=
  DendriteTheory.continuous_denseOrderExtension g dense_D

/-- The identity acts trivially on the unit interval. -/
theorem act_one : act 1 = id :=
  (continuous_act 1).ext_on dense_D continuous_id fun x hx ↦ act_apply 1 ⟨x, hx⟩

/-- `act` is compatible with multiplication. -/
theorem act_mul (g h : Aut) : act (g * h) = act g ∘ act h :=
  (continuous_act _).ext_on dense_D ((continuous_act g).comp (continuous_act h)) fun x hx ↦ by
    simp only [comp_apply]
    rw [act_apply _ ⟨x, hx⟩, act_apply h ⟨x, hx⟩, act_apply g]
    rfl

/-- `act g⁻¹` is a left inverse of `act g`. -/
theorem act_inv_act (g : Aut) (x : I) : act g⁻¹ (act g x) = x := by
  rw [← comp_apply (f := act g⁻¹), ← act_mul, inv_mul_cancel, act_one, id]

/-- The action of `Aut` on the unit interval is jointly continuous. -/
theorem continuous_act₂ : Continuous fun p : Aut × I ↦ act p.1 p.2 := by
  refine continuous_iff_continuousAt.2 fun ⟨g₀, x₀⟩ ↦ tendsto_order.2 ⟨fun a ha ↦ ?_, ?_⟩
  · obtain ⟨y, hy, hay, hyx⟩ := dense_D.exists_between ha
    set p := g₀.symm ⟨y, hy⟩
    have hp : g₀ p = ⟨y, hy⟩ := g₀.apply_symm_apply _
    have hpx : (p : I) < x₀ := by
      rw [← (strictMono_act g₀).lt_iff_lt, act_apply, hp]
      exact hyx
    filter_upwards [prod_mem_nhds ((isOpen_setOf_apply_eq p ⟨y, hy⟩).mem_nhds hp)
      (Ioi_mem_nhds hpx)] with ⟨g, x⟩ ⟨hg, hx⟩
    calc a < y := hay
      _ = act g p := by rw [act_apply, show g p = ⟨y, hy⟩ from hg]
      _ < act g x := strictMono_act g hx
  · intro b hb
    obtain ⟨y, hy, hxy, hyb⟩ := dense_D.exists_between hb
    set p := g₀.symm ⟨y, hy⟩
    have hp : g₀ p = ⟨y, hy⟩ := g₀.apply_symm_apply _
    have hpx : x₀ < (p : I) := by
      rw [← (strictMono_act g₀).lt_iff_lt, act_apply, hp]
      exact hxy
    filter_upwards [prod_mem_nhds ((isOpen_setOf_apply_eq p ⟨y, hy⟩).mem_nhds hp)
      (Iio_mem_nhds hpx)] with ⟨g, x⟩ ⟨hg, hx⟩
    calc act g x < act g p := strictMono_act g hx
      _ = y := by rw [act_apply, show g p = ⟨y, hy⟩ from hg]
      _ < b := hyb

/-- The action of `Aut` on `D`. -/
def actD (g : Aut) (d : D) : D := g d

/-- The action of `Aut` on `D` is jointly continuous. -/
theorem continuous_actD₂ : Continuous fun p : Aut × D ↦ actD p.1 p.2 := by
  rw [IsEmbedding.subtypeVal.isInducing.continuous_iff]
  have : (Subtype.val ∘ fun p : Aut × D ↦ actD p.1 p.2) =
      (fun p : Aut × I ↦ act p.1 p.2) ∘ fun p : Aut × D ↦ (p.1, (p.2 : I)) := by
    funext p
    exact (act_apply p.1 p.2).symm
  rw [this]
  exact continuous_act₂.comp (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))

end TopologyByExample.OpenProblems.Solutions.TbeOp2408

end
end

end _Consolidated_007

-- Source: TbeOp3453/Basic.lean
section _Consolidated_008

/-!
# Boxes and prefix moves in the space of sequences of binary sequences

We work in `Z = ℕ → ℕ → Bool`, a countable power of the Cantor cube; a point is a sequence of rows,
each row a binary sequence. The set `U n x` of points agreeing with `x` on the first `n` entries of
each of the first `n` rows is clopen, and these sets form a neighbourhood basis at `x`; every
continuous Boolean function on `Z` is determined at a uniform depth.

A *box* `box qs`, for a finite list `qs` of finite binary words, is the set of points whose `i`-th
row begins with the `i`-th word. The *move* `move qs ps` replaces, in every row, the prefix given
by `qs` with the prefix given by `ps`; it maps `box qs` onto `box ps`, with inverse `move ps qs`,
and it changes each row only within its tail-equivalence class. Any box can be cut into as many
boxes as a given nonempty disjoint family of boxes, and every nonempty clopen set is a finite
disjoint union of boxes.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3453

open TbeOp0149

/-- Sequences of binary sequences. -/
abbrev Z := ℕ → ℕ → Bool

/-! ### Uniform neighbourhoods -/

/-- The points agreeing with `x` on the first `n` entries of each of the first `n` rows. -/
def U (n : ℕ) (x : Z) : Set Z := {y | ∀ i < n, ∀ j < n, y i j = x i j}

theorem mem_U_self (n : ℕ) (x : Z) : x ∈ U n x := fun _ _ _ _ ↦ rfl

theorem mem_U_comm {n : ℕ} {x y : Z} : y ∈ U n x ↔ x ∈ U n y :=
  ⟨fun h i hi j hj ↦ (h i hi j hj).symm, fun h i hi j hj ↦ (h i hi j hj).symm⟩

theorem mem_U_trans {n : ℕ} {x y z : Z} (h₁ : y ∈ U n x) (h₂ : z ∈ U n y) : z ∈ U n x :=
  fun i hi j hj ↦ (h₂ i hi j hj).trans (h₁ i hi j hj)

theorem U_mono {m n : ℕ} (h : m ≤ n) (x : Z) : U n x ⊆ U m x :=
  fun _ hy i hi j hj ↦ hy i (lt_of_lt_of_le hi h) j (lt_of_lt_of_le hj h)

theorem U_eq_of_mem {n : ℕ} {x y : Z} (h : y ∈ U n x) : U n y = U n x :=
  Set.ext fun _ ↦ ⟨fun hz ↦ mem_U_trans h hz, fun hz ↦ mem_U_trans (mem_U_comm.1 h) hz⟩

theorem isClopen_U (n : ℕ) (x : Z) : IsClopen (U n x) := by
  have hc : Continuous fun y : Z ↦ fun p : Fin n × Fin n ↦ y p.1 p.2 :=
    continuous_pi fun p ↦ (continuous_apply (p.2 : ℕ)).comp (continuous_apply (p.1 : ℕ))
  have : U n x = (fun y : Z ↦ fun p : Fin n × Fin n ↦ y p.1 p.2) ⁻¹'
      {fun p : Fin n × Fin n ↦ x p.1 p.2} := by
    ext y
    simp only [U, Set.mem_ofPred_eq, mem_preimage, mem_singleton_iff, funext_iff, Prod.forall]
    exact ⟨fun h a b ↦ h a a.isLt b b.isLt, fun h i hi j hj ↦ h ⟨i, hi⟩ ⟨j, hj⟩⟩
  rw [this]
  exact (isClopen_discrete _).preimage hc

theorem isOpen_U (n : ℕ) (x : Z) : IsOpen (U n x) := (isClopen_U n x).isOpen

/-- An element of a finite set of naturals is below its supremum plus one. -/
theorem lt_finset_sup_succ {I : Finset ℕ} {a : ℕ} (ha : a ∈ I) : a < I.sup id + 1 :=
  Nat.lt_succ_of_le (I.le_sup (f := id) ha)

/-- The sets `U n x` form a neighbourhood basis at `x`. -/
theorem exists_U_subset {O : Set Z} (hO : IsOpen O) {x : Z} (hx : x ∈ O) :
    ∃ n, U n x ⊆ O := by
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hO x hx
  have hrow : ∀ a ∈ I, ∃ m, ∀ y : ℕ → Bool, (∀ j < m, y j = x a j) → y ∈ u a := by
    intro a ha
    obtain ⟨J, v, hv, hsub'⟩ := isOpen_pi_iff.1 (hu a ha).1 (x a) (hu a ha).2
    refine ⟨J.sup id + 1, fun y hy ↦ hsub' fun b hb ↦ ?_⟩
    rw [hy b (lt_finset_sup_succ hb)]
    exact (hv b hb).2
  choose! m hm using hrow
  refine ⟨max (I.sup id + 1) (I.sup m), fun y hy ↦ hsub fun a ha ↦ hm a ha _ fun j hj ↦ ?_⟩
  exact hy a (lt_of_lt_of_le (lt_finset_sup_succ ha) (le_max_left _ _)) j
    (lt_of_lt_of_le hj ((I.le_sup ha).trans (le_max_right _ _)))

/-- A continuous Boolean function on `Z` is determined at a uniform depth. -/
theorem exists_depth (f : Z → Bool) (hf : Continuous f) :
    ∃ N, ∀ x, ∀ y ∈ U N x, f y = f x := by
  have hloc : ∀ x, ∃ n, U n x ⊆ f ⁻¹' {f x} := fun x ↦
    exists_U_subset ((isOpen_discrete _).preimage hf) rfl
  choose n hn using hloc
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun x ↦ U (n x) x)
    (fun x ↦ isOpen_U _ _) fun x _ ↦ mem_iUnion.2 ⟨x, mem_U_self _ _⟩
  refine ⟨t.sup n, fun x y hy ↦ ?_⟩
  obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.1 (ht (mem_univ x))
  have hle : n z ≤ t.sup n := t.le_sup hz
  have hyz : y ∈ U (n z) z := by
    rw [← U_eq_of_mem hxz]
    exact U_mono hle x hy
  exact (hn z hyz).trans (hn z hxz).symm

/-! ### Boxes and moves -/

/-- Replace the first `m` entries of `x` by the word `p`. -/
def pre (p : List Bool) (m : ℕ) (x : ℕ → Bool) : ℕ → Bool :=
  fun j ↦ if j < p.length then p.getD j false else x (j - p.length + m)

/-- The `i`-th word of a list of words (empty beyond its length). -/
def row (qs : List (List Bool)) (i : ℕ) : List Bool := qs.getD i []

theorem row_eq_nil {qs : List (List Bool)} {i : ℕ} (h : qs.length ≤ i) : row qs i = [] := by
  simp only [row, List.getD_eq_getElem?_getD, List.getElem?_eq_none h, Option.getD_none]

/-- The points whose `i`-th row begins with the `i`-th word of `qs`, for every `i`. -/
def box (qs : List (List Bool)) : Set Z :=
  {z | ∀ i j, j < (row qs i).length → z i j = (row qs i).getD j false}

/-- Replace, in every row, the prefix given by `qs` with the prefix given by `ps`. -/
def move (qs ps : List (List Bool)) (z : Z) : Z :=
  fun i ↦ pre (row ps i) (row qs i).length (z i)

theorem move_mem_box (qs ps : List (List Bool)) (z : Z) : move qs ps z ∈ box ps := by
  intro i j h
  simp only [move, pre, h, ↓reduceIte, List.getD_eq_getElem?_getD, getElem?_pos, Option.getD_some]

theorem move_move {qs ps : List (List Bool)} {z : Z} (hz : z ∈ box qs) :
    move ps qs (move qs ps z) = z := by
  funext i j
  simp only [move, pre]
  by_cases h : j < (row qs i).length
  · simp only [h, ↓reduceIte, List.getD_eq_getElem?_getD, getElem?_pos, Option.getD_some, hz i j h]
  · have h' : ¬ j - (row qs i).length + (row ps i).length < (row ps i).length := by omega
    simp only [h, h', ite_false]
    congr 1
    omega

theorem tailEq_move (qs ps : List (List Bool)) (z : Z) (i : ℕ) :
    TailEq (move qs ps z i) (z i) := by
  refine ⟨(row ps i).length, (row qs i).length, fun k ↦ ?_⟩
  have h : ¬ (row ps i).length + k < (row ps i).length := by omega
  simp only [move, pre, h, ite_false]
  congr 1
  omega

theorem continuous_move (qs ps : List (List Bool)) : Continuous (move qs ps) := by
  refine continuous_pi fun i ↦ continuous_pi fun j ↦ ?_
  simp only [move, pre]
  split_ifs
  · exact continuous_const
  · exact (continuous_apply _).comp (continuous_apply i)

theorem isOpen_box (qs : List (List Bool)) : IsOpen (box qs) := by
  have : box qs = ⋂ i : Fin qs.length, ⋂ j : Fin (row qs i).length,
      {z : Z | z i j = (row qs i).getD j false} := by
    ext z
    simp only [box, Set.mem_ofPred_eq, mem_iInter]
    constructor
    · intro h i j
      exact h i j j.isLt
    · intro h i j hj
      by_cases hi : i < qs.length
      · exact h ⟨i, hi⟩ ⟨j, hj⟩
      · rw [row_eq_nil (not_lt.1 hi)] at hj
        simp only [List.length_nil, not_lt_zero] at hj
  rw [this]
  refine isOpen_iInter_of_finite fun i ↦ isOpen_iInter_of_finite fun j ↦ ?_
  change IsOpen ((fun z : Z ↦ z i j) ⁻¹' {(row qs i).getD j false})
  exact (isOpen_discrete _).preimage ((continuous_apply (j : ℕ)).comp (continuous_apply (i : ℕ)))

theorem box_nonempty (qs : List (List Bool)) : (box qs).Nonempty :=
  ⟨_, move_mem_box [] qs fun _ _ ↦ false⟩

/-! ### Uniform boxes -/

/-- The word list describing `U n x`. -/
def code (n : ℕ) (x : Z) : List (List Bool) := (List.range n).map fun i ↦ (List.range n).map (x i)

theorem row_code (n : ℕ) (x : Z) (i : ℕ) :
    row (code n x) i = if i < n then (List.range n).map (x i) else [] := by
  unfold row code
  by_cases hi : i < n
  · simp only [List.getD_eq_getElem?_getD, List.length_map, List.length_range, hi, getElem?_pos,
      List.getElem_map, List.getElem_range, Option.getD_some, ↓reduceIte]
  · simp only [List.getD_eq_getElem?_getD, List.length_map, List.length_range, hi,
      not_false_eq_true, getElem?_neg, Option.getD_none, ↓reduceIte]

theorem box_code (n : ℕ) (x : Z) : box (code n x) = U n x := by
  ext z
  simp only [box, U, Set.mem_ofPred_eq, row_code]
  constructor
  · intro h i hi j hj
    have := h i j (by simp only [hi, ↓reduceIte, List.length_map, List.length_range, hj])
    simpa only [hi, ↓reduceIte, List.getD_eq_getElem?_getD, List.getElem?_map,
        List.getElem?_range hj, Option.map_some, Option.getD_some] using this
  · intro h i j hj
    by_cases hi : i < n
    · simp only [hi, ite_true, List.length_map, List.length_range] at hj ⊢
      simpa only [List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_range hj,
          Option.map_some, Option.getD_some] using h i hi j hj
    · simp only [hi, ↓reduceIte, List.length_nil, not_lt_zero] at hj

theorem code_congr {n : ℕ} {x y : Z} (h : y ∈ U n x) : code n y = code n x := by
  refine List.map_congr_left fun i hi ↦ List.map_congr_left fun j hj ↦ ?_
  exact h i (List.mem_range.1 hi) j (List.mem_range.1 hj)

/-! ### Cutting boxes -/

/-- Lengthen the first word of `qs` by `v`. -/
def ext0 (qs : List (List Bool)) (v : List Bool) : List (List Bool) := (row qs 0 ++ v) :: qs.tail

theorem row_ext0_succ (qs : List (List Bool)) (v : List Bool) (i : ℕ) :
    row (ext0 qs v) (i + 1) = row qs (i + 1) := by
  cases qs <;> simp [row, ext0]

theorem mem_box_ext0 {qs : List (List Bool)} {b : Bool} {z : Z} :
    z ∈ box (ext0 qs [b]) ↔ z ∈ box qs ∧ z 0 (row qs 0).length = b := by
  have h0 : row (ext0 qs [b]) 0 = row qs 0 ++ [b] := by simp only [row, ext0,
      List.getD_eq_getElem?_getD, List.length_cons, List.length_tail, lt_add_iff_pos_left,
      Order.lt_add_one_iff, zero_le, getElem?_pos, List.getElem_cons_zero, Option.getD_some]
  constructor
  · intro h
    refine ⟨fun i j hj ↦ ?_, ?_⟩
    · cases i with
      | zero =>
        have := h 0 j (by rw [h0]; simp; omega)
        rw [this, h0, List.getD_append _ _ _ _ hj]
      | succ i =>
        have := h (i + 1) j (by rw [row_ext0_succ]; exact hj)
        rwa [row_ext0_succ] at this
    · have := h 0 (row qs 0).length (by rw [h0]; simp)
      rw [this, h0, List.getD_append_right _ _ _ _ le_rfl]
      simp only [tsub_self, List.getD_eq_getElem?_getD, List.length_cons, List.length_nil,
          zero_add, Order.lt_one_iff, getElem?_pos, List.getElem_cons_zero, Option.getD_some]
  · rintro ⟨h, hb⟩ i j hj
    cases i with
    | zero =>
      rw [h0] at hj ⊢
      by_cases hj' : j < (row qs 0).length
      · rw [List.getD_append _ _ _ _ hj', h 0 j hj']
      · have : j = (row qs 0).length := by simp at hj; omega
        subst this
        rw [List.getD_append_right _ _ _ _ le_rfl]
        simp only [hb, tsub_self, List.getD_eq_getElem?_getD, List.length_cons, List.length_nil,
            zero_add, Order.lt_one_iff, getElem?_pos, List.getElem_cons_zero, Option.getD_some]
    | succ i =>
      rw [row_ext0_succ] at hj ⊢
      exact h (i + 1) j hj

theorem box_ext0_subset (qs : List (List Bool)) (b : Bool) : box (ext0 qs [b]) ⊆ box qs :=
  fun _ h ↦ (mem_box_ext0.1 h).1

theorem box_ext0_union (qs : List (List Bool)) :
    box (ext0 qs [false]) ∪ box (ext0 qs [true]) = box qs := by
  ext z
  simp only [mem_union, mem_box_ext0]
  cases z 0 (row qs 0).length <;> simp

theorem disjoint_box_ext0 (qs : List (List Bool)) :
    Disjoint (box (ext0 qs [false])) (box (ext0 qs [true])) := by
  refine disjoint_left.2 fun z h₁ h₂ ↦ ?_
  have := (mem_box_ext0.1 h₁).2.symm.trans (mem_box_ext0.1 h₂).2
  simp only [Bool.false_eq_true] at this

/-- Two word lists with disjoint boxes. -/
def DisjBox (a b : List (List Bool)) : Prop := Disjoint (box a) (box b)

/-- A list of pairs of word lists whose first boxes are pairwise disjoint with union `V` and whose
second boxes are pairwise disjoint with union `W`. -/
structure Pieces (V W : Set Z) (l : List (List (List Bool) × List (List Bool))) : Prop where
  pw₁ : l.Pairwise fun p q ↦ DisjBox p.1 q.1
  pw₂ : l.Pairwise fun p q ↦ DisjBox p.2 q.2
  union₁ : ⋃ p ∈ l, box p.1 = V
  union₂ : ⋃ p ∈ l, box p.2 = W

/-- A box can be cut into pieces matching a nonempty pairwise disjoint list of boxes. -/
theorem exists_pieces_of_list (lw : List (List (List Bool))) (hne : lw ≠ [])
    (hpw : lw.Pairwise DisjBox) (qs : List (List Bool)) :
    ∃ l, Pieces (box qs) (⋃ d ∈ lw, box d) l := by
  induction lw generalizing qs with
  | nil => exact absurd rfl hne
  | cons d rest ih =>
    rcases rest with _ | ⟨d', rest'⟩
    · refine ⟨[(qs, d)], by simp, by simp, by simp, by simp⟩
    · obtain ⟨hd, hrest⟩ := List.pairwise_cons.1 hpw
      obtain ⟨l', hl'⟩ := ih (List.cons_ne_nil _ _) hrest (ext0 qs [true])
      refine ⟨(ext0 qs [false], d) :: l', ⟨?_, ?_, ?_, ?_⟩⟩
      · refine List.pairwise_cons.2 ⟨fun p hp ↦ ?_, hl'.pw₁⟩
        have hsub : box p.1 ⊆ box (ext0 qs [true]) := by
          rw [← hl'.union₁]
          exact fun z hz ↦ mem_iUnion₂.2 ⟨p, hp, hz⟩
        exact (disjoint_box_ext0 qs).mono_right hsub
      · refine List.pairwise_cons.2 ⟨fun p hp ↦ ?_, hl'.pw₂⟩
        have hsub : box p.2 ⊆ ⋃ e ∈ d' :: rest', box e := by
          rw [← hl'.union₂]
          exact fun z hz ↦ mem_iUnion₂.2 ⟨p, hp, hz⟩
        refine disjoint_left.2 fun z hz hz' ↦ ?_
        obtain ⟨e, he, hze⟩ := mem_iUnion₂.1 (hsub hz')
        exact disjoint_left.1 (hd e he) hz hze
      · simp only [List.mem_cons, iUnion_iUnion_eq_or_left]
        rw [hl'.union₁, box_ext0_union]
      · simp only [List.mem_cons, iUnion_iUnion_eq_or_left]
        rw [hl'.union₂]
        simp only [List.mem_cons, iUnion_iUnion_eq_or_left]

/-- Every nonempty clopen set is a finite pairwise disjoint union of boxes. -/
theorem exists_list_of_isClopen {W : Set Z} (hW : IsClopen W) (hne : W.Nonempty) :
    ∃ lw : List (List (List Bool)), lw ≠ [] ∧ lw.Pairwise DisjBox ∧ ⋃ d ∈ lw, box d = W := by
  classical
  obtain ⟨N, hN⟩ := exists_depth W.boolIndicator ((continuous_boolIndicator_iff_isClopen W).2 hW)
  have hNW : ∀ x ∈ W, U N x ⊆ W := fun x hx y hy ↦ by
    have := hN x y hy
    simp only [boolIndicator, hx] at this
    by_contra h
    simp only [h, ↓reduceIte, Bool.false_eq_true] at this
  let ext (t : Fin N → Fin N → Bool) : Z := fun i j ↦
    if h : i < N ∧ j < N then t ⟨i, h.1⟩ ⟨j, h.2⟩ else false
  have hS : (Set.range fun t ↦ code N (ext t)).Finite := Set.finite_range _
  have hcode : ∀ x, code N x ∈ Set.range fun t ↦ code N (ext t) := fun x ↦
    ⟨fun i j ↦ x i j, code_congr fun i hi j hj ↦ by simp only [hi, hj, and_self, ↓reduceDIte, ext]⟩
  let lw := (hS.toFinset.filter fun c ↦ (box c ∩ W).Nonempty).toList
  have hmem : ∀ c, c ∈ lw ↔ ∃ x, c = code N x ∧ (U N x ∩ W).Nonempty := by
    intro c
    simp only [lw, Finset.mem_toList, Finset.mem_filter, Set.Finite.mem_toFinset]
    constructor
    · rintro ⟨⟨t, rfl⟩, hne⟩
      exact ⟨ext t, rfl, by rwa [← box_code]⟩
    · rintro ⟨x, rfl, hne⟩
      exact ⟨hcode x, by rwa [box_code]⟩
  have hsub : ∀ x, (U N x ∩ W).Nonempty → U N x ⊆ W := by
    rintro x ⟨y, hy, hyW⟩
    rw [← U_eq_of_mem hy]
    exact hNW y hyW
  refine ⟨lw, ?_, ?_, ?_⟩
  · obtain ⟨x, hx⟩ := hne
    intro h
    have := (hmem (code N x)).2 ⟨x, rfl, x, mem_U_self _ _, hx⟩
    simp only [h, List.not_mem_nil] at this
  · refine List.Nodup.pairwise_of_forall_ne (Finset.nodup_toList _) fun a ha b hb hab ↦ ?_
    obtain ⟨x, rfl, -⟩ := (hmem a).1 ha
    obtain ⟨y, rfl, -⟩ := (hmem b).1 hb
    refine disjoint_left.2 fun z hzx hzy ↦ hab ?_
    rw [box_code] at hzx hzy
    exact (code_congr (mem_U_trans hzx (mem_U_comm.1 hzy))).symm
  · ext z
    simp only [mem_iUnion, exists_prop]
    constructor
    · rintro ⟨c, hc, hz⟩
      obtain ⟨x, rfl, hne'⟩ := (hmem c).1 hc
      rw [box_code] at hz
      exact hsub x hne' hz
    · intro hz
      refine ⟨code N z, (hmem _).2 ⟨z, rfl, z, mem_U_self _ _, hz⟩, ?_⟩
      rw [box_code]
      exact mem_U_self _ _

/-- A box and a nonempty clopen set can be cut into matching finite families of boxes. -/
theorem exists_pieces (qs : List (List Bool)) {W : Set Z} (hW : IsClopen W) (hne : W.Nonempty) :
    ∃ l, Pieces (box qs) W l := by
  obtain ⟨lw, hlw, hpw, hU⟩ := exists_list_of_isClopen hW hne
  rw [← hU]
  exact exists_pieces_of_list lw hlw hpw qs

end TopologyByExample.OpenProblems.Solutions.TbeOp3453

end

end _Consolidated_008

-- Source: VaughanCharges/Basic.lean
section _Consolidated_009

/-!
# Probability charges on the clopen sets of Vaughan's space

The space consists of finitely additive probability charges carried by some
compact clopen initial part of Vaughan's space. Each such supporting condition
defines a compact face, and their increasing union is convex.

This file was written by Codex (OpenAI's AI model) working under the direction
of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.VaughanCharges

/-- The product of real coordinate spaces indexed by clopen sets. -/
abbrev Cube := Clopens VaughanSpace → ℝ

/-- A probability charge on the clopen algebra. -/
def IsProbability (f : Cube) : Prop :=
  (∀ A, f A ∈ Icc 0 1) ∧ f ⊤ = 1 ∧
    ∀ ⦃A B : Clopens VaughanSpace⦄, Disjoint A B → f (A ⊔ B) = f A + f B

/-- The compact clopen initial part of Vaughan's space through rank `α`. -/
def cut (α : OmegaOne) : Clopens VaughanSpace :=
  ⟨{x | VaughanSpace.rank x ≤ α},
    (VaughanSpace.isCompact_setOf_rank_le α).isClosed, VaughanSpace.isOpen_setOf_rank_le α⟩

@[simp] theorem mem_cut (α : OmegaOne) (x : VaughanSpace) :
    x ∈ cut α ↔ VaughanSpace.rank x ≤ α := Iff.rfl

/-- The cuts are increasing with rank. -/
theorem cut_mono : Monotone cut :=
  fun α β h x hx ↦ (mem_cut β x).2 (((mem_cut α x).1 hx).trans h)

/-- Every cut is compact. -/
theorem isCompact_cut (α : OmegaOne) : IsCompact (cut α : Set VaughanSpace) :=
  VaughanSpace.isCompact_setOf_rank_le α

/-- Probability charges carried by a single cut. -/
def Face (α : OmegaOne) : Set Cube := {f | IsProbability f ∧ f (cut α) = 1}

/-- The union of all the compact faces. -/
def carrier : Set Cube := ⋃ α : OmegaOne, Face α

/-- The space of probability charges carried by a bounded initial part. -/
abbrev Space := carrier

/-- Every charge in the space satisfies the probability axioms. -/
theorem probability (f : Space) : IsProbability f.val :=
  (mem_iUnion.mp f.property).choose_spec.1

/-- Every charge in the space gives full mass to some cut. -/
theorem exists_cut_mass_one (f : Space) : ∃ α, f.val (cut α) = 1 :=
  ⟨_, (mem_iUnion.mp f.property).choose_spec.2⟩

/-- A charge splits into its parts inside and outside any clopen set. -/
theorem IsProbability.split {f : Cube} (hf : IsProbability f) (A C : Clopens VaughanSpace) :
    f A = f (A ⊓ C) + f (A ⊓ Cᶜ) := by
  have hd : Disjoint (A ⊓ C) (A ⊓ Cᶜ) :=
    disjoint_compl_right.mono inf_le_right inf_le_right
  simpa only [← inf_sup_left, sup_compl_eq_top, inf_top_eq] using hf.2.2 hd

/-- Complementary clopen sets have masses summing to one. -/
theorem IsProbability.compl {f : Cube} (hf : IsProbability f) (C : Clopens VaughanSpace) :
    f Cᶜ = 1 - f C := by
  have h := hf.split ⊤ C
  rw [hf.2.1, top_inf_eq, top_inf_eq] at h
  linarith

/-- Every probability charge is monotone on clopen sets. -/
theorem IsProbability.mono {f : Cube} (hf : IsProbability f) : Monotone f := by
  intro A B hAB
  have h := hf.split B A
  rw [inf_eq_right.mpr hAB] at h
  linarith [(hf.1 (B ⊓ Aᶜ)).1]

/-- Restricting a coordinate to a clopen set changes its mass by at most the mass omitted. -/
theorem IsProbability.sub_inf_le {f : Cube} (hf : IsProbability f) (A C : Clopens VaughanSpace) :
    f A - f (A ⊓ C) ≤ 1 - f C := by
  rw [hf.split A C, add_sub_cancel_left, ← hf.compl C]
  exact hf.mono inf_le_right

/-- For a probability charge, restricting to a full-mass clopen set preserves every value. -/
theorem IsProbability.eq_inf_of_mass_one {f : Cube} (hf : IsProbability f)
    (A C : Clopens VaughanSpace) (hC : f C = 1) : f A = f (A ⊓ C) := by
  have h := hf.sub_inf_le A C
  rw [hC, sub_self] at h
  exact le_antisymm (sub_nonpos.mp h) (hf.mono inf_le_left)

/-- A cut of full mass forces all larger cuts to have full mass. -/
theorem face_mono : Monotone Face := by
  intro α β hab f hf
  exact ⟨hf.1, le_antisymm (hf.1.1 _).2 (hf.2 ▸ hf.1.mono (cut_mono hab))⟩

/-- The probability equations and inequalities are closed conditions in the product. -/
theorem isClosed_probability : IsClosed {f : Cube | IsProbability f} := by
  have heq : {f : Cube | IsProbability f} =
      (⋂ A : Clopens VaughanSpace, (fun f : Cube ↦ f A) ⁻¹' Icc 0 1) ∩
        {f : Cube | f ⊤ = 1} ∩
        (⋂ A : Clopens VaughanSpace, ⋂ B : Clopens VaughanSpace, ⋂ _ : Disjoint A B,
          {f : Cube | f (A ⊔ B) = f A + f B}) := by
    ext f
    simp only [IsProbability, mem_Icc, mem_ofPred_eq, mem_inter_iff, mem_iInter, mem_preimage,
        and_assoc]
  rw [heq]
  exact ((isClosed_iInter fun A ↦ isClosed_Icc.preimage (continuous_apply A)).inter
    (isClosed_eq (continuous_apply ⊤) continuous_const)).inter
    (isClosed_iInter fun A ↦ isClosed_iInter fun B ↦ isClosed_iInter fun _ ↦
      isClosed_eq (continuous_apply (A ⊔ B)) ((continuous_apply A).add (continuous_apply B)))

/-- Each supported face is compact in the product topology. -/
theorem isCompact_face (α : OmegaOne) : IsCompact (Face α) := by
  have hC : IsCompact (Set.pi (univ : Set (Clopens VaughanSpace)) (fun _ ↦ Icc (0 : ℝ) 1)) :=
    isCompact_univ_pi fun _ ↦ isCompact_Icc
  refine hC.of_isClosed_subset (isClosed_probability.inter
    (isClosed_eq (continuous_apply (cut α)) continuous_const)) ?_
  intro f hf
  exact fun A _ ↦ hf.1.1 A

/-- Each supported face is convex. -/
theorem convex_face (α : OmegaOne) : Convex ℝ (Face α) := by
  intro f hf g hg a b ha hb hab
  refine ⟨⟨fun A ↦ ?_, ?_, fun A B hd ↦ ?_⟩, ?_⟩
  · exact convex_Icc 0 1 (hf.1.1 A) (hg.1.1 A) ha hb hab
  · simpa only [Pi.add_apply, Pi.smul_apply, hf.1.2.1, smul_eq_mul, mul_one, hg.1.2.1] using hab
  · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, hf.1.2.2 hd, hg.1.2.2 hd]
    ring
  · simpa only [Pi.add_apply, Pi.smul_apply, hf.2, smul_eq_mul, mul_one, hg.2] using hab

/-- The increasing union of the supported faces is convex. -/
theorem convex_carrier : Convex ℝ carrier := by
  intro f hf g hg a b ha hb hab
  obtain ⟨α, hf⟩ := mem_iUnion.mp hf
  obtain ⟨β, hg⟩ := mem_iUnion.mp hg
  exact mem_iUnion.mpr ⟨max α β,
    convex_face _ (face_mono (le_max_left _ _) hf) (face_mono (le_max_right _ _) hg) ha hb hab⟩

instance : LocallyPathConnectedSpace Space := convex_carrier.locallyPathConnectedSpace

end TopologyByExample.VaughanCharges

end

end _Consolidated_009
