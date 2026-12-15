/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Regular
import TopologyByExample.Theorems.CompactAbelian.L2ConvolutionBasic
import Mathlib.Analysis.InnerProductSpace.Spectrum
import Mathlib.MeasureTheory.Function.LpSpace.ContinuousFunctions
import Mathlib.Topology.UrysohnsLemma

public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Separation.GDelta
import Mathlib.MeasureTheory.Covering.BesicovitchVectorSpace
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Topology.Algebra.Group.Pointwise
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.GDelta.MetrizableSpace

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
  simpa [dist_eq_norm] using h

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
    exact ham (by simpa using M.mul_mem hm (hker h))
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
    · simp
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
