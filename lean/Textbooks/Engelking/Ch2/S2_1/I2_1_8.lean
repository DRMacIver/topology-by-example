import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_4.I1_4_7
import Engelking.Ch2.S2_1.I2_1_5
open Set Topology Filter
namespace Engelking

universe u

/-- Book's remark (1), (2): a real function `f0` on a closed `M`, bounded by `c`, is
approximated on `M` to within `2c/3` by a continuous `g` on `X` bounded by `c/3`. -/
private theorem tietze_step_aux {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    {M : Set X} (hM : IsClosed M) {c : ℝ} (hc : 0 < c) (f0 : M → ℝ) (hf0 : Continuous f0)
    (hb : ∀ m, |f0 m| ≤ c) :
    ∃ g : X → ℝ, Continuous g ∧ (∀ x, |g x| ≤ c / 3) ∧ ∀ m : M, |f0 m - g m| ≤ 2 * c / 3 := by
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  -- The two pieces of `M` where `f0` is far from `0`, closed in `X` since `M` is closed.
  set A : Set X := Subtype.val '' (f0 ⁻¹' Set.Iic (-(c / 3))) with hA_def
  set B : Set X := Subtype.val '' (f0 ⁻¹' Set.Ici (c / 3)) with hB_def
  have hAc : IsClosed A := hM.isClosedEmbedding_subtypeVal.isClosedMap _ (isClosed_Iic.preimage hf0)
  have hBc : IsClosed B := hM.isClosedEmbedding_subtypeVal.isClosedMap _ (isClosed_Ici.preimage hf0)
  have hdisj : Disjoint A B := by
    rw [Set.disjoint_left]
    rintro x ⟨m1, hm1, rfl⟩ ⟨m2, hm2, h⟩
    have : m2 = m1 := Subtype.ext h
    subst this
    simp only [Set.mem_preimage, Set.mem_Iic, Set.mem_Ici] at hm1 hm2
    linarith
  -- Urysohn's function separating `A` (value `0`) from `B` (value `1`).
  obtain ⟨k, hk0, hk1, hkI⟩ := exists_continuous_zero_one_of_isClosed hAc hBc hdisj
  have hAmem : ∀ m : M, f0 m ≤ -(c / 3) → k m = 0 := fun m hm => hk0 ⟨m, hm, rfl⟩
  have hBmem : ∀ m : M, c / 3 ≤ f0 m → k m = 1 := fun m hm => hk1 ⟨m, hm, rfl⟩
  have hgb : ∀ x, |2 * c / 3 * (k x - 1 / 2)| ≤ c / 3 := by
    intro x
    obtain ⟨h0, h1⟩ := hkI x
    rw [abs_le]
    constructor <;> nlinarith
  refine ⟨fun x => 2 * c / 3 * (k x - 1 / 2), ?_, fun x => hgb x, fun m => ?_⟩
  · exact continuous_const.mul (k.continuous.sub continuous_const)
  · have hb' := abs_le.1 (hb m)
    rcases le_or_gt (f0 m) (-(c / 3)) with h | h
    · have hkm := hAmem m h
      show |f0 m - 2 * c / 3 * (k m - 1 / 2)| ≤ 2 * c / 3
      rw [hkm, abs_le]
      constructor <;> linarith [hb'.1, hb'.2]
    · rcases le_or_gt (c / 3) (f0 m) with h' | h'
      · have hkm := hBmem m h'
        show |f0 m - 2 * c / 3 * (k m - 1 / 2)| ≤ 2 * c / 3
        rw [hkm, abs_le]
        constructor <;> linarith [hb'.1, hb'.2]
      · have hg := abs_le.1 (hgb m)
        show |f0 m - 2 * c / 3 * (k m - 1 / 2)| ≤ 2 * c / 3
        rw [abs_le]
        constructor <;> linarith [hg.1, hg.2]

/-- Book's sequence argument: a real function `f` on a closed `M` with `|f| ≤ 1` has a
continuous extension `F` over `X` with `|F| ≤ 1`. -/
private theorem tietze_bounded_aux {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    {M : Set X} (hM : IsClosed M) (f : M → ℝ) (hf : Continuous f) (hb : ∀ m, |f m| ≤ 1) :
    ∃ F : X → ℝ, Continuous F ∧ (∀ x, |F x| ≤ 1) ∧ ∀ m : M, F m = f m := by
  classical
  -- One step of the book's induction: correct the current partial sum `S` at level `n`.
  have step : ∀ (n : ℕ) (S : X → ℝ), Continuous S → (∀ m : M, |f m - S m| ≤ (2 / 3 : ℝ) ^ n) →
      ∃ g : X → ℝ, Continuous g ∧ (∀ x, |g x| ≤ (1 / 3 : ℝ) * (2 / 3) ^ n) ∧
        ∀ m : M, |f m - (S m + g m)| ≤ (2 / 3 : ℝ) ^ (n + 1) := by
    intro n S hS hD
    obtain ⟨g, hg, hgb, hgm⟩ := tietze_step_aux hX hM (c := (2 / 3 : ℝ) ^ n) (by positivity)
      (fun m => f m - S m) (hf.sub (hS.comp continuous_subtype_val)) hD
    refine ⟨g, hg, fun x => ?_, fun m => ?_⟩
    · linarith [hgb x]
    · have e : 2 * (2 / 3 : ℝ) ^ n / 3 = (2 / 3 : ℝ) ^ (n + 1) := by
        rw [pow_succ]; ring
      rw [show f m - (S m + g m) = (f m - S m) - g m by ring]
      exact le_of_le_of_eq (hgm m) e
  -- Choose the correction step (only meaningful when its hypotheses hold).
  obtain ⟨nxt, hnxt⟩ : ∃ nxt : ℕ → (X → ℝ) → (X → ℝ),
      ∀ (n : ℕ) (S : X → ℝ) (h : Continuous S ∧ ∀ m : M, |f m - S m| ≤ (2 / 3 : ℝ) ^ n),
        nxt n S = Classical.choose (step n S h.1 h.2) :=
    ⟨fun n S => if h : Continuous S ∧ ∀ m : M, |f m - S m| ≤ (2 / 3 : ℝ) ^ n then
        Classical.choose (step n S h.1 h.2) else 0,
      fun n S h => by
        dsimp only
        split_ifs
        rfl⟩
  have nxt_spec : ∀ (n : ℕ) (S : X → ℝ), Continuous S →
      (∀ m : M, |f m - S m| ≤ (2 / 3 : ℝ) ^ n) →
      Continuous (nxt n S) ∧ (∀ x, |nxt n S x| ≤ (1 / 3 : ℝ) * (2 / 3) ^ n) ∧
        ∀ m : M, |f m - (S m + nxt n S m)| ≤ (2 / 3 : ℝ) ^ (n + 1) := by
    intro n S hS hD
    rw [hnxt n S ⟨hS, hD⟩]
    exact Classical.choose_spec (step n S hS hD)
  -- The partial sums `P n`, defined by recursion.
  obtain ⟨P, hP0, hPs⟩ : ∃ P : ℕ → X → ℝ, P 0 = 0 ∧ ∀ n, P (n + 1) = P n + nxt n (P n) :=
    ⟨fun n => Nat.rec (motive := fun _ => X → ℝ) 0 (fun k S => S + nxt k S) n, rfl, fun n => rfl⟩
  have hPD : ∀ n, Continuous (P n) ∧ ∀ m : M, |f m - P n m| ≤ (2 / 3 : ℝ) ^ n := by
    intro n
    induction n with
    | zero =>
      rw [hP0]
      refine ⟨continuous_const, fun m => ?_⟩
      simpa using hb m
    | succ n ih =>
      obtain ⟨h1, h2, h3⟩ := nxt_spec n (P n) ih.1 ih.2
      rw [hPs n]
      exact ⟨ih.1.add h1, fun m => by simpa only [Pi.add_apply] using h3 m⟩
  have hGb : ∀ n x, |nxt n (P n) x| ≤ (1 / 3 : ℝ) * (2 / 3) ^ n := fun n =>
    (nxt_spec n (P n) (hPD n).1 (hPD n).2).2.1
  have hu : Summable (fun n : ℕ => (1 / 3 : ℝ) * (2 / 3) ^ n) :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left (1 / 3)
  have hsx : ∀ x, Summable (fun n => nxt n (P n) x) := fun x =>
    Summable.of_norm_bounded hu (fun n => by rw [Real.norm_eq_abs]; exact hGb n x)
  have hFc : Continuous (fun x => ∑' n, nxt n (P n) x) :=
    continuous_tsum (fun n => (nxt_spec n (P n) (hPD n).1 (hPD n).2).1) hu
      (fun n x => by rw [Real.norm_eq_abs]; exact hGb n x)
  have hFb : ∀ x, |∑' n, nxt n (P n) x| ≤ 1 := by
    intro x
    have hsn : Summable (fun n => ‖nxt n (P n) x‖) :=
      Summable.of_nonneg_of_le (fun n => norm_nonneg _)
        (fun n => by rw [Real.norm_eq_abs]; exact hGb n x) hu
    have h1 := norm_tsum_le_tsum_norm hsn
    have h2 : ∑' n, ‖nxt n (P n) x‖ ≤ ∑' n : ℕ, (1 / 3 : ℝ) * (2 / 3) ^ n :=
      Summable.tsum_le_tsum (fun n => by rw [Real.norm_eq_abs]; exact hGb n x) hsn hu
    have h3 : ∑' n : ℕ, (1 / 3 : ℝ) * (2 / 3) ^ n = 1 := by
      rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
      norm_num
    rw [← Real.norm_eq_abs]
    linarith
  refine ⟨fun x => ∑' n, nxt n (P n) x, hFc, hFb, fun m => ?_⟩
  show ∑' n, nxt n (P n) m = f m
  have hPsum : ∀ n, P n m = ∑ i ∈ Finset.range n, nxt i (P i) m := by
    intro n
    induction n with
    | zero => simp [hP0]
    | succ n ih => rw [hPs n, Pi.add_apply, ih, Finset.sum_range_succ]
  have hlim1 : Filter.Tendsto (fun n => P n m) atTop (nhds (∑' n, nxt n (P n) m)) := by
    have e : (fun n => P n m) = fun n => ∑ i ∈ Finset.range n, nxt i (P i) m :=
      funext hPsum
    rw [e]
    exact (hsx m).hasSum.tendsto_sum_nat
  have hlim2 : Filter.Tendsto (fun n => P n m) atTop (nhds (f m)) := by
    have h0 : Filter.Tendsto (fun n => f m - P n m) atTop (nhds 0) :=
      squeeze_zero_norm
        (fun n : ℕ => show ‖f m - P n m‖ ≤ (2 / 3 : ℝ) ^ n by
          rw [Real.norm_eq_abs]; exact (hPD n).2 m)
        (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num))
    have h1 := (tendsto_const_nhds (x := f m)).sub h0
    simpa using h1
  exact tendsto_nhds_unique hlim1 hlim2

/-- Key algebraic identity: undoing the squash `t ↦ t / (1 + |t|)` followed by the inverse
`s ↦ s / (1 - |s|)` on `(-1, 1)`. -/
private theorem squash_unsquash_real (t : ℝ) :
    t / (1 + |t|) / (1 - |t / (1 + |t|)|) = t := by
  have ha : (0 : ℝ) < 1 + |t| := by positivity
  have h2 : 1 - |t / (1 + |t|)| = 1 / (1 + |t|) := by
    rw [abs_div, abs_of_pos ha]
    field_simp
    ring
  rw [h2]
  field_simp

/-- Engelking 2.1.8 (Tietze-Urysohn, interval case). Let `X` be a normal space and `M` a closed
subspace of `X`. Every continuous map from `M` to the unit interval `I` is continuously
extendable over `X`. -/
theorem isContinuouslyExtendable_unitInterval_of_isClosed
    {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) {M : Set X} (hM : IsClosed M)
    (f : M → unitInterval) (hf : Continuous f) :
    IsContinuouslyExtendable M f := by
  -- Rescale the values of `f` from `[0, 1]` to `[-1, 1]`.
  have hcont : Continuous (fun m : M => 2 * ((f m : unitInterval) : ℝ) - 1) :=
    (continuous_const.mul (continuous_subtype_val.comp hf)).sub continuous_const
  obtain ⟨F, hFc, hFb, hFm⟩ := tietze_bounded_aux hX hM
    (fun m : M => 2 * ((f m : unitInterval) : ℝ) - 1) hcont (fun m => by
      have h := Set.mem_Icc.1 (f m).2
      rw [abs_le]
      constructor <;> linarith [h.1, h.2])
  have hmem : ∀ x, (F x + 1) / 2 ∈ Set.Icc (0 : ℝ) 1 := fun x =>
    Set.mem_Icc.2 ⟨by linarith [(abs_le.1 (hFb x)).1], by linarith [(abs_le.1 (hFb x)).2]⟩
  unfold IsContinuouslyExtendable
  refine ⟨fun x => ⟨(F x + 1) / 2, hmem x⟩, ?_, ?_⟩
  · exact ((hFc.add continuous_const).div_const 2).subtype_mk hmem
  · funext m
    apply Subtype.ext
    simp only [Set.domRestrict_apply]
    have h : F m = 2 * ((f m : unitInterval) : ℝ) - 1 := hFm m
    show (F m + 1) / 2 = ((f m : unitInterval) : ℝ)
    rw [h]
    ring

/-- Engelking 2.1.8 (Tietze-Urysohn, real case). Let `X` be a normal space and `M` a closed
subspace of `X`. Every continuous real-valued map on `M` is continuously extendable over `X`. -/
theorem isContinuouslyExtendable_real_of_isClosed
    {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) {M : Set X} (hM : IsClosed M)
    (f : M → ℝ) (hf : Continuous f) :
    IsContinuouslyExtendable M f := by
  classical
  -- Squash `ℝ` into the open interval `(-1, 1)` by `t ↦ t / (1 + |t|)`.
  have hsq : Continuous (fun m : M => f m / (1 + |f m|)) :=
    hf.div (continuous_const.add hf.abs) (fun m => by positivity)
  have hsqb : ∀ m : M, |f m / (1 + |f m|)| < 1 := by
    intro m
    rw [abs_div, abs_of_pos (by positivity : (0 : ℝ) < 1 + |f m|), div_lt_one (by positivity)]
    linarith [abs_nonneg (f m)]
  -- Extend the squashed map to `X` with values in `[-1, 1]`, by the bounded case.
  obtain ⟨F1, hF1c, hF1b, hF1m⟩ := tietze_bounded_aux hX hM
    (fun m : M => f m / (1 + |f m|)) hsq (fun m => (hsqb m).le)
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  -- The set where the extension reaches `±1` is closed and misses `M`.
  have hLc : IsClosed ({x : X | F1 x = 1} ∪ {x : X | F1 x = -1}) :=
    (isClosed_eq hF1c continuous_const).union (isClosed_eq hF1c continuous_const)
  have hdisj : Disjoint ({x : X | F1 x = 1} ∪ {x : X | F1 x = -1}) M := by
    rw [Set.disjoint_left]
    intro x hxL hxM
    have hlt : |F1 x| < 1 := by
      have h1 : F1 x = f ⟨x, hxM⟩ / (1 + |f ⟨x, hxM⟩|) := hF1m ⟨x, hxM⟩
      rw [h1]
      exact hsqb ⟨x, hxM⟩
    rcases hxL with h | h
    · have h' : F1 x = 1 := h
      rw [h', abs_one] at hlt
      exact lt_irrefl _ hlt
    · have h' : F1 x = -1 := h
      rw [h', abs_neg, abs_one] at hlt
      exact lt_irrefl _ hlt
  -- Urysohn's function: `0` on the `±1`-set, `1` on `M`.
  obtain ⟨k, hk0, hk1, hkI⟩ := exists_continuous_zero_one_of_isClosed hLc hM hdisj
  have hkL : ∀ x ∈ ({x : X | F1 x = 1} ∪ {x : X | F1 x = -1} : Set X), k x = 0 :=
    fun x hx => hk0 hx
  have hkM : ∀ m : M, k m = 1 := fun m => hk1 m.2
  -- Multiply by `k`: the product stays strictly inside `(-1, 1)`.
  have hF2c : Continuous (fun x => F1 x * k x) := hF1c.mul k.continuous
  have hF2b : ∀ x, |F1 x * k x| < 1 := by
    intro x
    obtain ⟨h0, h1⟩ := hkI x
    by_cases hx : x ∈ ({x : X | F1 x = 1} ∪ {x : X | F1 x = -1} : Set X)
    · rw [hkL x hx, mul_zero, abs_zero]
      exact one_pos
    · have hne1 : F1 x ≠ 1 := fun h => hx (Or.inl h)
      have hne2 : F1 x ≠ -1 := fun h => hx (Or.inr h)
      have hlt : |F1 x| < 1 :=
        lt_of_le_of_ne (hF1b x) (fun h => ((abs_eq zero_le_one).1 h).elim hne1 hne2)
      rw [abs_mul, abs_of_nonneg h0]
      nlinarith [abs_nonneg (F1 x)]
  -- Transfer back by the inverse of the squash.
  unfold IsContinuouslyExtendable
  refine ⟨fun x => (F1 x * k x) / (1 - |F1 x * k x|), ?_, ?_⟩
  · exact hF2c.div (continuous_const.sub hF2c.abs) (fun x => (sub_pos.2 (hF2b x)).ne')
  · funext m
    simp only [Set.domRestrict_apply]
    rw [hkM m, mul_one, hF1m m]
    exact squash_unsquash_real (f m)

end Engelking
