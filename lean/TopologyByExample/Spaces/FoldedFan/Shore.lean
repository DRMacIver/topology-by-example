/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FoldedFan.Dendroid
public import TopologyByExample.Theorems.ShoreSets
import Mathlib.Order.CompleteLatticeIntervals
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Both marked layers are shore sets

On every spoke with a positive fold at a given level the spine misses that
level. Such spines have dense union since they occur arbitrarily close
to every address, with arbitrarily small positive radius.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.FoldedFan


/-- The parameter value of a marked height. -/
def height (b : Bool) : Height := ⟨mark b, by cases b <;> norm_num [mark]⟩

/-- All points at one of the marked heights. -/
def layer (b : Bool) : Set Space := range (fun c => point c (height b))

theorem closed_layer (b : Bool) : IsClosed (layer b) :=
  (isCompact_range (continuous_quot.comp (continuous_id.prodMk
    (continuous_const (y := height b))))).isClosed

theorem avoids_apex (b : Bool) : apex ∉ layer b := by
  rintro ⟨c, h⟩
  exact point_ne_apex c (t := height b) (by cases b <;> norm_num [height, mark]) h

theorem disjoint_layers : Disjoint (layer false) (layer true) := by
  rw [disjoint_left]
  rintro _ ⟨c, rfl⟩ ⟨d, hd⟩
  have he := address_eq hd (point_ne_apex d (by norm_num [height, mark]))
  subst d
  rcases equal_height hd with h | h
  · norm_num [height, mark] at h
  have hs := h.1
  norm_num [height, mark] at hs
  rcases level_cases c with h | h <;> linarith

/-- The path along a spoke without the interior of its folded arm. -/
def spine (c : Address) : Set Space := first c ∪ last c

theorem compact_spine (c : Address) : IsCompact (spine c) :=
  ((closed_first c).union (closed_last c)).isCompact

theorem connected_spine (c : Address) : IsConnected (spine c) := by
  have : Fact ((0 : ℝ) ≤ 4) := ⟨by norm_num⟩
  have h₁ : IsConnected (first c) :=
    (isConnected_Iic (a := joint c)).image _ (continuous_point c).continuousOn
  have h₂ : IsConnected (last c) :=
    (isConnected_Ici (a := upper c)).image _ (continuous_point c).continuousOn
  exact h₁.union ⟨_, joint_mem c⟩ h₂

theorem apex_spine (c : Address) : apex ∈ spine c :=
  .inl ⟨start, le_trans (by norm_num : (0 : ℝ) ≤ 1 / 2) (limits c).1, point_start c⟩

/-- A positive fold leaves the central height off the spine. -/
theorem misses {b : Bool} {c : Address} (he : level c = mark b) (hp : 0 < radius c) :
    Disjoint (spine c) (layer b) := by
  rw [disjoint_left]
  rintro x hx ⟨d, rfl⟩
  have ht : ∃ t : Height, point c t = point d (height b) ∧
      (t.val ≤ low c ∨ high c ≤ t.val) := by
    rcases hx with ⟨t, h, e⟩ | ⟨t, h, e⟩
    · exact ⟨t, e, .inl h⟩
    exact ⟨t, e, .inr h⟩
  obtain ⟨t, h, ht⟩ := ht
  have hh : 0 < (height b).val := by cases b <;> norm_num [height, mark]
  have := address_eq h.symm (point_ne_apex d hh)
  subst d
  have hv : t.val = level c := by
    have eq : (height b).val = level c := he.symm
    rcases equal_height h with e | e
    · exact e.trans eq
    linarith [e.1]
  unfold low high at ht
  rcases ht with h | h <;> linarith

private theorem approximate (b : Bool) (c : Address) (t : Height) :
    ∃ s : ℕ → Height, Tendsto s atTop (𝓝 t) ∧
      ∀ᶠ n in atTop, point (near c b n) (s n) ∈ spine (near c b n) := by
  have hr : Tendsto (fun n => radius (near c b n)) atTop (𝓝 0) := by
    simp_rw [radius_near]
    exact size_tendsto.comp (tendsto_add_atTop_nat 1)
  rcases lt_trichotomy t.val (mark b) with h | h | h
  · refine ⟨fun _ => t, tendsto_const_nhds, ?_⟩
    filter_upwards [hr.eventually (gt_mem_nhds (sub_pos.mpr h))] with n hn
    refine .inl ⟨t, ?_, rfl⟩
    change t.val ≤ low (near c b n)
    rw [low, level_near]
    linarith
  · refine ⟨fun n => joint (near c b n), tendsto_subtype_rng.mpr ?_,
      Eventually.of_forall fun n => .inl (joint_mem _).1⟩
    change Tendsto (fun n => level (near c b n) - radius (near c b n)) atTop (𝓝 t.val)
    simp_rw [level_near, h]
    simpa only [sub_zero] using (tendsto_const_nhds (x := mark b)).sub hr
  refine ⟨fun _ => t, tendsto_const_nhds, ?_⟩
  filter_upwards [hr.eventually (gt_mem_nhds (sub_pos.mpr h))] with n hn
  refine .inr ⟨t, ?_, rfl⟩
  change high (near c b n) ≤ t.val
  rw [high, level_near]
  linarith

theorem shore_layer (b : Bool) : ShoreSets.IsShore (layer b) := by
  refine ShoreSets.of_dense (avoids_apex b) fun x => ?_
  obtain ⟨c, t, rfl⟩ := exists_rep x
  obtain ⟨s, hs, h⟩ := approximate b c t
  have ht : Tendsto (fun n => point (near c b n) (s n)) atTop (𝓝 (point c t)) :=
    (continuous_quot.tendsto (c, t)).comp ((near_tendsto c b).prodMk_nhds hs)
  apply mem_closure_of_tendsto ht
  filter_upwards [h] with n hn
  exact ⟨_, compact_spine _, connected_spine _, misses (level_near c b n)
    (by rw [radius_near, size]; positivity), apex_spine _, hn⟩

end TopologyByExample.FoldedFan
