/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SignChanges
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Tactic
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.UrysohnsLemma

/-!
# A diagonal sequence of functions on a product of spheres

Let `Z` be the product of the spheres of the dimensions `2 ^ 3, 2 ^ 4, …`, with indices `0, 1, …`,
and let `f` be the map on `Z` which identifies two points if their coordinates agree up to signs. We
construct continuous real functions `s₁, s₂, …` on `Z` such that `sₖ` is odd in the factor with
index `k` and even in all other factors, and such that `f` is not injective on any nondegenerate
continuum in the set of the common zeros of these functions.

There are countably many continuous functions `vₖ` on the image of `f`, with values in the unit
interval, which separate each two points by the values `0` and `1`. On the set of all points with
`vₖ (f z) = 1 / (l + 1)`, the function `sₖ` is a multiple of the member with the index `l` of a
dense sequence of functions with the required symmetry. If `f` is injective on a continuum `C` which
contains two points, then some `vₖ ∘ f` takes all values of the unit interval on `C`, and there is a
function with the required symmetry which is equal to one on `C`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.OrbitZeros

open Solutions.CantorOrbit (Sphere antipode antipode_antipode)

/-! ### The map -/

/-- The values of the map: matrices of products of coordinates. -/
abbrev Matrices : Type := ∀ j : ℕ, Fin (2 ^ (j + 3) + 1) → Fin (2 ^ (j + 3) + 1) → ℝ

/-- The map which identifies each point of each sphere with its antipode. -/
def pairs (z : Spheres) : Matrices := fun j a b ↦ (z j).val a * (z j).val b

theorem continuous_pairs : Continuous pairs := by
  refine continuous_pi fun j ↦ continuous_pi fun a ↦ continuous_pi fun b ↦ ?_
  have h (c) : Continuous fun z : Spheres ↦ (z j).val c :=
    (continuous_apply c).comp (continuous_subtypeVal.comp (continuous_apply j))
  exact (h a).mul (h b)

theorem pairs_act (p : ℕ → Prop) (z : Spheres) : pairs (act p z) = pairs z := by
  funext j a b
  by_cases h : p j
  · change (act p z j).val a * (act p z j).val b = _
    rw [act_of h]
    exact neg_mul_neg _ _
  · change (act p z j).val a * (act p z j).val b = _
    rw [act_of_not h]
    rfl

theorem eq_or_eq_of_pairs {z z' : Spheres} (h : pairs z' = pairs z) (j : ℕ) :
    z' j = z j ∨ z' j = antipode (z j) := by
  have h1 (a b) : (z' j).val a * (z' j).val b = (z j).val a * (z j).val b :=
    congrFun (congrFun (congrFun h j) a) b
  obtain ⟨a, ha⟩ : ∃ a, (z j).val a ≠ 0 := by
    by_contra! h0
    have := (z j).property
    simp [h0] at this
  rcases mul_self_eq_mul_self_iff.1 (h1 a a) with h2 | h2
  · refine Or.inl (Subtype.ext (funext fun b ↦ mul_left_cancel₀ ha ?_))
    rw [← h1, h2]
  · refine Or.inr (Subtype.ext (funext fun b ↦ mul_left_cancel₀ ha ?_))
    change _ = (z j).val a * -(z j).val b
    rw [mul_neg, ← h1, h2]
    ring

/-- The map has totally disconnected fibres. -/
theorem subsingleton_of_pairs {t : Set Spheres} (ht : IsPreconnected t)
    (h : ∀ z ∈ t, ∀ z' ∈ t, pairs z' = pairs z) : t.Subsingleton := by
  intro z hz z' hz'
  funext j
  exact ht.constant_of_mapsTo (T := {z j, antipode (z j)}) (toFinite _).isDiscrete
    (continuous_apply j).continuousOn (fun w hw ↦ eq_or_eq_of_pairs (h z hz w hw) j) hz hz'

/-! ### Separation -/

private abbrev Index : Type :=
  (Σ j : ℕ, Fin (2 ^ (j + 3) + 1) × Fin (2 ^ (j + 3) + 1)) × ℚ × ℚ

private def sep₀ (i : Index) (y : Matrices) : ℝ :=
  max 0 (min 1 ((y i.1.1 i.1.2.1 i.1.2.2 - i.2.1) / (i.2.2 - i.2.1)))

private theorem exists_sep : ∃ w : ℕ → Matrices → ℝ, (∀ k, Continuous (w k)) ∧
    ∀ y y', y ≠ y' → ∃ k, w k y = 0 ∧ w k y' = 1 := by
  have : Nonempty Index := ⟨⟨⟨0, 0, 0⟩, 0, 0⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat Index
  refine ⟨fun k ↦ sep₀ (e k), fun k ↦ ?_, fun y y' hne ↦ ?_⟩
  · have h : Continuous fun y : Matrices ↦ y (e k).1.1 (e k).1.2.1 (e k).1.2.2 :=
      (continuous_apply _).comp ((continuous_apply _).comp (continuous_apply _))
    exact continuous_const.max (continuous_const.min ((h.sub continuous_const).div_const _))
  · obtain ⟨j, hj⟩ := Function.ne_iff.1 hne
    obtain ⟨a, ha⟩ := Function.ne_iff.1 hj
    obtain ⟨b, hb⟩ := Function.ne_iff.1 ha
    rcases lt_or_gt_of_ne hb with h | h
    · obtain ⟨p, h1, h2⟩ := exists_rat_btwn h
      obtain ⟨q, h3, h4⟩ := exists_rat_btwn h2
      obtain ⟨k, hk⟩ := he ⟨⟨j, a, b⟩, p, q⟩
      refine ⟨k, ?_, ?_⟩
      · change sep₀ (e k) y = 0
        rw [hk]
        exact max_eq_left ((min_le_right _ _).trans
          (div_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith)))
      · change sep₀ (e k) y' = 1
        rw [hk]
        change max 0 (min 1 ((y' j a b - p) / (q - p))) = 1
        rw [min_eq_left ((one_le_div (by linarith)).2 (by linarith)), max_eq_right zero_le_one]
    · obtain ⟨p, h1, h2⟩ := exists_rat_btwn h
      obtain ⟨q, h3, h4⟩ := exists_rat_btwn h1
      obtain ⟨k, hk⟩ := he ⟨⟨j, a, b⟩, p, q⟩
      refine ⟨k, ?_, ?_⟩
      · change sep₀ (e k) y = 0
        rw [hk]
        exact max_eq_left ((min_le_right _ _).trans
          (div_nonpos_of_nonneg_of_nonpos (by linarith) (by linarith)))
      · change sep₀ (e k) y' = 1
        rw [hk]
        change max 0 (min 1 ((y' j a b - p) / (q - p))) = 1
        rw [min_eq_left ((one_le_div_of_neg (by linarith)).2 (by linarith)),
          max_eq_right zero_le_one]

/-! ### Peaks -/

private def bump (l : ℕ) (t : ℝ) : ℝ := max 0 (1 - (l + 1) * (l + 2) * |t - 1 / (l + 1)|)

private theorem continuous_bump (l : ℕ) : Continuous (bump l) := by
  unfold bump
  fun_prop

private theorem abs_bump_le (l : ℕ) (t : ℝ) : |bump l t| ≤ 1 := by
  rw [abs_of_nonneg (le_max_left _ _)]
  refine max_le zero_le_one (sub_le_self _ (by positivity))

private theorem bump_self (l : ℕ) : bump l (1 / (l + 1)) = 1 := by
  simp [bump]

private theorem bump_of_ne {l m : ℕ} (h : m ≠ l) : bump l (1 / (m + 1)) = 0 := by
  refine max_eq_left (sub_nonpos.2 ?_)
  have h1 : (1 : ℝ) / (m + 1) - 1 / (l + 1) = (l - m) / ((m + 1) * (l + 1)) := by
    field_simp
    ring
  have h2 : (m + 1 : ℝ) ≤ (l + 2) * |(l : ℝ) - m| := by
    rcases lt_or_gt_of_ne h with h | h
    · have h3 : (m + 1 : ℝ) ≤ l := by exact_mod_cast h
      rw [abs_of_nonneg (by linarith)]
      nlinarith
    · have h3 : (l + 1 : ℝ) ≤ m := by exact_mod_cast h
      rw [abs_of_nonpos (by linarith)]
      nlinarith [(Nat.cast_nonneg l : (0 : ℝ) ≤ l)]
  rw [h1, abs_div, abs_of_pos (show (0 : ℝ) < (m + 1) * (l + 1) by positivity), mul_div_assoc',
    le_div_iff₀ (by positivity)]
  have h4 : (0 : ℝ) ≤ l + 1 := by positivity
  nlinarith [mul_le_mul_of_nonneg_left h2 h4]

/-! ### The functions -/

/-- The functions of norm at most one which are odd in exactly one factor. -/
private def odds (k : ℕ) : Set C(Spheres, ℝ) := {s | IsOdd k s ∧ ∀ z, |s z| ≤ 1}

private theorem exists_dense (k : ℕ) : ∃ e : ℕ → C(Spheres, ℝ), (∀ l, e l ∈ odds k) ∧
    ∀ s ∈ odds k, ∃ l, ∀ z, |e l z - s z| < 1 := by
  have : Nonempty (odds k) :=
    ⟨⟨0, ⟨fun z ↦ by simp, fun j _ z ↦ by simp⟩, fun z ↦ by simp⟩⟩
  refine ⟨fun l ↦ (denseSeq (odds k) l).val, fun l ↦ (denseSeq (odds k) l).property,
    fun s hs ↦ ?_⟩
  obtain ⟨l, hl⟩ := (denseRange_denseSeq (odds k)).exists_dist_lt ⟨s, hs⟩ zero_lt_one
  refine ⟨l, fun z ↦ ?_⟩
  rw [dist_comm] at hl
  exact (ContinuousMap.dist_apply_le_dist (f := (denseSeq (odds k) l).val) (g := s) z).trans_lt hl

private theorem exists_diagonal (k : ℕ) {w : Matrices → ℝ} (hw : Continuous w) :
    ∃ s : Spheres → ℝ, Continuous s ∧ IsOdd k s ∧
      ∀ s' ∈ odds k, ∃ l : ℕ, ∀ z, w (pairs z) = 1 / (l + 1) → s z = 0 → |s' z| < 1 := by
  obtain ⟨e, he, hd⟩ := exists_dense k
  let F (l : ℕ) (z : Spheres) : ℝ := (1 / 2) ^ l * (bump l (w (pairs z)) * e l z)
  have hF (l : ℕ) (z : Spheres) : ‖F l z‖ ≤ (1 / 2) ^ l := by
    rw [Real.norm_eq_abs, abs_mul, abs_mul, abs_of_nonneg (by positivity)]
    exact mul_le_of_le_one_right (by positivity)
      ((mul_le_mul (abs_bump_le _ _) ((he l).2 z) (abs_nonneg _) zero_le_one).trans_eq
        (one_mul 1))
  refine ⟨fun z ↦ ∑' l, F l z, continuous_tsum (fun l ↦ continuous_const.mul
    (((continuous_bump l).comp (hw.comp continuous_pairs)).mul (e l).continuous))
    summable_geometric_two hF, ⟨fun z ↦ ?_, fun j hj z ↦ ?_⟩, fun s' hs' ↦ ?_⟩
  · rw [← tsum_neg]
    refine tsum_congr fun l ↦ ?_
    simp only [F]
    rw [pairs_act, (he l).1.1]
    ring
  · refine tsum_congr fun l ↦ ?_
    simp only [F]
    rw [pairs_act, (he l).1.2 j hj]
  · obtain ⟨l, hl⟩ := hd s' hs'
    refine ⟨l, fun z hz h0 ↦ ?_⟩
    have h1 : ∑' m, F m z = F l z := tsum_eq_single l fun m hm ↦ by
      simp only [F]
      rw [hz, bump_of_ne hm.symm]
      ring
    have h2 : F l z = (1 / 2) ^ l * e l z := by
      simp only [F]
      rw [hz, bump_self, one_mul]
    have h3 : e l z = 0 := by
      have h4 : (1 / 2 : ℝ) ^ l * e l z = 0 := by rw [← h2, ← h1]; exact h0
      exact (mul_eq_zero.1 h4).resolve_left (by positivity)
    have h5 := hl z
    rwa [h3, zero_sub, abs_neg] at h5

/-- If the map is injective on a compact set, then some odd function is equal to one on this set. -/
private theorem exists_odd_eq_one (k : ℕ) {C : Set Spheres} (hC : IsCompact C)
    (hinj : InjOn pairs C) : ∃ s ∈ odds k, ∀ z ∈ C, s z = 1 := by
  let τ : Spheres → Spheres := act (· = k)
  have hτ : Continuous τ := continuous_act _
  let θ (z : Spheres) : Sphere (2 ^ (k + 3)) × Matrices := (z k, pairs z)
  have hθ : Continuous θ := (continuous_apply k).prodMk continuous_pairs
  obtain ⟨h, h0, h1, h2⟩ := exists_continuous_zero_one_of_isClosed
    ((hC.image hτ).image hθ).isClosed (hC.image hθ).isClosed (by
      rw [Set.disjoint_left]
      rintro - ⟨-, ⟨z', hz', rfl⟩, rfl⟩ ⟨z, hz, h⟩
      have h3 : pairs z = pairs z' := (congrArg Prod.snd h).trans (pairs_act _ _)
      obtain rfl := hinj hz hz' h3
      have h4 : z k = τ z k := congrArg Prod.fst h
      rw [show τ z k = _ from act_of (p := (· = k)) rfl z] at h4
      exact antipode_ne' _ h4.symm)
  refine ⟨⟨fun z ↦ h (θ z) - h (θ (τ z)), (h.continuous.comp hθ).sub
    (h.continuous.comp (hθ.comp hτ))⟩, ⟨⟨fun z ↦ ?_, fun j hj z ↦ ?_⟩, fun z ↦ ?_⟩, fun z hz ↦ ?_⟩
  · change h (θ (τ z)) - h (θ (τ (τ z))) = -(h (θ z) - h (θ (τ z)))
    rw [show τ (τ z) = z from act_self _ _]
    ring
  · have h3 (z : Spheres) : θ (act (· = j) z) = θ z :=
      Prod.ext (act_of_not (p := (· = j)) hj.symm z) (pairs_act _ _)
    change h (θ (act (· = j) z)) - h (θ (τ (act (· = j) z))) = h (θ z) - h (θ (τ z))
    rw [show τ (act (· = j) z) = act (· = j) (τ z) from act_comm _ _ _, h3, h3]
  · have h3 := h2 (θ z)
    have h4 := h2 (θ (τ z))
    exact abs_le.2 ⟨by change _ ≤ h _ - h _; linarith [h3.1, h4.2],
      by change h _ - h _ ≤ _; linarith [h3.2, h4.1]⟩
  · change h (θ z) - h (θ (τ z)) = 1
    rw [h1 ⟨z, hz, rfl⟩, h0 ⟨_, ⟨z, hz, rfl⟩, rfl⟩]
    simp

/-- The diagonal sequence of functions. -/
theorem exists_functions : ∃ s : ℕ → Spheres → ℝ, (∀ k, Continuous (s k)) ∧
    (∀ k, IsOdd (k + 1) (s k)) ∧ ∀ C : Set Spheres, IsCompact C → IsPreconnected C →
      (∀ z ∈ C, ∀ k, s k z = 0) → InjOn pairs C → C.Subsingleton := by
  obtain ⟨w, hw, hsep⟩ := exists_sep
  choose s hs hodd hkill using fun k ↦ exists_diagonal (k + 1) (hw k)
  refine ⟨s, hs, hodd, fun C hC hCc h0 hinj z hz z' hz' ↦ ?_⟩
  by_contra hne
  obtain ⟨k, h1, h2⟩ := hsep _ _ fun h ↦ hne (hinj hz hz' h)
  obtain ⟨s', hs', h3⟩ := exists_odd_eq_one (k + 1) hC hinj
  obtain ⟨l, hl⟩ := hkill k s' hs'
  obtain ⟨c, hc, hcl⟩ := hCc.intermediate_value hz hz'
    ((hw k).comp continuous_pairs).continuousOn
    (show (1 / (l + 1) : ℝ) ∈ Icc (w k (pairs z)) (w k (pairs z')) from by
      rw [h1, h2]
      exact ⟨by positivity, (div_le_one (by positivity)).2
        (by linarith [Nat.cast_nonneg (α := ℝ) l])⟩)
  have h4 := hl c hcl (h0 c hc k)
  rw [h3 c hc, abs_one] at h4
  exact lt_irrefl _ h4

end TopologyByExample.OpenProblems.Resolved.OrbitZeros
