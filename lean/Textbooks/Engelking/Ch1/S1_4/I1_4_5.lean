import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_2.I1_2_4
open Set Topology
namespace Engelking

-- LOCAL DEF: Euclidean distance between two points of the plane ℝ².
noncomputable def euclidDist (p q : ℝ × ℝ) : ℝ :=
  Real.sqrt ((p.1 - q.1) ^ 2 + (p.2 - q.2) ^ 2)

-- LOCAL DEF: the base element U_i(x) of Example 1.2.4, for x in the Niemytzki plane and i ≥ 1.
noncomputable def niemytzkiBaseSet (x : NiemytzkiPlane) (i : ℕ) : Set NiemytzkiPlane :=
  if x.1.2 = 0 then tangentDisc x.1.1 (1 / (i : ℝ)) ∪ {x} else centredDisc x (1 / (i : ℝ))

-- LOCAL DEF: the centre of the circle bounding U_i(x) (the tangent point shifted up by 1/i
-- when x lies on the line L₁, and x itself otherwise).
noncomputable def niemytzkiCentre (x : NiemytzkiPlane) (i : ℕ) : ℝ × ℝ :=
  if x.1.2 = 0 then (x.1.1, 1 / (i : ℝ)) else x.1

-- LOCAL DEF: the circle in ℝ² bounding U_i(x), of radius 1/i about `niemytzkiCentre x i`.
noncomputable def niemytzkiCircle (x : NiemytzkiPlane) (i : ℕ) : Set (ℝ × ℝ) :=
  {p | euclidDist p (niemytzkiCentre x i) = 1 / (i : ℝ)}

-- LOCAL DEF: `p` is the point y' of Example 1.4.5 for `x` and `y`: a point of the circle bounding
-- U_i(x) lying on the ray from x through y, other than x itself.
def IsRayExitPoint (x : NiemytzkiPlane) (i : ℕ) (y : NiemytzkiPlane) (p : ℝ × ℝ) : Prop :=
  p ∈ niemytzkiCircle x i ∧
    ∃ t : ℝ, 0 < t ∧ p = (x.1.1 + t * (y.1.1 - x.1.1), x.1.2 + t * (y.1.2 - x.1.2))

-- LOCAL DEF: the function f of Example 1.4.5, built from a choice `yp` of the points y'.
open Classical in
noncomputable def niemytzkiBump (x : NiemytzkiPlane) (i : ℕ) (yp : NiemytzkiPlane → ℝ × ℝ) :
    NiemytzkiPlane → ℝ :=
  fun y =>
    if y = x then 0
    else if y ∈ niemytzkiBaseSet x i then euclidDist x.1 y.1 / euclidDist x.1 (yp y)
    else 1

-- LOCAL DEF: the closed form of f on U_i(x) \ {x}: the ratio |xy|/|xy'|, computed explicitly.
-- For x on L₁ it is |xy|² / (2 d/i) with d the height of y; for x in L₂ it is i·|xy|.
noncomputable def niemytzkiKappa (x : NiemytzkiPlane) (i : ℕ) (p : ℝ × ℝ) : ℝ :=
  if x.1.2 = 0 then
    ((p.1 - x.1.1) ^ 2 + (p.2 - x.1.2) ^ 2) / (2 * (1 / (i : ℝ)) * (p.2 - x.1.2))
  else euclidDist x.1 p / (1 / (i : ℝ))

/-! ### Local copies of the Niemytzki facts used below

The compiled olean of `I1_2_4` predates its auxiliary lemmas, so the few facts needed from it are
restated here under `n45_` names. Their statements are the same as in `I1_2_4`. -/

theorem n45_nonneg (z : NiemytzkiPlane) : 0 ≤ z.1.2 := z.2

theorem n45_exists_index_small {ε : ℝ} (hε : 0 < ε) :
    ∃ i : ℕ, 0 < i ∧ 1 / (i : ℝ) < ε := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  exact ⟨n + 1, Nat.succ_pos n, by push_cast; exact hn⟩

theorem n45_one_div_le {i k : ℕ} (hi : 0 < i) (hik : i ≤ k) :
    1 / (k : ℝ) ≤ 1 / (i : ℝ) := by
  apply one_div_le_one_div_of_le
  · exact_mod_cast hi
  · exact_mod_cast hik

theorem n45_abs_lt_of_sq {a b s : ℝ} (hs : 0 ≤ s) (h : a ^ 2 + b ^ 2 < s ^ 2) :
    |a| < s ∧ |b| < s :=
  ⟨abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg b]) hs,
    abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg a]) hs⟩

theorem n45_tangent_mono {a s s' : ℝ} {z : NiemytzkiPlane} (hss : s ≤ s')
    (hz : z ∈ tangentDisc a s) : z ∈ tangentDisc a s' := by
  have hz' : (z.1.1 - a) ^ 2 + (z.1.2 - s) ^ 2 < s ^ 2 := hz
  show (z.1.1 - a) ^ 2 + (z.1.2 - s') ^ 2 < s' ^ 2
  nlinarith [mul_nonneg (n45_nonneg z) (sub_nonneg.2 hss)]

theorem n45_pos_of_mem_tangentDisc {a s : ℝ} {z : NiemytzkiPlane}
    (hz : z ∈ tangentDisc a s) : 0 < z.1.2 := by
  rcases (n45_nonneg z).eq_or_lt with h | h
  · exfalso
    have hz' : (z.1.1 - a) ^ 2 + (z.1.2 - s) ^ 2 < s ^ 2 := hz
    rw [← h] at hz'
    nlinarith [sq_nonneg (z.1.1 - a)]
  · exact h

/-! ### Auxiliary facts about the Euclidean distance -/

theorem euclidDist_nonneg' (p q : ℝ × ℝ) : 0 ≤ euclidDist p q := Real.sqrt_nonneg _

theorem sq_euclidDist' (p q : ℝ × ℝ) :
    euclidDist p q ^ 2 = (p.1 - q.1) ^ 2 + (p.2 - q.2) ^ 2 := by
  unfold euclidDist
  exact Real.sq_sqrt (by positivity)

theorem euclidDist_comm' (p q : ℝ × ℝ) : euclidDist p q = euclidDist q p := by
  unfold euclidDist
  congr 1
  ring

theorem euclidDist_self' (p : ℝ × ℝ) : euclidDist p p = 0 := by
  unfold euclidDist
  simp

/-- Distance from `a` to a point on the ray from `a` through `b` scales linearly in the parameter. -/
theorem euclidDist_ray' (a b : ℝ × ℝ) {t : ℝ} (ht : 0 ≤ t) :
    euclidDist a (a.1 + t * (b.1 - a.1), a.2 + t * (b.2 - a.2)) = t * euclidDist a b := by
  unfold euclidDist
  dsimp only
  have h : (a.1 - (a.1 + t * (b.1 - a.1))) ^ 2 + (a.2 - (a.2 + t * (b.2 - a.2))) ^ 2
      = t ^ 2 * ((a.1 - b.1) ^ 2 + (a.2 - b.2) ^ 2) := by ring
  rw [h, Real.sqrt_mul (sq_nonneg t), Real.sqrt_sq ht]

/-- Membership in the circle, phrased with squares. -/
theorem mem_niemytzkiCircle_iff' (x : NiemytzkiPlane) (i : ℕ) (p : ℝ × ℝ) :
    p ∈ niemytzkiCircle x i ↔
      (p.1 - (niemytzkiCentre x i).1) ^ 2 + (p.2 - (niemytzkiCentre x i).2) ^ 2
        = (1 / (i : ℝ)) ^ 2 := by
  have hr : (0 : ℝ) ≤ 1 / (i : ℝ) := by positivity
  constructor
  · intro h
    rw [← sq_euclidDist']
    have h' : euclidDist p (niemytzkiCentre x i) = 1 / (i : ℝ) := h
    rw [h']
  · intro h
    have h2 := sq_euclidDist' p (niemytzkiCentre x i)
    rw [h] at h2
    exact (pow_left_inj₀ (euclidDist_nonneg' _ _) hr two_ne_zero).1 h2

/-- The circle equation for the ray point when `x` lies on `L₁`. -/
theorem niemytzki_circle_L1' (x y : NiemytzkiPlane) (i : ℕ) (hx : x.1.2 = 0) (t : ℝ) :
    ((x.1.1 + t * (y.1.1 - x.1.1)), (x.1.2 + t * (y.1.2 - x.1.2))) ∈ niemytzkiCircle x i ↔
      t * (t * ((y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2)
        - 2 * (1 / (i : ℝ)) * (y.1.2 - x.1.2)) = 0 := by
  rw [mem_niemytzkiCircle_iff']
  have hC : niemytzkiCentre x i = (x.1.1, 1 / (i : ℝ)) := by
    simp only [niemytzkiCentre, ite_eq_left hx]
  rw [hC]
  dsimp only
  rw [hx]
  constructor
  · intro h
    linear_combination h
  · intro h
    linear_combination h

/-- The circle equation for the ray point when `x` lies in `L₂`. -/
theorem niemytzki_circle_L2' (x y : NiemytzkiPlane) (i : ℕ) (hx : x.1.2 ≠ 0) (t : ℝ)
    (ht : 0 ≤ t) :
    ((x.1.1 + t * (y.1.1 - x.1.1)), (x.1.2 + t * (y.1.2 - x.1.2))) ∈ niemytzkiCircle x i ↔
      t * euclidDist x.1 y.1 = 1 / (i : ℝ) := by
  have hC : niemytzkiCentre x i = x.1 := by
    simp only [niemytzkiCentre, ite_eq_right hx]
  show euclidDist _ (niemytzkiCentre x i) = 1 / (i : ℝ) ↔ _
  rw [hC, euclidDist_comm', euclidDist_ray' x.1 y.1 ht]

/-- Two distinct points of the Niemytzki plane differ in a positive squared Euclidean length. -/
theorem niemytzki_sq_pos' {x y : NiemytzkiPlane} (hyx : y ≠ x) :
    0 < (y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2 := by
  by_contra h
  push Not at h
  have h1 : (y.1.1 - x.1.1) ^ 2 = 0 :=
    le_antisymm (by linarith [sq_nonneg (y.1.2 - x.1.2)]) (sq_nonneg _)
  have h2 : (y.1.2 - x.1.2) ^ 2 = 0 :=
    le_antisymm (by linarith [sq_nonneg (y.1.1 - x.1.1)]) (sq_nonneg _)
  have e1 : y.1.1 - x.1.1 = 0 := (pow_eq_zero_iff two_ne_zero).1 h1
  have e2 : y.1.2 - x.1.2 = 0 := (pow_eq_zero_iff two_ne_zero).1 h2
  exact hyx (Subtype.ext (Prod.ext (by linarith) (by linarith)))

theorem euclidDist_pos' {x y : NiemytzkiPlane} (hyx : y ≠ x) : 0 < euclidDist x.1 y.1 := by
  unfold euclidDist
  apply Real.sqrt_pos.2
  have e : (x.1.1 - y.1.1) ^ 2 + (x.1.2 - y.1.2) ^ 2
      = (y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2 := by ring
  rw [e]
  exact niemytzki_sq_pos' hyx

/-- The neighbourhoods in `niemytzkiNbhd` are neighbourhoods of their centre. -/
theorem niemytzki_mem_nhds' {z : NiemytzkiPlane} {V : Set NiemytzkiPlane}
    (hV : V ∈ niemytzkiNbhd z) : V ∈ 𝓝 z :=
  (((niemytzkiNbhd_nbhdSystemAxioms.isNbhdSystem) z).1 V hV).mem_nhds

/-- Engelking 1.4.5. For `x` in the Niemytzki plane, `i ≥ 1`, and a point `y ∈ U_i(x)` with
`y ≠ x`, there is exactly one point of the circle bounding `U_i(x)` on the ray from `x` through `y`
other than `x`. This is the point `y'` used in the example. -/
theorem niemytzkiRayExitPoint_existsUnique (x : NiemytzkiPlane) (i : ℕ) (hi : 0 < i)
    (y : NiemytzkiPlane) (hy : y ∈ niemytzkiBaseSet x i) (hyx : y ≠ x) :
    ∃! p : ℝ × ℝ, IsRayExitPoint x i y p := by
  have hr : (0 : ℝ) < 1 / (i : ℝ) := one_div_pos.2 (by exact_mod_cast hi)
  by_cases hx : x.1.2 = 0
  · -- `x` on `L₁`: the circle is tangent to `L₁` at `x`.
    simp only [niemytzkiBaseSet, ite_eq_left hx] at hy
    have hyT : y ∈ tangentDisc x.1.1 (1 / (i : ℝ)) := by
      rcases hy with hy | hy
      · exact hy
      · exact absurd (mem_singleton_iff.1 hy) hyx
    have hd : 0 < y.1.2 := n45_pos_of_mem_tangentDisc hyT
    have hd' : 0 < y.1.2 - x.1.2 := by rw [hx, sub_zero]; exact hd
    have hSpos : 0 < (y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2 :=
      add_pos_of_nonneg_of_pos (sq_nonneg _) (pow_pos hd' 2)
    obtain ⟨t0, ht0def⟩ : ∃ t0 : ℝ, t0 = 2 * (1 / (i : ℝ)) * (y.1.2 - x.1.2)
        / ((y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2) := ⟨_, rfl⟩
    have ht0 : 0 < t0 := by
      rw [ht0def]
      exact div_pos (mul_pos (mul_pos two_pos hr) hd') hSpos
    have ht0S : t0 * ((y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2)
        = 2 * (1 / (i : ℝ)) * (y.1.2 - x.1.2) := by
      rw [ht0def]
      exact div_mul_cancel₀ _ hSpos.ne'
    refine ⟨(x.1.1 + t0 * (y.1.1 - x.1.1), x.1.2 + t0 * (y.1.2 - x.1.2)),
      ⟨?_, t0, ht0, rfl⟩, ?_⟩
    · rw [niemytzki_circle_L1' x y i hx t0, ht0S]
      ring
    · rintro p ⟨hpc, s, hs, rfl⟩
      rw [niemytzki_circle_L1' x y i hx s] at hpc
      have h1 : s * ((y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2)
          = 2 * (1 / (i : ℝ)) * (y.1.2 - x.1.2) := by
        rcases mul_eq_zero.1 hpc with h | h
        · exact absurd h hs.ne'
        · linarith
      have hst : s = t0 := mul_right_cancel₀ hSpos.ne' (h1.trans ht0S.symm)
      rw [hst]
  · -- `x` in `L₂`: the circle is centred at `x`.
    simp only [niemytzkiBaseSet, ite_eq_right hx] at hy
    have hyC : (y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2 := hy
    have hσ : 0 < euclidDist x.1 y.1 := euclidDist_pos' hyx
    refine ⟨(x.1.1 + (1 / (i : ℝ)) / euclidDist x.1 y.1 * (y.1.1 - x.1.1),
        x.1.2 + (1 / (i : ℝ)) / euclidDist x.1 y.1 * (y.1.2 - x.1.2)),
      ⟨?_, (1 / (i : ℝ)) / euclidDist x.1 y.1, div_pos hr hσ, rfl⟩, ?_⟩
    · rw [niemytzki_circle_L2' x y i hx _ (div_pos hr hσ).le]
      exact div_mul_cancel₀ _ hσ.ne'
    · rintro p ⟨hpc, s, hs, rfl⟩
      rw [niemytzki_circle_L2' x y i hx s hs.le] at hpc
      have hst : s = (1 / (i : ℝ)) / euclidDist x.1 y.1 := by
        rw [eq_div_iff hσ.ne']
        exact hpc
      rw [hst]

/-! ### The values of `f` -/

/-- On `U_i(x) \ {x}` the value of `f` is the closed form `κ`, since `|xy'| = t·|xy|` where
`t` is the ray parameter of `y'`, and the circle equation pins `t` down. -/
theorem niemytzkiBump_of_base (x : NiemytzkiPlane) (i : ℕ) (hi : 0 < i)
    (yp : NiemytzkiPlane → ℝ × ℝ)
    (hyp : ∀ y ∈ niemytzkiBaseSet x i, y ≠ x → IsRayExitPoint x i y (yp y))
    (y : NiemytzkiPlane) (hy : y ∈ niemytzkiBaseSet x i) (hyx : y ≠ x) :
    niemytzkiBump x i yp y = niemytzkiKappa x i y.1 := by
  have hr : (0 : ℝ) < 1 / (i : ℝ) := one_div_pos.2 (by exact_mod_cast hi)
  have hε := euclidDist_pos' hyx
  obtain ⟨hc, t, ht, hpt⟩ := hyp y hy hyx
  rw [hpt] at hc
  unfold niemytzkiBump
  rw [ite_eq_right hyx, ite_eq_left hy]
  unfold niemytzkiKappa
  rw [hpt, euclidDist_ray' x.1 y.1 ht.le]
  by_cases hx : x.1.2 = 0
  · rw [ite_eq_left hx]
    have h1 := (niemytzki_circle_L1' x y i hx t).1 hc
    have h2 : t * ((y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2)
        = 2 * (1 / (i : ℝ)) * (y.1.2 - x.1.2) := by
      rcases mul_eq_zero.1 h1 with h | h
      · exact absurd h ht.ne'
      · linarith
    have hd : 0 < y.1.2 - x.1.2 := by
      have hyT : y ∈ tangentDisc x.1.1 (1 / (i : ℝ)) := by
        simp only [niemytzkiBaseSet, ite_eq_left hx] at hy
        rcases hy with hy | hy
        · exact hy
        · exact absurd (mem_singleton_iff.1 hy) hyx
      rw [hx, sub_zero]
      exact n45_pos_of_mem_tangentDisc hyT
    have hden : 2 * (1 / (i : ℝ)) * (y.1.2 - x.1.2) ≠ 0 :=
      (mul_pos (mul_pos two_pos hr) hd).ne'
    rw [div_eq_div_iff (mul_pos ht hε).ne' hden]
    linear_combination (-(euclidDist x.1 y.1)) * h2
  · rw [ite_eq_right hx]
    have h1 := (niemytzki_circle_L2' x y i hx t ht.le).1 hc
    rw [h1]

/-- `κ` takes values in `[0, 1]` on `U_i(x) \ {x}`. -/
theorem niemytzkiKappa_mem_Icc (x : NiemytzkiPlane) (i : ℕ) (hi : 0 < i) (y : NiemytzkiPlane)
    (hy : y ∈ niemytzkiBaseSet x i) (hyx : y ≠ x) : niemytzkiKappa x i y.1 ∈ Icc (0 : ℝ) 1 := by
  have hr : (0 : ℝ) < 1 / (i : ℝ) := one_div_pos.2 (by exact_mod_cast hi)
  by_cases hx : x.1.2 = 0
  · have hyT : y ∈ tangentDisc x.1.1 (1 / (i : ℝ)) := by
      simp only [niemytzkiBaseSet, ite_eq_left hx] at hy
      rcases hy with hy | hy
      · exact hy
      · exact absurd (mem_singleton_iff.1 hy) hyx
    have hyT' : (y.1.1 - x.1.1) ^ 2 + (y.1.2 - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2 := hyT
    have hd : 0 < y.1.2 - x.1.2 := by
      rw [hx, sub_zero]
      exact n45_pos_of_mem_tangentDisc hyT
    have hden : 0 < 2 * (1 / (i : ℝ)) * (y.1.2 - x.1.2) := mul_pos (mul_pos two_pos hr) hd
    unfold niemytzkiKappa
    rw [ite_eq_left hx]
    constructor
    · exact div_nonneg (by positivity) hden.le
    · rw [div_le_one hden, hx]
      nlinarith [hyT']
  · have hyC : (y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2 := by
      simp only [niemytzkiBaseSet, ite_eq_right hx] at hy
      exact hy
    have hsq := sq_euclidDist' x.1 y.1
    unfold niemytzkiKappa
    rw [ite_eq_right hx]
    constructor
    · exact div_nonneg (euclidDist_nonneg' _ _) hr.le
    · rw [div_le_one hr]
      nlinarith [euclidDist_nonneg' x.1 y.1, hsq, hyC, hr]

/-- Engelking 1.4.5. The function `f` defined by the formula of the example takes values in
the closed unit interval `[0, 1]` on the Niemytzki plane. -/
theorem niemytzkiBump_mem_Icc (x : NiemytzkiPlane) (i : ℕ) (hi : 0 < i)
    (yp : NiemytzkiPlane → ℝ × ℝ)
    (hyp : ∀ y ∈ niemytzkiBaseSet x i, y ≠ x → IsRayExitPoint x i y (yp y))
    (y : NiemytzkiPlane) :
    niemytzkiBump x i yp y ∈ Icc (0 : ℝ) 1 := by
  by_cases hyx : y = x
  · rw [hyx]
    unfold niemytzkiBump
    simp
  · by_cases hy : y ∈ niemytzkiBaseSet x i
    · rw [niemytzkiBump_of_base x i hi yp hyp y hy hyx]
      exact niemytzkiKappa_mem_Icc x i hi y hy hyx
    · unfold niemytzkiBump
      rw [ite_eq_right hyx, ite_eq_right hy]
      norm_num

/-- For `x ∈ L₂` the value of `f` is `min(1, |xy|·i)` everywhere. -/
theorem niemytzkiBump_eq_min_L2 (x : NiemytzkiPlane) (i : ℕ) (hi : 0 < i) (hx : x.1.2 ≠ 0)
    (yp : NiemytzkiPlane → ℝ × ℝ)
    (hyp : ∀ y ∈ niemytzkiBaseSet x i, y ≠ x → IsRayExitPoint x i y (yp y))
    (w : NiemytzkiPlane) :
    niemytzkiBump x i yp w = min 1 (niemytzkiKappa x i w.1) := by
  have hr : (0 : ℝ) < 1 / (i : ℝ) := one_div_pos.2 (by exact_mod_cast hi)
  by_cases hwx : w = x
  · rw [hwx]
    unfold niemytzkiBump
    rw [ite_eq_left rfl]
    unfold niemytzkiKappa
    rw [ite_eq_right hx, euclidDist_self']
    simp
  · by_cases hw : w ∈ niemytzkiBaseSet x i
    · rw [niemytzkiBump_of_base x i hi yp hyp w hw hwx]
      exact (min_eq_right (niemytzkiKappa_mem_Icc x i hi w hw hwx).2).symm
    · unfold niemytzkiBump
      rw [ite_eq_right hwx, ite_eq_right hw]
      have hC : ¬ ((w.1.1 - x.1.1) ^ 2 + (w.1.2 - x.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2) := by
        intro h
        apply hw
        simp only [niemytzkiBaseSet, ite_eq_right hx]
        exact h
      push Not at hC
      have hge : 1 ≤ niemytzkiKappa x i w.1 := by
        unfold niemytzkiKappa
        rw [ite_eq_right hx, le_div_iff₀ hr, one_mul]
        nlinarith [euclidDist_nonneg' x.1 w.1, sq_euclidDist' x.1 w.1]
      exact (min_eq_left hge).symm

/-- For `x ∈ L₁` the value of `f` agrees with `min(1, κ)` at every point of `L₂`. -/
theorem niemytzkiBump_eq_min_L1 (x : NiemytzkiPlane) (i : ℕ) (hi : 0 < i) (hx : x.1.2 = 0)
    (yp : NiemytzkiPlane → ℝ × ℝ)
    (hyp : ∀ y ∈ niemytzkiBaseSet x i, y ≠ x → IsRayExitPoint x i y (yp y))
    (w : NiemytzkiPlane) (hw2 : 0 < w.1.2) :
    niemytzkiBump x i yp w = min 1 (niemytzkiKappa x i w.1) := by
  have hr : (0 : ℝ) < 1 / (i : ℝ) := one_div_pos.2 (by exact_mod_cast hi)
  have hwx : w ≠ x := by
    intro h
    rw [h, hx] at hw2
    exact lt_irrefl _ hw2
  by_cases hw : w ∈ niemytzkiBaseSet x i
  · rw [niemytzkiBump_of_base x i hi yp hyp w hw hwx]
    exact (min_eq_right (niemytzkiKappa_mem_Icc x i hi w hw hwx).2).symm
  · unfold niemytzkiBump
    rw [ite_eq_right hwx, ite_eq_right hw]
    have hd : 0 < w.1.2 - x.1.2 := by
      rw [hx, sub_zero]
      exact hw2
    have hden : 0 < 2 * (1 / (i : ℝ)) * (w.1.2 - x.1.2) := mul_pos (mul_pos two_pos hr) hd
    have hT : ¬ ((w.1.1 - x.1.1) ^ 2 + (w.1.2 - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2) := by
      intro h
      apply hw
      simp only [niemytzkiBaseSet, ite_eq_left hx]
      exact Or.inl h
    push Not at hT
    have hge : 1 ≤ niemytzkiKappa x i w.1 := by
      unfold niemytzkiKappa
      rw [ite_eq_left hx, le_div_iff₀ hden, one_mul, hx]
      nlinarith [hT]
    exact (min_eq_left hge).symm

/-! ### Continuity -/

/-- The projection `(a, b) ↦ (a, b)` from the Niemytzki plane to `ℝ²` is continuous. -/
theorem niemytzki_coe_continuousAt' (z : NiemytzkiPlane) :
    ContinuousAt (fun w : NiemytzkiPlane => w.1) z := by
  unfold ContinuousAt
  rw [Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨k, hk, hks⟩ := n45_exists_index_small (half_pos hε)
  by_cases hz : z.1.2 = 0
  · have hV : tangentDisc z.1.1 (1 / (k : ℝ)) ∪ {z} ∈ niemytzkiNbhd z :=
      Or.inl ⟨hz, k, hk, rfl⟩
    refine Filter.eventually_of_mem (niemytzki_mem_nhds' hV) ?_
    intro w hw
    show dist w.1 z.1 < ε
    rcases hw with hw | hw
    · obtain ⟨h1, h2⟩ := n45_abs_lt_of_sq (by positivity)
        (show (w.1.1 - z.1.1) ^ 2 + (w.1.2 - 1 / (k : ℝ)) ^ 2 < (1 / (k : ℝ)) ^ 2 from hw)
      have h2' := abs_lt.1 h2
      rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, hz, sub_zero]
      exact ⟨by linarith, abs_lt.2 ⟨by linarith [h2'.1], by linarith [h2'.2]⟩⟩
    · rw [mem_singleton_iff.1 hw, dist_self]
      exact hε
  · have hpos : 0 < z.1.2 := lt_of_le_of_ne (n45_nonneg z) (Ne.symm hz)
    have hV : centredDisc z (1 / (k : ℝ)) ∈ niemytzkiNbhd z := Or.inr ⟨hpos, k, hk, rfl⟩
    refine Filter.eventually_of_mem (niemytzki_mem_nhds' hV) ?_
    intro w hw
    show dist w.1 z.1 < ε
    have hw' : (w.1.1 - z.1.1) ^ 2 + (w.1.2 - z.1.2) ^ 2 < (1 / (k : ℝ)) ^ 2 := hw
    obtain ⟨h1, h2⟩ := n45_abs_lt_of_sq (by positivity) hw'
    rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq]
    exact ⟨by linarith, by linarith⟩

/-- If `c ≠ a`, a small tangent disc at `c` misses the tangent disc at `a`. -/
theorem niemytzki_tangent_disjoint {u v a c r s : ℝ} (hs : 0 < s) (hr : 0 < r)
    (h1 : (u - c) ^ 2 + (v - s) ^ 2 < s ^ 2) (h2 : (u - a) ^ 2 + (v - r) ^ 2 < r ^ 2)
    (hδ1 : 4 * s ≤ |c - a|) (hδ2 : 16 * r * s ≤ |c - a| ^ 2) : False := by
  have hvs : v < 2 * s := by
    have h := abs_lt.1 (n45_abs_lt_of_sq hs.le h1).2
    linarith [h.2]
  have hus : |u - c| < s := (n45_abs_lt_of_sq hs.le h1).1
  have hu2 : (u - a) ^ 2 < 2 * r * v := by nlinarith [sq_nonneg v]
  have htri : |c - a| ≤ |u - c| + |u - a| := by
    have h := abs_sub_le c u a
    rw [abs_sub_comm c u] at h
    exact h
  have hm : 3 * |c - a| / 4 ≤ |u - a| := by linarith
  have hm2 : (3 * |c - a| / 4) ^ 2 ≤ (u - a) ^ 2 := by
    nlinarith [sq_abs (u - a), abs_nonneg (c - a), abs_nonneg (u - a)]
  have h3 : 2 * r * v < 4 * r * s := by nlinarith [mul_lt_mul_of_pos_left hvs hr]
  nlinarith [sq_nonneg |c - a|]

/-- Engelking 1.4.5. The function `f` defined by the formula of the example is continuous on the
Niemytzki plane. -/
theorem continuous_niemytzkiBump (x : NiemytzkiPlane) (i : ℕ) (hi : 0 < i)
    (yp : NiemytzkiPlane → ℝ × ℝ)
    (hyp : ∀ y ∈ niemytzkiBaseSet x i, y ≠ x → IsRayExitPoint x i y (yp y)) :
    Continuous (niemytzkiBump x i yp) := by
  have hr : (0 : ℝ) < 1 / (i : ℝ) := one_div_pos.2 (by exact_mod_cast hi)
  have hiR : (0 : ℝ) < i := by exact_mod_cast hi
  refine continuous_iff_continuousAt.2 (fun z => ?_)
  by_cases hx : x.1.2 = 0
  · by_cases hzx : z = x
    · -- the point `x` itself: the values near `x` are small
      rw [hzx]
      have hb0 : niemytzkiBump x i yp x = 0 := by
        unfold niemytzkiBump
        simp
      unfold ContinuousAt
      rw [Metric.tendsto_nhds, hb0]
      intro ε hε
      obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
      have hNpos : (0 : ℝ) < N := lt_trans (one_div_pos.2 hε) hN
      have hN' : 0 < N := by exact_mod_cast hNpos
      have hk0 : 0 < i * N := Nat.mul_pos hi hN'
      have hNε : 1 < ε * N := by
        rw [div_lt_iff₀ hε] at hN
        linarith
      have hsmall : 1 / ((i * N : ℕ) : ℝ) < ε * (1 / (i : ℝ)) := by
        push_cast
        rw [div_lt_iff₀ (mul_pos hiR hNpos)]
        have e : ε * (1 / (i : ℝ)) * ((i : ℝ) * N) = ε * N := by
          field_simp
        linarith
      have hV : tangentDisc x.1.1 (1 / ((i * N : ℕ) : ℝ)) ∪ {x} ∈ niemytzkiNbhd x :=
        Or.inl ⟨hx, i * N, hk0, rfl⟩
      refine Filter.eventually_of_mem (niemytzki_mem_nhds' hV) ?_
      intro w hw
      have hwnn := (niemytzkiBump_mem_Icc x i hi yp hyp w).1
      rw [Real.dist_eq, sub_zero, abs_of_nonneg hwnn]
      rcases hw with hw | hw
      · by_cases hwx : w = x
        · rw [hwx, hb0]
          exact hε
        · have hwT : w ∈ tangentDisc x.1.1 (1 / (i : ℝ)) :=
            n45_tangent_mono (n45_one_div_le hi (Nat.le_mul_of_pos_right i hN')) hw
          have hwb : w ∈ niemytzkiBaseSet x i := by
            simp only [niemytzkiBaseSet, ite_eq_left hx]
            exact Or.inl hwT
          rw [niemytzkiBump_of_base x i hi yp hyp w hwb hwx]
          have hw2 : 0 < w.1.2 := n45_pos_of_mem_tangentDisc hw
          have hD : (w.1.1 - x.1.1) ^ 2 + (w.1.2 - 1 / ((i * N : ℕ) : ℝ)) ^ 2
              < (1 / ((i * N : ℕ) : ℝ)) ^ 2 := hw
          have hS : (w.1.1 - x.1.1) ^ 2 + (w.1.2 - x.1.2) ^ 2
              < 2 * (1 / ((i * N : ℕ) : ℝ)) * (w.1.2 - x.1.2) := by
            rw [hx]
            nlinarith [hD]
          have hd : 0 < w.1.2 - x.1.2 := by
            rw [hx, sub_zero]
            exact hw2
          have hden : 0 < 2 * (1 / (i : ℝ)) * (w.1.2 - x.1.2) :=
            mul_pos (mul_pos two_pos hr) hd
          have hmul := mul_lt_mul_of_pos_right hsmall (mul_pos two_pos hd)
          unfold niemytzkiKappa
          rw [ite_eq_left hx, div_lt_iff₀ hden]
          nlinarith [hmul, hS]
      · rw [mem_singleton_iff.1 hw, hb0]
        exact hε
    · by_cases hz : z.1.2 = 0
      · -- `z ∈ L₁ \ {x}`: the function is `1` on a neighbourhood of `z`
        have hδ : 0 < |z.1.1 - x.1.1| := by
          apply abs_pos.2
          intro h
          apply hzx
          exact Subtype.ext (Prod.ext (by linarith) (by rw [hz, hx]))
        obtain ⟨k, hk, hks⟩ := n45_exists_index_small
          (lt_min (div_pos hδ (by norm_num : (0 : ℝ) < 4))
            (div_pos (pow_pos hδ 2) (mul_pos (by norm_num : (0 : ℝ) < 16) hr)))
        have hk1 : 4 * (1 / (k : ℝ)) ≤ |z.1.1 - x.1.1| := by
          have h := lt_of_lt_of_le hks (min_le_left _ _)
          linarith
        have hk2 : 16 * (1 / (i : ℝ)) * (1 / (k : ℝ)) ≤ |z.1.1 - x.1.1| ^ 2 := by
          have h := lt_of_lt_of_le hks (min_le_right _ _)
          rw [lt_div_iff₀ (mul_pos (by norm_num) hr)] at h
          nlinarith [h]
        have hV : tangentDisc z.1.1 (1 / (k : ℝ)) ∪ {z} ∈ niemytzkiNbhd z :=
          Or.inl ⟨hz, k, hk, rfl⟩
        have hbz : ∀ w ∈ tangentDisc z.1.1 (1 / (k : ℝ)) ∪ {z},
            niemytzkiBump x i yp w = 1 := by
          intro w hw
          rcases hw with hw | hw
          · have hw2 : 0 < w.1.2 := n45_pos_of_mem_tangentDisc hw
            have hwx : w ≠ x := by
              intro h
              rw [h, hx] at hw2
              exact lt_irrefl _ hw2
            have hwb : w ∉ niemytzkiBaseSet x i := by
              intro hb
              simp only [niemytzkiBaseSet, ite_eq_left hx] at hb
              rcases hb with hb | hb
              · have hks0 : (0 : ℝ) < 1 / (k : ℝ) := one_div_pos.2 (by exact_mod_cast hk)
                exact niemytzki_tangent_disjoint hks0 hr hw hb hk1 hk2
              · exact hwx (mem_singleton_iff.1 hb)
            unfold niemytzkiBump
            rw [ite_eq_right hwx, ite_eq_right hwb]
          · rw [mem_singleton_iff.1 hw]
            have hwb : z ∉ niemytzkiBaseSet x i := by
              intro hb
              simp only [niemytzkiBaseSet, ite_eq_left hx] at hb
              rcases hb with hb | hb
              · have hb' : (z.1.1 - x.1.1) ^ 2 + (z.1.2 - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2 :=
                  hb
                rw [hz] at hb'
                nlinarith [sq_nonneg (z.1.1 - x.1.1)]
              · exact hzx (mem_singleton_iff.1 hb)
            unfold niemytzkiBump
            rw [ite_eq_right hzx, ite_eq_right hwb]
        apply (continuousAt_const : ContinuousAt (fun _ : NiemytzkiPlane => (1 : ℝ)) z).congr
        exact Filter.eventually_of_mem (niemytzki_mem_nhds' hV) (fun w hw => (hbz w hw).symm)
      · -- `z ∈ L₂`: near `z` the function is `min(1, κ)`, which is continuous there
        have hpos : 0 < z.1.2 := lt_of_le_of_ne (n45_nonneg z) (Ne.symm hz)
        have hκ : ContinuousAt (fun p : ℝ × ℝ => niemytzkiKappa x i p) z.1 := by
          have hne : 2 * (1 / (i : ℝ)) * (z.1.2 - x.1.2) ≠ 0 := by
            rw [hx, sub_zero]
            exact (mul_pos (mul_pos two_pos hr) hpos).ne'
          have c1 : Continuous (fun p : ℝ × ℝ => (p.1 - x.1.1) ^ 2 + (p.2 - x.1.2) ^ 2) := by
            fun_prop
          have c2 : Continuous (fun p : ℝ × ℝ => 2 * (1 / (i : ℝ)) * (p.2 - x.1.2)) := by
            fun_prop
          have hk := c1.continuousAt.div c2.continuousAt hne
          simp only [niemytzkiKappa, ite_eq_left hx]
          exact hk
        have hF : ContinuousAt (fun p : ℝ × ℝ => min (1 : ℝ) (niemytzkiKappa x i p)) z.1 :=
          (continuous_fst.min continuous_snd).continuousAt.comp (continuousAt_const.prodMk hκ)
        have hcomp : ContinuousAt (fun w : NiemytzkiPlane => min (1 : ℝ) (niemytzkiKappa x i w.1)) z :=
          hF.comp (niemytzki_coe_continuousAt' z)
        refine hcomp.congr ?_
        obtain ⟨k, hk, hks⟩ := n45_exists_index_small hpos
        have hV : centredDisc z (1 / (k : ℝ)) ∈ niemytzkiNbhd z := Or.inr ⟨hpos, k, hk, rfl⟩
        refine Filter.eventually_of_mem (niemytzki_mem_nhds' hV) ?_
        intro w hw
        have hw' : (w.1.1 - z.1.1) ^ 2 + (w.1.2 - z.1.2) ^ 2 < (1 / (k : ℝ)) ^ 2 := hw
        have hw2 : 0 < w.1.2 := by
          have h := abs_lt.1 (n45_abs_lt_of_sq (by positivity) hw').2
          linarith [h.1, h.2]
        exact (niemytzkiBump_eq_min_L1 x i hi hx yp hyp w hw2).symm
  · -- `x ∈ L₂`: the formula `min(1, |xy|·i)` holds on the whole plane
    have heq : niemytzkiBump x i yp = fun w => min (1 : ℝ) (niemytzkiKappa x i w.1) := by
      funext w
      exact niemytzkiBump_eq_min_L2 x i hi hx yp hyp w
    rw [heq]
    have hk : Continuous (fun p : ℝ × ℝ => min (1 : ℝ) (niemytzkiKappa x i p)) := by
      simp only [niemytzkiKappa, ite_eq_right hx]
      apply Continuous.min continuous_const
      apply Continuous.div_const
      unfold euclidDist
      fun_prop
    exact hk.continuousAt.comp (niemytzki_coe_continuousAt' z)

end Engelking
