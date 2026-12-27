/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.CubicalHouseSpace
import TopologyByExample.OpenProblems.Resolved.CubicalHouseLocal
import TopologyByExample.OpenProblems.Resolved.HexagonMap
import TopologyByExample.OpenProblems.Resolved.SemilatticeDisc
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

/-!
# A Peano continuum with a mean but without an associative mean

The two-dimensional complex `house` of `CubicalHouseSpace` is a retract of three-space, so it
is a Peano continuum with a mean. At every point of the complex there is a disc in the complex
through this point and a map to the plane which is the identity on this disc and which near the
point vanishes only there. A continuous associative, commutative and idempotent operation would
have a point which is a product only of itself with itself, and by Brouwer's theorem no such disc
can pass through this point. So a mean on a Peano continuum does not give an associative mean
(`op2898`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.OpenProblems.Resolved.CubicalHouse

/-- The coordinates of an integer vector. -/
def co (a : Z3) (i : Fin 3) : ℤ := ![a.1, a.2.1, a.2.2] i

theorem isPeanoContinuum_house : IsPeanoContinuum house := by
  obtain ⟨r, hr, hrK, hrid⟩ := exists_retraction
  let R : (Fin 3 → ℝ) → house := fun x ↦ ⟨r x, hrK x⟩
  have hR : Continuous R := hr.subtype_mk _
  have hRid : ∀ x : house, R x = x := fun x ↦ Subtype.ext (hrid x x.property)
  have hsurj : Function.Surjective R := fun x ↦ ⟨x, hRid x⟩
  have hq : IsQuotientMap R := IsQuotientMap.of_inverse continuous_subtypeVal hR hRid
  refine ⟨⟨⟨?_, isCompact_iff_compactSpace.1 isCompact_house, hsurj.connectedSpace hR,
    inferInstance⟩, inferInstance⟩, hq.isCoinducing.locallyConnectedSpace⟩
  have h0 : (fun _ ↦ 0 : Fin 3 → ℝ) ∈ house := by
    simp only [house, code3, code, mem_ofPred_eq, Int.floor_zero, Int.ceil_zero]
    decide +kernel
  have h1 : (![4, 0, 0] : Fin 3 → ℝ) ∈ house := by
    have : ⌊(4 : ℝ)⌋ = 4 ∧ ⌈(4 : ℝ)⌉ = 4 := ⟨Int.floor_ofNat 4, Int.ceil_ofNat 4⟩
    simp only [house, code3, code, mem_ofPred_eq, Matrix.cons_val, Int.floor_zero, Int.ceil_zero,
      this]
    decide +kernel
  refine ⟨⟨_, h0⟩, ⟨_, h1⟩, fun h ↦ ?_⟩
  have := congrFun (congrArg Subtype.val h) 0
  simp at this

theorem hasMean_house : HasMean house := by
  obtain ⟨r, hr, hrK, hrid⟩ := exists_retraction
  refine ⟨fun x ↦ ⟨r fun i ↦ (x.1.val i + x.2.val i) / 2, hrK _⟩, ?_, fun x ↦ ?_, fun x y ↦ ?_⟩
  · refine (hr.comp (continuous_pi fun i ↦ ?_)).subtype_mk _
    have h1 : Continuous fun x : house × house ↦ x.1.val i :=
      (continuous_apply i).comp (continuous_subtypeVal.comp continuous_fst)
    have h2 : Continuous fun x : house × house ↦ x.2.val i :=
      (continuous_apply i).comp (continuous_subtypeVal.comp continuous_snd)
    exact (h1.add h2).div_const 2
  · refine Subtype.ext ?_
    have : (fun i ↦ (x.val i + x.val i) / 2) = x.val := by
      funext i
      ring
    change r (fun i ↦ (x.val i + x.val i) / 2) = x
    rw [this]
    exact hrid x x.property
  · refine Subtype.ext ?_
    change r (fun i ↦ (x.val i + y.val i) / 2) = r fun i ↦ (y.val i + x.val i) / 2
    simp only [add_comm]

theorem shift3_congr {h : Z3} {x : Fin 3 → ℝ} {s : Z3}
    (h0 : code (x 0) = shift h.1 s.1) (h1 : code (x 1) = shift h.2.1 s.2.1)
    (h2 : code (x 2) = shift h.2.2 s.2.2) : code3 x = shift3 h s := by
  rw [code3, h0, h1, h2, shift3]

theorem shift3_zero (h : Z3) : shift3 h (0, 0, 0) = h := by
  simp [shift3, shift]

/-- The slopes in the direction `i`. -/
theorem val1_fst (p n : ℤ × ℤ) (s : ℤ) : (val1 p n s).1 = slope p.1 n.1 s := by
  unfold val1 slope
  split_ifs <;> rfl

theorem val1_snd (p n : ℤ × ℤ) (s : ℤ) : (val1 p n s).2 = slope p.2 n.2 s := by
  unfold val1 slope
  split_ifs <;> rfl

theorem not_associative (m : house × house → house) (hm : Continuous m) (hi : ∀ x, m (x, x) = x)
    (hc : ∀ x y, m (x, y) = m (y, x)) (ha : ∀ x y z, m (x, m (y, z)) = m (m (x, y), z)) :
    False := by
  have : CompactSpace house := isCompact_iff_compactSpace.1 isCompact_house
  have : Nonempty house := let ⟨r, _, h, _⟩ := exists_retraction; ⟨⟨r 0, h 0⟩⟩
  obtain ⟨p, hp⟩ := exists_maximal_point m hm hi hc ha
  obtain ⟨c, hside, hsign⟩ := exists_local_data (h := code3 p.val) p.property
  choose d hd0 hd using fun i ↦ exists_code_add (p.val i)
  obtain ⟨e, he0, he⟩ : ∃ e : ℝ, 0 < e ∧ ∀ i, e ≤ d i :=
    ⟨min (d 0) (min (d 1) (d 2)), lt_min (hd0 0) (lt_min (hd0 1) (hd0 2)), fun i ↦ by
      fin_cases i
      · exact min_le_left _ _
      · exact (min_le_right _ _).trans (min_le_left _ _)
      · exact (min_le_right _ _).trans (min_le_right _ _)⟩
  -- the codes of nearby points
  have hnear : ∀ v : Fin 3 → ℝ, (∀ i, |v i| < e) → code3 (fun i ↦ p.val i + v i) =
      shift3 (code3 p.val) ((SignType.sign (v 0) : ℤ), (SignType.sign (v 1) : ℤ),
        (SignType.sign (v 2) : ℤ)) := fun v hv ↦
    shift3_congr (hd 0 _ ((hv 0).trans_le (he 0))) (hd 1 _ ((hv 1).trans_le (he 1)))
      (hd 2 _ ((hv 2).trans_le (he 2)))
  -- the disc
  let D : ℕ → Z3 := fun j ↦ c.dir.getD j (0, 0, 0)
  let V : ℝ × ℝ → Fin 3 → ℝ := fun w i ↦ hexSum (fun j ↦ (co (D j) i : ℝ)) w
  let φ : ℝ × ℝ → Fin 3 → ℝ := fun w i ↦ p.val i + V w i
  -- the map to the plane
  let ψ : (Fin 3 → ℝ) → ℝ × ℝ := fun x ↦
    (ramp (c.pos.getD 0 0).1 (c.neg.getD 0 0).1 (x 0 - p.val 0) +
      (ramp (c.pos.getD 1 0).1 (c.neg.getD 1 0).1 (x 1 - p.val 1) +
        ramp (c.pos.getD 2 0).1 (c.neg.getD 2 0).1 (x 2 - p.val 2)),
     ramp (c.pos.getD 0 0).2 (c.neg.getD 0 0).2 (x 0 - p.val 0) +
      (ramp (c.pos.getD 1 0).2 (c.neg.getD 1 0).2 (x 1 - p.val 1) +
        ramp (c.pos.getD 2 0).2 (c.neg.getD 2 0).2 (x 2 - p.val 2)))
  have hφ : Continuous φ := by fun_prop
  have hψ : Continuous ψ := by fun_prop
  have hV0 : V (0, 0) = 0 := by
    funext i
    simp [V, hexSum]
  refine false_of_stable_disc m hm hi p hp φ hφ ?_ (δ := e / 5) (by positivity) ?_ ψ hψ ?_
    (U := {x | ∀ i, |x i - p.val i| < e}) ?_ ?_
  · funext i
    simp only [φ, hV0, Pi.zero_apply, add_zero]
  · intro w hw1 hw2
    obtain ⟨j, hj, α, β, hα, hβ, hα', hβ', -, -, hw⟩ := exists_cone w
    obtain ⟨g1, g2, g3, -, -, g4, g5, g6⟩ := hside j hj
    simp only [isSign, noCancel, Bool.and_eq_true, decide_eq_true_eq] at g1 g2 g3
    have hv : ∀ i, V w i = α * co (D j) i + β * co (D ((j + 1) % 6)) i := fun i ↦ hw _
    have hb : ∀ s t : ℤ, -1 ≤ s ∧ s ≤ 1 → -1 ≤ t ∧ t ≤ 1 → |α * s + β * t| < e := by
      intro s t hs ht
      have q1 : |(s : ℝ)| ≤ 1 := abs_le.2 ⟨by exact_mod_cast hs.1, by exact_mod_cast hs.2⟩
      have q2 : |(t : ℝ)| ≤ 1 := abs_le.2 ⟨by exact_mod_cast ht.1, by exact_mod_cast ht.2⟩
      calc |α * s + β * t| ≤ |α * s| + |β * t| := abs_add_le _ _
        _ = α * |(s : ℝ)| + β * |(t : ℝ)| := by
          rw [abs_mul, abs_mul, abs_of_nonneg hα, abs_of_nonneg hβ]
        _ ≤ α * 1 + β * 1 := by gcongr
        _ < e := by linarith
    have hv0 : V w 0 = α * (D j).1 + β * (D ((j + 1) % 6)).1 := hv 0
    have hv1 : V w 1 = α * (D j).2.1 + β * (D ((j + 1) % 6)).2.1 := hv 1
    have hv2 : V w 2 = α * (D j).2.2 + β * (D ((j + 1) % 6)).2.2 := hv 2
    have hV : ∀ i, |V w i| < e := by
      intro i
      fin_cases i
      · exact hv0 ▸ hb _ _ g1.1 g2.1
      · exact hv1 ▸ hb _ _ g1.2.1 g2.2.1
      · exact hv2 ▸ hb _ _ g1.2.2 g2.2.2
    change mem (code3 fun i ↦ p.val i + V w i) = true
    rw [hnear _ hV, hv0, hv1, hv2, sign_combination hα hβ g1.1 g2.1 g3.1,
      sign_combination hα hβ g1.2.1 g2.2.1 g3.2.1, sign_combination hα hβ g1.2.2 g2.2.2 g3.2.2]
    by_cases h1 : α = 0 <;> by_cases h2 : β = 0 <;> simp only [h1, h2, ↓reduceIte]
    · rw [shift3_zero]
      exact p.property
    · exact g5
    · exact g4
    · exact g6
  · intro w
    obtain ⟨j, hj, α, β, hα, hβ, -, -, hw1, hw2, hw⟩ := exists_cone w
    obtain ⟨g1, g2, g3, g4, g5, -, -, -⟩ := hside j hj
    simp only [isSign, noCancel, Bool.and_eq_true, decide_eq_true_eq] at g1 g2 g3
    have hv0 : V w 0 = α * (D j).1 + β * (D ((j + 1) % 6)).1 := hw _
    have hv1 : V w 1 = α * (D j).2.1 + β * (D ((j + 1) % 6)).2.1 := hw _
    have hv2 : V w 2 = α * (D j).2.2 + β * (D ((j + 1) % 6)).2.2 := hw _
    rw [← g4, ← g5] at hw1 hw2
    simp only [val, Prod.fst_add, Prod.snd_add, val1_fst, val1_snd, Int.cast_add] at hw1 hw2
    simp only [ψ, φ, add_sub_cancel_left, hv0, hv1, hv2]
    refine Prod.ext ?_ ?_ <;> dsimp only
    · rw [ramp_add _ _ hα hβ g1.1 g2.1 g3.1, ramp_add _ _ hα hβ g1.2.1 g2.2.1 g3.2.1,
        ramp_add _ _ hα hβ g1.2.2 g2.2.2 g3.2.2, hw1]
      ring
    · rw [ramp_add _ _ hα hβ g1.1 g2.1 g3.1, ramp_add _ _ hα hβ g1.2.1 g2.2.1 g3.2.1,
        ramp_add _ _ hα hβ g1.2.2 g2.2.2 g3.2.2, hw2]
      ring
  · refine IsOpen.mem_nhds ?_ fun i ↦ by simpa using he0
    simp only [ofPred_forall]
    exact isOpen_iInter_of_finite fun i ↦
      isOpen_lt (((continuous_apply i).sub continuous_const).abs) continuous_const
  · intro q hq hqU hψq
    let v : Fin 3 → ℝ := fun i ↦ q i - p.val i
    have hqv : (fun i ↦ p.val i + v i) = q := by
      funext i
      simp [v]
    have hc3 := hnear v hqU
    rw [hqv] at hc3
    set s : Z3 := ((SignType.sign (v 0) : ℤ), (SignType.sign (v 1) : ℤ), (SignType.sign (v 2) : ℤ))
      with hs
    have hsg : ∀ t : SignType, -1 ≤ (t : ℤ) ∧ (t : ℤ) ≤ 1 := by decide
    by_cases hs0 : s = (0, 0, 0)
    · have hz : ∀ i, v i = 0 := by
        simp only [hs, Prod.mk.injEq] at hs0
        have hz : ∀ x : ℝ, (SignType.sign x : ℤ) = 0 → x = 0 := by
          intro x hx
          rcases lt_trichotomy x 0 with h | h | h
          · simp [sign_neg h] at hx
          · exact h
          · simp [sign_pos h] at hx
        intro i
        fin_cases i
        exacts [hz _ hs0.1, hz _ hs0.2.1, hz _ hs0.2.2]
      rw [← hqv]
      funext i
      rw [hz i, add_zero]
    exfalso
    obtain ⟨l, l0, l1, l2⟩ := hsign s (by simp [isSign, hs, hsg]) hs0 (hc3 ▸ hq)
    have hterm : ∀ (i : ℕ) (x : ℝ), posOn c l i (SignType.sign x : ℤ) = true →
        0 ≤ l.1 * ramp (c.pos.getD i 0).1 (c.neg.getD i 0).1 x +
          l.2 * ramp (c.pos.getD i 0).2 (c.neg.getD i 0).2 x ∧
        ((SignType.sign x : ℤ) ≠ 0 → 0 < l.1 * ramp (c.pos.getD i 0).1 (c.neg.getD i 0).1 x +
          l.2 * ramp (c.pos.getD i 0).2 (c.neg.getD i 0).2 x) := by
      intro i x hx
      rw [ramp_eq, ramp_eq]
      simp only [posOn, Bool.or_eq_true, decide_eq_true_eq, val1_fst, val1_snd] at hx
      rcases eq_or_ne (SignType.sign x : ℤ) 0 with h | h
      · simp [h, slope]
      · have h1 := hx.resolve_left h
        have hx0 : 0 < |x| := by
          rw [abs_pos]
          rintro rfl
          simp at h
        have h2 : (0 : ℝ) < ((l.1 * slope (c.pos.getD i 0).1 (c.neg.getD i 0).1
            (SignType.sign x : ℤ) + l.2 * slope (c.pos.getD i 0).2 (c.neg.getD i 0).2
              (SignType.sign x : ℤ) : ℤ) : ℝ) := by exact_mod_cast h1
        push_cast at h2
        have h3 := mul_pos hx0 h2
        have h4 : 0 < (l.1 : ℝ) * (|x| * slope (c.pos.getD i 0).1 (c.neg.getD i 0).1
            (SignType.sign x : ℤ)) + l.2 * (|x| * slope (c.pos.getD i 0).2 (c.neg.getD i 0).2
              (SignType.sign x : ℤ)) := by
          linarith
        exact ⟨h4.le, fun _ ↦ h4⟩
    have t0 := hterm 0 (v 0) l0
    have t1 := hterm 1 (v 1) l1
    have t2 := hterm 2 (v 2) l2
    have e1 := congrArg Prod.fst hψq
    have e2 := congrArg Prod.snd hψq
    change ramp _ _ (v 0) + (ramp _ _ (v 1) + ramp _ _ (v 2)) = 0 at e1 e2
    have e3 := congrArg ((l.1 : ℝ) * ·) e1
    have e4 := congrArg ((l.2 : ℝ) * ·) e2
    simp only [mul_add, mul_zero] at e3 e4
    refine hs0 (Prod.ext ?_ (Prod.ext ?_ ?_))
    · by_contra h
      linarith [t0.2 h, t1.1, t2.1]
    · by_contra h
      linarith [t1.2 h, t0.1, t2.1]
    · by_contra h
      linarith [t2.2 h, t0.1, t1.1]

/-- A mean on a Peano continuum need not give an associative mean. -/
public theorem op2898 : ¬ CharatonikPeanoContinuumMeanImpliesAssociativeMean := fun h ↦
  let ⟨m, h1, h2, h3, h4⟩ := h house isPeanoContinuum_house hasMean_house
  not_associative m h1 h2 h3 h4

end TopologyByExample.OpenProblems.Resolved.CubicalHouse
