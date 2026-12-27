/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Adequacy

/-!
# Representing an ordered structure on a smaller interval

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Sketch Expr

instance : Inhabited Sketch := ⟨.nil⟩
instance : Inhabited Check := ⟨.valid⟩

/-- A fixed list of all diagram predicates. -/
def enumeration : ℕ → Sketch × Check :=
  (exists_surjective_nat (Sketch × Check)).choose

theorem enumeration_onto : Function.Surjective enumeration :=
  (exists_surjective_nat (Sketch × Check)).choose_spec

variable {T : Type} [LinearOrder T] {M : Frame T} {D : ℕ → Query}
    {p : List T} {b : T}

/-- Transport all atomic tests on outputs to the domain of the inputs. -/
def chart (M : Frame T) (D : ℕ → Query) (p : List T) (b : T) : Frame T :=
  ⟨Iio b, fun j ↦ (enumeration j).2.pull M D p (enumeration j).1, M.label⟩

theorem chart_test (M : Frame T) (D : ℕ → Query) (p : List T) (b : T)
    (a : Sketch) (c : Check) : ∃ j, (chart M D p b).rel j = c.pull M D p a := by
  obtain ⟨j, hj⟩ := enumeration_onto (a, c)
  exact ⟨j, by simp [chart, hj]⟩

/-- Computations from the smaller interval with fixed parameters cover the
larger domain. Its cut point is available among those parameters. -/
structure Covers (M : Frame T) (D : ℕ → Query) (p : List T) (b : T) : Prop where
  params : Inside M.carrier p
  bound : b ∈ p
  sub : Iio b ⊆ M.carrier
  onto : M.carrier ⊆ span M D p (Iio b)

theorem Covers.mem (h : Covers M D p b) : b ∈ M.carrier := h.params _ h.bound

theorem Covers.word (h : Covers M D p b) {w} (hw : Inside M.carrier w) :
    ∃ (a : Sketch) (v : List T), Inside (Iio b) v ∧ a.Computes M D p v w :=
  represents (hw.mono h.onto)

theorem Covers.localRel {R : Ground T} (h : Covers M D p b)
    (hc : ∀ d < b, Pulls R M D d) (j : ℕ) :
    Local R (chart M D p b) ((chart M D p b).rel j) := by
  intro d hd A v hv
  exact Trace.restrict (hc d hd p h.params (enumeration j).1 (enumeration j).2) hv

end TopologyByExample.Approachability
