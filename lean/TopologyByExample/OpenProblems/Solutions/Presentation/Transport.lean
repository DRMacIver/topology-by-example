/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Presentation.Relations
public import TopologyByExample.OpenProblems.Solutions.Presentation.Algebra

/-!
# Transport of lifted relations along a continuous map

The last relation still follows from the other nine when we map the
lifted graph into another space. In particular the target may be the
subspace on which a marking has its boundary value.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.Presentation


namespace Walk

variable {L X Z : Type} [TopologicalSpace X] [TopologicalSpace Z] {v : L → X}

/-- Apply a continuous map to all paths in a walk. -/
def map (w : Walk v) (f : C(X, Z)) : Walk (f ∘ v) :=
  ⟨w.perm, fun i ↦ (w.path i).map f.continuous⟩

theorem map_seq (a b : Walk v) (f : C(X, Z)) :
    (a.seq b).map f = (a.map f).seq (b.map f) := by
  unfold map seq
  congr 1
  funext i
  exact Path.map_trans _ _ _

theorem map_rev (a : Walk v) (f : C(X, Z)) : a.rev.map f = (a.map f).rev := by
  rfl

theorem map_first (a b : Walk v) (f : C(X, Z)) :
    (a.first b).map f = (a.map f).first (b.map f) := by
  simp only [first, map_seq, map_rev]

theorem map_second (a b : Walk v) (f : C(X, Z)) :
    (a.second b).map f = (a.map f).second (b.map f) := by
  simp only [second, map_seq, map_rev]

/-- Whenever the walk closes at this label, the loop is null-homotopic. -/
def Null (w : Walk v) (i : L) : Prop :=
  ∀ h : w.perm i = i, (w.loop i h).Homotopic (Path.refl _)

end Walk

namespace Five

/-- With one face left out, its boundary is already null-homotopic. -/
theorem last_lifted {Z : Type} [TopologicalSpace Z] (f : C(Sheets points, Z))
    (h : ∀ j i, ¬(j = true ∧ i = 0) → ((lifted j).map f).Null i) :
    ((lifted true).map f).Null 0 := by
  have h₁ : ∀ i, (((generator false).map f).first ((generator true).map f)).Null i := by
    rw [← Walk.map_first]
    exact fun i ↦ h false i (by simp)
  have h₂ : ∀ i, i ≠ 0 →
      (((generator false).map f).second ((generator true).map f)).Null i := by
    rw [← Walk.map_second]
    exact fun i hi ↦ h true i (by simp [hi])
  rw [lifted, Walk.map_second]
  intro _
  exact Walk.last_relation ((generator false).map f) ((generator true).map f) 0 moves
    (closes false) (closes true) (fun i ↦ h₁ i _) (fun i hi ↦ h₂ i hi _)

end Five

end TopologyByExample.Presentation
