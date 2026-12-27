/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinJoint
public import Mathlib.Tactic.Linarith

/-!
# Small uniform changes of a separating family

Use the gap between function values at the specified pair to
measure the allowed error. This works with no global lower
bound for the gaps.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.UrysohnSeparators

open Set Topology Filter

/-- A family separating each pair and depending continuously on it
in the uniform topology. -/
structure Test (X : Type*) [TopologicalSpace X] where
  /-- The separating functions. -/
  f : Pairs X → C(X, ℝ)
  separates : ∀ p, f p p.val.1 ≠ f p p.val.2
  uniform : ∀ p ε, 0 < ε → ∃ U : Set (Pairs X), IsOpen U ∧ p ∈ U ∧
    ∀ q ∈ U, ∀ x, |f q x - f p x| < ε

variable {X : Type*} [TopologicalSpace X]

theorem Strong.has_test (h : Strong X) : Nonempty (Test X) := by
  obtain ⟨-, f, -, hn, hu⟩ := h
  exact ⟨⟨f, hn, hu⟩⟩

namespace Test

variable (T : Test X)

/-- The separation attained by the function at its defining pair. -/
def gap (p : Pairs X) := |T.f p p.val.1 - T.f p p.val.2|

theorem positive (p : Pairs X) : 0 < T.gap p :=
  abs_pos.mpr (sub_ne_zero.mpr (T.separates p))

theorem continuous_gap : Continuous T.gap := by
  have hf := joint_continuous T.uniform
  have ha : Continuous fun p : Pairs X ↦ T.f p p.val.1 :=
    hf.comp (continuous_id.prodMk (continuous_fst.comp continuous_subtypeVal))
  have hb : Continuous fun p : Pairs X ↦ T.f p p.val.2 :=
    hf.comp (continuous_id.prodMk (continuous_snd.comp continuous_subtypeVal))
  exact (ha.sub hb).abs

/-- Simultaneous control of the gap and all evaluations. -/
def Close (p q : Pairs X) : Prop :=
  T.gap p / 2 < T.gap q ∧ T.gap q < 2 * T.gap p ∧
    ∀ x, |T.f q x - T.f p x| < T.gap p / 16

theorem close_nhds (p : Pairs X) : {q | T.Close p q} ∈ 𝓝 p := by
  have hp := T.positive p
  obtain ⟨U, ho, hu, he⟩ := T.uniform p (T.gap p / 16) (by positivity)
  have hg : Set.Ioo (T.gap p / 2) (2 * T.gap p) ∈ 𝓝 (T.gap p) :=
    Ioo_mem_nhds (by linarith) (by linarith)
  filter_upwards [ho.mem_nhds hu, T.continuous_gap.continuousAt.preimage_mem_nhds hg]
    with q hq hm
  exact ⟨hm.1, hm.2, he q hq⟩

end Test

/-- A test near the same third pair still distinguishes the second pair. -/
theorem Test.distinguishes (T : Test X) {p q r : Pairs X}
    (hp : T.Close p r) (hq : T.Close q r) : T.f p q.val.1 ≠ T.f p q.val.2 := by
  have hδ : T.gap p < 4 * T.gap q := by linarith only [hp.1, hq.2.1]
  have hv (x) : |T.f p x - T.f q x| < T.gap q / 2 := by
    have hp' := abs_lt.mp (hp.2.2 x)
    have hq' := abs_lt.mp (hq.2.2 x)
    exact abs_lt.mpr ⟨by linarith, by linarith⟩
  intro e
  have h := abs_sub_le (T.f q q.val.1) (T.f p q.val.1) (T.f q q.val.2)
  rw [abs_sub_comm (T.f q q.val.1) (T.f p q.val.1), e] at h
  have h₁ := hv q.val.1
  rw [e] at h₁
  exact lt_irrefl (T.gap q) (lt_of_le_of_lt h
    ((add_lt_add h₁ (hv q.val.2)).trans_eq (add_halves _)))

end TopologyByExample.UrysohnSeparators
