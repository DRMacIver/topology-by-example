import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_1.I7_1_3
import Engelking.Ch7.S7_1.I7_1_D_large_Ind_homeo
import Engelking.Ch7.S7_3.I7_3_3
import Engelking.Ch7.S7_3.I7_3_12
import Engelking.Ch7.S7_3.I7_3_13
import Engelking.Ch7.S7_3.I7_3_18
import Engelking.Ch7.S7_3.I7_3_19
open Set Topology
namespace Engelking


/-- Helper: a fraction `a / (2a + b)` with `a, b ≥ 0` lies in `[0, 1/2]`. -/
private lemma frac_mem_Icc {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : 2 * a + b ≠ 0) :
    a / (2 * a + b) ∈ Icc (0 : ℝ) (1 / 2) := by
  have hpos : 0 < 2 * a + b := lt_of_le_of_ne (by linarith) (Ne.symm hab)
  refine ⟨div_nonneg ha hpos.le, ?_⟩
  rw [div_le_iff₀ hpos]
  linarith

/-- Helper: a continuous `[0,1]`-valued function which is `1` on `A`, `0` on `B`, and `1/2` only on the
frontier of `U` (metric case, nonempty frontier). -/
private lemma exists_half_frontier_of_nonempty {X : Type} [MetricSpace X] {U A B : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hAne : A.Nonempty) (hBne : B.Nonempty)
    (hU : IsOpen U) (hAU : A ⊆ U) (hcl : closure U ⊆ Bᶜ) (hFne : (frontier U).Nonempty) :
    ∃ f : X → ℝ, Continuous f ∧ (∀ x, f x ∈ Icc (0 : ℝ) 1) ∧ (∀ x ∈ A, f x = 1) ∧
      (∀ x ∈ B, f x = 0) ∧ (∀ x, f x = 1 / 2 → x ∈ frontier U) := by
  classical
  have hFc : IsClosed (frontier U) := isClosed_frontier
  have hFU : ∀ x ∈ frontier U, x ∉ U := fun x hx hxU => hx.2 (by rw [hU.interior_eq]; exact hxU)
  have hFcl : frontier U ⊆ closure U := frontier_subset_closure
  have hdF0 : ∀ x, Metric.infDist x (frontier U) = 0 ↔ x ∈ frontier U := fun x => by
    rw [← Metric.mem_closure_iff_infDist_zero hFne, hFc.closure_eq]
  have hdA0 : ∀ x, Metric.infDist x A = 0 ↔ x ∈ A := fun x => by
    rw [← Metric.mem_closure_iff_infDist_zero hAne, hA.closure_eq]
  have hdB0 : ∀ x, Metric.infDist x B = 0 ↔ x ∈ B := fun x => by
    rw [← Metric.mem_closure_iff_infDist_zero hBne, hB.closure_eq]
  have hden_A : ∀ x, 2 * Metric.infDist x (frontier U) + Metric.infDist x A ≠ 0 := by
    intro x h
    have h1 := Metric.infDist_nonneg (x := x) (s := frontier U)
    have h2 := Metric.infDist_nonneg (x := x) (s := A)
    have e1 : Metric.infDist x (frontier U) = 0 := by linarith
    have e2 : Metric.infDist x A = 0 := by linarith
    exact hFU x ((hdF0 x).1 e1) (hAU ((hdA0 x).1 e2))
  have hden_B : ∀ x, 2 * Metric.infDist x (frontier U) + Metric.infDist x B ≠ 0 := by
    intro x h
    have h1 := Metric.infDist_nonneg (x := x) (s := frontier U)
    have h2 := Metric.infDist_nonneg (x := x) (s := B)
    have e1 : Metric.infDist x (frontier U) = 0 := by linarith
    have e2 : Metric.infDist x B = 0 := by linarith
    exact hcl (hFcl ((hdF0 x).1 e1)) ((hdB0 x).1 e2)
  -- the two branches
  let h : X → ℝ := fun x => 1 / 2 + Metric.infDist x (frontier U) /
    (2 * Metric.infDist x (frontier U) + Metric.infDist x A)
  let g : X → ℝ := fun x => 1 / 2 - Metric.infDist x (frontier U) /
    (2 * Metric.infDist x (frontier U) + Metric.infDist x B)
  have hcontH : Continuous h :=
    continuous_const.add ((Metric.continuous_infDist_pt _).div
      ((continuous_const.mul (Metric.continuous_infDist_pt _)).add (Metric.continuous_infDist_pt _))
      hden_A)
  have hcontG : Continuous g :=
    continuous_const.sub ((Metric.continuous_infDist_pt _).div
      ((continuous_const.mul (Metric.continuous_infDist_pt _)).add (Metric.continuous_infDist_pt _))
      hden_B)
  have hcontf : Continuous fun x => if x ∈ closure U then h x else g x := by
    refine Continuous.if (p := fun x => x ∈ closure U) ?_ hcontH hcontG
    intro a ha
    have ha' : a ∈ frontier U := by
      have := frontier_closure_subset ha
      simpa using this
    have h0 : Metric.infDist a (frontier U) = 0 := (hdF0 a).2 ha'
    simp only [h, g, h0, zero_div, add_zero]
    norm_num
  refine ⟨fun x => if x ∈ closure U then h x else g x, hcontf, ?_, ?_, ?_, ?_⟩
  · intro x
    by_cases hx : x ∈ closure U
    · simp only [hx, ite_true, h]
      obtain ⟨h1, h2⟩ := frac_mem_Icc (Metric.infDist_nonneg) (Metric.infDist_nonneg) (hden_A x)
      exact ⟨by linarith, by linarith⟩
    · simp only [hx, ite_false, g]
      obtain ⟨h1, h2⟩ := frac_mem_Icc (Metric.infDist_nonneg) (Metric.infDist_nonneg) (hden_B x)
      exact ⟨by linarith, by linarith⟩
  · intro x hxA
    have hxU : x ∈ closure U := subset_closure (hAU hxA)
    have hA0 : Metric.infDist x A = 0 := (hdA0 x).2 hxA
    have hF_ne : Metric.infDist x (frontier U) ≠ 0 := fun h0 => hFU x ((hdF0 x).1 h0) (hAU hxA)
    simp only [hxU, ite_true, h, hA0, add_zero]
    have : Metric.infDist x (frontier U) / (2 * Metric.infDist x (frontier U)) = 1 / 2 := by
      field_simp
    rw [this]
    norm_num
  · intro x hxB
    have hxnot : x ∉ closure U := fun hc => hcl hc hxB
    have hB0 : Metric.infDist x B = 0 := (hdB0 x).2 hxB
    have hF_ne : Metric.infDist x (frontier U) ≠ 0 := fun h0 =>
      hxnot (hFcl ((hdF0 x).1 h0))
    simp only [hxnot, ite_false, g, hB0, add_zero]
    have : Metric.infDist x (frontier U) / (2 * Metric.infDist x (frontier U)) = 1 / 2 := by
      field_simp
    rw [this]
    norm_num
  · intro x hx
    have hz : Metric.infDist x (frontier U) = 0 := by
      by_cases hxc : x ∈ closure U
      · simp only [hxc, ite_true, h] at hx
        have : Metric.infDist x (frontier U) / (2 * Metric.infDist x (frontier U) +
            Metric.infDist x A) = 0 := by linarith
        rcases div_eq_zero_iff.1 this with h1 | h1
        · exact h1
        · exact absurd h1 (hden_A x)
      · simp only [hxc, ite_false, g] at hx
        have : Metric.infDist x (frontier U) / (2 * Metric.infDist x (frontier U) +
            Metric.infDist x B) = 0 := by linarith
        rcases div_eq_zero_iff.1 this with h1 | h1
        · exact h1
        · exact absurd h1 (hden_B x)
    exact (hdF0 x).1 hz

/-- Helper: the case of empty frontier, where `U` is clopen and a `{0,1}`-valued indicator works. -/
private lemma exists_half_frontier_of_empty {X : Type} [TopologicalSpace X] {U A B : Set X}
    (hAU : A ⊆ U) (hcl : closure U ⊆ Bᶜ) (hF : frontier U = ∅) :
    ∃ f : X → ℝ, Continuous f ∧ (∀ x, f x ∈ Icc (0 : ℝ) 1) ∧ (∀ x ∈ A, f x = 1) ∧
      (∀ x ∈ B, f x = 0) ∧ (∀ x, f x = 1 / 2 → x ∈ frontier U) := by
  classical
  refine ⟨fun x => if x ∈ U then 1 else 0, ?_, ?_, ?_, ?_, ?_⟩
  · apply Continuous.if
    · intro a ha
      simp [hF] at ha
    · exact continuous_const
    · exact continuous_const
  · intro x
    by_cases hx : x ∈ U <;> simp [hx]
  · intro x hx
    simp [hAU hx]
  · intro x hx
    have : x ∉ U := fun h => hcl (subset_closure h) hx
    simp [this]
  · intro x hx
    exfalso
    by_cases hxU : x ∈ U
    · simp [hxU] at hx
    · simp [hxU] at hx

/-- Helper: the combined form of the function lemmas. -/
private lemma exists_half_frontier {X : Type} [MetricSpace X] {U A B : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hAne : A.Nonempty) (hBne : B.Nonempty)
    (hU : IsOpen U) (hAU : A ⊆ U) (hcl : closure U ⊆ Bᶜ) :
    ∃ f : X → ℝ, Continuous f ∧ (∀ x, f x ∈ Icc (0 : ℝ) 1) ∧ (∀ x ∈ A, f x = 1) ∧
      (∀ x ∈ B, f x = 0) ∧ (∀ x, f x = 1 / 2 → x ∈ frontier U) := by
  by_cases hFne : (frontier U).Nonempty
  · exact exists_half_frontier_of_nonempty hA hB hAne hBne hU hAU hcl hFne
  · exact exists_half_frontier_of_empty hAU hcl (Set.not_nonempty_iff_eq_empty.1 hFne)
/-- Helper: from `x < m + 1` in `WithTop ℤ` we get `x ≤ m`. -/
private lemma le_of_lt_coe_succ {x : WithTop ℤ} {m : ℕ} (h : x < (((m + 1 : ℕ) : ℤ) : WithTop ℤ)) :
    x ≤ ((m : ℤ) : WithTop ℤ) := by
  induction x using WithTop.recTopCoe with
  | top => simp at h
  | coe k =>
    rw [WithTop.coe_lt_coe] at h
    exact WithTop.coe_le_coe.2 (by push_cast at h; omega)

/-- Helper: `Ind X` is never below `-1`. -/
private lemma neg_one_le_Ind_aux' (X : Type) [TopologicalSpace X] :
    ((-1 : ℤ) : WithTop ℤ) ≤ Ind X := by
  classical
  unfold Ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by have := Nat.zero_le (Nat.find h); omega)
  · exact le_top

/-- Helper: a nonempty space has `0 ≤ Ind X`. -/
private lemma zero_le_Ind_of_nonempty (X : Type) [TopologicalSpace X] [Nonempty X] :
    ((0 : ℤ) : WithTop ℤ) ≤ Ind X := by
  have h1 := neg_one_le_Ind_aux' X
  have hne : Ind X ≠ ((-1 : ℤ) : WithTop ℤ) := fun h =>
    (not_isEmpty_of_nonempty X) ((Ind_eq_neg_one_iff X).1 h)
  generalize Ind X = w at h1 hne ⊢
  induction w using WithTop.recTopCoe with
  | top => exact le_top
  | coe k =>
    have hk : (-1 : ℤ) ≤ k := WithTop.coe_le_coe.1 h1
    have hk' : k ≠ -1 := fun e => hne (by rw [e])
    exact WithTop.coe_le_coe.2 (by omega)

/-- Helper (lower bound for 7.3.19): `m + 1 ≤ Ind I^(m+1)`, by Corollary 7.3.12 and the
Brouwer fixed-point theorem 7.3.18. -/
private theorem cube_succ_le_Ind (m : ℕ) :
    (((m + 1 : ℕ) : ℤ) : WithTop ℤ) ≤ Ind (Fin (m + 1) → unitInterval) := by
  by_contra hlt
  rw [not_le] at hlt
  have hdim := le_of_lt_coe_succ hlt
  have hM : IsMetrizable (Fin (m + 1) → unitInterval) :=
    isMetrizable_iff_metrizableSpace.2 inferInstance
  have hA : ∀ i : Fin (m + 1), IsClosed {x : Fin (m + 1) → unitInterval | x i = 0} :=
    fun i => isClosed_eq (continuous_apply i) continuous_const
  have hB : ∀ i : Fin (m + 1), IsClosed {x : Fin (m + 1) → unitInterval | x i = 1} :=
    fun i => isClosed_eq (continuous_apply i) continuous_const
  have hAB : ∀ i : Fin (m + 1),
      Disjoint {x : Fin (m + 1) → unitInterval | x i = 0} {x | x i = 1} := by
    intro i
    rw [Set.disjoint_left]
    intro x h0 h1
    simp only [Set.mem_ofPred_eq] at h0 h1
    rw [h0] at h1
    exact absurd h1 (by simp)
  obtain ⟨U, hUo, hUp, hfr⟩ :=
    exists_isOpen_seq_subset_closure_subset_compl_iInter_frontier_eq_empty hM m hdim
      (fun i => {x | x i = 0}) (fun i => {x | x i = 1}) hA hB hAB
  have hhalf : ∀ i, ∃ f : (Fin (m + 1) → unitInterval) → ℝ, Continuous f ∧
      (∀ x, f x ∈ Icc (0 : ℝ) 1) ∧ (∀ x ∈ {x : Fin (m + 1) → unitInterval | x i = 0}, f x = 1) ∧
      (∀ x ∈ {x : Fin (m + 1) → unitInterval | x i = 1}, f x = 0) ∧
      (∀ x, f x = 1 / 2 → x ∈ frontier (U i)) := by
    intro i
    exact exists_half_frontier (hA i) (hB i) ⟨fun _ => 0, rfl⟩ ⟨fun _ => 1, rfl⟩ (hUo i)
      (hUp i).1 (hUp i).2.2
  choose f hf0 hf01 hfA hfB hff using hhalf
  have hpos : ∀ x : Fin (m + 1) → unitInterval,
      0 < ‖(fun j => f j x - 1 / 2 : Fin (m + 1) → ℝ)‖ := by
    intro x
    have hex : ∃ i, x ∉ frontier (U i) := by
      by_contra hcon
      exact (Set.eq_empty_iff_forall_notMem.1 hfr) x
        (Set.mem_iInter.2 fun i => by_contra fun h => hcon ⟨i, h⟩)
    obtain ⟨i, hi⟩ := hex
    have hne : f i x - 1 / 2 ≠ 0 := by
      intro h0
      exact hi (hff i x (by linarith))
    have h1 : ‖f i x - 1 / 2‖ ≤ ‖(fun j => f j x - 1 / 2 : Fin (m + 1) → ℝ)‖ :=
      norm_le_pi_norm (fun j => f j x - 1 / 2 : Fin (m + 1) → ℝ) i
    have h2 : 0 < ‖f i x - 1 / 2‖ := norm_pos_iff.2 hne
    linarith
  let v : (Fin (m + 1) → unitInterval) → Fin (m + 1) → ℝ := fun x i =>
    1 / 2 + (f i x - 1 / 2) / (2 * ‖(fun j => f j x - 1 / 2 : Fin (m + 1) → ℝ)‖)
  have hmem : ∀ x i, v x i ∈ Icc (0 : ℝ) 1 := by
    intro x i
    have hc2 : (0 : ℝ) < 2 * ‖(fun j => f j x - 1 / 2 : Fin (m + 1) → ℝ)‖ := by
      have := hpos x
      linarith
    have hle : |f i x - 1 / 2| ≤ ‖(fun j => f j x - 1 / 2 : Fin (m + 1) → ℝ)‖ := by
      have := norm_le_pi_norm (fun j => f j x - 1 / 2 : Fin (m + 1) → ℝ) i
      rwa [Real.norm_eq_abs] at this
    have habs := abs_le.1 hle
    have q1 : (f i x - 1 / 2) / (2 * ‖(fun j => f j x - 1 / 2 : Fin (m + 1) → ℝ)‖) ≤ 1 / 2 := by
      rw [div_le_iff₀ hc2]
      linarith [habs.2]
    have q2 : -(1 / 2) ≤ (f i x - 1 / 2) / (2 * ‖(fun j => f j x - 1 / 2 : Fin (m + 1) → ℝ)‖) := by
      rw [le_div_iff₀ hc2]
      linarith [habs.1]
    simp only [v, Set.mem_Icc]
    constructor <;> linarith
  have hnormc : Continuous fun x : Fin (m + 1) → unitInterval =>
      ‖(fun j => f j x - 1 / 2 : Fin (m + 1) → ℝ)‖ :=
    continuous_norm.comp (continuous_pi fun j => (hf0 j).sub continuous_const)
  have hvc : Continuous v := continuous_pi fun i =>
    continuous_const.add (((hf0 i).sub continuous_const).div (continuous_const.mul hnormc)
      (fun x => (mul_pos two_pos (hpos x)).ne'))
  let G : (Fin (m + 1) → unitInterval) → (Fin (m + 1) → unitInterval) :=
    fun x i => ⟨v x i, hmem x i⟩
  have hG : Continuous G := continuous_pi fun i =>
    Continuous.subtype_mk ((continuous_apply i).comp hvc) (fun x => hmem x i)
  obtain ⟨x, hx⟩ := exists_fixedPoint_of_continuous_unitCube (m + 1) G hG
  have hxv : ∀ i, v x i = (x i : ℝ) := fun i => congrArg Subtype.val (congrFun hx i)
  obtain ⟨j, -, hj⟩ :=
    Finset.exists_max_image Finset.univ (fun k => |f k x - 1 / 2|) Finset.univ_nonempty
  have hnorm_eq : ‖(fun k => f k x - 1 / 2 : Fin (m + 1) → ℝ)‖ = |f j x - 1 / 2| := by
    apply le_antisymm
    · rw [pi_norm_le_iff_of_nonneg (abs_nonneg _)]
      intro i
      rw [Real.norm_eq_abs]
      exact hj i (Finset.mem_univ _)
    · have := norm_le_pi_norm (fun k => f k x - 1 / 2 : Fin (m + 1) → ℝ) j
      rwa [Real.norm_eq_abs] at this
  have hwpos : 0 < |f j x - 1 / 2| := by
    rw [← hnorm_eq]
    exact hpos x
  have hw : f j x - 1 / 2 ≠ 0 := fun h0 => by
    rw [h0, abs_zero] at hwpos
    exact lt_irrefl _ hwpos
  have e : 1 / 2 + (f j x - 1 / 2) / (2 * |f j x - 1 / 2|) = (x j : ℝ) := by
    rw [← hnorm_eq]
    exact hxv j
  rcases le_total 0 (f j x - 1 / 2) with hsgn | hsgn
  · rw [abs_of_nonneg hsgn] at e
    have key : (f j x - 1 / 2) / (2 * (f j x - 1 / 2)) = 1 / 2 := by
      rw [div_eq_iff (mul_ne_zero two_ne_zero hw)]
      ring
    rw [key] at e
    have hxj : x j = 1 := Subtype.ext (by rw [show ((1 : unitInterval) : ℝ) = 1 from by simp]; linarith)
    have h0 : f j x = 0 := hfB j x (by simp [hxj])
    linarith
  · rw [abs_of_nonpos hsgn] at e
    have key : (f j x - 1 / 2) / (2 * -(f j x - 1 / 2)) = -(1 / 2) := by
      rw [div_eq_iff (mul_ne_zero two_ne_zero (neg_ne_zero.2 hw))]
      ring
    rw [key] at e
    have hxj : x j = 0 := Subtype.ext (by rw [show ((0 : unitInterval) : ℝ) = 0 from by simp]; linarith)
    have h1 : f j x = 1 := hfA j x (by simp [hxj])
    linarith

/-- Helper (lower bound for the cube, used in 7.3.20): `n ≤ Ind Iⁿ` for every natural `n`. -/
private theorem le_Ind_unitCube (n : ℕ) : ((n : ℤ) : WithTop ℤ) ≤ Ind (Fin n → unitInterval) := by
  cases n with
  | zero => simpa using zero_le_Ind_of_nonempty (Fin 0 → unitInterval)
  | succ m => exact cube_succ_le_Ind m
/-- Helper: the coordinates `(2xⱼ - 1)/(n+1)` of a point of the cube (the first `n` coordinates of the
stereographic-type embedding of `Iⁿ` into `Sⁿ`). -/
private noncomputable def sphereY {n : ℕ} (x : Fin n → unitInterval) (j : Fin n) : ℝ :=
  (2 * ((x j : unitInterval) : ℝ) - 1) / ((n : ℝ) + 1)

/-- Helper: the squares of the coordinates `sphereY` add up to at most `1`. -/
private lemma sphereY_sum_sq_le {n : ℕ} (x : Fin n → unitInterval) :
    ∑ j, (sphereY x j) ^ 2 ≤ 1 := by
  have hterm : ∀ j, (sphereY x j) ^ 2 ≤ 1 / ((n : ℝ) + 1) ^ 2 := by
    intro j
    have h0 : (0 : ℝ) ≤ ((x j : unitInterval) : ℝ) := (x j).2.1
    have h1 : ((x j : unitInterval) : ℝ) ≤ 1 := (x j).2.2
    unfold sphereY
    rw [div_pow]
    apply div_le_div_of_nonneg_right _ (by positivity)
    nlinarith
  calc ∑ j, (sphereY x j) ^ 2 ≤ ∑ _j : Fin n, 1 / ((n : ℝ) + 1) ^ 2 :=
        Finset.sum_le_sum fun j _ => hterm j
    _ = (n : ℝ) * (1 / ((n : ℝ) + 1) ^ 2) := by simp [Finset.sum_const, nsmul_eq_mul]
    _ ≤ 1 := by
      rw [mul_one_div, div_le_one (by positivity)]
      nlinarith

/-- Helper: the map `Iⁿ → ℝ^(n+1)` given by the coordinates `sphereY` and the last coordinate
`√(1 - ∑ yⱼ²)`. -/
private noncomputable def sphereMap (n : ℕ) (x : Fin n → unitInterval) : Fin (n + 1) → ℝ :=
  Fin.snoc (α := fun _ => ℝ) (sphereY x) (Real.sqrt (1 - ∑ j, (sphereY x j) ^ 2))

/-- Helper: `sphereMap` lands in the unit sphere. -/
private lemma sphereMap_mem (n : ℕ) (x : Fin n → unitInterval) : sphereMap n x ∈ unitSphere n := by
  show ∑ i, (sphereMap n x i) ^ 2 = 1
  have hnn : 0 ≤ 1 - ∑ j, (sphereY x j) ^ 2 := by linarith [sphereY_sum_sq_le x]
  rw [Fin.sum_univ_castSucc]
  simp only [sphereMap, Fin.snoc_castSucc, Fin.snoc_last]
  rw [Real.sq_sqrt hnn]
  ring

/-- Helper: continuity of the coordinates `sphereY`. -/
private lemma continuous_sphereY {n : ℕ} (j : Fin n) :
    Continuous fun x : Fin n → unitInterval => sphereY x j := by
  unfold sphereY
  exact ((continuous_const.mul (continuous_subtype_val.comp (continuous_apply j))).sub
    continuous_const).div_const _

/-- Helper: continuity of the sum of squares of the coordinates. -/
private lemma continuous_sphere_sum {n : ℕ} :
    Continuous fun x : Fin n → unitInterval => ∑ j, (sphereY x j) ^ 2 :=
  continuous_finsetSum Finset.univ fun j _ => (continuous_sphereY j).pow 2

/-- Helper: continuity of `sphereMap`. -/
private lemma continuous_sphereMap (n : ℕ) : Continuous (sphereMap n) := by
  refine continuous_pi fun k => ?_
  induction k using Fin.lastCases with
  | last =>
    simp only [sphereMap, Fin.snoc_last]
    exact Real.continuous_sqrt.comp (continuous_const.sub
      continuous_sphere_sum)
  | cast j =>
    simp only [sphereMap, Fin.snoc_castSucc]
    exact continuous_sphereY j

/-- Helper: `sphereMap` is injective. -/
private lemma sphereMap_injective (n : ℕ) : Function.Injective (sphereMap n) := by
  intro x x' h
  funext j
  apply Subtype.ext
  have h1 : sphereY x j = sphereY x' j := by
    have := congrFun h (Fin.castSucc j)
    simpa [sphereMap, Fin.snoc_castSucc] using this
  unfold sphereY at h1
  have hpos : ((n : ℝ) + 1) ≠ 0 := by positivity
  have := (div_left_inj₀ hpos).1 h1
  linarith

/-- Helper (lower bound for 7.3.20 on spheres): `n ≤ Ind Sⁿ`, since `Iⁿ` embeds as a closed subspace of
`Sⁿ` and `Ind` is monotone on closed subspaces of normal spaces. -/
private theorem le_Ind_unitSphere (n : ℕ) : ((n : ℤ) : WithTop ℤ) ≤ Ind ↥(unitSphere n) := by
  let e : (Fin n → unitInterval) → ↥(unitSphere n) := fun x => ⟨sphereMap n x, sphereMap_mem n x⟩
  have hcont : Continuous e := Continuous.subtype_mk (continuous_sphereMap n) _
  have hinj : Function.Injective e := fun x x' h => sphereMap_injective n (congrArg Subtype.val h)
  have hce : IsClosedEmbedding e := hcont.isClosedEmbedding hinj
  have hcl : IsClosed (Set.range e) := hce.isClosed_range
  have hN : IsNormalSpace ↥(unitSphere n) := isNormalSpace_iff_t4Space.2 inferInstance
  have h1 : Ind (Fin n → unitInterval) = Ind ↥(Set.range e) :=
    Ind_eq_of_homeomorphic (homeomorphic_iff_nonempty.2 ⟨hce.isEmbedding.toHomeomorph⟩)
  have h2 : Ind ↥(Set.range e) ≤ Ind ↥(unitSphere n) := Ind_closed_subspace_le hN _ hcl
  calc ((n : ℤ) : WithTop ℤ) ≤ Ind (Fin n → unitInterval) := le_Ind_unitCube n
    _ = Ind ↥(Set.range e) := h1
    _ ≤ Ind ↥(unitSphere n) := h2

/-- Helper: `ind`, `Ind` and `dim` agree on separable metrizable spaces (7.3.3). -/
private lemma ind_Ind_dim_eq_aux (X : Type) [TopologicalSpace X]
    [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.SeparableSpace X] :
    ind X = Ind X ∧ Ind X = dim X := by
  have hM : IsMetrizable X := isMetrizable_iff_metrizableSpace.2 inferInstance
  have hS : Separable X := separable_iff.2 inferInstance
  exact ind_eq_Ind_eq_dim_of_separable_metrizable hM hS

/-- Helper: `Ind Sⁿ = n`, from 7.3.13 and the lower bound above. -/
private theorem Ind_unitSphere_eq_aux (n : ℕ) : Ind ↥(unitSphere n) = ((n : ℤ) : WithTop ℤ) :=
  le_antisymm (Ind_unitSphere_le n) (le_Ind_unitSphere n)

/-- Helper: `Ind Iⁿ = n`, from 7.3.13 and the lower bound above. -/
private theorem Ind_unitCube_eq_aux (n : ℕ) : Ind (Fin n → unitInterval) = ((n : ℤ) : WithTop ℤ) :=
  le_antisymm (Ind_unitCube_le n) (le_Ind_unitCube n)

/-- Engelking 7.3.20. For every natural number `n`, the small inductive dimension of the sphere `Sⁿ` is `n`. -/
theorem ind_unitSphere_eq (n : ℕ) : ind ↥(unitSphere n) = ((n : ℤ) : WithTop ℤ) :=
  (ind_Ind_dim_eq_aux ↥(unitSphere n)).1.trans (Ind_unitSphere_eq_aux n)

/-- Engelking 7.3.20. For every natural number `n`, the Brouwer-Čech dimension of the sphere `Sⁿ` is `n`. -/
theorem Ind_unitSphere_eq (n : ℕ) : Ind ↥(unitSphere n) = ((n : ℤ) : WithTop ℤ) :=
  Ind_unitSphere_eq_aux n

/-- Engelking 7.3.20. For every natural number `n`, the covering dimension of the sphere `Sⁿ` is `n`. -/
theorem dim_unitSphere_eq (n : ℕ) : dim ↥(unitSphere n) = ((n : ℤ) : WithTop ℤ) :=
  (ind_Ind_dim_eq_aux ↥(unitSphere n)).2.symm.trans (Ind_unitSphere_eq_aux n)

/-- Engelking 7.3.20. For every natural number `n`, the small inductive dimension of the cube `Iⁿ` is `n`. -/
theorem ind_unitCube_eq (n : ℕ) :
    ind (Fin n → unitInterval) = ((n : ℤ) : WithTop ℤ) :=
  (ind_Ind_dim_eq_aux (Fin n → unitInterval)).1.trans (Ind_unitCube_eq_aux n)

/-- Engelking 7.3.20. For every natural number `n`, the Brouwer-Čech dimension of the cube `Iⁿ` is `n`. -/
theorem Ind_unitCube_eq (n : ℕ) :
    Ind (Fin n → unitInterval) = ((n : ℤ) : WithTop ℤ) :=
  Ind_unitCube_eq_aux n

/-- Engelking 7.3.20. For every natural number `n`, the covering dimension of the cube `Iⁿ` is `n`. -/
theorem dim_unitCube_eq (n : ℕ) :
    dim (Fin n → unitInterval) = ((n : ℤ) : WithTop ℤ) :=
  (ind_Ind_dim_eq_aux (Fin n → unitInterval)).2.symm.trans (Ind_unitCube_eq_aux n)

end Engelking
