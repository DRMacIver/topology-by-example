/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinLevels
public import TopologyByExample.Spaces.VerticalBernsteinWord

/-!
# Levels acceptable for a suffix

Work backwards from one forbidden terminal level.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

namespace Mode

/-- Scale seen by a signed occurrence of the variable. -/
noncomputable def factor (b : Bool) (c : ℂˣ) : ℂˣ := if b then c else c⁻¹

/-- The output region, determined by the input coordinate. -/
noncomputable def output : Mode → Bool → ℂ → Region
  | free, _, _ => none
  | scale c, b, s => some ((factor b c).val * s)

theorem region_act {m : Mode} {f : Motion} (hf : f ∈ m.permits) (b : Bool) (x : V) :
    m.region (act b f x) = m.output b x.1 := by
  cases m with
  | free => rfl
  | scale c =>
    have hc : Scales c f := hf
    cases b
    · exact congrArg some (hc.inv x)
    · exact congrArg some (hc x)

end Mode

variable {G : Subgroup Motion}

/-- On a generic permitted output the next motion moves the point if necessary,
and its first coordinate is acceptable for the remaining steps. -/
def Accept (m : Mode) (β : ℂ) : Steps G → ℂ → Prop
  | [], s => s ≠ β
  | (b, g) :: w, s =>
    ∀ᶠ y in (m.output b s).generic,
      (g.val ≠ 1 → g.val y ≠ y) ∧ Accept m β w (g.val y).1

theorem accept_scale (hG : Admissible G) (c : ℂˣ) (β : ℂ) (w : Steps G) :
    ∀ᶠ z in cocountable, Accept (.scale c) β w z := by
  induction w with
  | nil =>
    apply mem_cocountable.mpr
    exact (Set.countable_singleton β).mono fun z h ↦
      Set.mem_singleton_iff.mpr (not_not.mp (show ¬ z ≠ β from h))
  | cons l w ih =>
    obtain ⟨b, g⟩ := l
    have hv := through_motion (hG g.val g.property) ih
    have hw := through_fixed g.val
    exact through_scale (Mode.factor b c) ((hw.and hv).mono fun _ h ↦ h.1.and h.2)

theorem accept_free (β : ℂ) (w : Steps G) :
    ∀ᶠ z in cocountable, Accept .free β w z := by
  induction w with
  | nil =>
    apply mem_cocountable.mpr
    exact (Set.countable_singleton β).mono fun z h ↦
      Set.mem_singleton_iff.mpr (not_not.mp (show ¬ z ≠ β from h))
  | cons l w ih =>
    obtain ⟨b, g⟩ := l
    apply Eventually.of_forall
    intro z
    refine Eventually.and ?_ (through_varies (varies_none g.val) ih)
    by_cases hg : g.val = 1
    · exact Eventually.of_forall fun _ he ↦ (he hg).elim
    obtain ⟨x, hx⟩ := not_forall.mp (mt Motion.ext hg)
    have h : ∃ y ∈ Region.carrier none, g.val y ≠ y := ⟨x, trivial, hx⟩
    exact (Region.fresh_move h).mono fun _ hy _ ↦ hy

theorem accept_all (β z : ℂ) (b : Bool) (g : G) (w : Steps G) :
    Accept .free β ((b, g) :: w) z := by
  have hh := mem_cocountable.mp (accept_free β ((b, g) :: w))
  obtain ⟨u, hu⟩ := (hh.dense_compl ℂ).nonempty
  exact not_not.mp (show ¬ ¬ Accept .free β ((b, g) :: w) u from hu)

end TopologyByExample.VerticalBernstein
