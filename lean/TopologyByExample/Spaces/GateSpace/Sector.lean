/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Tips
public import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Tactic.Positivity

/-!
# Polish coordinates off the trunk

Use radius, height, the base point and the weights scaled by the
amplitude. This includes the bottom face in the same chart as all
intermediate heights. A weight must attain the amplitude. Equivalently,
for every N with radius times N greater than one, this happens among
the first N weights. The latter condition is closed, as it only
involves a finite union for any given N.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.GateSpace.Sector

open Gate

/-- Radius, height, base point and label weights. -/
abbrev Model (B : Type) := ℝ × ℝ × B × (ℕ → ℝ)

variable {B : Type} [TopologicalSpace B] (π : C(B, Parameters))

/-- The allowed tuples in the region of strictly positive radius and
height strictly below one. -/
def admissible : Set (Model B) := {p |
  p.1 ∈ Ioc 0 1 ∧
  p.2.1 ∈ Ico 0 1 ∧
  p.1 ≤ 1 / (1 + (π p.2.2.1 0 : ℝ)) ∧
  (∀ i, 0 ≤ p.2.2.2 i ∧ p.2.2.2 i ≤ amp p.2.1) ∧
  (∀ i, 0 < p.2.2.2 i → (π p.2.2.1 0 : ℝ) < i ∧
    p.1 ≤ 1 / (1 + (i : ℝ) + (π p.2.2.1 i : ℝ))) ∧
  (∀ i j, i < j ∧ 0 < p.2.2.2 i ∧ 0 < p.2.2.2 j → (π p.2.2.1 i : ℝ) < j) ∧
  (∀ N : ℕ, 1 < p.1 * N → ∃ i : Fin N, p.2.2.2 i = amp p.2.1)}

section

variable {Y : Type} [TopologicalSpace Y] [MetrizableSpace Y]

omit [MetrizableSpace Y] in
private theorem both {P Q : Y → Prop} (hp : IsGδ {p | P p}) (hq : IsGδ {p | Q p}) :
    IsGδ {p | P p ∧ Q p} := hp.inter hq

omit [MetrizableSpace Y] in
private theorem each {P : Y → ℕ → Prop} (hp : ∀ i, IsGδ {p | P p i}) :
    IsGδ {p | ∀ i, P p i} := by
  rw [ofPred_forall]
  exact IsGδ.iInter hp

private theorem implies {P Q : Y → Prop} (hp : IsOpen {p | P p}) (hq : IsGδ {p | Q p}) :
    IsGδ {p | P p → Q p} := by
  simp only [imp_iff_not_or]
  exact hp.isClosed_compl.isGδ.union hq

end

/-- All simultaneous constraints on the scaled coordinates form a
countable intersection of open sets. -/
theorem isGδ_admissible [MetrizableSpace B] : IsGδ (admissible π) := by
  have hr : Continuous (fun p : Model B ↦ p.1) := continuous_fst
  have hh : Continuous (fun p : Model B ↦ p.2.1) := continuous_snd.fst
  have hb : Continuous (fun p : Model B ↦ p.2.2.1) := continuous_snd.snd.fst
  have hw (i : ℕ) : Continuous (fun p : Model B ↦ p.2.2.2 i) :=
    (continuous_apply i).comp continuous_snd.snd.snd
  have hx (i : ℕ) : Continuous (fun p : Model B ↦ (π p.2.2.1 i : ℝ)) :=
    NNReal.continuous_coe.comp ((continuous_apply i).comp (π.continuous.comp hb))
  have ha := continuous_amp.comp hh
  have ho (i : ℕ) : IsOpen {p : Model B | 0 < p.2.2.2 i} := isOpen_lt continuous_const (hw i)
  refine both ?_ (both ?_ (both ?_ (both (each fun i ↦ ?_) (both (each fun i ↦ ?_)
    (both (each fun i ↦ each fun j ↦ ?_) (each fun N ↦ ?_))))))
  · exact ((isOpen_lt continuous_const hr).isGδ.inter (isClosed_le hr continuous_const).isGδ)
  · exact ((isClosed_le continuous_const hh).isGδ.inter (isOpen_lt hh continuous_const).isGδ)
  · exact (isClosed_le hr (continuous_const.div (continuous_const.add (hx 0)) (fun p ↦ by
      change (1 : ℝ) + (π p.2.2.1 0 : ℝ) ≠ 0
      positivity))).isGδ
  · exact both (isClosed_le continuous_const (hw i)).isGδ (isClosed_le (hw i) ha).isGδ
  · refine implies (ho i) (both (isOpen_lt (hx 0) continuous_const).isGδ ?_)
    exact (isClosed_le hr (continuous_const.div (continuous_const.add (hx i)) (fun p ↦ by
      change 1 + (i : ℝ) + (π p.2.2.1 i : ℝ) ≠ 0
      positivity))).isGδ
  · exact implies (isOpen_const.inter ((ho i).inter (ho j)))
      (isOpen_lt (hx i) continuous_const).isGδ
  · apply implies (isOpen_lt continuous_const (hr.mul continuous_const))
    rw [ofPred_exists]
    exact (isClosed_iUnion_of_finite fun i : Fin N ↦ isClosed_eq (hw i) ha).isGδ

end TopologyByExample.GateSpace.Sector
