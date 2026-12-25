/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LieNear
public import Mathlib.Algebra.Module.Basic
import Mathlib.Topology.Algebra.Order.Floor

/-!
# The vector space of one-parameter subgroups

In a locally compact group with an escape length and the local estimates, powers of elements whose
length decreases like `1 / n` have one-parameter subgroups as limits. With the sum of `X` and `Y`
defined as the one-parameter subgroup that agrees with `s ↦ X s * Y s` to first order, the
one-parameter subgroups form a real vector space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology
open TopologyByExample.OpenProblems.Solutions.TbeOp0322

namespace TopologyByExample.OpenProblems.Resolved.LieGroups

variable {G : Type} [Group G] [TopologicalSpace G]

theorem tendsto_one (L : EscapeLength G) {ι : Type} {F : Filter ι} {u : ι → G}
    (h : Tendsto (fun i ↦ L (u i)) F (𝓝 0)) : Tendsto u F (𝓝 1) := by
  intro U hU
  obtain ⟨δ, hδ, h1⟩ := L.small U hU
  exact (h.eventually (gt_mem_nhds hδ)).mono fun i hi ↦ h1 _ hi

theorem length_zpow (L : EscapeLength G) (x : G) (k : ℤ) : L (x ^ k) ≤ |(k : ℝ)| * L x := by
  obtain ⟨n, rfl | rfl⟩ := k.eq_nat_or_neg
  · simpa using length_pow L.one L.mul x n
  · simpa [L.inv] using length_pow L.one L.mul x n

theorem tendsto_const_div (c : ℝ) :
    Tendsto (fun n : ℕ ↦ c / n) (hyperfilter ℕ : Filter ℕ) (𝓝 0) :=
  (tendsto_const_div_atTop_nhds_zero_nat c).mono_left Nat.hyperfilter_le_atTop

theorem eventually_ge (m : ℕ) : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), m ≤ n :=
  Nat.hyperfilter_le_atTop (eventually_ge_atTop m)

variable [IsTopologicalGroup G] [T2Space G] {L : EscapeLength G} (D : Flat.Control L)

include D in
/-- Powers of elements of length of order `1 / n` have a one-parameter subgroup as a limit. -/
theorem exists_limit {x : ℕ → G} {c : ℝ} (hc : 0 < c) (hx : ∀ n, n * L (x n) ≤ c) :
    ∃ Z : OneParam G, (∀ t : ℝ, Tendsto (fun n : ℕ ↦ x n ^ ⌊t * n⌋) (hyperfilter ℕ : Filter ℕ)
      (𝓝 (Z t))) ∧ ∀ t, L (Z t) ≤ c * |t| := by
  have hx' (n : ℕ) (hn : 1 ≤ n) : L (x n) ≤ c / n := by
    rw [le_div_iff₀ (by exact_mod_cast hn), mul_comm]
    exact hx n
  have hx0 : Tendsto (fun n ↦ L (x n)) (hyperfilter ℕ : Filter ℕ) (𝓝 0) := by
    refine squeeze_zero' (Eventually.of_forall fun n ↦ L.nonneg _) ?_ (tendsto_const_div c)
    filter_upwards [eventually_ge 1] with n hn using hx' n hn
  have hb (t : ℝ) (n : ℕ) (hn : 1 ≤ n) : L (x n ^ ⌊t * n⌋) ≤ c * |t| + c / n := by
    have hn' : (0 : ℝ) < n := by exact_mod_cast hn
    refine (length_zpow L _ _).trans ?_
    have h1 : |(⌊t * n⌋ : ℝ)| ≤ |t| * n + 1 := by
      have h2 := Int.floor_le (t * n)
      have h3 := Int.lt_floor_add_one (t * n)
      have h4 := abs_mul t n
      rw [abs_of_pos hn'] at h4
      rw [abs_le]
      constructor <;> linarith [neg_abs_le (t * n), le_abs_self (t * n)]
    calc _ ≤ (|t| * n + 1) * (c / n) :=
          mul_le_mul h1 (hx' n hn) (L.nonneg _) (by positivity)
      _ = _ := by field_simp
  let E : Set ℝ := {t | ∃ z, Tendsto (fun n : ℕ ↦ x n ^ ⌊t * n⌋) (hyperfilter ℕ : Filter ℕ) (𝓝 z)}
  have hsum {s t : ℝ} {y z : G}
      (hs : Tendsto (fun n : ℕ ↦ x n ^ ⌊s * n⌋) (hyperfilter ℕ : Filter ℕ) (𝓝 y))
      (ht : Tendsto (fun n : ℕ ↦ x n ^ ⌊t * n⌋) (hyperfilter ℕ : Filter ℕ) (𝓝 z)) :
      Tendsto (fun n : ℕ ↦ x n ^ ⌊(s + t) * n⌋) (hyperfilter ℕ : Filter ℕ) (𝓝 (y * z)) := by
    have h1 : Tendsto (fun n : ℕ ↦ x n ^ (⌊(s + t) * n⌋ - ⌊s * n⌋ - ⌊t * n⌋))
        (hyperfilter ℕ : Filter ℕ) (𝓝 1) := by
      refine tendsto_one L (squeeze_zero (fun n ↦ L.nonneg _) (fun n ↦ ?_) hx0)
      refine (length_zpow L _ _).trans (mul_le_of_le_one_left (L.nonneg _) ?_)
      have h2 : ⌊(s + t) * n⌋ - ⌊s * n⌋ - ⌊t * n⌋ = 0 ∨
          ⌊(s + t) * n⌋ - ⌊s * n⌋ - ⌊t * n⌋ = 1 := by
        rw [add_mul]
        have h3 := Int.le_floor_add (s * n) (t * n)
        have h4 := Int.le_floor_add_floor (s * n) (t * n)
        lia
      rcases h2 with h2 | h2 <;> rw [h2] <;> simp
    have h2 := (hs.mul ht).mul h1
    rw [mul_one] at h2
    refine h2.congr fun n ↦ ?_
    rw [← zpow_add, ← zpow_add]
    congr 1
    ring
  have hE (t : ℝ) : t ∈ E := by
    obtain ⟨k, hk⟩ := exists_nat_gt (2 * c * |t| / D.r)
    have hr := D.rpos
    have hk0 : (0 : ℝ) < k := lt_of_le_of_lt (by positivity) hk
    have h1 : t / k ∈ E := by
      have h2 : c * |t / k| ≤ D.r / 2 := by
        rw [abs_div, abs_of_pos hk0]
        rw [div_lt_iff₀ hr] at hk
        rw [← mul_div_assoc, div_le_iff₀ hk0]
        linarith
      have h3 : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), x n ^ ⌊t / k * n⌋ ∈ {y | L y ≤ D.r} := by
        filter_upwards [eventually_ge 1,
          (tendsto_const_div c).eventually (gt_mem_nhds (half_pos hr))] with n hn h4
        exact (hb _ n hn).trans (by linarith)
      obtain ⟨z, _, hz⟩ := D.compact.ultrafilter_le_nhds
        ((hyperfilter ℕ).map fun n : ℕ ↦ x n ^ ⌊t / k * n⌋) (le_principal_iff.2 h3)
      exact ⟨z, hz⟩
    have h2 (m : ℕ) : m * (t / k) ∈ E := by
      induction m with
      | zero => exact ⟨1, by simp⟩
      | succ m ih =>
        obtain ⟨y, hy⟩ := ih
        obtain ⟨z, hz⟩ := h1
        refine ⟨y * z, ?_⟩
        have h3 : ((m + 1 : ℕ) : ℝ) * (t / k) = m * (t / k) + t / k := by
          push_cast
          ring
        rw [h3]
        exact hsum hy hz
    have h3 := h2 k
    rwa [mul_div_cancel₀ _ hk0.ne'] at h3
  choose Z hZ using hE
  have hadd (s t : ℝ) : Z (s + t) = Z s * Z t := tendsto_nhds_unique (hZ _) (hsum (hZ s) (hZ t))
  have hle (t : ℝ) : L (Z t) ≤ c * |t| := by
    have h1 := (L.continuous.tendsto _).comp (hZ t)
    have h2 : Tendsto (fun n : ℕ ↦ c * |t| + c / n) (hyperfilter ℕ : Filter ℕ)
        (𝓝 (c * |t| + 0)) := (tendsto_const_div c).const_add _
    rw [add_zero] at h2
    refine le_of_tendsto_of_tendsto h1 h2 ?_
    filter_upwards [eventually_ge 1] with n hn using hb t n hn
  have hcont : Continuous Z := by
    refine continuous_iff_continuousAt.2 fun t ↦ ?_
    have h1 : Tendsto (fun s ↦ Z (s - t)) (𝓝 t) (𝓝 1) := by
      refine tendsto_one L (squeeze_zero (fun s ↦ L.nonneg _) (fun s ↦ hle _) ?_)
      have h2 : Continuous fun s ↦ c * |s - t| := by fun_prop
      simpa using h2.tendsto t
    have h2 := h1.const_mul (Z t)
    rw [mul_one] at h2
    refine h2.congr fun s ↦ ?_
    rw [← hadd]
    ring_nf
  exact ⟨⟨Z, hcont, hadd⟩, hZ, hle⟩

omit [IsTopologicalGroup G] [T2Space G] in
theorem tendsto_nat {x : ℕ → G} {Z : OneParam G} (h : ∀ t : ℝ, Tendsto
    (fun n : ℕ ↦ x n ^ ⌊t * n⌋) (hyperfilter ℕ : Filter ℕ) (𝓝 (Z t))) {t : ℝ} (ht : 0 ≤ t) :
    Tendsto (fun n : ℕ ↦ x n ^ ⌊t * n⌋₊) (hyperfilter ℕ : Filter ℕ) (𝓝 (Z t)) := by
  refine (h t).congr fun n ↦ ?_
  rw [← Int.natCast_floor_eq_floor (by positivity), zpow_natCast]

omit [IsTopologicalGroup G] [T2Space G] in
theorem tendsto_param (X : OneParam G) {t : ℝ} (ht : 0 ≤ t) :
    Tendsto (fun n : ℕ ↦ X (1 / n) ^ ⌊t * n⌋₊) (hyperfilter ℕ : Filter ℕ) (𝓝 (X t)) := by
  have h1 : Tendsto (fun n : ℕ ↦ (⌊t * n⌋₊ : ℝ) / n) (hyperfilter ℕ : Filter ℕ) (𝓝 t) :=
    ((tendsto_nat_floor_mul_div_atTop ht).comp tendsto_natCast_atTop_atTop).mono_left
      Nat.hyperfilter_le_atTop
  refine ((X.continuous.tendsto t).comp h1).congr fun n ↦ ?_
  rw [← X.map_nat, comp_apply, mul_one_div]

include D in
/-- There is a one-parameter subgroup that agrees with a product to first order. -/
theorem exists_sum (X Y : OneParam G) : ∃ Z : OneParam G, Near L Z fun s ↦ X s * Y s := by
  obtain ⟨a, ha, hX⟩ := X.exists_speed D
  obtain ⟨b, hb, hY⟩ := Y.exists_speed D
  set c := a + b with hcdef
  have hc : 0 < c := by positivity
  have hX' (n : ℕ) : L (X (1 / n)) ≤ c * (1 / n) := (hX _).trans (by
    rw [abs_of_nonneg (by positivity)]
    gcongr
    linarith)
  have hY' (n : ℕ) : L (Y (1 / n)) ≤ c * (1 / n) := (hY _).trans (by
    rw [abs_of_nonneg (by positivity)]
    gcongr
    linarith)
  obtain ⟨Z, hZ, -⟩ := exists_limit D (x := fun n ↦ X (1 / n) * Y (1 / n)) (c := 2 * c)
    (by positivity) fun n ↦ by
      rcases Nat.eq_zero_or_pos n with rfl | hn
      · simpa using hc.le
      · have hn' : (0 : ℝ) < n := by exact_mod_cast hn
        have h1 := (L.mul (X (1 / n)) (Y (1 / n))).trans (add_le_add (hX' n) (hY' n))
        refine (mul_le_mul_of_nonneg_left h1 hn'.le).trans_eq ?_
        field_simp
        ring
  have hK := D.kpos
  have hC := D.cpos
  refine ⟨Z, fun ε hε ↦ ?_⟩
  filter_upwards [eventually_pos, eventually_small c D.rpos,
    eventually_small (D.K * D.C * c * c) hε] with s hs hsr hsε
  have h1 : L (Z s * (X s * Y s)⁻¹) ≤ D.K * D.C * c * c * s * s := by
    have h2 := (L.continuous.tendsto _).comp ((tendsto_nat hZ hs.le).mul
      ((tendsto_param X hs.le).mul (tendsto_param Y hs.le)).inv)
    refine le_of_tendsto h2 ?_
    filter_upwards [eventually_ge 1] with n hn
    have hn' : (0 : ℝ) < n := by exact_mod_cast hn
    have h3 : (⌊s * n⌋₊ : ℝ) * (c * (1 / n)) ≤ c * s := by
      refine (mul_le_mul_of_nonneg_right (Nat.floor_le (by positivity)) (by positivity)).trans_eq ?_
      field_simp
    have h4 := (mul_le_mul_of_nonneg_left (hX' n) (Nat.cast_nonneg ⌊s * n⌋₊)).trans h3
    have h5 := (mul_le_mul_of_nonneg_left (hY' n) (Nat.cast_nonneg ⌊s * n⌋₊)).trans h3
    refine (D.product_power _ _ _ hsr h4 h5).trans ?_
    calc _ = D.K * D.C * (c * s) * (⌊s * n⌋₊ * L (X (1 / n))) := by ring
      _ ≤ D.K * D.C * (c * s) * (c * s) := by gcongr
      _ = _ := by ring
  exact h1.trans (by gcongr)

/-- The Lie algebra of a group with the local estimates, as a type. -/
def Lie (_D : Flat.Control L) : Type := OneParam G

namespace Lie

variable {D}

instance : CoeFun (Lie D) fun _ ↦ ℝ → G := ⟨OneParam.toFun⟩

omit [IsTopologicalGroup G] [T2Space G] in
theorem near_ext {X Y : Lie D} (h : Near L X Y) : X = Y := OneParam.eq_of_near h

noncomputable instance : Add (Lie D) := ⟨fun X Y ↦ (exists_sum D X Y).choose⟩

theorem add_near (X Y : Lie D) : Near L (X + Y : Lie D) fun s ↦ X s * Y s :=
  (exists_sum D X Y).choose_spec

instance : Zero (Lie D) := ⟨⟨fun _ ↦ 1, continuous_const, fun _ _ ↦ (one_mul 1).symm⟩⟩

omit [IsTopologicalGroup G] [T2Space G] in
theorem zero_apply (s : ℝ) : (0 : Lie D) s = 1 := rfl

instance : SMul ℝ (Lie D) := ⟨fun c X ↦ ⟨fun s ↦ X (c * s),
  X.continuous.comp (continuous_const.mul continuous_id), fun s t ↦ by
    rw [mul_add, X.map_add]⟩⟩

omit [IsTopologicalGroup G] [T2Space G] in
theorem smul_apply (c : ℝ) (X : Lie D) (s : ℝ) : (c • X) s = X (c * s) := rfl

instance : Neg (Lie D) := ⟨fun X ↦ (-1 : ℝ) • X⟩

omit [IsTopologicalGroup G] [T2Space G] in
theorem neg_apply (X : Lie D) (s : ℝ) : (-X) s = (X s)⁻¹ := by
  change X (-1 * s) = _
  rw [neg_one_mul, X.map_neg]

omit [IsTopologicalGroup G] [T2Space G] in
theorem big (X : Lie D) : Big L X := OneParam.big D X

theorem sum_comm (X Y : Lie D) : X + Y = Y + X :=
  near_ext ((add_near X Y).trans (((big X).comm D (big Y)).trans (add_near Y X).symm))

theorem zero_sum (X : Lie D) : 0 + X = X :=
  near_ext ((add_near 0 X).trans (Near.of_eq fun s _ ↦ by rw [zero_apply, one_mul]))

theorem sum_assoc (X Y Z : Lie D) : X + Y + Z = X + (Y + Z) := by
  have h1 := (add_near (X + Y) Z).trans ((add_near X Y).mul D (Near.refl Z) (big _))
  have h2 := (add_near X (Y + Z)).trans ((Near.refl X).mul D (add_near Y Z) (big _))
  exact near_ext (h1.trans ((Near.of_eq fun s _ ↦ mul_assoc _ _ _).trans h2.symm))

noncomputable instance : AddCommGroup (Lie D) where
  add_assoc := sum_assoc
  zero_add := zero_sum
  add_zero X := (sum_comm X 0).trans (zero_sum X)
  nsmul := nsmulRec
  zsmul := zsmulRec
  neg_add_cancel X := near_ext ((add_near _ _).trans (Near.of_eq fun s _ ↦ by
    rw [neg_apply, inv_mul_cancel, zero_apply]))
  add_comm := sum_comm

theorem smul_add_pos {c : ℝ} (hc : 0 < c) (X Y : Lie D) : c • (X + Y) = c • X + c • Y :=
  near_ext (((add_near X Y).scale hc).trans (add_near (c • X) (c • Y)).symm)

noncomputable instance : Module ℝ (Lie D) where
  one_smul X := OneParam.ext' fun s ↦ congrArg X (one_mul s)
  mul_smul a b X := OneParam.ext' fun s ↦ by
    change X (a * b * s) = X (b * (a * s))
    ring_nf
  smul_zero _ := rfl
  zero_smul X := OneParam.ext' fun s ↦ by
    change X (0 * s) = 1
    rw [zero_mul, X.map_zero]
  add_smul a b X := near_ext (Near.trans (Near.of_eq fun s _ ↦ by
    rw [smul_apply, add_mul, X.map_add]
    rfl) (add_near (a • X) (b • X)).symm)
  smul_add c X Y := by
    rcases lt_trichotomy c 0 with hc | rfl | hc
    · have h1 (W : Lie D) : c • W = -((-c) • W) := OneParam.ext' fun s ↦ by
        rw [neg_apply, smul_apply, smul_apply, ← W.map_neg]
        ring_nf
      rw [h1, h1 X, h1 Y, smul_add_pos (by linarith), neg_add]
    · have h1 (W : Lie D) : (0 : ℝ) • W = 0 := OneParam.ext' fun s ↦ by
        rw [smul_apply, zero_mul, W.map_zero, zero_apply]
      rw [h1, h1, h1, add_zero]
    · exact smul_add_pos hc X Y

end Lie

end TopologyByExample.OpenProblems.Resolved.LieGroups
