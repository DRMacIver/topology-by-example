/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Topology.Algebra.Order.Archimedean
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# A locally arc connected space with a countable dispersion set, not a d-space

The points are the reals together with one extra point `dup`. A set is open when its trace on
`ℝ` is open and, if it contains `0` or `dup`, it is the whole space. So `0` and `dup` have the
same neighbourhoods and the space is not `T₀`, hence not a d-space.

* The inclusion of `ℝ` is continuous, so segments are arcs; the map sending `t < 1` to `a + t` and
  `1` to `dup` is an arc from `a` to `dup`. Hence the space is arc connected, and since every
  proper open set misses `0` and `dup`, small open intervals avoiding `0` give arc-connected
  neighbourhoods elsewhere: the space is locally arc connected.
* Removing the countable set `ℚ ∪ {dup}` leaves the irrationals with their usual topology, which
  are totally disconnected (two irrationals are separated by a rational).

The declarations are in the namespace `TopologyByExample.DoubledZeroLine`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval

namespace TopologyByExample.DoubledZeroLine

/-- The reals with a duplicate of `0`. -/
inductive GP : Type
  /-- A real number. -/
  | re (r : ℝ) : GP
  /-- The duplicate of `0`. -/
  | dup : GP

open GP

theorem re_injective : Function.Injective re := fun _ _ h ↦ by cases h; rfl

/-- Open sets: open trace on `ℝ`, and the whole space if they contain `0` or `dup`. -/
instance : TopologicalSpace GP where
  IsOpen U := (re 0 ∈ U ∨ dup ∈ U → U = univ) ∧ IsOpen (re ⁻¹' U)
  isOpen_univ := ⟨fun _ ↦ rfl, isOpen_univ⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun h ↦ ?_, hU.2.inter hV.2⟩
    rcases h with h | h
    · rw [hU.1 (Or.inl h.1), hV.1 (Or.inl h.2), univ_inter]
    · rw [hU.1 (Or.inr h.1), hV.1 (Or.inr h.2), univ_inter]
  isOpen_sUnion S hS := by
    refine ⟨fun h ↦ ?_, ?_⟩
    · rcases h with ⟨u, hu, h⟩ | ⟨u, hu, h⟩
      · exact eq_univ_of_univ_subset ((hS u hu).1 (Or.inl h) ▸ subset_sUnion_of_mem hu)
      · exact eq_univ_of_univ_subset ((hS u hu).1 (Or.inr h) ▸ subset_sUnion_of_mem hu)
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun u hu ↦ (hS u hu).2

theorem isOpen_iff {U : Set GP} :
    IsOpen U ↔ (re 0 ∈ U ∨ dup ∈ U → U = univ) ∧ IsOpen (re ⁻¹' U) := Iff.rfl

theorem continuous_re : Continuous re := continuous_def.2 fun _ hU ↦ hU.2

/-- An open set of reals avoiding `0` is open in `GP`. -/
theorem isOpen_re_image {A : Set ℝ} (hA : IsOpen A) (h0 : (0 : ℝ) ∉ A) : IsOpen (re '' A) := by
  refine ⟨fun h ↦ ?_, by rwa [re_injective.preimage_image]⟩
  rcases h with ⟨a, ha, h⟩ | ⟨a, -, h⟩
  · exact (h0 (re_injective h ▸ ha)).elim
  · cases h

theorem not_dSpace : ¬ DSpace GP := by
  intro h
  have := h.t0
  have hins : Inseparable (re 0) dup := by
    rw [inseparable_iff_forall_isOpen]
    intro s hs
    constructor
    · intro h0; rw [hs.1 (Or.inl h0)]; trivial
    · intro h0; rw [hs.1 (Or.inr h0)]; trivial
  exact absurd hins.eq (by simp)

/-- The arc from `re a` to `dup`. -/
noncomputable def toDup (a : ℝ) : Path (re a) dup where
  toFun t := if (t : ℝ) = 1 then dup else re (a + t)
  continuous_toFun := by
    refine continuous_def.2 fun U hU ↦ ?_
    by_cases hUu : U = univ
    · simp [hUu]
    have hdup : dup ∉ U := fun h ↦ hUu (hU.1 (Or.inr h))
    have : (fun t : I ↦ if (t : ℝ) = 1 then dup else re (a + t)) ⁻¹' U =
        {t : I | (t : ℝ) ≠ 1} ∩ ((fun t : I ↦ a + t) ⁻¹' (re ⁻¹' U)) := by
      ext t
      by_cases ht : t = 1
      · subst ht; simp [hdup]
      · simp [ht]
    rw [this]
    exact (isOpen_ne_fun continuous_subtypeVal continuous_const).inter
      (hU.2.preimage (continuous_const.add continuous_subtypeVal))
  source' := by simp
  target' := by simp

theorem toDup_injective (a : ℝ) : Function.Injective (toDup a) := by
  intro s t h
  change (if (s : ℝ) = 1 then dup else re (a + s)) = if (t : ℝ) = 1 then dup else re (a + t) at h
  by_cases hs : (s : ℝ) = 1 <;> by_cases ht : (t : ℝ) = 1 <;> simp only [hs, ht, ↓reduceIte] at h
  · exact Subtype.ext (hs.trans ht.symm)
  · cases h
  · cases h
  · exact Subtype.ext (by simpa using re_injective h)

/-- The segment arc between two reals inside a convex set, pushed into `GP`. -/
theorem exists_segment {A : Set ℝ} (hA : Convex ℝ A) {a b : ℝ} (ha : a ∈ A) (hb : b ∈ A)
    (hab : a ≠ b) :
    ∃ p : Path (⟨re a, a, ha, rfl⟩ : re '' A) ⟨re b, b, hb, rfl⟩, Function.Injective p := by
  have hmem : ∀ t : I, a + (t : ℝ) * (b - a) ∈ A := fun t ↦ by
    simpa [smul_eq_mul] using hA.add_smul_sub_mem ha hb ⟨t.property.1, t.property.2⟩
  refine ⟨⟨⟨fun t ↦ ⟨re (a + t * (b - a)), _, hmem t, rfl⟩, ?_⟩, ?_, ?_⟩, ?_⟩
  · exact (continuous_re.comp (continuous_const.add
      (continuous_subtypeVal.mul continuous_const))).subtype_mk _
  · simp
  · simp
  · intro s t h
    have h' := re_injective (congrArg Subtype.val h)
    exact Subtype.ext (mul_right_cancel₀ (sub_ne_zero.2 (Ne.symm hab)) (by linarith))

instance : InjectivelyPathConnectedSpace GP := by
  have hre : ∀ a, ∀ y, re a ≠ y → ∃ p : Path (re a) y, Function.Injective p := by
    intro a y hy
    cases y with
    | dup => exact ⟨toDup a, toDup_injective a⟩
    | re b =>
      have hab : a ≠ b := fun h ↦ hy (h ▸ rfl)
      obtain ⟨p, hp⟩ := exists_segment convex_univ (mem_univ a) (mem_univ b) hab
      exact ⟨p.map continuous_subtypeVal, Subtype.val_injective.comp hp⟩
  refine ⟨fun x y hxy ↦ ?_⟩
  cases x with
  | re a => exact hre a y hxy
  | dup =>
    cases y with
    | dup => exact (hxy rfl).elim
    | re b =>
      obtain ⟨p, hp⟩ := hre b dup (by simp)
      exact ⟨p.symm, hp.comp (fun s t h ↦ by simpa using h)⟩

instance : LocallyInjectivelyPathConnectedSpace GP := by
  refine ⟨fun x U hU hxU ↦ ?_⟩
  by_cases hUu : U = univ
  · subst hUu
    exact ⟨univ, isOpen_univ, mem_univ x, subset_rfl,
      injectivelyPathConnectedSpace_of_homeomorph (Homeomorph.Set.univ GP).symm inferInstance⟩
  cases x with
  | dup => exact (hUu (hU.1 (Or.inr hxU))).elim
  | re r =>
    have hr : r ≠ 0 := fun h ↦ hUu (hU.1 (Or.inl (h ▸ hxU)))
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hU.2 r hxU
    set ε := min δ |r| with hε
    have hεpos : 0 < ε := lt_min hδ (abs_pos.2 hr)
    have h0 : (0 : ℝ) ∉ Metric.ball r ε := by
      intro h
      rw [Metric.mem_ball, Real.dist_eq, zero_sub, abs_neg] at h
      exact absurd (h.trans_le (min_le_right _ _)) (lt_irrefl _)
    refine ⟨re '' Metric.ball r ε, isOpen_re_image Metric.isOpen_ball h0,
      ⟨r, Metric.mem_ball_self hεpos, rfl⟩, ?_, ⟨fun p q hpq ↦ ?_⟩⟩
    · rintro _ ⟨s, hs, rfl⟩
      exact hball (Metric.ball_subset_ball (min_le_left _ _) hs)
    · obtain ⟨_, a, ha, rfl⟩ := p
      obtain ⟨_, b, hb, rfl⟩ := q
      exact exists_segment (convex_ball r ε) ha hb (fun h ↦ hpq (by subst h; rfl))

theorem hasCountableDispersionSet : HasCountableDispersionSet GP := by
  refine ⟨insert dup (re '' range ((↑) : ℚ → ℝ)),
    ((countable_range _).image _).insert dup, ?_⟩
  have key : ∀ t ⊆ (insert dup (re '' range ((↑) : ℚ → ℝ)))ᶜ, IsPreconnected t →
      ∀ x y : ℝ, re x ∈ t → re y ∈ t → x < y → False := by
    intro t ht htc x y hx hy hxy
    obtain ⟨q, hxq, hqy⟩ := exists_rat_btwn hxy
    have hirr : ∀ r : ℝ, re r ∈ t → ∀ q' : ℚ, r ≠ q' := fun r hr q' h ↦
      ht hr (mem_insert_of_mem _ ⟨r, ⟨q', h.symm⟩, rfl⟩)
    have hz : ∀ r : ℝ, re r ∈ t → r ≠ 0 := fun r hr h ↦ hirr r hr 0 (by simp [h])
    obtain ⟨z, hzt, ⟨a, ⟨ha, -⟩, rfl⟩, ⟨b, ⟨hb, -⟩, hba⟩⟩ := htc
      (re '' {r | r < q ∧ r ≠ 0}) (re '' {r | (q : ℝ) < r ∧ r ≠ 0})
      (isOpen_re_image ((isOpen_lt continuous_id continuous_const).inter isOpen_ne) (by simp))
      (isOpen_re_image ((isOpen_lt continuous_const continuous_id).inter isOpen_ne) (by simp))
      (fun z hzt ↦ by
        cases z with
        | dup => exact (ht hzt (mem_insert _ _)).elim
        | re r =>
          rcases lt_or_gt_of_ne (hirr r hzt q) with h | h
          · exact Or.inl ⟨r, ⟨h, hz r hzt⟩, rfl⟩
          · exact Or.inr ⟨r, ⟨h, hz r hzt⟩, rfl⟩)
      ⟨re x, hx, x, ⟨hxq, hz x hx⟩, rfl⟩ ⟨re y, hy, y, ⟨hqy, hz y hy⟩, rfl⟩
    rw [re_injective hba] at hb
    linarith
  intro t ht htc p hp p' hp'
  cases p with
  | dup => exact (ht hp (mem_insert _ _)).elim
  | re x =>
    cases p' with
    | dup => exact (ht hp' (mem_insert _ _)).elim
    | re y =>
      rcases lt_trichotomy x y with h | rfl | h
      · exact (key t ht htc x y hp hp' h).elim
      · rfl
      · exact (key t ht htc y x hp' hp h).elim

end TopologyByExample.DoubledZeroLine
