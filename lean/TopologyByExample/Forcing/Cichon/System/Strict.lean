/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.System.Continuation
public import TopologyByExample.Forcing.Cichon.System.Completion
public import TopologyByExample.Forcing.Boolean.Builds

/-!
# Proper extensions at every stage of a diagram

Strictness can be checked on simultaneous runs. Extending a single
filter to the ambient order then proves strictness for that run, even
if the choice of this filter is in the hands of the caller.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

universe v

namespace ForcingDiagram

variable {I : Type v} [Preorder I] {M : CTM.{u}} (D : ForcingDiagram M I)

/-- Every vertex extends the ground properly and strict comparisons give proper extensions. -/
def Strict : Prop :=
  ∀ G, ∀ hg : IsGeneric D.full G, (∀ i, M.carrier ⊂ (D.model hg i).carrier) ∧
    StrictMono (fun i => (D.model hg i).carrier)

theorem boolean_strict_iff : D.boolean.Strict ↔ D.Strict :=
  D.boolean_iff (fun N => (∀ i, M.carrier ⊂ (N i).carrier) ∧
    StrictMono (fun i => (N i).carrier))

namespace Strict

variable {D} (h : D.Strict) {i j : I} {H : Set ZFSet.{u}}

include h

theorem start (i : I) : M.ForcesStrict (D.obj i) (D.Reachable i) := by
  intro H hh
  obtain ⟨G, hg, -, he⟩ := D.extend_vertex hh
  rw [← he]
  exact ⟨(h G hg).1 i, D.reachable hg i⟩

theorem quotient (e : i < j) (hh : IsGeneric (D.obj i) H) :
    (M.extend _ hh).ForcesStrict ((D.map e.le).quotient hh) (D.Reachable j) := by
  intro K hk
  exact D.on_edge e.le (fun X Y => X.carrier ⊂ Y.carrier ∧ D.Reachable j Y)
    (fun G hg => ⟨(h G hg).2 e, D.reachable hg j⟩) hh hk

/-- Select the next vertex after making any choice of the first generic. -/
theorem builds (e : i < j) : CTM.Builds (D.Reachable i) (D.Reachable j) := by
  apply CTM.Builds.single
  rintro _ ⟨H, hh, rfl⟩
  exact ⟨_, h.quotient e hh⟩

end Strict

end ForcingDiagram

end TopologyByExample.Forcing
