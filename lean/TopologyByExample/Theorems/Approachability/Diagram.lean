/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.CopyRun

/-!
# Atomic diagrams pulled back along a computation

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

/-- The output tests needed for interpreting one structure in the next. -/
inductive Check where
  | rel (j : ℕ)
  | less
  | equal
  | valid
  deriving Countable

namespace Check

variable {T : Type} [LinearOrder T] {M N : Frame T} {H : Set T}
    {D : ℕ → Query} {a : Sketch} {p v w : List T}

/-- Evaluate an output test. The last case tests only existence of the output. -/
def holds (M : Frame T) : Check → List T → Prop
  | rel j, w => M.rel j w
  | less, w => Query.less.eval M w
  | equal, w => Query.equal.eval M w
  | valid, _ => True

theorem copy {π : T → T} (h : Copy π M N) (c : Check) (hw : Inside M.carrier w) :
    c.holds M w ↔ c.holds N (w.map π) := by
  cases c with
  | rel j => exact h.rel j _ hw
  | less => exact h.less hw
  | equal => exact h.equal hw
  | valid => rfl

theorem on (c : Check) : c.holds (M.on H) w ↔ c.holds M w := by cases c <;> rfl

open Expr in
theorem read {A : Type} {M : A → Frame T} {u w : List (A → T)} (c : Check)
    (hw : w ⊆ u) : Reads M u (fun i ↦ c.holds (M i) (values w i)) := by
  cases c with
  | rel j => exact read_rel j hw
  | less => exact read_query .less hw
  | equal => exact read_query .equal hw
  | valid => exact read_const True

/-- A test applied to the outputs of a fixed computation. -/
def pull (M : Frame T) (D : ℕ → Query) (p : List T) (a : Sketch)
    (c : Check) (v : List T) : Prop :=
  ∃ w, a.Computes M D p v w ∧ c.holds M w

theorem computed (c : Check) (h : a.Computes M D p v w) :
    c.pull M D p a v ↔ c.holds M w :=
  ⟨fun ⟨_, g, hc⟩ ↦ g.unique h ▸ hc, fun hc ↦ ⟨_, h, hc⟩⟩

theorem restrict [WellFoundedLT T] (c : Check) (h : ClosedFor M D H)
    (hd : Tests D) (hs : H ⊆ M.carrier) (hp : Inside H p) (hv : Inside H v) :
    c.pull M D p a v ↔ c.pull (M.on H) D p a v := by
  exact exists_congr fun _ ↦ and_congr (Sketch.closed_iff h hd hs hp hv) c.on.symm

theorem pull_copy {π : T → T} (h : Copy π M N) (c : Check) (hp : Inside M.carrier p)
    (hv : Inside M.carrier v) : c.pull M D p a v ↔ c.pull N D (p.map π) a (v.map π) := by
  constructor
  · rintro ⟨w, hw, hh⟩
    have hi := hw.inside hp hv
    exact ⟨_, (h.run hp hv hi).mp hw, (c.copy h hi).mp hh⟩
  · rintro ⟨w, hw, hh⟩
    have hi := hw.inside (hp.map h.order.maps) (hv.map h.order.maps)
    obtain ⟨z, hz, rfl⟩ := list_preimage (fun x hx ↦ h.order.surj (hi x hx))
    exact ⟨_, (h.run hp hv hz).mpr hw, (c.copy h hz).mpr hh⟩

end Check

end TopologyByExample.Approachability
