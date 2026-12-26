/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.Theorems.IrreducibleBetween
import TopologyByExample.OpenProblems.Resolved.DoubleCovers
import TopologyByExample.OpenProblems.Resolved.TurnedRays
import Mathlib.Tactic

/-!
# Local homeomorphisms do not preserve `δ`-connectedness

A continuum is `δ`-connected if any two of its points lie in a hereditarily decomposable
subcontinuum which is irreducible between them. There are a `δ`-connected metric continuum `X` and a
local homeomorphism from `X` onto a metric continuum which is not `δ`-connected. This answers a
question of C. L. Hagopian in the negative.

The space `X` consists of the triadic solenoid, four cones and four rays, and it is invariant under
a rotation of order four. Two points of `X` always lie in a union of three neighbouring quarters,
which does not contain the solenoid. In the quotient by the half turn there are only two rays, and
a continuum which contains the end points of both contains the image of the solenoid. This image is
again a solenoid, hence indecomposable.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.DeltaConnected

open HoustonAndNadlerContinua TriadicSolenoid ConeSubcontinua TurnedRays

/-! ### Decomposable continua -/

private theorem isContinuum {M : Type} [TopologicalSpace M] [T2Space M] {S : Set M}
    (hS : IsCompact S) (hc : IsConnected S) (hn : S.Nontrivial) : IsContinuum S :=
  ⟨hn.coe_sort, isCompact_iff_compactSpace.1 hS, isConnected_iff_connectedSpace.1 hc,
    inferInstance⟩

private theorem isDecomposable {M : Type} [TopologicalSpace M] (hM : IsContinuum M)
    (h : ¬ IndecomposableSpace M) : IsDecomposableContinuum M := by
  have : Nontrivial M := hM.1
  simp only [IndecomposableSpace, not_forall, not_or] at h
  obtain ⟨A, B, hA, hAc, hB, hBc, hAB, hA1, hB1⟩ := h
  refine ⟨hM, A, B, hA, ⟨?_, hAc⟩, hA1, hB, ⟨?_, hBc⟩, hB1, hAB⟩
  · rw [← ne_empty_iff_nonempty]
    rintro rfl
    exact hB1 (by simpa using hAB)
  · rw [← ne_empty_iff_nonempty]
    rintro rfl
    exact hA1 (by simpa using hAB)

private theorem not_indecomposable_of_isDecomposable {M : Type} [TopologicalSpace M]
    (h : IsDecomposableContinuum M) : ¬ IndecomposableSpace M := by
  obtain ⟨-, A, B, hA, hAc, hA1, hB, hBc, hB1, hAB⟩ := h
  exact fun h ↦ (h A B hA hAc.2 hB hBc.2 hAB).elim hA1 hB1

/-! ### The space upstairs -/

variable {X : Set (((ℕ → ℂ) × ℂ) × ℂ)}

private theorem isDeltaConnected (hX : IsTotal X) : IsDeltaConnected X := by
  have hc : CompactSpace X := isCompact_iff_compactSpace.1 hX.isCompact
  obtain ⟨x₀, hx₀, h0⟩ := hX.exists_end
  have h1 : rot 2 x₀ ∈ X := hX.rot_mem 2 x₀ hx₀
  have hn : Nontrivial X := by
    refine ⟨⟨x₀, hx₀⟩, ⟨_, h1⟩, fun h ↦ ?_⟩
    have h2 : x₀.2 = -x₀.2 := congrArg Prod.snd ((congrArg Subtype.val h).trans (rot_two x₀))
    rw [h0] at h2
    norm_num at h2
  have hconn : ConnectedSpace X := by
    refine isConnected_iff_connectedSpace.1 ⟨⟨x₀, hx₀⟩, isPreconnected_of_forall x₀ fun y hy ↦ ?_⟩
    obtain ⟨L, hL, -, hLc, h2, h3, -⟩ := hX.exists_continuum x₀ hx₀ y hy
    exact ⟨L, hL, h2, h3, hLc.2⟩
  refine ⟨⟨⟨hn, hc, hconn, inferInstance⟩, inferInstance⟩, fun p q hpq ↦ ?_⟩
  obtain ⟨L, hL, hLk, hLc, hp, hq, hLd⟩ := hX.exists_continuum p p.property q q.property
  -- an irreducible continuum
  have : CompactSpace L := isCompact_iff_compactSpace.1 hLk
  have : ConnectedSpace L := isConnected_iff_connectedSpace.1 hLc
  obtain ⟨s, hs, hsc, hps, hqs, hirr⟩ := exists_irreducibleBetween (⟨p, hp⟩ : L) ⟨q, hq⟩
  let i (x : L) : X := ⟨x.val, hL x.property⟩
  have hi : Continuous i := continuous_subtypeVal.subtype_mk _
  have hii : Injective i := fun x y h ↦ Subtype.ext (congrArg (fun z : X ↦ z.val) h)
  let K : Set X := i '' s
  have hK : IsCompact K := hs.isCompact.image hi
  have hKc : IsConnected K := hsc.image _ hi.continuousOn
  have hpK : p ∈ K := ⟨_, hps, rfl⟩
  have hqK : q ∈ K := ⟨_, hqs, rfl⟩
  have hKcont : IsContinuum K := isContinuum hK hKc ⟨p, hpK, q, hqK, hpq⟩
  refine ⟨K, hK, hKc, ⟨hKcont, fun S hS hSc hSn ↦ ?_⟩, hpK, hqK, hKcont, fun S hS hSc hSpq ↦ ?_⟩
  · refine isDecomposable (isContinuum hS hSc hSn) fun h ↦ ?_
    let v (x : K) : ((ℕ → ℂ) × ℂ) × ℂ := x.val.val
    have hv : Continuous v := continuous_subtypeVal.comp continuous_subtypeVal
    have hvi : Injective v := Subtype.val_injective.comp Subtype.val_injective
    refine hLd (v '' S) ?_ (hS.image hv) (hSc.2.image _ hv.continuousOn)
      (hSn.image hvi) (indecomposable_image hS hv.continuousOn hvi.injOn h)
    rintro _ ⟨⟨_, x, hx, rfl⟩, -, rfl⟩
    exact x.property
  · -- irreducibility
    let j (x : s) : K := ⟨i x, x, x.property, rfl⟩
    have hj : Continuous j := (hi.comp continuous_subtypeVal).subtype_mk _
    have hjs : Surjective j := by
      rintro ⟨_, x, hx, rfl⟩
      exact ⟨⟨x, hx⟩, rfl⟩
    have hji : Injective j := fun x y h ↦ Subtype.ext (hii (congrArg Subtype.val h))
    have : CompactSpace s := isCompact_iff_compactSpace.1 hs.isCompact
    have h2 : j ⁻¹' S = univ := by
      refine hirr _ (hS.isClosed.preimage hj)
        ((hj.isClosedEmbedding hji).isInducing.isPreconnected_image.1 ?_)
        (hSpq (Or.inl rfl)) (hSpq (Or.inr rfl))
      rw [image_preimage_eq _ hjs]
      exact hSc.2
    rw [← image_preimage_eq S hjs, h2, image_univ, hjs.range_eq]

/-! ### The image of the solenoid -/

/-- The quotient of the solenoid by the half turn is indecomposable. -/
private theorem indecomposable_range {M : Type} [TopologicalSpace M] [T2Space M]
    {q : Solenoid → M} (hq : Continuous q)
    (hqq : ∀ y z, q y = q z ↔ y = z ∨ ∀ n, y.val n = -z.val n) :
    IndecomposableSpace (range q) := by
  let sq (z : Solenoid) : Solenoid := ⟨fun n ↦ z.val n ^ 2, fun n ↦ by
    change (z.val (n + 1) ^ 2) ^ 3 = _
    rw [← pow_mul, mul_comm, pow_mul, step]⟩
  have hsq : Continuous sq := Continuous.subtype_mk
    (continuous_pi fun n ↦ ((continuous_apply n).comp continuous_subtypeVal).pow 2) _
  let Q : Solenoid → range q := rangeFactorization q
  have hQ : Continuous Q := hq.subtype_mk _
  have hQs : Surjective Q := rangeFactorization_surjective
  obtain ⟨r, hr⟩ := hQs.hasRightInverse
  have hrsq (z : Solenoid) : sq (r (Q z)) = sq z := by
    refine Subtype.ext (funext fun n ↦ ?_)
    change (r (Q z)).val n ^ 2 = z.val n ^ 2
    rcases (hqq _ _).1 (congrArg Subtype.val (hr (Q z))) with h | h
    · rw [h]
    · rw [h, neg_sq]
  let s (y : range q) : Solenoid := sq (r y)
  have hs : Continuous s := by
    refine (hQ.isClosedMap.isQuotientMap hQ hQs).continuous_iff.2 ?_
    exact hsq.congr fun z ↦ (hrsq z).symm
  have hsi : Injective s := by
    intro x y h
    rw [← hr x, ← hr y]
    refine Subtype.ext ((hqq _ _).2 (eq_or_eq_neg fun n ↦ ?_))
    exact congrFun (congrArg Subtype.val h) n
  intro A B hA hAc hB hBc hAB
  have key {A : Set (range q)} (h : s '' A = univ) : A = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, hy, hxy⟩ := h ▸ mem_univ (s x)
    exact hsi hxy ▸ hy
  refine (indecomposable _ _ (hA.image hs) (hAc.image _ hs.continuousOn) (hB.image hs)
    (hBc.image _ hs.continuousOn) ?_).imp key key
  rw [← image_union, hAB, image_univ]
  refine eq_univ_of_forall fun z ↦ ?_
  obtain ⟨y, hy⟩ := exists_sq z
  exact ⟨Q y, (hrsq y).trans (Subtype.ext (funext hy))⟩

/-- Squares of last coordinates are real numbers. -/
private theorem sq_real {k : ℕ} {s : ℝ} :
    (Complex.I ^ k * s) ^ 2 = (((-1) ^ k * s ^ 2 : ℝ) : ℂ) := by
  rw [mul_pow, ← pow_mul, mul_comm k, pow_mul, Complex.I_sq]
  push_cast
  rfl

/-- `δ`-connectedness is not preserved by local homeomorphisms. -/
public theorem op3994 : ¬ HagopianLocalHomeoPreservesDeltaConnected := by
  intro H
  obtain ⟨X, hX⟩ := exists_total
  have hXδ := isDeltaConnected hX
  have hc : CompactSpace X := isCompact_iff_compactSpace.1 hX.isCompact
  have hconn : ConnectedSpace X := hXδ.1.1.2.2.1
  have hneg {x} (hx : x ∈ X) : -x ∈ X := rot_two x ▸ hX.rot_mem 2 x hx
  let σ (x : X) : X := ⟨-x.val, hneg x.property⟩
  let : MetricSpace X := metrizableSpaceMetric X
  obtain ⟨Y, _, f, hY, hfs, hfl, hff⟩ := DoubleCovers.exists_quotient (σ := σ)
    (continuous_subtypeVal.neg.subtype_mk _) (fun x ↦ Subtype.ext (neg_neg _)) fun x h ↦ by
      have h1 : -x.val = x.val := congrArg Subtype.val h
      exact hX.zero_notMem (self_eq_neg.1 h1.symm ▸ x.property)
  have hf : Continuous f := hfl.1
  have hfneg {x y : X} (h : x.val = y.val ∨ x.val = -y.val) : f x = f y :=
    (hff x y).2 (h.imp Subtype.ext fun h ↦ Subtype.ext h)
  -- the real part of the square of the last coordinate
  obtain ⟨r, hr⟩ := hfs.hasRightInverse
  let φ (y : Y) : ℝ := ((r y).val.2 ^ 2).re
  have hφf (x : X) : φ (f x) = (x.val.2 ^ 2).re := by
    rcases (hff _ _).1 (hr (f x)) with h | h
    · simp only [φ, h]
    · simp only [φ, h]
      change ((-x.val.2) ^ 2).re = _
      rw [neg_sq]
  have hφ : Continuous φ := by
    refine (hf.isClosedMap.isQuotientMap hf hfs).continuous_iff.2 ?_
    exact (by fun_prop : Continuous fun x : X ↦ (x.val.2 ^ 2).re).congr fun x ↦ (hφf x).symm
  obtain ⟨x₀, hx₀, h0⟩ := hX.exists_end
  let p : X := ⟨x₀, hx₀⟩
  let q : X := ⟨rot 1 x₀, hX.rot_mem 1 x₀ hx₀⟩
  have hp : φ (f p) = 1 := by
    rw [hφf]
    simp [p, h0]
  have hq : φ (f q) = -1 := by
    rw [hφf]
    simp [q, rot, h0]
  have hpq : f p ≠ f q := fun h ↦ by
    have h1 := congrArg φ h
    rw [hp, hq] at h1
    norm_num at h1
  have hYm : IsMetricContinuum Y :=
    ⟨⟨⟨_, _, hpq⟩, hY, hfs.connectedSpace hf, inferInstance⟩, inferInstance⟩
  obtain ⟨-, hYδ⟩ := H X Y f hXδ hYm hfl hfs
  obtain ⟨K, hK, hKc, hKd, hpK, hqK, -⟩ := hYδ _ _ hpq
  -- the continuum contains the rays
  have hrays : ∀ x : X, x.val.2 ≠ 0 → f x ∈ K := by
    intro x hx
    obtain ⟨k, s, hs, hxs⟩ := hX.axes x x.property
    have h1 : φ (f x) = (-1) ^ k * s ^ 2 := by
      rw [hφf, hxs, sq_real, Complex.ofReal_re]
    have h2 : |φ (f x)| ≤ 1 := by
      rw [h1, abs_mul, abs_neg_one_pow, one_mul, abs_of_nonneg (sq_nonneg s)]
      nlinarith [hs.1, hs.2]
    obtain ⟨y, hy, hyx⟩ := hKc.2.intermediate_value hqK hpK hφ.continuousOn
      (show φ (f x) ∈ _ from ⟨hq ▸ (abs_le.1 h2).1, hp ▸ (abs_le.1 h2).2⟩)
    obtain ⟨x', rfl⟩ := (hfs y : ∃ x', f x' = y)
    obtain ⟨k', s', hs', hxs'⟩ := hX.axes x' x'.property
    have h3 : x'.val.2 ^ 2 = x.val.2 ^ 2 := by
      rw [hφf, hφf, hxs, hxs', sq_real, sq_real, Complex.ofReal_re, Complex.ofReal_re] at hyx
      rw [hxs, hxs', sq_real, sq_real, hyx]
    have h4 : x'.val.2 ≠ 0 := by
      intro h4
      rw [h4, zero_pow two_ne_zero] at h3
      exact hx (pow_eq_zero_iff two_ne_zero |>.1 h3.symm)
    have h5 : f x' = f x := by
      refine hfneg ?_
      rcases sq_eq_sq_iff_eq_or_eq_neg.1 h3 with h | h
      · exact Or.inl (hX.injective _ x'.property _ x.property h h4)
      · exact Or.inr (hX.injective _ x'.property _ (hneg x.property) h h4)
    exact h5 ▸ hy
  -- the continuum contains the image of the solenoid
  have hXcl : IsClosed X := hX.isCompact.isClosed
  have hlegX (z : Solenoid) : (leg z 0, (0 : ℂ)) ∈ X :=
    closure_minimal inter_subset_left hXcl (hX.leg_mem z)
  have hlegK (z : Solenoid) : f ⟨_, hlegX z⟩ ∈ K := by
    have h1 : IsClosed (Subtype.val '' (f ⁻¹' K)) :=
      hXcl.isClosedEmbedding_subtypeVal.isClosedMap _ (hK.isClosed.preimage hf)
    have h2 : X ∩ {x | x.2 ≠ 0} ⊆ Subtype.val '' (f ⁻¹' K) := fun x hx ↦
      ⟨⟨x, hx.1⟩, hrays ⟨x, hx.1⟩ hx.2, rfl⟩
    obtain ⟨x, hx, hxz⟩ := closure_minimal h2 h1 (hX.leg_mem z)
    obtain rfl : x = ⟨_, hlegX z⟩ := Subtype.ext hxz
    exact hx
  let Q (z : Solenoid) : K := ⟨f ⟨_, hlegX z⟩, hlegK z⟩
  have hQ : Continuous Q := by
    refine (hf.comp (Continuous.subtype_mk ?_ _)).subtype_mk _
    exact (continuous_leg.comp (by fun_prop : Continuous fun z : Solenoid ↦ (z, (0 : ℝ)))).prodMk
      continuous_const
  have hQQ (y z : Solenoid) : Q y = Q z ↔ y = z ∨ ∀ n, y.val n = -z.val n := by
    have h1 : Q y = Q z ↔ leg y 0 = leg z 0 ∨ leg y 0 = -leg z 0 := by
      refine Subtype.ext_iff.trans ((hff _ _).trans (or_congr ?_ ?_))
      · exact Subtype.ext_iff.trans ⟨congrArg Prod.fst, fun h ↦ Prod.ext h rfl⟩
      · exact Subtype.ext_iff.trans ⟨congrArg Prod.fst, fun h ↦ Prod.ext h neg_zero.symm⟩
    rw [h1]
    refine or_congr ⟨fun h ↦ (leg_injective le_rfl le_rfl h).2 zero_lt_one, fun h ↦ h ▸ rfl⟩ ?_
    constructor
    · intro h n
      have h2 : (1 - (0 : ℝ) : ℂ) * y.val n = -((1 - (0 : ℝ) : ℂ) * z.val n) :=
        congrFun (congrArg Prod.fst h) n
      exact Circle.ext (by simpa using h2)
    · intro h
      refine Prod.ext (funext fun n ↦ ?_) ?_
      · change (1 - (0 : ℝ) : ℂ) * y.val n = -((1 - (0 : ℝ) : ℂ) * z.val n)
        rw [h n, Circle.coe_neg, mul_neg]
      · change ((0 : ℝ) : ℂ) * y.val 0 = -(((0 : ℝ) : ℂ) * z.val 0)
        simp
  have hQn : (range Q).Nontrivial := by
    obtain ⟨a, ha⟩ := exists_val_zero 1
    obtain ⟨b, hb⟩ := exists_val_zero unitI
    refine ⟨Q a, ⟨a, rfl⟩, Q b, ⟨b, rfl⟩, fun h ↦ ?_⟩
    have h1 : (1 : ℂ) = Complex.I ∨ (1 : ℂ) = -Complex.I := by
      rcases (hQQ a b).1 h with rfl | h
      · exact Or.inl (by rw [← coe_unitI, ← hb, ha, Circle.coe_one])
      · have h2 := congrArg (fun w : Circle ↦ (w : ℂ)) (h 0)
        rw [ha, hb] at h2
        exact Or.inr (by simpa [coe_unitI] using h2)
    rcases h1 with h1 | h1
    · simpa using congrArg Complex.re h1
    · simpa using congrArg Complex.re h1
  exact not_indecomposable_of_isDecomposable (hKd.2 _ (isCompact_range hQ) (isConnected_range hQ)
    hQn) (indecomposable_range hQ hQQ)

end TopologyByExample.OpenProblems.Resolved.DeltaConnected
