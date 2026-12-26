/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FlatAction
public import TopologyByExample.Theorems.CWComplexProperties
import all TopologyByExample.Spaces.CWDihedralCells
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Algebra.Ring.Int.Parity
import Mathlib.Data.Fintype.Order
import Mathlib.Tactic

/-!
# Cells of the quotient by a group of grid automorphisms

The open cubes of the integer grid are recorded by their centres, whose coordinates are halves
of integers. A coordinate is free when the integer is odd. An automorphism of the grid which
preserves a cube fixes its centre. If the action is free, then the open cubes embed in the
quotient, and one cube from each orbit gives a finite cell structure.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Metric Topology

namespace TopologyByExample.OpenProblems.Resolved.FlatGrid

/-- Twice the centre of the grid cell of a real number. -/
def mid (x : ℝ) : ℤ := ⌊x⌋ + ⌈x⌉

theorem mid_add (x : ℝ) (n : ℤ) : mid (x + n) = mid x + 2 * n := by
  unfold mid
  rw [Int.floor_add_intCast, Int.ceil_add_intCast]
  ring

theorem mid_unit (e : ℤˣ) (x : ℝ) : mid (((e : ℤ) : ℝ) * x) = e * mid x := by
  unfold mid
  rcases Int.units_eq_one_or e with rfl | rfl
  · simp
  · simp only [Units.val_neg, Units.val_one, Int.cast_neg, Int.cast_one, neg_mul, one_mul,
      Int.floor_neg, Int.ceil_neg]
    ring

theorem mid_int (n : ℤ) : mid (n : ℝ) = 2 * n := by
  unfold mid
  rw [Int.floor_intCast, Int.ceil_intCast]
  ring

theorem mid_even {k : ℤ} (hk : ¬Odd k) : mid ((k : ℝ) / 2) = k := by
  obtain ⟨n, rfl⟩ := Int.not_odd_iff_even.mp hk
  rw [show (((n + n : ℤ) : ℝ)) / 2 = (n : ℝ) by push_cast; ring, mid_int]
  ring

theorem mid_odd {k : ℤ} (hk : Odd k) {s : ℝ} (hs : |s| < 1) : mid ((k : ℝ) / 2 + s / 2) = k := by
  obtain ⟨n, rfl⟩ := hk
  obtain ⟨h1, h2⟩ := abs_lt.mp hs
  have hf : ⌊(((2 * n + 1 : ℤ) : ℝ)) / 2 + s / 2⌋ = n := by
    rw [Int.floor_eq_iff]
    push_cast
    constructor <;> linarith
  have hc : ⌈(((2 * n + 1 : ℤ) : ℝ)) / 2 + s / 2⌉ = n + 1 := by
    rw [Int.ceil_eq_iff]
    push_cast
    constructor <;> linarith
  unfold mid
  rw [hf, hc]
  ring

theorem eq_of_mid_even {x : ℝ} (h : ¬Odd (mid x)) : x = (mid x : ℝ) / 2 := by
  have h1 := Int.floor_le x
  have h2 := Int.le_ceil x
  have h3 := Int.ceil_le_floor_add_one x
  have h4 : ⌊x⌋ ≤ ⌈x⌉ := Int.floor_le_ceil x
  have h5 : ⌈x⌉ = ⌊x⌋ := by
    unfold mid at h
    rw [Int.not_odd_iff_even] at h
    obtain ⟨n, hn⟩ := h
    omega
  unfold mid
  rw [h5] at h2 ⊢
  push_cast
  linarith

theorem abs_of_mid_odd {x : ℝ} (h : Odd (mid x)) : |2 * (x - (mid x : ℝ) / 2)| < 1 := by
  have h1 := Int.lt_floor_add_one x
  have h2 := Int.ceil_lt_add_one x
  have h3 := Int.ceil_le_floor_add_one x
  have h4 : ⌊x⌋ ≤ ⌈x⌉ := Int.floor_le_ceil x
  have h5 : ⌈x⌉ = ⌊x⌋ + 1 := by
    unfold mid at h
    obtain ⟨n, hn⟩ := h
    omega
  unfold mid
  rw [h5] at h2 ⊢
  push_cast at h2 ⊢
  rw [abs_lt]
  constructor <;> linarith

variable {I N : Type} [Group N] [MulAction N (I → ℝ)] [Finite I]

/-- The centre of a cell. -/
def half (c : I → ℤ) (i : I) : ℝ := (c i : ℝ) / 2

omit [Finite I] in
theorem half_injective : Function.Injective (half (I := I)) := by
  intro c d h
  funext i
  have := congrFun h i
  unfold half at this
  exact_mod_cast (div_left_inj₀ (two_ne_zero' ℝ)).mp this

/-- The free coordinates of a cell. -/
def odds (c : I → ℤ) : Finset I := (Set.toFinite {i | Odd (c i)}).toFinset

theorem mem_odds {c : I → ℤ} {i : I} : i ∈ odds c ↔ Odd (c i) := by simp [odds]

open Classical in
/-- The characteristic map of a cell. -/
def point (c : I → ℤ) (t : Fin (odds c).card → ℝ) (i : I) : ℝ :=
  half c i + if h : i ∈ odds c then t ((odds c).equivFin ⟨i, h⟩) / 2 else 0

theorem point_mem {c : I → ℤ} (t : Fin (odds c).card → ℝ) {i : I} (h : i ∈ odds c) :
    point c t i = (c i : ℝ) / 2 + t ((odds c).equivFin ⟨i, h⟩) / 2 := by
  rw [point, dite_eq_left h, half]

theorem point_out {c : I → ℤ} (t : Fin (odds c).card → ℝ) {i : I} (h : i ∉ odds c) :
    point c t i = (c i : ℝ) / 2 := by
  rw [point, dite_eq_right h, add_zero, half]

theorem continuous_point (c : I → ℤ) : Continuous (point c) := by
  refine continuous_pi fun i ↦ ?_
  unfold point
  split_ifs <;> fun_prop

theorem coord_lt {n : ℕ} {t : Fin n → ℝ} (ht : t ∈ ball 0 1) (i : Fin n) : |t i| < 1 := by
  simpa using (norm_le_pi_norm t i).trans_lt (mem_ball_zero_iff.mp ht)

theorem mid_point {c : I → ℤ} {t : Fin (odds c).card → ℝ} (ht : t ∈ ball 0 1) (i : I) :
    mid (point c t i) = c i := by
  by_cases h : i ∈ odds c
  · rw [point_mem t h]
    exact mid_odd (mem_odds.mp h) (coord_lt ht _)
  · rw [point_out t h]
    exact mid_even fun h' ↦ h (mem_odds.mpr h')

theorem point_injective (c : I → ℤ) : Function.Injective (point c) := by
  intro t s h
  funext k
  have h1 := congrFun h ((odds c).equivFin.symm k).val
  rw [point_mem t ((odds c).equivFin.symm k).property,
    point_mem s ((odds c).equivFin.symm k).property] at h1
  simp only [Subtype.coe_eta, Equiv.apply_symm_apply] at h1
  linarith

/-- Every point lies in the open cell of its centre. -/
theorem exists_point {c : I → ℤ} {v : I → ℝ} (h : ∀ i, mid (v i) = c i) :
    ∃ t ∈ ball (0 : Fin (odds c).card → ℝ) 1, point c t = v := by
  refine ⟨fun k ↦ 2 * (v ((odds c).equivFin.symm k).val -
    (c ((odds c).equivFin.symm k).val : ℝ) / 2), ?_, ?_⟩
  · rw [mem_ball_zero_iff, pi_norm_lt_iff zero_lt_one]
    intro k
    rw [Real.norm_eq_abs, ← h]
    exact abs_of_mid_odd (h _ ▸ mem_odds.mp ((odds c).equivFin.symm k).property)
  · funext i
    by_cases hi : i ∈ odds c
    · rw [point_mem _ hi, Equiv.symm_apply_apply]
      ring
    · rw [point_out _ hi, ← h]
      exact (eq_of_mid_even fun h' ↦ hi (mem_odds.mpr (h i ▸ h'))).symm

variable [Grid I N]

omit [Finite I] in
/-- The action moves centres of cells to centres of cells. -/
theorem smul_half {g : N} {v w : I → ℝ} (h : g • v = w) :
    g • half (fun i ↦ mid (v i)) = half fun i ↦ mid (w i) := by
  obtain ⟨σ, e, t, H⟩ := Grid.form (I := I) g
  funext j
  obtain ⟨i, rfl⟩ := σ.surjective j
  rw [H, ← h]
  change ((e i : ℤ) : ℝ) * ((mid (v i) : ℝ) / 2) + t i = (mid ((g • v) (σ i)) : ℝ) / 2
  rw [H, mid_add, mid_unit]
  push_cast
  ring

theorem card_odds {g : N} {v w : I → ℝ} (h : g • v = w) :
    (odds fun i ↦ mid (v i)).card = (odds fun i ↦ mid (w i)).card := by
  obtain ⟨σ, e, t, H⟩ := Grid.form (I := I) g
  have key (i : I) : Odd (mid (w (σ i))) ↔ Odd (mid (v i)) := by
    rw [← h, H, mid_add, mid_unit]
    rcases Int.units_eq_one_or (e i) with e | e <;> simp [e, parity_simps]
  refine Finset.card_bij (fun i _ ↦ σ i) (fun i hi ↦ ?_) (fun i _ j _ h ↦ σ.injective h)
    fun j hj ↦ ?_
  · exact (mem_odds (c := fun i ↦ mid (w i))).mpr
      ((key i).mpr ((mem_odds (c := fun i ↦ mid (v i))).mp hi))
  · obtain ⟨i, rfl⟩ := σ.surjective j
    exact ⟨i, (mem_odds (c := fun i ↦ mid (v i))).mpr
      ((key i).mp ((mem_odds (c := fun i ↦ mid (w i))).mp hj)), rfl⟩

variable (I N) in
/-- Cells in the same orbit. -/
def cellSetoid : Setoid (I → ℤ) where
  r c d := ∃ g : N, g • half c = half d
  iseqv := ⟨fun c ↦ ⟨1, one_smul _ _⟩, fun ⟨g, h⟩ ↦ ⟨g⁻¹, by rw [← h, inv_smul_smul]⟩,
    fun ⟨g, h⟩ ⟨g', h'⟩ ↦ ⟨g' * g, by rw [mul_smul, h, h']⟩⟩

omit [Finite I] in
theorem mid_half (c : I → ℤ) (i : I) : mid (half c i) = c i := by
  by_cases h : Odd (c i)
  · have := mid_odd h (s := 0) (by simp)
    rwa [zero_div, add_zero] at this
  · exact mid_even h

instance : Finite (Quotient (cellSetoid I N)) := by
  obtain ⟨B, hB⟩ := exists_box (I := I) (N := N)
  let T : Set (I → ℤ) := Set.pi univ fun _ ↦ Icc 0 (2 * ⌈B⌉)
  have hT : Finite T := (Set.Finite.pi fun _ ↦ finite_Icc _ _).to_subtype
  refine Finite.of_surjective (fun c : T ↦ (Quotient.mk (cellSetoid I N) c.val)) fun q ↦ ?_
  obtain ⟨c, rfl⟩ := Quotient.exists_rep q
  obtain ⟨g, hg⟩ := hB (half c)
  let d : I → ℤ := fun i ↦ mid ((g • half c) i)
  have hd : g • half c = half d := by
    have := smul_half (g := g) (v := half c) rfl
    simpa only [mid_half] using this
  refine ⟨⟨d, fun i _ ↦ ?_⟩, Quotient.sound ((cellSetoid I N).iseqv.symm ⟨g, hd⟩)⟩
  have h1 := hg i
  constructor
  · exact add_nonneg (Int.floor_nonneg.mpr h1.1) (Int.ceil_nonneg h1.1)
  · have h2 : ⌈(g • half c) i⌉ ≤ ⌈B⌉ := Int.ceil_le_ceil h1.2
    have h3 : ⌊(g • half c) i⌋ ≤ ⌈(g • half c) i⌉ := Int.floor_le_ceil _
    change ⌊(g • half c) i⌋ + ⌈(g • half c) i⌉ ≤ _
    omega

variable (I N) in
/-- One cube from each orbit gives a finite cell structure of the quotient. -/
theorem cwComplexSpace : CWComplexSpace (Orbits I N) := by
  classical
  refine ⟨inferInstance, ⟨CWDihedral.assemble (ι := Quotient (cellSetoid I N))
    (fun q ↦ (odds q.out).card) (fun q ↦ proj ∘ point q.out) (fun q ↦ ?_) (fun q ↦ ?_)
    ?_ ?_ ?_⟩⟩
  · exact (covering.isCoveringMap.continuous.comp (continuous_point _)).continuousOn
  · intro t ht s hs h
    obtain ⟨g, hg⟩ := proj_eq.mp h
    have h1 := smul_half hg
    simp only [mid_point ht, mid_point hs] at h1
    rw [Grid.free g _ h1, one_smul] at hg
    exact point_injective _ hg
  · intro q r t s ht hs h
    obtain ⟨g, hg⟩ := proj_eq.mp h
    have h1 := smul_half hg
    simp only [mid_point ht, mid_point hs] at h1
    exact Quotient.out_equiv_out.mp ⟨g, h1⟩
  · intro x
    obtain ⟨v, rfl⟩ := covering.surjective x
    let c : I → ℤ := fun i ↦ mid (v i)
    let q : Quotient (cellSetoid I N) := Quotient.mk _ c
    obtain ⟨g, hg⟩ : (cellSetoid I N).r c q.out :=
      (cellSetoid I N).iseqv.symm (Quotient.mk_out (s := cellSetoid I N) c)
    have h1 := half_injective ((smul_half (g := g) (v := v) rfl).symm.trans hg)
    obtain ⟨t, ht, he⟩ := exists_point (c := q.out) (v := g • v) (congrFun h1)
    exact ⟨q, t, ht, by
      change proj (point q.out t) = proj v
      rw [he]
      exact (proj_eq.mpr ⟨g, rfl⟩).symm⟩
  · intro q r t s ht hs h
    obtain ⟨g, hg⟩ := proj_eq.mp h
    have h1 := card_odds hg
    simp only [mid_point hs] at h1
    rw [← h1]
    obtain ⟨k, hk⟩ : ∃ k, |t k| = 1 := by
      by_contra! hne
      have h2 (k) : |t k| ≤ 1 := by
        simpa using (norm_le_pi_norm t k).trans (mem_sphere_zero_iff_norm.mp ht).le
      have : ‖t‖ < 1 := (pi_norm_lt_iff zero_lt_one).mpr fun k ↦
        lt_of_le_of_ne (h2 k) (hne k)
      exact this.ne (mem_sphere_zero_iff_norm.mp ht)
    refine Finset.card_lt_card ((Finset.ssubset_iff_of_subset fun i hi ↦ ?_).mpr
      ⟨((odds q.out).equivFin.symm k).val, ((odds q.out).equivFin.symm k).property, ?_⟩)
    · by_contra hc
      rw [mem_odds, point_out t hc] at hi
      have h3 : ¬Odd (q.out i) := fun h ↦ hc (mem_odds.mpr h)
      exact h3 (by rwa [mid_even h3] at hi)
    · rw [mem_odds, point_mem t ((odds q.out).equivFin.symm k).property]
      simp only [Subtype.coe_eta, Equiv.apply_symm_apply]
      obtain ⟨n, hn⟩ := mem_odds.mp ((odds q.out).equivFin.symm k).property
      rw [hn]
      rcases (abs_eq zero_le_one).mp hk with e | e
      · rw [e, show ((2 * n + 1 : ℤ) : ℝ) / 2 + 1 / 2 = ((n + 1 : ℤ) : ℝ) by push_cast; ring,
          mid_int]
        simp
      · rw [e, show ((2 * n + 1 : ℤ) : ℝ) / 2 + -1 / 2 = ((n : ℤ) : ℝ) by push_cast; ring,
          mid_int]
        simp

end TopologyByExample.OpenProblems.Resolved.FlatGrid
