/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Order.ProjIcc
import Mathlib.Tactic.Linarith

/-!
# The three-sheet relation

A real-valued test determines a closed relation with values in the unit interval.
Over the central strip it has two constant sheets and one descending sheet. At each
extreme there is only one sheet. The descending sheet meets the outer sheets in
the opposite order to the extremes, forcing the crossing obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.UniversalHI

/-- The middle sheet crosses from height one at minus two to zero at two. -/
def middle (t : ℝ) : unitInterval := projIcc 0 1 zero_le_one ((2 - t) / 4)

@[fun_prop] theorem continuous_middle : Continuous middle :=
  continuous_projIcc.comp ((continuous_const.sub continuous_id).div_const _)

theorem middle_zero {t : ℝ} (h : 2 ≤ t) : middle t = 0 :=
  projIcc_of_le_left _ (by linarith)

theorem middle_one {t : ℝ} (h : t ≤ -2) : middle t = 1 :=
  projIcc_of_right_le _ (by linarith)

theorem middle_ne_zero {t : ℝ} (h : t < 2) : middle t ≠ 0 := by
  have hp : 0 < (middle t : ℝ) := lt_max_of_lt_right (lt_min zero_lt_one (by linarith))
  exact fun he ↦ hp.ne' (congrArg Subtype.val he)

theorem middle_ne_one {t : ℝ} (h : -2 < t) : middle t ≠ 1 := by
  have hp : (middle t : ℝ) < 1 := max_lt zero_lt_one (min_lt_of_right_lt (by linarith))
  exact fun he ↦ hp.ne (congrArg Subtype.val he)

/-- The allowed heights at a test value. -/
def Allowed (t : ℝ) (u : unitInterval) : Prop :=
  (t ≤ 3 ∧ u = 0) ∨ (t ∈ Icc (-3) 3 ∧ u = middle t) ∨ (-3 ≤ t ∧ u = 1)

theorem Allowed.zero {t : ℝ} {u : unitInterval} (h : Allowed t u) (ht : t < -3) : u = 0 := by
  rcases h with ⟨_, rfl⟩ | ⟨hu, _⟩ | ⟨hu, _⟩
  · rfl
  · exact (ht.not_ge hu.1).elim
  · exact (ht.not_ge hu).elim

theorem Allowed.one {t : ℝ} {u : unitInterval} (h : Allowed t u) (ht : 3 < t) : u = 1 := by
  rcases h with ⟨hu, _⟩ | ⟨hu, _⟩ | ⟨_, rfl⟩
  · exact (ht.not_ge hu).elim
  · exact (ht.not_ge hu.2).elim
  · rfl

variable {X : Type*} [TopologicalSpace X] {f : X → ℝ} {r : X → unitInterval}

theorem isClosed_allowed (hf : Continuous f) (hr : Continuous r) :
    IsClosed {x | Allowed (f x) (r x)} :=
  ((isClosed_le hf continuous_const).inter (isClosed_eq hr continuous_const)).union
    (((isClosed_Icc.preimage hf).inter (isClosed_eq hr (continuous_middle.comp hf))).union
      ((isClosed_le continuous_const hf).inter (isClosed_eq hr continuous_const)))

theorem left_sheet {S : Set X} (hc : IsPreconnected S) (hf : Continuous f) (hr : Continuous r)
    (h : ∀ x ∈ S, Allowed (f x) (r x)) (hs : ∀ x ∈ S, f x < 2)
    {x : X} (hx : x ∈ S) (hx' : f x < -3) : ∀ y ∈ S, r y = 0 := by
  intro y hy
  by_contra hn
  let L := {z | r z = 0}
  let R := {z | r z = middle (f z)} ∪ {z | r z = 1}
  have hl : IsClosed L := isClosed_eq hr continuous_const
  have hr' : IsClosed R := (isClosed_eq hr (continuous_middle.comp hf)).union
    (isClosed_eq hr continuous_const)
  have hcov : S ⊆ L ∪ R := by
    intro z hz
    rcases h z hz with h | h | h
    · exact .inl h.2
    · exact .inr (.inl h.2)
    · exact .inr (.inr h.2)
  obtain ⟨w, hw, hw', hw''⟩ := isPreconnected_closed_iff.mp hc L R hl hr' hcov
    ⟨x, hx, (h x hx).zero hx'⟩ ⟨y, hy, (hcov hy).resolve_left hn⟩
  rcases hw'' with he | he
  · exact middle_ne_zero (hs w hw) (he.symm.trans hw')
  · exact zero_ne_one (hw'.symm.trans he)

theorem right_sheet {S : Set X} (hc : IsPreconnected S) (hf : Continuous f) (hr : Continuous r)
    (h : ∀ x ∈ S, Allowed (f x) (r x)) (hs : ∀ x ∈ S, -2 < f x)
    {x : X} (hx : x ∈ S) (hx' : 3 < f x) : ∀ y ∈ S, r y = 1 := by
  intro y hy
  by_contra hn
  let L := {z | r z = 0} ∪ {z | r z = middle (f z)}
  let R := {z | r z = 1}
  have hl : IsClosed L := (isClosed_eq hr continuous_const).union
    (isClosed_eq hr (continuous_middle.comp hf))
  have hr' : IsClosed R := isClosed_eq hr continuous_const
  have hcov : S ⊆ L ∪ R := by
    intro z hz
    rcases h z hz with h | h | h
    · exact .inl (.inl h.2)
    · exact .inl (.inr h.2)
    · exact .inr h.2
  obtain ⟨w, hw, hw', hw''⟩ := isPreconnected_closed_iff.mp hc L R hl hr' hcov
    ⟨y, hy, (hcov hy).resolve_right hn⟩ ⟨x, hx, (h x hx).one hx'⟩
  rcases hw' with he | he
  · exact zero_ne_one (he.symm.trans hw'')
  · exact middle_ne_one (hs w hw) (he.symm.trans hw'')

end TopologyByExample.UniversalHI
