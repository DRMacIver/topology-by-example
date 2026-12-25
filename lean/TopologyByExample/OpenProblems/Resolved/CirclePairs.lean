/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.Resolved.Helpers.JonesTContinuous
import TopologyByExample.Spaces.CWCircleBase
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Tactic

/-!
# Pairs of points of the circle

The second symmetric product of the circle embeds in `S¹ × ℂ` by the product and the sum of a pair.
Over a fixed product `c = a ^ 2` the possible sums form the segment `{2 u a : -1 ≤ u ≤ 1}`. Straight
line homotopies in these segments deform every pair `{x, y}` to the pair `{p, x y / p}` containing a
given point `p`, and fix the pairs that contain `p`. So the pairs containing `p` form a strong
deformation retract of the second symmetric product, although the circle is not contractible.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CirclePairs

open Opit2Ch18To37

/-- The second symmetric product of the circle. -/
abbrev Pairs : Type := SymmetricProductSpace Circle 2

/-- The unordered pair of two points of the circle. -/
noncomputable def pair (p : Circle × Circle) : Pairs :=
  ⟨Solutions.JonesTContinuous.vpair p, (finite_singleton p.2).insert p.1,
    (ncard_insert_le _ _).trans (by simp)⟩

theorem pair_val (p : Circle × Circle) : (pair p).val.val = {p.1, p.2} := rfl

theorem continuous_pair : Continuous pair :=
  Solutions.JonesTContinuous.continuous_vpair.subtype_mk _

theorem surjective_pair : Function.Surjective pair := by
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

instance : CompactSpace Pairs := surjective_pair.compactSpace continuous_pair

instance : T2Space Pairs := by
  have key : ∀ K L : Pairs, ¬ K.val.val ⊆ L.val.val →
      ∃ A B : Set Pairs, IsOpen A ∧ IsOpen B ∧ K ∈ A ∧ L ∈ B ∧ Disjoint A B := by
    intro K L h
    obtain ⟨x, hx, hxL⟩ := not_subset.1 h
    obtain ⟨U, V, hU, hV, hxU, hLV, hd⟩ := SeparatedNhds.of_isCompact_isCompact
      (isCompact_singleton (x := x)) L.property.1.isCompact (disjoint_singleton_left.2 hxL)
    refine ⟨{M | (M.val.val ∩ U).Nonempty}, {M | M.val.val ⊆ V}, ?_, ?_,
      ⟨x, hx, hxU rfl⟩, hLV, ?_⟩
    · have h : IsOpen {F : VietorisHyperspace Circle | (F.val ∩ U).Nonempty} :=
        TopologicalSpace.isOpen_generateFrom_of_mem (Or.inr ⟨U, hU, rfl⟩)
      exact h.preimage continuous_subtypeVal
    · have h : IsOpen {F : VietorisHyperspace Circle | F.val ⊆ V} :=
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

theorem isQuotientMap_pair : IsQuotientMap pair :=
  continuous_pair.isClosedMap.isQuotientMap continuous_pair surjective_pair

/-- The product and the sum of two points of the circle. -/
noncomputable def coeff (p : Circle × Circle) : Circle × ℂ := (p.1 * p.2, (p.1 : ℂ) + p.2)

theorem continuous_coeff : Continuous coeff :=
  (continuous_fst.mul continuous_snd).prodMk
    ((continuous_subtypeVal.comp continuous_fst).add (continuous_subtypeVal.comp continuous_snd))

theorem coeff_eq_iff {p q : Circle × Circle} : coeff p = coeff q ↔ pair p = pair q := by
  constructor
  · intro h
    have h1 : (p.1 : ℂ) * p.2 = q.1 * q.2 := by
      have := congrArg (fun r : Circle × ℂ ↦ (r.1 : ℂ)) h
      simpa [coeff] using this
    have h2 : (p.1 : ℂ) + p.2 = q.1 + q.2 := congrArg Prod.snd h
    have h3 : ((p.1 : ℂ) - q.1) * (p.1 - q.2) = 0 := by linear_combination p.1 * h2 - h1
    refine Subtype.ext (Subtype.ext ?_)
    rw [pair_val, pair_val, pair_eq_pair_iff]
    rcases mul_eq_zero.1 h3 with h | h
    · refine Or.inl ⟨Circle.ext (sub_eq_zero.1 h), Circle.ext ?_⟩
      linear_combination h2 - h
    · refine Or.inr ⟨Circle.ext (sub_eq_zero.1 h), Circle.ext ?_⟩
      linear_combination h2 - h
  · intro h
    have : ({p.1, p.2} : Set Circle) = {q.1, q.2} :=
      congrArg (fun K : Pairs ↦ K.val.val) h
    rcases pair_eq_pair_iff.1 this with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · rw [show p = q from Prod.ext h1 h2]
    · simp only [coeff, h1, h2, mul_comm q.2 q.1, add_comm (q.2 : ℂ) q.1]

/-- The coefficients of the monic quadratic polynomial with a given pair of roots. -/
noncomputable def emb (K : Pairs) : Circle × ℂ := coeff (Function.surjInv surjective_pair K)

theorem emb_pair (p : Circle × Circle) : emb (pair p) = coeff p :=
  coeff_eq_iff.2 (Function.surjInv_eq surjective_pair _)

theorem isClosedEmbedding_emb : IsClosedEmbedding emb := by
  refine Continuous.isClosedEmbedding ?_ ?_
  · rw [isQuotientMap_pair.continuous_iff]
    have : emb ∘ pair = coeff := funext emb_pair
    rw [this]
    exact continuous_coeff
  · intro K L h
    obtain ⟨p, rfl⟩ := surjective_pair K
    obtain ⟨q, rfl⟩ := surjective_pair L
    rw [emb_pair, emb_pair] at h
    exact coeff_eq_iff.1 h

theorem exists_sqrt (c : Circle) : ∃ a : Circle, a * a = c := by
  refine ⟨Circle.exp (Complex.arg c / 2), ?_⟩
  rw [← Circle.exp_add, add_halves, Circle.exp_arg]

/-- The sums of the pairs with product `a * a` form a segment. -/
theorem mem_range_emb_iff (a : Circle) (s : ℂ) :
    (a * a, s) ∈ range emb ↔ ∃ u ∈ Icc (-1 : ℝ) 1, s = 2 * u * a := by
  have ha : (a : ℂ) ≠ 0 := Circle.coe_ne_zero a
  constructor
  · rintro ⟨K, hK⟩
    obtain ⟨⟨x, y⟩, rfl⟩ := surjective_pair K
    rw [emb_pair] at hK
    have h1 : x * y = a * a := congrArg Prod.fst hK
    have h2 : (x : ℂ) + y = s := congrArg Prod.snd hK
    obtain ⟨w, hw⟩ : ∃ w : Circle, w = x * a⁻¹ := ⟨_, rfl⟩
    have hx : x = w * a := by simp [hw]
    have hy : y = w⁻¹ * a := by
      have : x * y = x * (w⁻¹ * a) := by
        rw [h1, hx]
        rw [mul_mul_mul_comm, mul_inv_cancel, one_mul]
      exact mul_left_cancel this
    refine ⟨(w : ℂ).re, ?_, ?_⟩
    · have := Complex.abs_re_le_norm (w : ℂ)
      rw [Circle.norm_coe] at this
      exact abs_le.1 this
    · have hconj : ((w⁻¹ : Circle) : ℂ) = (starRingEnd ℂ) w := Circle.coe_inv_eq_conj w
      rw [← h2]
      calc (x : ℂ) + y = ((w * a : Circle) : ℂ) + ((w⁻¹ * a : Circle) : ℂ) := by rw [← hx, ← hy]
        _ = 2 * ((w : ℂ).re : ℂ) * a := by
          rw [Circle.coe_mul, Circle.coe_mul, hconj, ← add_mul, Complex.add_conj]
          push_cast
          ring
  · rintro ⟨u, hu, rfl⟩
    let w : Circle := Circle.exp (Real.arccos u)
    refine ⟨pair (w * a, w⁻¹ * a), ?_⟩
    rw [emb_pair]
    have hconj : ((w⁻¹ : Circle) : ℂ) = (starRingEnd ℂ) w := Circle.coe_inv_eq_conj w
    refine Prod.ext ?_ ?_
    · change w * a * (w⁻¹ * a) = a * a
      rw [mul_mul_mul_comm, mul_inv_cancel, one_mul]
    · change ((w * a : Circle) : ℂ) + ((w⁻¹ * a : Circle) : ℂ) = 2 * u * a
      rw [Circle.coe_mul, Circle.coe_mul, hconj, ← add_mul, Complex.add_conj]
      have : (w : ℂ).re = u := by
        rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_re, Real.cos_arccos hu.1 hu.2]
      rw [this]
      push_cast
      ring

/-- The convex combination of two sums of pairs with the same product is the sum of such a pair. -/
theorem mem_range_emb_of_convex {c : Circle} {s s' : ℂ} (h : (c, s) ∈ range emb)
    (h' : (c, s') ∈ range emb) (t : unitInterval) :
    (c, (1 - (t : ℝ) : ℂ) * s + (t : ℝ) * s') ∈ range emb := by
  obtain ⟨a, rfl⟩ := exists_sqrt c
  obtain ⟨u, hu, rfl⟩ := (mem_range_emb_iff a s).1 h
  obtain ⟨v, hv, rfl⟩ := (mem_range_emb_iff a s').1 h'
  refine (mem_range_emb_iff a _).2 ⟨(1 - (t : ℝ)) * u + t * v, ?_, ?_⟩
  · have h0 := t.property.1
    have h1 := t.property.2
    constructor
    · nlinarith [mul_nonneg (sub_nonneg.2 h1) (by linarith [hu.1] : 0 ≤ u + 1),
        mul_nonneg h0 (by linarith [hv.1] : 0 ≤ v + 1)]
    · nlinarith [mul_nonneg (sub_nonneg.2 h1) (sub_nonneg.2 hu.2),
        mul_nonneg h0 (sub_nonneg.2 hv.2)]
  · push_cast
    ring

/-- The straight line homotopy in the coefficients. -/
noncomputable def move (p : Circle) (q : Pairs × unitInterval) : range emb :=
  ⟨((emb q.1).1, (1 - ((q.2 : ℝ) : ℂ)) * (emb q.1).2 +
      ((q.2 : ℝ) : ℂ) * ((p : ℂ) + ((emb q.1).1 * p⁻¹ : Circle))),
    mem_range_emb_of_convex ⟨q.1, rfl⟩
      ⟨pair (p, (emb q.1).1 * p⁻¹), by
        rw [emb_pair]
        exact Prod.ext (mul_div_cancel p (emb q.1).1) rfl⟩ q.2⟩

theorem continuous_move (p : Circle) : Continuous (move p) := by
  have h1 : Continuous fun q : Pairs × unitInterval ↦ (emb q.1).1 :=
    (isClosedEmbedding_emb.continuous.comp continuous_fst).fst
  have h2 : Continuous fun q : Pairs × unitInterval ↦ (emb q.1).2 :=
    (isClosedEmbedding_emb.continuous.comp continuous_fst).snd
  have ht : Continuous fun q : Pairs × unitInterval ↦ ((q.2 : ℝ) : ℂ) :=
    Complex.continuous_ofReal.comp (continuous_subtypeVal.comp continuous_snd)
  exact (h1.prodMk (((continuous_const.sub ht).mul h2).add (ht.mul (continuous_const.add
    (continuous_subtypeVal.comp (h1.mul continuous_const)))))).subtype_mk _

/-- The circle refutes the implication asked for in Illanes's Problem 50. -/
theorem op3624 : ¬ PellicerCovarrubiasDeformationRetractInF2ImpliesContractible := by
  intro h
  let e : Pairs ≃ₜ range emb := isClosedEmbedding_emb.isEmbedding.toHomeomorph
  have he : ∀ K, (e K).val = emb K := fun K ↦ rfl
  have hinv : ∀ (K : Pairs) (r : range emb), r.val = emb K → e.symm r = K := fun K r hr ↦
    e.symm_apply_eq.2 (Subtype.ext hr)
  have : Nontrivial Circle := ⟨1, -1, fun h ↦ by
    have := congrArg (fun z : Circle ↦ (z : ℂ).re) h
    norm_num at this⟩
  have hX : IsMetricContinuum Circle := ⟨⟨inferInstance, inferInstance, inferInstance,
    inferInstance⟩, inferInstance⟩
  suffices hc : IsContractibleSpace Circle by
    obtain ⟨x₀, H, hH, h0, h1⟩ := hc
    refine CWManifolds.circle_not_contractible ?_
    rw [contractible_iff_id_nullhomotopic]
    exact ⟨x₀, ⟨{ toFun := fun q ↦ H (q.2, q.1)
                  continuous_toFun := hH.comp continuous_swap
                  map_zero_left := h0
                  map_one_left := h1 }⟩⟩
  refine h Circle 1 hX ⟨fun q ↦ e.symm (move 1 q),
    e.symm.continuous.comp (continuous_move 1), fun K ↦ hinv K _ ?_, fun K ↦ ?_, ?_⟩
  · exact Prod.ext rfl (by simp [move])
  · refine ⟨(emb K).1, ?_⟩
    have : e.symm (move 1 (K, 1)) = pair (1, (emb K).1) := by
      refine hinv _ _ ?_
      rw [emb_pair]
      exact Prod.ext (by simp [move, coeff]) (by simp [move, coeff])
    exact congrArg (fun F : Pairs ↦ F.val.val) this
  · rintro K ⟨x, hx⟩ t
    have hK : K = pair (1, x) := Subtype.ext (Subtype.ext hx)
    refine hinv _ _ ?_
    rw [hK, emb_pair]
    refine Prod.ext (by simp [move, emb_pair, coeff]) ?_
    simp only [move, emb_pair, coeff, one_mul, inv_one, mul_one]
    ring

end TopologyByExample.OpenProblems.Resolved.CirclePairs
