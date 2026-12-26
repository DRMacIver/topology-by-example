/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SymmetricContraction
public import TopologyByExample.Theorems.TinyBundle052
public import Mathlib.Analysis.Complex.Circle
import all TopologyByExample.Theorems.DendriteContraction
import all TopologyByExample.OpenProblems.Resolved.TreeCharts
import TopologyByExample.Theorems.Consolidated.LefschetzPart02
import TopologyByExample.Theorems.CWComplexExclusionsBase
import Mathlib.Analysis.Real.Pi.Irrational
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Tactic

/-!
# Symmetric products of the circle and of dendrites

The circle and dendrites have nets and small contractions. So their symmetric products are
finite-dimensional and locally contractible. The symmetric products of the circle are not
contractible (`not_contractibleSpace_circle`): otherwise they would have the fixed point property
by Lefschetz's theorem, but no finite nonempty subset of the circle is invariant under an irrational
rotation.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval
open TopologyByExample.DendriteTheory

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

/-- A compact locally connected space has nets if any two points can be separated by a finite set
which avoids a given finite set. -/
public theorem hasNets_of_separation {X : Type} [MetricSpace X] [CompactSpace X]
    [LocallyConnectedSpace X] (h : ∀ x y : X, x ≠ y → ∀ C : Set X, C.Finite →
      ∃ F : Set X, F.Finite ∧ Disjoint F C ∧ x ∉ F ∧ y ∉ F ∧ y ∉ connectedComponentIn Fᶜ x) :
    HasNets X := by
  intro ε hε C hC
  let K : Set (X × X) := {p | ε ≤ dist p.1 p.2}
  have hK : IsCompact K := (isClosed_le continuous_const continuous_dist).isCompact
  have hne : ∀ p : K, p.val.1 ≠ p.val.2 := fun p hp ↦ by
    have h1 : ε ≤ dist p.val.1 p.val.2 := p.property
    rw [hp, dist_self] at h1
    exact absurd hε h1.not_gt
  choose F hF hFC hxF hyF hsep using fun p : K ↦ h p.val.1 p.val.2 (hne p) C hC
  have hFo : ∀ p, IsOpen (F p)ᶜ := fun p ↦ (hF p).isClosed.isOpen_compl
  obtain ⟨T, hT⟩ := hK.elim_finite_subcover
    (fun p : K ↦ connectedComponentIn (F p)ᶜ p.val.1 ×ˢ connectedComponentIn (F p)ᶜ p.val.2)
    (fun p ↦ (hFo p).connectedComponentIn.prod (hFo p).connectedComponentIn) fun p hp ↦
      mem_iUnion.2 ⟨⟨p, hp⟩, mem_connectedComponentIn (hxF _), mem_connectedComponentIn (hyF _)⟩
  let Q : Set X := ⋃ p ∈ T, F p
  have hQ : Q.Finite := T.finite_toSet.biUnion fun p _ ↦ hF p
  refine ⟨Q, {V | ∃ x ∈ Qᶜ, V = connectedComponentIn Qᶜ x}, ⟨hQ, ?_, ?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨x, -, rfl⟩
    exact hQ.isClosed.isOpen_compl.connectedComponentIn
  · rintro _ ⟨z, -, rfl⟩ x hx y hy
    by_contra hxy
    obtain ⟨p, hp, h1, h2⟩ := mem_iUnion₂.1 (hT (show (x, y) ∈ K from not_lt.1 hxy))
    have h3 : connectedComponentIn Qᶜ z ⊆ (F p)ᶜ := (connectedComponentIn_subset _ _).trans
      (compl_subset_compl.2 (subset_biUnion_of_mem (u := F) hp))
    have h4 := isPreconnected_connectedComponentIn.subset_connectedComponentIn hx h3 hy
    rw [← connectedComponentIn_eq h1] at h4
    refine hsep p ?_
    rw [connectedComponentIn_eq h4, ← connectedComponentIn_eq h2]
    exact mem_connectedComponentIn (hyF p)
  · rintro _ ⟨x, -, rfl⟩ _ ⟨y, -, rfl⟩ z hx hy
    rw [connectedComponentIn_eq hx, connectedComponentIn_eq hy]
  · exact fun x hx ↦ ⟨_, ⟨x, hx, rfl⟩, mem_connectedComponentIn hx⟩
  · exact disjoint_iUnion₂_left.2 fun p _ ↦ hFC p

/-! ### Dendrites -/

section Dendrite

variable {X : Type} [TopologicalSpace X]

public theorem hasNets_dendrite {X : Type} [MetricSpace X] (hX : DendriteSpace X) : HasNets X := by
  have := hX.1
  have := hX.2.2.1
  have := hX.2.2.2.1
  have := TreeMaps.injPath hX
  have := TreeMaps.locPath hX
  refine hasNets_of_separation fun x y hxy C hC ↦ ?_
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  have h1 : (range p).Infinite := infinite_range_of_injective hp
  obtain ⟨_, ⟨t, rfl⟩, ht⟩ := (h1.sdiff ((hC.insert y).insert x)).nonempty
  refine ⟨{p t}, finite_singleton _, disjoint_singleton_left.2 fun h ↦ ht (Or.inr (Or.inr h)),
    fun h ↦ ht (Or.inl h.symm), fun h ↦ ht (Or.inr (Or.inl h.symm)), fun h ↦ ?_⟩
  have h2 : p t ∈ connectedComponentIn {p t}ᶜ x := by
    refine arcHull_subset isPreconnected_connectedComponentIn
      (mem_connectedComponentIn fun h ↦ ht (Or.inl h.symm)) h ?_
    rw [← range_eq_arcHull hX.2.2.2.2 p hp]
    exact mem_range_self t
  exact connectedComponentIn_subset _ _ h2 rfl

public theorem hasContractions_dendrite (hX : DendriteSpace X) : HasContractions X := by
  have := hX.1
  have := hX.2.1
  have := hX.2.2.1
  have := hX.2.2.2.1
  have := TreeMaps.injPath hX
  have := TreeMaps.locPath hX
  let := metrizableSpaceMetric X
  intro a U hU
  obtain ⟨q, hq⟩ := exists_dense_seq X
  obtain ⟨V, hVU, hVo, haV, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
    inferInstance a U hU
  refine ⟨V, hVU, hVo, haV, fun x t ↦ contractFun hX.2.2.2.2 a q hq (t, x), ?_,
    fun x _ ↦ contractFun_zero hX.2.2.2.2 a q hq x, fun x _ ↦ contractFun_one hX.2.2.2.2 a q hq x,
    fun x hx t ↦ arcHull_subset hVc.isPreconnected haV hx
      (contractFun_spec hX.2.2.2.2 a q hq t x).1⟩
  exact ((continuous_contractFun hX.2.2.2.2 a q hq).comp
    (continuous_snd.prodMk continuous_fst)).continuousOn

end Dendrite

/-! ### The circle -/

theorem hasNets_circle : HasNets Circle := by
  refine hasNets_of_separation fun x y hxy C hC ↦ ?_
  have h0 : 0 < dist y x := dist_pos.2 hxy.symm
  obtain ⟨r, ⟨hr0, hr1⟩, hrC⟩ := ((Ioo_infinite h0).sdiff (hC.image fun z ↦ dist z x)).nonempty
  refine ⟨{z | dist z x = r}, ?_, ?_, ?_, ?_, ?_⟩
  · refine Set.Finite.of_injOn (f := fun z : Circle ↦ ((z / x : Circle) : ℂ))
      (t := ({⟨1 - r ^ 2 / 2, √(1 - (1 - r ^ 2 / 2) ^ 2)⟩,
        ⟨1 - r ^ 2 / 2, -√(1 - (1 - r ^ 2 / 2) ^ 2)⟩} : Set ℂ)) (fun z hz ↦ ?_)
      (fun z _ w _ h ↦ div_left_injective (Circle.coe_injective h)) (Set.toFinite _)
    have h1 : ‖((z / x : Circle) : ℂ) - 1‖ = r := by
      have h2 : dist z x = ‖(z : ℂ) - x‖ := by
        rw [← dist_eq_norm]
        rfl
      have h3 : ((z / x : Circle) : ℂ) - 1 = ((z : ℂ) - x) / x := by
        rw [Circle.coe_div, sub_div, div_self (Circle.coe_ne_zero x)]
      rw [h3, norm_div, Circle.norm_coe, div_one, ← h2]
      exact hz
    dsimp only
    generalize hw : z / x = w at h1 ⊢
    have h2 : (w : ℂ).re ^ 2 + (w : ℂ).im ^ 2 = 1 := by
      have := Circle.normSq_coe w
      rw [Complex.normSq_apply] at this
      linarith
    have h3 : ((w : ℂ).re - 1) ^ 2 + (w : ℂ).im ^ 2 = r ^ 2 := by
      have h4 := Complex.sq_norm ((w : ℂ) - 1)
      rw [h1, Complex.normSq_apply] at h4
      simp only [Complex.sub_re, Complex.one_re, Complex.sub_im, Complex.one_im, sub_zero] at h4
      linarith
    have h4 : (w : ℂ).re = 1 - r ^ 2 / 2 := by linarith
    have h5 : (w : ℂ).im ^ 2 = 1 - (1 - r ^ 2 / 2) ^ 2 := by rw [← h4]; linarith
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 (h5.trans (Real.sq_sqrt (h5 ▸ sq_nonneg _)).symm) with h | h
    · exact Or.inl (Complex.ext h4 h)
    · exact Or.inr (Complex.ext h4 h)
  · exact disjoint_left.2 fun z hz hzC ↦ hrC ⟨z, hzC, hz⟩
  · intro h
    rw [mem_ofPred_eq, dist_self] at h
    exact hr0.ne h
  · exact fun h ↦ hr1.ne' h
  · intro h
    obtain ⟨z, hz, hzr⟩ := isPreconnected_connectedComponentIn.intermediate_value
      (mem_connectedComponentIn (F := {z : Circle | dist z x = r}ᶜ) (x := x) (by
        intro h
        rw [mem_ofPred_eq, dist_self] at h
        exact hr0.ne h)) h (continuous_id.dist continuous_const).continuousOn
      (show r ∈ Icc (dist x x) (dist y x) from ⟨by rw [dist_self]; exact hr0.le, hr1.le⟩)
    exact connectedComponentIn_subset _ _ hz hzr

theorem hasContractions_circle : HasContractions Circle := by
  intro a U hU
  have h1 : ContinuousAt (fun s : ℝ ↦ a * Circle.exp s) 0 := by fun_prop
  have h2 : (fun s : ℝ ↦ a * Circle.exp s) ⁻¹' U ∈ 𝓝 0 := h1.preimage_mem_nhds (by simpa using hU)
  obtain ⟨δ, hδ, h3⟩ := Metric.mem_nhds_iff.1 h2
  let V : Set Circle := {x | ((x / a : Circle) : ℂ) ∈ Complex.slitPlane ∧
    |((x / a : Circle) : ℂ).arg| < δ}
  have hdiv : Continuous fun x : Circle ↦ ((x / a : Circle) : ℂ) :=
    continuous_subtypeVal.comp (continuous_id.div_const a)
  have harg : ∀ x ∈ V, a * Circle.exp ((x / a : Circle) : ℂ).arg = x := fun x _ ↦ by
    rw [Circle.exp_arg, mul_div_cancel]
  have hVo : IsOpen V := by
    refine isOpen_iff_mem_nhds.2 fun x hx ↦ ?_
    have h4 := (ContinuousAt.comp (f := fun x : Circle ↦ ((x / a : Circle) : ℂ)) (x := x)
      (Complex.continuousAt_arg hx.1) hdiv.continuousAt).abs
    exact inter_mem ((Complex.isOpen_slitPlane.preimage hdiv).mem_nhds hx.1)
      (h4.eventually (Iio_mem_nhds hx.2))
  refine ⟨V, fun x hx ↦ ?_, hVo, ?_, fun x t ↦
    a * Circle.exp ((1 - (t : ℝ)) * ((x / a : Circle) : ℂ).arg), ?_, fun x hx ↦ ?_, fun x hx ↦ ?_,
    fun x hx t ↦ ?_⟩
  · rw [← harg x hx]
    exact h3 (by simpa [Real.dist_eq] using hx.2)
  · constructor
    · rw [div_self']
      exact Complex.one_mem_slitPlane
    · rw [div_self']
      simpa using hδ
  · intro p hp
    have h4 := (Complex.continuousAt_arg hp.1.1).comp
      (f := fun p : Circle × I ↦ ((p.1 / a : Circle) : ℂ)) (x := p)
      (hdiv.comp continuous_fst).continuousAt
    have h5 : ContinuousAt (fun p : Circle × I ↦
        (1 - (p.2 : ℝ)) * ((p.1 / a : Circle) : ℂ).arg) p :=
      (by fun_prop : ContinuousAt (fun p : Circle × I ↦ (1 - (p.2 : ℝ))) p).mul h4
    exact (continuousAt_const.mul (Circle.exp.continuous.continuousAt.comp h5)).continuousWithinAt
  · simpa using harg x hx
  · simp
  · have h4 : ∀ s : ℝ, |s| < δ → |s| < Real.pi → a * Circle.exp s ∈ V := by
      intro s hs hsπ
      have h5 : ((a * Circle.exp s / a : Circle) : ℂ).arg = s := by
        rw [mul_div_cancel_left, Circle.arg_exp (abs_lt.1 hsπ).1 (abs_lt.1 hsπ).2.le]
      refine ⟨Complex.mem_slitPlane_iff_arg.2 ⟨?_, Circle.coe_ne_zero _⟩, ?_⟩
      · rw [h5]
        exact (abs_lt.1 hsπ).2.ne
      · rw [h5]
        exact hs
    have h6 : |((x / a : Circle) : ℂ).arg| < Real.pi := by
      refine lt_of_le_of_ne (Complex.abs_arg_le_pi _) fun h ↦ ?_
      have h7 := Complex.mem_slitPlane_iff_arg.1 hx.1
      rcases abs_eq Real.pi_pos.le |>.1 h with h8 | h8
      · exact h7.1 h8
      · exact absurd (Complex.neg_pi_lt_arg ((x / a : Circle) : ℂ)) h8.not_gt
    have h7 : |(1 - (t : ℝ)) * ((x / a : Circle) : ℂ).arg| ≤ |((x / a : Circle) : ℂ).arg| := by
      rw [abs_mul]
      refine mul_le_of_le_one_left (abs_nonneg _) (abs_le.2 ⟨?_, ?_⟩) <;>
        linarith [t.property.1, t.property.2]
    exact h4 _ (h7.trans_lt hx.2) (h7.trans_lt h6)

/-- The symmetric products of the circle are not contractible. -/
public theorem not_contractibleSpace_circle {n : ℕ} [NeZero n] :
    ¬ ContractibleSpace (SymmetricProductSpace Circle n) := by
  intro hcon
  let := metrizableSpaceMetric (SymmetricProductSpace Circle n)
  have : FiniteDimensionalSpace (SymmetricProductSpace Circle n) :=
    ⟨n, coveringDimLe_symmetricProduct hasNets_circle⟩
  have : RationallyAcyclicSpace (SymmetricProductSpace Circle n) :=
    CWComplexes.contractible_rationallyAcyclic
  obtain ⟨hfix⟩ := Lefschetz.fixedPoint_of_locallyContractible
    (locallyContractibleSpace (n := n) hasContractions_circle)
  -- the rotation by one radian
  let ρ : Circle := Circle.exp 1
  obtain ⟨A, hA⟩ := hfix _ (continuous_map (n := n) (continuous_const_mul ρ))
  have hAρ : (fun z ↦ ρ * z) '' pts A = pts A := congrArg pts hA
  obtain ⟨z, hz⟩ := pts_nonempty A
  have h1 : ∀ k : ℕ, ρ ^ k * z ∈ pts A := by
    intro k
    induction k with
    | zero => simpa using hz
    | succ k ih =>
      rw [← hAρ]
      exact ⟨_, ih, by dsimp only; rw [pow_succ', mul_assoc]⟩
  obtain ⟨i, j, hij, h2⟩ : ∃ i j : ℕ, i < j ∧ ρ ^ i * z = ρ ^ j * z := by
    have h3 : ¬ Function.Injective fun k : ℕ ↦ ρ ^ k * z := fun h ↦
      (infinite_range_of_injective h) ((pts_finite A).subset (range_subset_iff.2 h1))
    simp only [Function.Injective, not_forall] at h3
    obtain ⟨i, j, h4, h5⟩ := h3
    rcases lt_or_gt_of_ne h5 with h6 | h6
    · exact ⟨i, j, h6, h4⟩
    · exact ⟨j, i, h6, h4.symm⟩
  have h3 : ρ ^ (j - i) = 1 := by
    have h4 := mul_right_cancel h2
    rw [← Nat.add_sub_cancel' hij.le, pow_add] at h4
    exact mul_eq_left.1 h4.symm
  rw [← Circle.exp_natCast_mul, mul_one, Circle.exp_eq_one] at h3
  obtain ⟨m, hm⟩ := h3
  have h4 : ((j - i : ℕ) : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (Nat.sub_pos_of_lt hij).ne'
  have h5 : (m : ℝ) ≠ 0 := fun h ↦ h4 (by rw [hm, h, zero_mul])
  refine irrational_pi ⟨((j - i : ℕ) : ℚ) / (m * 2), ?_⟩
  push_cast
  rw [hm]
  field_simp

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
