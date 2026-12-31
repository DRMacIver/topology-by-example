/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Monotone maps with finitely many levels on a nowhere dense set

At a gap just to the left of a chosen point, introduce a fast rise
and then a plateau. Taking a maximum keeps monotonicity and allows
finitely many such plateaux to cover the compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.ArcAvoidance
variable {K : Set ℝ} {δ : ℝ}

private def Covers (K : Set ℝ) (δ : ℝ) (B : Set ℝ) : Prop :=
  ∃ (f : ℝ → ℝ) (S : Set ℝ), Continuous f ∧ Monotone f ∧ S.Finite ∧
    (∀ x, x ≤ f x ∧ f x ≤ x + δ) ∧ (∀ x ∈ K, f x = x ∨ f x ∈ S) ∧ ∀ x ∈ B, x < f x

private theorem Covers.union {A B : Set ℝ} (ha : Covers K δ A)
    (hb : Covers K δ B) : Covers K δ (A ∪ B) := by
  obtain ⟨f, S, hf, hm, hs, hδ, he, ht⟩ := ha
  obtain ⟨g, T, hg, hn, hu, hδ', he', ht'⟩ := hb
  refine ⟨fun x ↦ max (f x) (g x), S ∪ T, hf.max hg, fun x y h ↦ max_le_max (hm h) (hn h),
    hs.union hu, fun x ↦ ⟨(hδ x).1.trans (le_max_left _ _), max_le (hδ x).2 (hδ' x).2⟩,
    fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · dsimp only
    rcases le_total (f x) (g x) with h | h
    · rw [max_eq_right h]
      exact (he' x hx).imp_right Or.inr
    rw [max_eq_left h]
    exact (he x hx).imp_right Or.inl
  · exact hx.elim (fun h ↦ (ht _ h).trans_le (le_max_left _ _))
      (fun h ↦ (ht' _ h).trans_le (le_max_right _ _))

private theorem gap_left (hK : interior K = ∅) (x : ℝ) (hδ : 0 < δ) :
    ∃ a ∈ Ioo (x - δ) x, a ∉ K := by
  by_contra! h
  have hm : x - δ / 2 ∈ interior K := interior_maximal
    (show Ioo (x - δ) x ⊆ K from fun a ha ↦ h a ha) isOpen_Ioo
    (show x - δ / 2 ∈ Ioo (x - δ) x from ⟨by linarith, by linarith⟩)
  rw [hK] at hm
  exact hm

private theorem local_plateau (hk : IsCompact K) (hK : interior K = ∅)
    (hδ : 0 < δ) (x : ℝ) (hx : x ∈ K) : ∃ B ∈ 𝓝[K] x, Covers K δ B := by
  obtain ⟨a, ⟨ha, ha'⟩, hn⟩ := gap_left hK x hδ
  obtain ⟨r, hr, h⟩ := Metric.mem_nhds_iff.mp (hk.isClosed.isOpen_compl.mem_nhds hn)
  let u (t : ℝ) := t + δ / r * (t - a)
  let f (t : ℝ) := max t (min (a + δ) (u t))
  have hm : Monotone u := fun y z hyz ↦ add_le_add hyz
    (mul_le_mul_of_nonneg_left (sub_le_sub hyz (le_refl a)) (div_nonneg hδ.le hr.le))
  have hc : Continuous f := by unfold f u; fun_prop
  have hd (y) (hy : y ∈ K) (hy' : a < y) : a + δ ≤ u y := by
    have hh : r ≤ y - a := by
      by_contra! hh
      exact h (mem_ball.mpr (by rw [Real.dist_eq, abs_of_pos (sub_pos.mpr hy')]; exact hh)) hy
    have hl := mul_le_mul_of_nonneg_left hh (div_nonneg hδ.le hr.le)
    rw [div_mul_cancel₀ _ hr.ne'] at hl
    exact add_le_add hy'.le hl
  have hb : x < f x := lt_of_lt_of_le (by linarith : x < a + δ)
    ((min_eq_left (hd x hx ha')).ge.trans (le_max_right _ _))
  have h₀ (t) (ht : t ≤ a) : f t = t := max_eq_left ((min_le_right _ _).trans
    (add_le_of_nonpos_right (mul_nonpos_of_nonneg_of_nonpos (div_nonneg hδ.le hr.le)
      (sub_nonpos.mpr ht))))
  refine ⟨{t | t < f t}, mem_nhdsWithin_of_mem_nhds
    ((isOpen_lt continuous_id hc).mem_nhds hb), f, {a + δ}, hc,
    fun y z hyz ↦ max_le_max hyz (min_le_min le_rfl (hm hyz)), finite_singleton _,
    fun t ↦ ⟨le_max_left _ _, ?_⟩, fun y hy ↦ ?_, fun _ ht ↦ ht⟩
  · rcases le_total t a with ht | ht
    · rw [h₀ t ht]
      exact le_add_of_nonneg_right hδ.le
    exact max_le (le_add_of_nonneg_right hδ.le) ((min_le_left _ _).trans (by linarith))
  · rcases le_or_gt y a with hy' | hy'
    · exact Or.inl (h₀ y hy')
    unfold f
    rw [min_eq_left (hd y hy hy')]
    rcases le_total y (a + δ) with h' | h'
    · exact Or.inr (max_eq_right h')
    exact Or.inl (max_eq_left h')

/-- A small monotone displacement with finite image on a compact nowhere dense set. -/
theorem plateau (hk : IsCompact K) (hK : interior K = ∅) (hδ : 0 < δ) :
    ∃ f : ℝ → ℝ, Continuous f ∧ Monotone f ∧ (∀ x, x ≤ f x ∧ f x ≤ x + δ) ∧
      (f '' K).Finite := by
  have hc : Covers K δ K := by
    apply hk.induction_on (p := Covers K δ) _ _ _ (local_plateau hk hK hδ)
    · exact ⟨id, ∅, continuous_id, monotone_id, finite_empty,
        fun _ ↦ ⟨le_rfl, le_add_of_nonneg_right hδ.le⟩, fun _ _ ↦ Or.inl rfl, by simp⟩
    · rintro A B hs ⟨f, S, hf, hm, hS, hd, he, ht⟩
      exact ⟨f, S, hf, hm, hS, hd, he, fun x hx ↦ ht x (hs hx)⟩
    · exact fun _ _ ↦ Covers.union
  obtain ⟨f, S, hf, hm, hS, hd, he, ht⟩ := hc
  exact ⟨f, hf, hm, hd, hS.subset (image_subset_iff.mpr fun x hx ↦
    (he x hx).resolve_left (ht x hx).ne')⟩

/-- Increasing approximation to a nondecreasing map of bounded displacement. -/
def approach (t : ℝ) (f : ℝ → ℝ) (x : ℝ) := (1 - t) * x + t * f x

variable {f : ℝ → ℝ} {t : ℝ}

theorem approach_bounds (hd : ∀ x, x ≤ f x ∧ f x ≤ x + δ)
    (ht : t ∈ Icc (0 : ℝ) 1) (x : ℝ) : x ≤ approach t f x ∧ approach t f x ≤ x + δ := by
  have hx := (hd x).1
  have hh := (hd x).2
  unfold approach
  constructor
  · linarith [mul_le_mul_of_nonneg_left hx ht.1]
  linarith [mul_le_mul_of_nonneg_left hh ht.1, mul_le_of_le_one_left
    (by linarith : 0 ≤ δ) ht.2]

theorem approach_strict (hm : Monotone f) (ht : t ∈ Ico (0 : ℝ) 1) :
    StrictMono (approach t f) :=
  fun _ _ h ↦ add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_left h (sub_pos.mpr ht.2))
    (mul_le_mul_of_nonneg_left (hm h.le) ht.1)

theorem approach_surjective (hc : Continuous f) (hd : ∀ x, x ≤ f x ∧ f x ≤ x + δ)
    (ht : t ∈ Icc (0 : ℝ) 1) : Surjective (approach t f) := by
  intro y
  have hδ : 0 ≤ δ := by linarith [(hd y).1, (hd y).2]
  have h : Continuous (approach t f) := by unfold approach; fun_prop
  have hh := approach_bounds hd ht
  obtain ⟨x, _, hx⟩ := intermediate_value_Icc (sub_le_self y hδ) h.continuousOn
    (show y ∈ Icc (approach t f (y - δ)) (approach t f y) from
      ⟨(hh _).2.trans_eq (sub_add_cancel _ _), (hh _).1⟩)
  exact ⟨x, hx⟩

/-- An arbitrarily small order isomorphism can send the compactum
arbitrarily close to a finite set fixed in advance of the tolerance. -/
theorem compress_levels (hk : IsCompact K) (hK : interior K = ∅) {ε : ℝ} (hε : 0 < ε) :
    ∃ F : Set ℝ, F.Finite ∧ ∀ δ : ℝ, 0 < δ → ∃ h : ℝ ≃o ℝ,
      (∀ s, dist (h s) s < ε) ∧ ∀ s ∈ K, ∃ t ∈ F, dist (h s) t < δ := by
  obtain ⟨f, hc, hm, hd, hf⟩ := plateau hk hK (half_pos hε)
  refine ⟨_, hf, fun r hr ↦ ?_⟩
  obtain ⟨u, hu, hu'⟩ := exists_between (lt_min zero_lt_one (div_pos hr (half_pos hε)))
  obtain ⟨h₁, h₂⟩ := lt_min_iff.mp hu'
  have ht : 1 - u ∈ Ico (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
  let g := approach (1 - u) f
  exact ⟨StrictMono.orderIsoOfSurjective g (approach_strict hm ht)
      (approach_surjective hc hd (Ico_subset_Icc_self ht)),
    fun s ↦ by
      have h := approach_bounds hd (Ico_subset_Icc_self ht) s
      change dist (approach (1 - u) f s) s < _
      rw [Real.dist_eq, abs_of_nonneg (sub_nonneg.mpr h.1)]
      linarith [h.2],
    fun s hs ↦ ⟨f s, mem_image_of_mem _ hs, by
      change dist (approach (1 - u) f s) (f s) < _
      rw [Real.dist_eq, abs_lt]
      unfold approach
      constructor <;> linarith [mul_le_mul_of_nonneg_left (hd s).2 hu.le,
        mul_le_mul_of_nonneg_left (hd s).1 hu.le, (lt_div_iff₀ (half_pos hε)).mp h₂]⟩⟩

assert_standard_axioms compress_levels

end TopologyByExample.FixedPointIndex.ArcAvoidance
