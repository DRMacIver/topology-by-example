/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.GeneralLayer037
public import Mathlib.Topology.Algebra.Group.Quotient

/-!
# Finite step functions up to simultaneous translation

Use the disagreement metric on the Hartman–Mycielski group from Lucas Wiman's
solution to TbeOp3572. Restrict to functions with finitely many cuts. Including
the endpoint one among the cuts allows a nonidentity value on the last interval.
Constant functions on the unit interval act on this subgroup by left translation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.StepOrbits

open Set OpenProblems.Solutions.TbeOp3572 OpenProblems.Solutions.TbeOp3572.StepGroup

variable {G : Type} [Group G]

/-- The cuts in `T` suffice to determine the value at every nonnegative time. -/
def Controlled (T : Finset ℝ) (f : Step G) : Prop :=
  (∀ t ∈ T, t ∈ Ioc (0 : ℝ) 1) ∧
  ∀ x y : ℝ, 0 ≤ x → 0 ≤ y → (∀ t ∈ T, x < t ↔ y < t) → f x = f y

/-- The subgroup of functions determined by finitely many cuts. -/
def pieces (G : Type) [Group G] : Subgroup (Step G) where
  carrier := {f | ∃ T, Controlled T f}
  one_mem' := ⟨∅, by simp [Controlled]⟩
  mul_mem' := by
    rintro f g ⟨S, hS, hf⟩ ⟨T, hT, hg⟩
    refine ⟨S ∪ T, fun t ht ↦ (Finset.mem_union.mp ht).elim (hS t) (hT t),
      fun x y hx hy h ↦ ?_⟩
    exact congrArg₂ (· * ·) (hf x y hx hy fun t ht ↦ h t (Finset.mem_union_left _ ht))
      (hg x y hx hy fun t ht ↦ h t (Finset.mem_union_right _ ht))
  inv_mem' := by
    rintro f ⟨T, hT, hf⟩
    exact ⟨T, hT, fun x y hx hy h ↦ congrArg Inv.inv (hf x y hx hy h)⟩

/-- Finite step functions, with the distance inherited from the whole group. -/
abbrev Total (G : Type) [Group G] := ↥(pieces G)

/-- A single label on the initial segment of length `r`, clamped to the unit interval. -/
def segment (g : G) (r : ℝ) : Total G :=
  ⟨pulse G g r, by
    let t := max 0 (min r 1)
    by_cases ht : 0 < t
    · refine ⟨{t}, ?_, fun x y hx hy h ↦ ?_⟩
      · simpa using (show t ∈ Ioc (0 : ℝ) 1 from
          ⟨ht, max_le zero_le_one (min_le_right _ _)⟩)
      · simp only [pulse_apply, hx, hy, true_and, show max 0 (min r 1) = t from rfl,
          h t (Finset.mem_singleton_self _)]
    · refine ⟨∅, by simp, fun x y hx hy _ ↦ ?_⟩
      have hle := le_of_not_gt ht
      simp only [pulse_apply, show max 0 (min r 1) = t from rfl,
        not_lt.mpr (hle.trans hx), not_lt.mpr (hle.trans hy), and_false, ↓reduceIte]⟩

theorem continuous_segment (g : G) : Continuous (segment g) :=
  (continuous_pulse g).subtype_mk _

/-- The inclusion as functions constant on the entire half-open unit interval. -/
def constant (G : Type) [Group G] : G →* Total G where
  toFun g := segment g 1
  map_one' := by
    refine Subtype.ext (StepGroup.ext fun t ↦ ?_)
    simp [segment, pulse_apply]
  map_mul' g h := by
    refine Subtype.ext (StepGroup.ext fun t ↦ ?_)
    change pulse G (g * h) 1 t = pulse G g 1 t * pulse G h 1 t
    simp only [pulse_apply]
    split <;> simp

theorem constant_apply (g : G) (t : ℝ) (ht : t ∈ Ico (0 : ℝ) 1) :
    (constant G g).val t = g := by
  change pulse G g 1 t = g
  simp [pulse_apply, ht.1, ht.2]

instance : MulAction G (Total G) := MulAction.compHom (Total G) (constant G)

theorem smul_def (g : G) (x : Total G) : g • x = constant G g * x := rfl

/-- The quotient by simultaneous left translation of all labels. -/
abbrev Space (G : Type) [Group G] := Quotient (MulAction.orbitRel G (Total G))

/-- Send a finite step function to its orbit. -/
def project : Total G → Space G := Quotient.mk _

end TopologyByExample.StepOrbits
