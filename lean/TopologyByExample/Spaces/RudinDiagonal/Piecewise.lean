/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinDiagonal.LinearLimits
public import TopologyByExample.Theorems.RudinDiagonal.Transversal
public import TopologyByExample.Spaces.RudinDiagonal.Original
public import Mathlib.Topology.GDelta.MetrizableSpace
public import TopologyByExample.Theorems.SmallDiagonalTests

/-!
# Failure of the small diagonal for Rudin's piecewise linear changes

Two successive changes expand a small interval by 9/4 and fix its
left endpoint. Inverting them repeatedly brings a pair of parameters
together while retaining an uncountable common trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

namespace Original

open RudinManifold RudinManifold.Panel

private def quarter : I := ⟨1 / 4, by constructor <;> norm_num⟩

private def three : I := ⟨3 / 4, by constructor <;> norm_num⟩

/-- The fixed depth of the first point. -/
def leftDepth : I := ⟨2 / 5, by constructor <;> norm_num⟩

/-- The depths of the second point as the two changes are inverted. -/
def rightDepth (n : ℕ) : I :=
  ⟨2 / 5 + (4 / 9 : ℝ) ^ n / 20, by
    have h := pow_le_one₀ (show (0 : ℝ) ≤ 4 / 9 by norm_num) (by norm_num) (n := n)
    constructor
    · positivity
    · linarith⟩

private theorem limit_depth : Tendsto rightDepth atTop (𝓝 leftDepth) := by
  rw [tendsto_subtype_rng]
  have h := tendsto_pow_atTop_nhds_zero_of_lt_one
    (show (0 : ℝ) ≤ 4 / 9 by norm_num) (by norm_num)
  simpa only [rightDepth, leftDepth, zero_div, add_zero] using
    (tendsto_const_nhds (x := (2 / 5 : ℝ))).add (h.div_const 20)

private theorem expansion (x : I) (h : 2 / 5 ≤ x.val) (h' : x.val ≤ 9 / 20) :
    (changeHeight quarter (changeHeight three x)).val = (9 / 4) * x.val - 1 / 2 := by
  change (tilt quarter (tilt three x)).val = _
  have he : (tilt three x).val = 2 * x.val * (3 / 4) := by
    unfold tilt
    rw [dite_eq_left (by linarith : x.val ≤ 1 / 2)]
    rfl
  have hs : ¬ (tilt three x).val ≤ 1 / 2 := by rw [he]; linarith
  rw [tilt, dite_eq_right hs]
  change 1 - 2 * (1 - (tilt three x).val) * (1 - 1 / 4) = _
  rw [he]
  ring

private theorem fixed : changeHeight quarter (changeHeight three leftDepth) = leftDepth := by
  apply Subtype.ext
  rw [expansion]
  all_goals norm_num [leftDepth]

private theorem advances (n : ℕ) :
    changeHeight quarter (changeHeight three (rightDepth (n + 1))) = rightDepth n := by
  have h := pow_le_one₀ (show (0 : ℝ) ≤ 4 / 9 by norm_num) (by norm_num) (n := n + 1)
  apply Subtype.ext
  rw [expansion]
  · simp only [rightDepth, pow_succ]
    ring
  · simp only [rightDepth]
    exact le_add_of_nonneg_right (by positivity)
  · simp only [rightDepth]
    linarith

/-- A closed set missing the diagonal meets only countably many
copies of the ordered pair of depths 2/5 and 9/20. -/
theorem countable_pairs {F : Set (Space × Space)} (hF : IsClosed F)
    (hd : Disjoint F (Set.diagonal Space)) : (pairs F leftDepth (rightDepth 0)).Countable := by
  let A (n : ℕ) := pairs F leftDepth (rightDepth n)
  have step (n : ℕ) (K : Set I) (hk : IsClosed K) (hc : (A (n + 1) ∩ K).Countable) :
      (A n ∩ K).Countable := by
    have ht := pull hF three _ _ hk hc
    have hu := pull hF quarter _ _ hk ht
    rw [fixed, advances] at hu
    exact hu
  by_contra h
  have hu := common_closures step h
  obtain ⟨x, hx⟩ := (show (⋂ n, closure (A n)).Nonempty from
    ne_empty_iff_nonempty.mp fun he ↦ hu (he.symm ▸ countable_empty))
  obtain ⟨d, hd', hs⟩ := transversal (p := id) (F := A) (by simp only [image_id]; exact ⟨x, hx⟩)
  simp only [image_id] at hs
  obtain ⟨_, hm, he⟩ := diagonal_limit hF d (fun hc ↦ hu (hc.mono hs))
    tendsto_const_nhds limit_depth hd'
  exact disjoint_left.mp hd hm he

/-- Rudin's piecewise linear atlas does not have a small diagonal. -/
theorem not_small : ¬ SmallDiagonal Space := by
  let f (x : I) := (incl true (x, leftDepth), incl true (x, rightDepth 0))
  have hi : Injective f := fun _ _ h ↦ congrArg (fun z ↦ z.1.pos.1) h
  have hu : ¬ (range f).Countable := by
    intro hc
    have hI : (univ : Set I).Countable :=
      (hc.preimage hi).mono (fun x _ ↦ show f x ∈ range f from ⟨x, rfl⟩)
    rw [← Cardinal.le_aleph0_iff_set_countable, Cardinal.mk_univ,
      Cardinal.mk_Ioo_real zero_lt_one] at hI
    exact Cardinal.aleph0_lt_continuum.not_ge hI
  have ht : range f ⊆ (Set.diagonal Space)ᶜ := by
    rintro _ ⟨x, rfl⟩ he
    have hh := congrArg (fun z : Space ↦ z.pos.2.val)
      (show incl true (x, leftDepth) = incl true (x, rightDepth 0) from he)
    norm_num [incl, leftDepth, rightDepth] at hh
  intro h
  obtain ⟨T, hs, hc, hd⟩ := SmallDiagonal.iff_on.mp h _ ht hu
  have hp := countable_pairs isClosed_closure (disjoint_left.mpr fun _ hm ↦ hd hm)
  refine hc ((hp.image f).mono fun z hz ↦ ?_)
  obtain ⟨x, rfl⟩ := hs hz
  exact ⟨x, subset_closure hz, rfl⟩

/-- Consequently it does not have a Gδ diagonal. -/
theorem not_gdelta : ¬ IsGδ (Set.diagonal Space) := fun h ↦ not_small (SmallDiagonal.of_gdelta h)

end Original

end TopologyByExample.RudinDiagonal
