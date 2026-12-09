/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.Obs1
public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.Mechanical
public import Mathlib.Data.ZMod.Units
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Observables on the punctured fibre, part 2: phases, bits and the observable

For an odd prime `p`, the classes of `(ℤ / p)ˣ` modulo `± 1` form a finite group `Q1 p`, in which
the class of `2` has order `cOrd p`; since `2 ^ cOrd p ≡ ± 1 (mod p)`, we have
`p ≤ 2 ^ cOrd p + 1` (`le_two_pow_cOrd_add_one`). Choosing a base point in each coset of the
powers of `2`, the phase `phase p j ∈ [0, cOrd p)` of an index `j` prime to `p` is the exponent of
`2` taking the base point to the class of `j`; doubling `j` up to sign advances the phase by one
modulo `cOrd p` (`phase_next`).

With `α = √2 - 1` (irrational) and `a = ⌊α c⌋`, the bit of a point of `E'` is, on `R⁺`, the jump
of `⌊φ a / c⌋` at its phase `φ` for the witness prime, and on `R⁻` the jump of `⌊d α⌋` at its depth
`d`. The observable `obs : E' → Base × Bool` records the renormalised thread (or `e` on `R⁻`) and
the bit; it is continuous (`continuous_obs`). Along an orbit in `R⁺` the bits form a mechanical
word of slope `a / c` and the renormalised threads form an orbit of the base map
(`obs_iterate_of_not_isRm`); along a stretch in `R⁻` the bits are mechanical of slope `α`.

The construction is the agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Real Filter Topology TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-! ### The phase of an index modulo an odd prime -/

/-- The units modulo `p`, up to sign. -/
abbrev Q1 (p : ℕ) : Type := (ZMod p)ˣ ⧸ Subgroup.zpowers (-1 : (ZMod p)ˣ)

open Classical in
/-- The unit represented by a natural number (`1` if it is not a unit). -/
def unitOf (p j : ℕ) : (ZMod p)ˣ := if h : IsUnit (j : ZMod p) then h.unit else 1

/-- The value of `unitOf` at a unit. -/
theorem unitOf_val {p j : ℕ} (h : IsUnit (j : ZMod p)) : (unitOf p j : ZMod p) = j := by
  simp [unitOf, h]

/-- The class of `j` up to sign. -/
def cls (p j : ℕ) : Q1 p := QuotientGroup.mk (unitOf p j)

/-- The class of `2` up to sign. -/
def two (p : ℕ) : Q1 p := cls p 2

/-- The order of `2` modulo `p` up to sign. -/
def cOrd (p : ℕ) : ℕ := orderOf (two p)

/-- A base point of the coset of the powers of `2` containing the class of `j`. -/
def basePt (p j : ℕ) : Q1 p :=
  (QuotientGroup.mk (cls p j) : Q1 p ⧸ Subgroup.zpowers (two p)).out

/-- The phase of `j`: the exponent `s < cOrd p` with `2 ^ s` taking the base point to the class
of `j`. -/
def phase (p j : ℕ) : ℕ :=
  leastWith fun s ↦ s < cOrd p ∧ two p ^ s = (basePt p j)⁻¹ * cls p j

/-- The units up to sign form a finite group. -/
instance finite_Q1 (p : ℕ) : Finite (Q1 p) := inferInstance

/-- `cOrd p` is positive. -/
theorem cOrd_pos (p : ℕ) : 0 < cOrd p := by
  exact orderOf_pos _

/-- The defining property of the phase. -/
theorem phase_spec (p j : ℕ) :
    phase p j < cOrd p ∧ two p ^ phase p j = (basePt p j)⁻¹ * cls p j := by
  classical
  refine leastWith_spec (P := fun s ↦ s < cOrd p ∧ two p ^ s = (basePt p j)⁻¹ * cls p j) ?_
  obtain ⟨h, hh⟩ := QuotientGroup.mk_out_eq_mul (Subgroup.zpowers (two p)) (cls p j)
  have hmem : (basePt p j)⁻¹ * cls p j ∈ Subgroup.zpowers (two p) := by
    rw [basePt, hh, mul_inv_rev, inv_mul_cancel_right]
    exact inv_mem h.property
  obtain ⟨s, hs, hs'⟩ := Finset.mem_image.mp (mem_zpowers_iff_mem_range_orderOf.mp hmem)
  exact ⟨s, Finset.mem_range.mp hs, hs'⟩

/-- Multiplying the class by `2` advances the phase by one modulo `cOrd p`. -/
theorem phase_next {p j j' : ℕ} (h : cls p j' = two p * cls p j) :
    phase p j' = (phase p j + 1) % cOrd p := by
  have hbase : basePt p j' = basePt p j := by
    unfold basePt
    congr 1
    apply QuotientGroup.eq.mpr
    rw [h, mul_inv_rev, mul_right_comm, inv_mul_cancel, one_mul]
    exact inv_mem (Subgroup.mem_zpowers _)
  obtain ⟨h1, h2⟩ := phase_spec p j'
  obtain ⟨h3, h4⟩ := phase_spec p j
  have hc := cOrd_pos p
  apply pow_injOn_Iio_orderOf (x := two p) h1 (Nat.mod_lt _ hc)
  change two p ^ phase p j' = two p ^ ((phase p j + 1) % orderOf (two p))
  rw [pow_mod_orderOf, h2, pow_succ, h4, hbase, h]
  rw [mul_comm (two p), mul_assoc]

section odd_prime

variable {p : ℕ} (hp : p.Prime)
include hp

/-- `p` is at most `2 ^ cOrd p + 1`. -/
theorem le_two_pow_cOrd_add_one (hp2 : p ≠ 2) : p ≤ 2 ^ cOrd p + 1 := by
  have hu : IsUnit ((2 : ℕ) : ZMod p) := by
    rw [ZMod.isUnit_iff_coprime]
    exact (Nat.coprime_primes Nat.prime_two hp).mpr (Ne.symm hp2)
  have hc := cOrd_pos p
  have h1 : two p ^ cOrd p = 1 := pow_orderOf_eq_one _
  rw [two, cls, ← QuotientGroup.mk_pow, QuotientGroup.eq_one_iff] at h1
  obtain ⟨n, hn⟩ := Subgroup.mem_zpowers_iff.mp h1
  have hval := congrArg (fun u : (ZMod p)ˣ ↦ (u : ZMod p)) hn
  simp only [Units.val_pow_eq_pow_val, unitOf_val hu] at hval
  have h2c : 1 ≤ 2 ^ cOrd p := Nat.one_le_two_pow
  rcases Int.even_or_odd n with hev | hodd
  · rw [hev.neg_one_zpow, Units.val_one] at hval
    have : ((2 ^ cOrd p - 1 : ℕ) : ZMod p) = 0 := by
      rw [Nat.cast_sub h2c]
      push_cast at hval ⊢
      rw [← hval]
      ring
    rw [ZMod.natCast_eq_zero_iff] at this
    have := Nat.le_of_dvd (by
      have : 2 ≤ 2 ^ cOrd p := by
        calc 2 = 2 ^ 1 := by norm_num
          _ ≤ 2 ^ cOrd p := Nat.pow_le_pow_right (by norm_num) hc
      omega) this
    omega
  · rw [hodd.neg_one_zpow, Units.val_neg, Units.val_one] at hval
    have : ((2 ^ cOrd p + 1 : ℕ) : ZMod p) = 0 := by
      push_cast at hval ⊢
      rw [← hval]
      ring
    rw [ZMod.natCast_eq_zero_iff] at this
    exact Nat.le_of_dvd (by omega) this

/-- The class of `2 j` or `- 2 j` is twice the class of `j`. -/
theorem cls_eq_two_mul {j j' : ℕ} (hp2 : p ≠ 2) (hj : ¬ p ∣ j) (hj' : ¬ p ∣ j')
    (h : (j' : ZMod p) = 2 * j ∨ (j' : ZMod p) = -(2 * j)) :
    cls p j' = two p * cls p j := by
  have hu : ∀ m : ℕ, ¬ p ∣ m → IsUnit (m : ZMod p) := fun m hm ↦ by
    rw [ZMod.isUnit_iff_coprime]
    exact Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd hp).mpr hm)
  have h2 : ¬ p ∣ 2 := fun h ↦ hp2 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp h)
  rw [two, cls, cls, cls, ← QuotientGroup.mk_mul]
  rcases h with h | h
  · congr 1
    apply Units.ext
    rw [Units.val_mul, unitOf_val (hu _ hj'), unitOf_val (hu _ h2), unitOf_val (hu _ hj), h]
    push_cast
    ring
  · apply QuotientGroup.eq.mpr
    have : unitOf p 2 * unitOf p j = -unitOf p j' := by
      apply Units.ext
      rw [Units.val_mul, Units.val_neg, unitOf_val (hu _ hj'), unitOf_val (hu _ h2),
        unitOf_val (hu _ hj), h]
      push_cast
      ring
    rw [this, mul_neg, inv_mul_cancel]
    exact Subgroup.mem_zpowers _

/-- Under `jNext`, the class of the index is doubled. -/
theorem cls_jNext {q j : ℕ} (hp2 : p ≠ 2) (hpq : p ∣ q) (hjq : j < q) (hj : ¬ p ∣ j) :
    cls p (jNext q j) = two p * cls p j := by
  have hj' : ¬ p ∣ jNext q j := fun h ↦ hj ((dvd_jNext_iff hp hp2 hpq hjq).mp h)
  refine cls_eq_two_mul hp hp2 hj hj' ?_
  unfold jNext
  split_ifs with h2
  · left
    push_cast
    ring
  · right
    have hq0 : (q : ZMod p) = 0 := (ZMod.natCast_eq_zero_iff q p).mpr hpq
    rw [Nat.cast_sub (by omega)]
    push_cast
    rw [hq0]
    ring

end odd_prime

/-! ### Slopes and bits -/

/-- The irrational slope `α = √2 - 1`. -/
def alpha : ℝ := √2 - 1

/-- `α` is irrational. -/
theorem irrational_alpha : Irrational alpha := by
  have := irrational_sqrt_two.sub_natCast 1
  simpa [alpha] using this

/-- `1 < √2`. -/
theorem one_lt_sqrt_two : (1 : ℝ) < √2 := by
  rw [show (1 : ℝ) = √1 by simp]
  exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)

/-- `√2 < 2`. -/
theorem sqrt_two_lt_two : √2 < (2 : ℝ) := by
  rw [show (2 : ℝ) = √4 by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
  exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)

/-- `α` is positive. -/
theorem alpha_pos : 0 < alpha := by unfold alpha; linarith [one_lt_sqrt_two]

/-- `α < 1`. -/
theorem alpha_lt_one : alpha < 1 := by unfold alpha; linarith [sqrt_two_lt_two]

/-- The numerator of the rational approximation of `α` with denominator `c`. -/
def aSl (c : ℕ) : ℕ := ⌊alpha * c⌋₊

/-- The rational slope `⌊α c⌋ / c`. -/
def slope (c : ℕ) : ℝ := (aSl c : ℝ) / c

/-- The rational slopes are nonnegative. -/
theorem slope_nonneg (c : ℕ) : 0 ≤ slope c := by unfold slope; positivity

/-- The rational slopes are at most `1`. -/
theorem slope_le_one (c : ℕ) : slope c ≤ 1 := by
  unfold slope aSl
  rcases Nat.eq_zero_or_pos c with rfl | hc
  · simp
  have hc' : (0 : ℝ) < c := by exact_mod_cast hc
  rw [div_le_one hc']
  calc (⌊alpha * c⌋₊ : ℝ) ≤ alpha * c := Nat.floor_le (by have := alpha_pos; positivity)
    _ ≤ c := by nlinarith [alpha_lt_one]

/-- The rational slopes converge to `α`. -/
theorem tendsto_slope : Tendsto slope atTop (𝓝 alpha) := by
  have hlow : Tendsto (fun c : ℕ ↦ alpha - 1 / (c : ℝ)) atTop (𝓝 alpha) := by
    have := (tendsto_const_nhds (x := alpha) (f := (atTop : Filter ℕ))).sub
      tendsto_one_div_atTop_nhds_zero_nat
    simpa using this
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow tendsto_const_nhds ?_ ?_
  · filter_upwards [eventually_gt_atTop 0] with c hc
    have hc' : (0 : ℝ) < c := by exact_mod_cast hc
    unfold slope aSl
    rw [sub_le_iff_le_add, ← sub_le_iff_le_add', le_div_iff₀ hc', sub_mul,
      div_mul_cancel₀ _ hc'.ne']
    have := Nat.lt_floor_add_one (alpha * c)
    linarith
  · filter_upwards [eventually_gt_atTop 0] with c hc
    have hc' : (0 : ℝ) < c := by exact_mod_cast hc
    unfold slope aSl
    rw [div_le_iff₀ hc']
    exact Nat.floor_le (by have := alpha_pos; positivity)

/-- The jump of `⌊φ a / c⌋` at the phase `φ`. -/
def phaseBit (a c φ : ℤ) : Bool := decide (⌊((φ : ℝ) + 1) * a / c⌋ ≠ ⌊(φ : ℝ) * a / c⌋)

/-- The bit for depth `d` and index `j`: on `R⁻` (`j = deg d / 2`) the jump of `⌊d α⌋`, and on
`R⁺` the jump of `⌊φ a / c⌋` at the phase for the witness prime. -/
def bitOf (d j : ℕ) : Bool :=
  if j = deg d / 2 then mech 0 alpha d else
    phaseBit (aSl (cOrd (wit (deg d / 2) j))) (cOrd (wit (deg d / 2) j))
      (phase (wit (deg d / 2) j) j)

/-- The first component of the observable: `e` on `R⁻`, the renormalised thread on `R⁺`. -/
def obsE (y : Base) : Base := if jIdx y = deg (depth y) / 2 then e else theta (depth y) y

/-- **The observable** on the punctured fibre. -/
def obs (y : E') : Base × Bool := (obsE y.val, bitOf (depth y.val) (jIdx y.val))

/-- The observable is continuous. -/
theorem continuous_obs : Continuous obs := by
  refine continuous_iff_continuousAt.mpr fun y ↦ ?_
  let F : E' → Base × Bool := fun y' ↦
    (if jIdx y.val = deg (depth y.val) / 2 then e else theta (depth y.val) y'.val,
      bitOf (depth y.val) (jIdx y.val))
  have hF : Continuous F := by
    refine Continuous.prodMk ?_ continuous_const
    split_ifs
    · exact continuous_const
    · exact (theta _).continuous.comp continuous_subtypeVal
  refine hF.continuousAt.congr ?_
  filter_upwards [eventually_depth_jIdx_eq y] with y' hy'
  simp only [F, obs, obsE, hy'.1, hy'.2]

/-- The E-parts of the observable lie in `E`. -/
theorem obsE_mem_E (y : E') : obsE y.val ∈ E := by
  unfold obsE
  split_ifs
  · exact e_mem_E
  · exact theta_depth_mem_E y.property.1 y.property.2

/-! ### Orbits -/

/-- Along a stretch in `R⁻` the depth increases by one at each step. -/
theorem depth_iterate_of_isRm (y : E') {t : ℕ} (h : ∀ s < t, IsRm (gE^[s] y).val) :
    depth (gE^[t] y).val = depth y.val + t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [Function.iterate_succ_apply', gE_val,
      depth_gmap_of_isRm (gE^[t] y).property.1 (gE^[t] y).property.2 (h t (by omega)),
      ih fun s hs ↦ h s (by omega), add_assoc]

/-- Along a stretch in `R⁻` the bits are the mechanical bits of slope `α`, read from the depth. -/
theorem windowSum_of_isRm (y : E') {L : ℕ} (h : ∀ s < L, IsRm (gE^[s] y).val) :
    windowSum (fun t ↦ (obs (gE^[t] y)).snd) 0 L = windowSum (mech 0 alpha) (depth y.val) L := by
  unfold windowSum
  refine Finset.sum_congr rfl fun t ht ↦ ?_
  have ht' := Finset.mem_range.mp ht
  have hR : jIdx (gE^[t] y).val = deg (depth (gE^[t] y).val) / 2 := h t ht'
  rw [zero_add]
  simp only [obs, bitOf, hR, ↓reduceIte]
  rw [depth_iterate_of_isRm y fun s hs ↦ h s (by omega)]

/-- Along an orbit starting in `R⁺`, depth, witness prime and `R⁺` persist and the phase
advances by one at each step. -/
theorem iterate_of_not_isRm (z : E') (hz : ¬ IsRm z.val) (t : ℕ) :
    depth (gE^[t] z).val = depth z.val ∧ ¬ IsRm (gE^[t] z).val ∧
      wit (deg (depth z.val) / 2) (jIdx (gE^[t] z).val) = wit (deg (depth z.val) / 2) (jIdx z.val)
      ∧ phase (wit (deg (depth z.val) / 2) (jIdx z.val)) (jIdx (gE^[t] z).val) =
        (phase (wit (deg (depth z.val) / 2) (jIdx z.val)) (jIdx z.val) + t) %
          cOrd (wit (deg (depth z.val) / 2) (jIdx z.val)) := by
  set d := depth z.val
  set p := wit (deg d / 2) (jIdx z.val)
  obtain ⟨hp, hpq, -⟩ := wit_spec_of_not_isRm z.property.1 z.property.2 hz
  induction t with
  | zero =>
    refine ⟨rfl, hz, rfl, ?_⟩
    simp only [Function.iterate_zero, id_eq, add_zero]
    exact (Nat.mod_eq_of_lt (phase_spec p _).1).symm
  | succ t ih =>
    obtain ⟨h1, h2, h3, h4⟩ := ih
    set x := (gE^[t] z).val
    have hx := (gE^[t] z).property
    rw [Function.iterate_succ_apply', gE_val]
    have hw := wit_gmap_of_not_isRm hx.1 hx.2 h2
    rw [depth_gmap_of_not_isRm hx.1 hx.2 h2, h1] at hw
    refine ⟨by rw [depth_gmap_of_not_isRm hx.1 hx.2 h2, h1],
      not_isRm_gmap hx.1 hx.2 h2, by rw [hw, h3], ?_⟩
    obtain ⟨-, -, hpj⟩ := wit_spec_of_not_isRm hx.1 hx.2 h2
    rw [h1, h3] at hpj
    have hjq := jIdx_lt_of_not_isRm hx.1 hx.2 h2
    rw [h1] at hjq
    rw [jIdx_gmap_of_not_isRm hx.1 hx.2 h2, h1,
      phase_next (cls_jNext hp (ne_two_of_dvd_deg_div_two hpq) hpq hjq hpj), h4,
      Nat.add_mod _ 1, Nat.mod_mod, ← Nat.add_mod, add_assoc]

/-- Along an orbit starting in `R⁺`, the bits are the mechanical bits of slope `slope c`, and
the E-parts are the orbit of the renormalised starting point. -/
theorem obs_iterate_of_not_isRm (z : E') (hz : ¬ IsRm z.val) (t : ℕ) :
    obs (gE^[t] z) = (gmap^[t] (theta (depth z.val) z.val),
      mech ((phase (wit (deg (depth z.val) / 2) (jIdx z.val)) (jIdx z.val) : ℤ) *
          (aSl (cOrd (wit (deg (depth z.val) / 2) (jIdx z.val))) : ℤ) /
          (cOrd (wit (deg (depth z.val) / 2) (jIdx z.val)) : ℤ))
        (slope (cOrd (wit (deg (depth z.val) / 2) (jIdx z.val)))) t) := by
  obtain ⟨h1, h2, h3, h4⟩ := iterate_of_not_isRm z hz t
  obtain ⟨hp, -, -⟩ := wit_spec_of_not_isRm z.property.1 z.property.2 hz
  set p := wit (deg (depth z.val) / 2) (jIdx z.val)
  have hc : (0 : ℤ) < (cOrd p : ℤ) := by exact_mod_cast cOrd_pos p
  simp only [obs, obsE, bitOf, h1]
  have hR : ¬ jIdx (gE^[t] z).val = deg (depth z.val) / 2 := by
    have := h2; unfold IsRm at this; rwa [h1] at this
  simp only [hR, ↓reduceIte]
  rw [h3, h4, iterate_gE_val, theta_iterate_gmap]
  congr 1
  have := mech_mod (aSl (cOrd p) : ℤ) (cOrd p : ℤ) (phase p (jIdx z.val) : ℤ) hc t
  rw [slope]
  push_cast at this ⊢
  rw [← this]
  unfold phaseBit
  push_cast
  rfl

/-- Along an orbit starting in `R⁺`, the window sums of the bits take two values. -/
theorem windowSum_of_not_isRm (z : E') (hz : ¬ IsRm z.val) (L : ℕ) :
    (windowSum (fun t ↦ (obs (gE^[t] z)).snd) 0 L : ℤ) =
        ⌊(L : ℝ) * slope (cOrd (wit (deg (depth z.val) / 2) (jIdx z.val)))⌋ ∨
      (windowSum (fun t ↦ (obs (gE^[t] z)).snd) 0 L : ℤ) =
        ⌊(L : ℝ) * slope (cOrd (wit (deg (depth z.val) / 2) (jIdx z.val)))⌋ + 1 := by
  have : (fun t ↦ (obs (gE^[t] z)).snd) = mech _ _ := funext fun t ↦ by
    rw [obs_iterate_of_not_isRm z hz t]
  rw [this]
  exact windowSum_mech_mem (slope_nonneg _) (slope_le_one _) 0 L

end TopologyByExample.TreeLike.PeriodicPointFree
