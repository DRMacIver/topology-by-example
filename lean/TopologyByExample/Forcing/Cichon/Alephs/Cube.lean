/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Alephs.Edges
public import TopologyByExample.Forcing.Cichon.Reflection.Patterns

/-!
# The 512 patterns in one generic extension

Order strictness patterns by inclusion of their sets of strict
gaps. In the chosen diagram this order agrees exactly with inclusion
of the corresponding intermediate models. In particular a choice
made at a vertex can be followed by any strict refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

universe u

open Reflection Thinning

/-- The complete cube, with one successor per strict gap. -/
def Cube {M : CTM.{u}} (D : ForcingDiagram M (Pattern 4)) : Prop :=
  Master D.full ∧ Presents D (Indices.values M.carrier ∘ Indices.consecutive)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {D : ForcingDiagram M (Pattern 4)}

theorem Master.cube (h : Master P) :
    ∃ D : ForcingDiagram M (Pattern 4), D.full = P ∧ Cube D := by
  obtain ⟨D, rfl, hd⟩ := h.supports (Pattern 4) Indices.consecutive
    (fun _ _ he => Indices.consecutive_mono he 9)
  exact ⟨D, rfl, h, hd⟩

/-- All 512 requests, using the Boolean presentations throughout. -/
theorem cube : ∃ (M : CTM.{u}) (D : ForcingDiagram M (Pattern 4)), Cube D.boolean := by
  obtain ⟨M, P, hm⟩ := master.{u}
  obtain ⟨D, -, hc, hd⟩ := hm.cube
  exact ⟨M, D, hc.boolean, hd.boolean⟩

namespace Cube

variable (h : Cube D)

include h

/-- Start at any vertex with a single ccc forcing. -/
theorem start (e : Pattern 4) :
    DiagramStep M (D.obj e) (Indices.values M.carrier (Indices.consecutive e)) e := by
  simpa only [Function.comp_apply, Indices.pattern_consecutive] using h.2.direct h.1.tables e

/-- Every first generic admits every strict refinement by a ccc quotient. -/
theorem resume {e f : Pattern 4} (hef : e < f) {H} (hh : IsGeneric (D.obj e) H) :
    HasCCC (M.extend _ hh).carrier ((D.map hef.le).quotient hh) ∧
      DiagramStep (M.extend _ hh) ((D.map hef.le).quotient hh)
        (Indices.values M.carrier (Indices.consecutive f)) f := by
  refine ⟨(D.map hef.le).quotient_hasCCC hh (h.2.1.vertex f), ?_⟩
  simpa only [Function.comp_apply, Indices.pattern_consecutive] using h.2.quotient h.1.tables hef hh

theorem pattern {e : Pattern 4} {N : CTM.{u}} (hr : D.Reachable e N) :
    PatternIn N.carrier e := by
  simpa only [Function.comp_apply, Indices.pattern_consecutive] using h.2.pattern hr

/-- The original forcing relation holds for every comparison, in the intermediate model. -/
theorem forces_at_edge {e f : Pattern 4} (hef : e < f) {H} (hh : IsGeneric (D.obj e) H) :
    let Q := (D.map hef.le).quotient hh
    TopologyByExample.Forcing.Forces Q (diagramSentence.{u} f) Q.one
      (fun _ => check Q.one ∅) :=
  (h.resume hef hh).2.forces_diagram

/-- Every generic yields the entire cube as intermediate CTMs. -/
theorem models {G} (hg : IsGeneric D.full G) :
    (∀ e, PatternIn (D.model hg e).carrier e) ∧
    (∀ e f, (D.model hg e).carrier ⊆ (D.model hg f).carrier ↔ e ≤ f) ∧
    (∀ e, ∃ a ∈ omegaFunsIn (D.model hg e).carrier, a ∉ M.carrier ∧
      ∀ f, a ∈ (D.model hg f).carrier ↔ e ≤ f) :=
  ⟨fun e => h.pattern (D.reachable hg e), (h.2.2 G hg).le_iff, (h.2.2 G hg).marker⟩

end Cube

end TopologyByExample.Forcing.Cichon
