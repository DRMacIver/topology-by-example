/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Rigid.Heights

/-!
# Choosing graph points by transfinite recursion

A stage fixes two heights at a fresh label. For every other fresh label
reached by its tests it fixes a common height avoiding all those outputs.
Every later stage avoids old labels and all labels reachable from the old
points using the later stage's own tests.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Cardinal Topology Function
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449.Rigid

/-- The choices made at one stage of the construction. -/
structure Choice where
  /-- A new label witnessing the tests at this stage. -/
  label : R
  /-- Heights of the two points over this label. -/
  heights : Z
  /-- A common height for any other newly reached label. -/
  other : R

/-- The indicated point on the selected pair. -/
def Choice.p (v : Choice) (b : Bool) := point v.label v.heights b

/-- Heights to be assigned if a label is covered first at this stage. -/
def Choice.height (v : Choice) (b : Bool) (t : R) : R := by
  classical
  exact if t = v.label then (v.p b).2 else v.other

/-- The labels reached at this stage, including its main label. -/
def covers (Q : ℕ → Code) (v : Choice) : Set R :=
  insert v.label (range fun i : ℕ × Bool ↦ (eval (Q i.1) (v.p i.2)).1)

/-- The labels to avoid because of one previous stage and the current tests. -/
def forbidden (P : ℕ → Code) (v : Choice) (Q : ℕ → Code) : Set R :=
  covers P v ∪ ⋃ i : ℕ × Bool, (fun t ↦ (eval (Q i.1) (t, v.height i.2 t)).1) '' covers P v

/-- Each old stage excludes at most countably many labels. -/
theorem forbidden_countable (P : ℕ → Code) (v : Choice) (Q : ℕ → Code) :
    (forbidden P v Q).Countable := by
  have hc : (covers P v).Countable := (countable_range _).insert _
  exact hc.union (countable_iUnion fun _ ↦ hc.image _)

/-- The tests neither swap heights nor output the reserve height. -/
def Good (Q : ℕ → Code) (v : Choice) : Prop :=
  (∀ n b, ¬ Reads (Q n) (v.p b) (v.p (!b))) ∧
  ∀ n b, (eval (Q n) (v.p b)).2 ≠ v.other

private theorem fresh {s : Set R} (h : #s < 𝔠) : ∃ r, r ∉ s := by
  by_contra! hn
  rw [eq_univ_of_forall hn, mk_univ, mk_unitInterval] at h
  exact lt_irrefl _ h

private theorem new_choice (Q : Stage → ℕ → Code) (i : Stage) (v : Iio i → Choice) :
    ∃ w, Good (Q i) w ∧ ∀ j : Iio i, w.label ∉ forbidden (Q j) (v j) (Q i) := by
  let F (j : Iio i) := forbidden (Q j) (v j) (Q i)
  have hsmall : #(⋃ j, F j) < 𝔠 := by
    have h : (⨆ j, #(F j)) ≤ ℵ₀ :=
      ciSup_le' fun _ ↦ le_aleph0_iff_set_countable.mpr (forbidden_countable _ _ _)
    exact (mk_iUnion_le F).trans_lt (mul_lt_of_lt aleph0_lt_continuum.le (prev_small i)
      (h.trans_lt aleph0_lt_continuum))
  obtain ⟨r, hr⟩ := fresh hsmall
  obtain ⟨z, hz⟩ := choose_heights r (Q i)
  let t := fun j : ℕ × Bool ↦ (eval (Q i j.1) (point r z j.2)).2
  obtain ⟨u, hu⟩ := fresh ((le_aleph0_iff_set_countable.mpr (countable_range t)).trans_lt
    aleph0_lt_continuum)
  exact ⟨⟨r, z, u⟩, ⟨hz, fun n b he ↦ hu ⟨(n, b), he⟩⟩,
    fun j h ↦ hr (mem_iUnion.mpr ⟨j, h⟩)⟩

/-- Make a choice at every stage, respecting all earlier choices. -/
theorem choose_all (Q : Stage → ℕ → Code) :
    ∃ v : Stage → Choice, (∀ i, Good (Q i) (v i)) ∧
      ∀ j i, j < i → (v i).label ∉ forbidden (Q j) (v j) (Q i) := by
  let next (i : Stage) (v : ∀ j : Stage, j < i → Choice) :=
    (new_choice Q i (fun j ↦ v j.val j.property)).choose
  let v : Stage → Choice := wellFounded_lt.fix next
  have he (i) : v i = next i (fun j _ ↦ v j) := wellFounded_lt.fix_eq next i
  refine ⟨v, fun i ↦ ?_, fun j i h ↦ ?_⟩
  · rw [he i]
    exact (new_choice Q i (fun j ↦ v j)).choose_spec.1
  rw [he i]
  exact (new_choice Q i (fun j ↦ v j)).choose_spec.2 ⟨j, h⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0449.Rigid
