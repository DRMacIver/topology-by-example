/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.Helpers.JonesTContinuous
import all TopologyByExample.Theorems.Consolidated.ComplexPlane
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Tactic

/-!
# Pairs of points of the sphere

The second symmetric product of the two-sphere is the complex projective plane: a pair of points of
the complex projective line corresponds to the binary quadratic form which vanishes at the two
points. The complex projective plane has the fixed point property, by Lefschetz's theorem, while
the antipodal map of the sphere has no fixed point. So for the sphere `X` the second symmetric
product has the fixed point property, and the first symmetric product does not (`op3340`). A
continuum with this property was found by G. Higuera and A. Illanes.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace Projectivization
open TopologyByExample.ComplexPlane TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.OpenProblems.Resolved.SpherePairs

section Pairs

variable {X : Type} [TopologicalSpace X]

/-- Symmetric products of Hausdorff spaces are Hausdorff. -/
theorem t2Space_symmetricProduct [T2Space X] (n : ℕ) : T2Space (SymmetricProductSpace X n) := by
  have key : ∀ K L : SymmetricProductSpace X n, ¬ K.val.val ⊆ L.val.val →
      ∃ A B : Set (SymmetricProductSpace X n), IsOpen A ∧ IsOpen B ∧ K ∈ A ∧ L ∈ B ∧
        Disjoint A B := by
    intro K L h
    obtain ⟨x, hx, hxL⟩ := not_subset.1 h
    obtain ⟨U, V, hU, hV, hxU, hLV, hd⟩ := SeparatedNhds.of_isCompact_isCompact
      (isCompact_singleton (x := x)) L.property.1.isCompact (disjoint_singleton_left.2 hxL)
    refine ⟨{M | (M.val.val ∩ U).Nonempty}, {M | M.val.val ⊆ V}, ?_, ?_,
      ⟨x, hx, hxU rfl⟩, hLV, ?_⟩
    · have h : IsOpen {F : VietorisHyperspace X | (F.val ∩ U).Nonempty} :=
        TopologicalSpace.isOpen_generateFrom_of_mem (Or.inr ⟨U, hU, rfl⟩)
      exact h.preimage continuous_subtypeVal
    · have h : IsOpen {F : VietorisHyperspace X | F.val ⊆ V} :=
        TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨V, hV, rfl⟩)
      exact h.preimage continuous_subtypeVal
    · refine disjoint_left.2 ?_
      rintro M ⟨z, hzM, hzU⟩ hMV
      exact disjoint_left.1 hd hzU (hMV hzM)
  refine ⟨fun K L hne ↦ ?_⟩
  by_cases h : K.val.val ⊆ L.val.val
  · have h' : ¬ L.val.val ⊆ K.val.val := fun h' ↦
      hne (Subtype.ext (Subtype.ext (h.antisymm h')))
    obtain ⟨A, B, hA, hB, hLA, hKB, hd⟩ := key L K h'
    exact ⟨B, A, hB, hA, hKB, hLA, hd.symm⟩
  · exact key K L h

variable [T1Space X]

/-- The unordered pair of two points. -/
noncomputable def pair (p : X × X) : SymmetricProductSpace X 2 :=
  ⟨Solutions.JonesTContinuous.vpair p, (finite_singleton p.2).insert p.1,
    (ncard_insert_le _ _).trans (by simp)⟩

theorem pair_val (p : X × X) : (pair p).val.val = {p.1, p.2} := rfl

theorem continuous_pair : Continuous (pair (X := X)) :=
  Solutions.JonesTContinuous.continuous_vpair.subtype_mk _

theorem surjective_pair : Function.Surjective (pair (X := X)) := by
  rintro ⟨⟨K, hK, hne⟩, hf, hc⟩
  have hc' : K.ncard = 1 ∨ K.ncard = 2 := by
    have h0 : 0 < K.ncard := (ncard_pos hf).2 hne
    have h2 : K.ncard ≤ 2 := hc
    omega
  rcases hc' with h | h
  · obtain ⟨x, rfl⟩ := ncard_eq_one.1 h
    exact ⟨(x, x), Subtype.ext (Subtype.ext (pair_eq_singleton x))⟩
  · obtain ⟨x, y, -, rfl⟩ := ncard_eq_two.1 h
    exact ⟨(x, y), rfl⟩

/-- The singletons. -/
noncomputable def single (x : X) : SymmetricProductSpace X 1 :=
  ⟨Solutions.JonesTContinuous.vpair (x, x), (finite_singleton x).insert x, by
    change ({x, x} : Set X).ncard ≤ 1
    rw [pair_eq_singleton, ncard_singleton]⟩

theorem single_val (x : X) : (single x).val.val = {x} := pair_eq_singleton x

theorem continuous_single : Continuous (single (X := X)) :=
  (Solutions.JonesTContinuous.continuous_vpair.comp (continuous_id.prodMk continuous_id)).subtype_mk
    _

theorem bijective_single : Function.Bijective (single (X := X)) := by
  constructor
  · intro x y h
    have h1 : (single x).val.val = (single y).val.val := by rw [h]
    rwa [single_val, single_val, singleton_eq_singleton_iff] at h1
  · rintro ⟨⟨K, hK, hne⟩, hf, hc⟩
    obtain ⟨x, rfl⟩ := ncard_eq_one.1 (le_antisymm hc ((ncard_pos hf).2 hne))
    exact ⟨x, Subtype.ext (Subtype.ext (pair_eq_singleton x))⟩

end Pairs

/-! ### Products of linear forms -/

theorem coeffs_comm (v w : Fin 2 → ℂ) : coeffs v w = coeffs w v := by
  funext i
  fin_cases i <;> simp [coeffs] <;> ring

/-- The value of the binary quadratic form with the given coefficients which vanishes at the two
points. -/
theorem form_eq (v w x : Fin 2 → ℂ) :
    coeffs v w 0 * x 1 ^ 2 - coeffs v w 1 * (x 0 * x 1) + coeffs v w 2 * x 0 ^ 2 =
      (v 0 * x 1 - v 1 * x 0) * (w 0 * x 1 - w 1 * x 0) := by
  simp [coeffs]
  ring

theorem exists_smul_of_det {v w : Fin 2 → ℂ} (hw : w ≠ 0) (h : v 0 * w 1 - v 1 * w 0 = 0) :
    ∃ a : ℂ, v = a • w := by
  obtain ⟨i, hi⟩ := Function.ne_iff.1 hw
  change w i ≠ 0 at hi
  refine ⟨v i / w i, funext fun j ↦ ?_⟩
  rw [Pi.smul_apply, smul_eq_mul, div_mul_eq_mul_div, eq_div_iff hi]
  fin_cases i <;> fin_cases j <;> simp only [Fin.zero_eta, Fin.mk_one] <;>
    first | linear_combination h | linear_combination -h

/-- If the first factors are proportional, so are the second factors. -/
theorem second_factor {v w v' w' : Fin 2 → ℂ} (hv : v ≠ 0) (hv' : v' ≠ 0) {c a : ℂ}
    (h : coeffs v w = c • coeffs v' w') (ha : v = a • v') : mk ℂ v hv = mk ℂ v' hv' ∧
      ∃ b : ℂ, a • w = b • w' := by
  refine ⟨(mk_eq_mk_iff' ℂ _ _ hv hv').2 ⟨a, ha.symm⟩, c, ?_⟩
  by_contra hne
  refine coeffs_ne hv' (sub_ne_zero.2 hne) ?_
  rw [ha] at h
  have h0 : a * v' 0 * w 0 = c * (v' 0 * w' 0) := congrFun h 0
  have h1 : a * v' 0 * w 1 + a * v' 1 * w 0 = c * (v' 0 * w' 1 + v' 1 * w' 0) := congrFun h 1
  have h2 : a * v' 1 * w 1 = c * (v' 1 * w' 1) := congrFun h 2
  funext i
  fin_cases i
  · change v' 0 * (a * w 0 - c * w' 0) = 0
    linear_combination h0
  · change v' 0 * (a * w 1 - c * w' 1) + v' 1 * (a * w 0 - c * w' 0) = 0
    linear_combination h1
  · change v' 1 * (a * w 1 - c * w' 1) = 0
    linear_combination h2

instance : T2Space Line := proj_t2 2

theorem multiply_eq_iff (p q : Line × Line) : multiply p = multiply q ↔ pair p = pair q := by
  obtain ⟨p₁, p₂⟩ := p
  obtain ⟨q₁, q₂⟩ := q
  have hsymm : ∀ x y : Line, multiply (x, y) = multiply (y, x) := by
    intro x y
    induction x using Projectivization.ind with
    | h v hv =>
    induction y using Projectivization.ind with
    | h w hw =>
    rw [multiply_mk, multiply_mk]
    congr 1
    exact coeffs_comm v w
  constructor
  · intro h
    refine Subtype.ext (Subtype.ext ?_)
    rw [pair_val, pair_val]
    induction p₁ using Projectivization.ind with
    | h v hv =>
    induction p₂ using Projectivization.ind with
    | h w hw =>
    induction q₁ using Projectivization.ind with
    | h v' hv' =>
    induction q₂ using Projectivization.ind with
    | h w' hw' =>
    rw [multiply_mk, multiply_mk, mk_eq_mk_iff'] at h
    obtain ⟨c, hc⟩ := h
    have key : ∀ {v' w' : Fin 2 → ℂ} (hv' : v' ≠ 0) (hw' : w' ≠ 0),
        c • coeffs v' w' = coeffs v w → v 0 * v' 1 - v 1 * v' 0 = 0 →
        mk ℂ v hv = mk ℂ v' hv' ∧ mk ℂ w hw = mk ℂ w' hw' := by
      intro v' w' hv' hw' hc h0
      obtain ⟨a, ha⟩ := exists_smul_of_det hv' h0
      obtain ⟨h1, b, hb⟩ := second_factor hv hv' hc.symm ha
      have ha0 : a ≠ 0 := by
        rintro rfl
        exact hv (by rw [ha, zero_smul])
      refine ⟨h1, (mk_eq_mk_iff' ℂ _ _ hw hw').2 ⟨a⁻¹ * b, ?_⟩⟩
      rw [mul_smul, ← hb, smul_smul, inv_mul_cancel₀ ha0, one_smul]
    have h2 : (v' 0 * v 1 - v' 1 * v 0) * (w' 0 * v 1 - w' 1 * v 0) = 0 ∨ c = 0 := by
      have h3 := form_eq v w v
      rw [← hc] at h3
      have h4 := form_eq v' w' v
      by_cases hc0 : c = 0
      · exact Or.inr hc0
      · refine Or.inl (mul_left_cancel₀ hc0 ?_)
        rw [← h4]
        simp only [Pi.smul_apply, smul_eq_mul] at h3
        linear_combination h3
    rcases h2 with h2 | h2
    · rcases mul_eq_zero.1 h2 with h3 | h3
      · obtain ⟨h4, h5⟩ := key hv' hw' hc (by linear_combination -h3)
        rw [h4, h5]
      · obtain ⟨h4, h5⟩ := key hw' hv' (by rw [coeffs_comm]; exact hc)
          (by linear_combination -h3)
        rw [h4, h5, pair_comm]
    · rw [h2, zero_smul] at hc
      exact absurd hc.symm (coeffs_ne hv hw)
  · intro h
    have h1 : ({p₁, p₂} : Set Line) = {q₁, q₂} := by
      rw [← pair_val (p₁, p₂), h, pair_val]
    rcases pair_eq_pair_iff.1 h1 with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · rfl
    · exact hsymm _ _

theorem surjective_multiply : Function.Surjective multiply := by
  intro p
  induction p using Projectivization.ind with
  | h x hx =>
  obtain ⟨v, w, hv, hw, h⟩ : ∃ v w : Fin 2 → ℂ, v ≠ 0 ∧ w ≠ 0 ∧ coeffs v w = x := by
    by_cases h0 : x 0 = 0
    · refine ⟨![0, 1], ![x 1, x 2], fun h ↦ one_ne_zero (congrFun h 1), fun h ↦ hx ?_, ?_⟩
      · funext i
        fin_cases i
        · exact h0
        · exact congrFun h 0
        · exact congrFun h 1
      · funext i
        fin_cases i <;> simp [coeffs, h0]
    · obtain ⟨s, hs⟩ := IsAlgClosed.exists_pow_nat_eq (x 1 ^ 2 - 4 * x 0 * x 2) (zero_lt_two)
      refine ⟨![1, (x 1 + s) / (2 * x 0)], ![x 0, x 1 - (x 1 + s) / (2 * x 0) * x 0],
        fun h ↦ one_ne_zero (congrFun h 0), fun h ↦ h0 (congrFun h 0), ?_⟩
      funext i
      fin_cases i
      · simp [coeffs]
      · simp [coeffs]
      · simp [coeffs]
        field_simp
        linear_combination -hs
  exact ⟨(mk ℂ v hv, mk ℂ w hw), by rw [multiply_mk]; congr 1⟩

/-- The pairs of points of the projective line form the projective plane. -/
theorem nonempty_homeomorph : Nonempty (SymmetricProductSpace Line 2 ≃ₜ Plane) := by
  have := line_compact
  have := plane_t2
  have := t2Space_symmetricProduct (X := Line) 2
  have := surjective_pair.compactSpace (continuous_pair (X := Line))
  have hq : IsQuotientMap (pair (X := Line)) :=
    continuous_pair.isClosedMap.isQuotientMap continuous_pair surjective_pair
  let φ : SymmetricProductSpace Line 2 → Plane := fun K ↦
    multiply (Function.surjInv surjective_pair K)
  have hφ : ∀ p, φ (pair p) = multiply p := fun p ↦
    (multiply_eq_iff _ _).2 (Function.surjInv_eq surjective_pair (pair p))
  have hc : Continuous φ := by
    rw [hq.continuous_iff]
    exact continuous_multiply.congr fun p ↦ (hφ p).symm
  have hb : Function.Bijective φ := by
    constructor
    · intro K L h
      rw [← Function.surjInv_eq surjective_pair K, ← Function.surjInv_eq surjective_pair L]
      exact (multiply_eq_iff _ _).1 h
    · intro x
      obtain ⟨p, rfl⟩ := surjective_multiply x
      exact ⟨pair p, hφ p⟩
  exact ⟨hc.homeoOfEquivCompactToT2 (f := Equiv.ofBijective φ hb)⟩

theorem neg_ne_self (y : EuclSphere 2) : -y ≠ y := by
  intro h
  have h3 : y.val = 0 := by
    have h1 : -y.val = y.val := congrArg Subtype.val h
    have h2 : (2 : ℝ) • y.val = 0 := by
      rw [two_smul]
      nth_rw 1 [← h1]
      exact neg_add_cancel _
    exact (smul_eq_zero.1 h2).resolve_left two_ne_zero
  have h4 := norm_eq_of_mem_sphere y
  rw [h3, norm_zero] at h4
  exact zero_ne_one h4

/-- TBE-OP-3340: for the two-sphere the second symmetric product has the fixed point property, and
the first does not. -/
public theorem op3340 : NadlerSymmetricProductFppNonUniformInN := by
  obtain ⟨e⟩ := line_sphere
  have := line_compact
  have hmet : MetrizableSpace Line := e.isEmbedding.metrizableSpace
  refine ⟨Line, inferInstance, 2, 1, le_rfl, le_rfl, ?_, ?_, ?_⟩
  · have : PathConnectedSpace (EuclSphere 2) := euclSphere_pathConnected 1
    have hconn : ConnectedSpace Line := e.symm.surjective.connectedSpace e.symm.continuous
    obtain ⟨x⟩ : Nonempty Line := hconn.toNonempty
    refine ⟨⟨⟨x, e.symm (-(e x)), fun h ↦ neg_ne_self (e x) ?_⟩, inferInstance, hconn,
      inferInstance⟩, hmet⟩
    rw [← e.apply_symm_apply (-(e x)), ← h]
  · intro f hf
    obtain ⟨k⟩ := nonempty_homeomorph
    obtain ⟨x, hx⟩ := plane_fixedPoint.out _ (k.continuous.comp (hf.comp k.symm.continuous))
    refine ⟨k.symm x, k.injective ?_⟩
    rw [k.apply_symm_apply]
    exact hx
  · intro hfp
    have := t2Space_symmetricProduct (X := Line) 1
    let s : Line ≃ₜ SymmetricProductSpace Line 1 :=
      continuous_single.homeoOfEquivCompactToT2 (f := Equiv.ofBijective _ bijective_single)
    let g : Line → Line := fun x ↦ e.symm (-(e x))
    have hg : Continuous g := e.symm.continuous.comp e.continuous.neg
    obtain ⟨K, hK⟩ := hfp _ (s.continuous.comp (hg.comp s.symm.continuous))
    have h1 : g (s.symm K) = s.symm K := s.injective (by rw [s.apply_symm_apply]; exact hK)
    have h2 := congrArg e h1
    rw [e.apply_symm_apply] at h2
    exact neg_ne_self _ h2

end TopologyByExample.OpenProblems.Resolved.SpherePairs
