/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Diagram

/-!
# Reading tests on the outputs of a finite computation

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr

variable {T A : Type} [LinearOrder T] {D : ℕ → Query}
    {u v p : List (A → T)} {M : Frame T}

theorem Check.read_pull (a : Sketch) (c : Check)
    (hp : p ⊆ u) (hv : v ⊆ u) (hi : Ranges M.carrier p) (hj : Ranges M.carrier v) :
    Reads (fun _ ↦ M) u (fun i ↦ c.pull M D (values p i) a (values v i)) := by
  let Q i w := a.Computes M D (values p i) (values v i) w ∧ c.holds M w
  have he : Reads (fun _ ↦ M) u (fun i ↦ ∃ w, w.length = a.width ∧
      Inside M.carrier w ∧ Q i w) := by
    apply read_exs (R := Q)
    intro B f t w e hw _ _
    apply ((Sketch.read_run (M := fun _ ↦ M) (D := D) a (e.sub hp) (e.sub hv) hw).and
      (c.read hw)).congr
    intro i
    simp only [values_map]; rfl
  exact he.congr fun i ↦ ⟨fun ⟨w, _, _, h⟩ ↦ ⟨w, h⟩,
    fun ⟨w, h, h'⟩ ↦ ⟨w, h.shape.2, h.inside (hi i) (hj i), h, h'⟩⟩

theorem Check.read_params {r : List T} (a : Sketch) (c : Check) (hp : constants A r ⊆ u)
    (hv : v ⊆ u) (hi : Inside M.carrier r) (hj : Ranges M.carrier v) :
    Reads (fun _ ↦ M) u (fun i ↦ c.pull M D r a (values v i)) :=
  (c.read_pull (D := D) a hp hv (ranges_constants A hi) hj).congr fun _ ↦ by
    rw [values_constants]

/-- The tests on bounded inputs with arbitrary fixed parameters. -/
def Pulls (R : Ground T) (M : Frame T) (D : ℕ → Query) (b : T) : Prop :=
  ∀ p, Inside M.carrier p → ∀ (a : Sketch) (c : Check), Trace R M b (c.pull M D p a)

/-- At this cut both the selected formula and all the tests on computed
outputs are coded. -/
def Adequate (R : Ground T) (M : Frame T) (D : ℕ → Query) (q : Query) (b : T) : Prop :=
  Trace R M b (q.eval M) ∧ Pulls R M D b

end TopologyByExample.Approachability
