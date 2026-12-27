/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Joint.Diagram
public import TopologyByExample.Forcing.Cichon.Joint.Patterns
public import TopologyByExample.Forcing.Cichon.Maximum.Systems

/-!
# One Boolean certificate for several Cichoń diagrams

A statement about an intermediate model can be false at a larger
vertex. Asking for each answer at its intended vertex by a bounded
observation makes even incompatible patterns jointly testable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Joint

open ZFSet

open Reflection Cichon Thinning Filter

variable {I : Type} [PartialOrder I] [Nonempty I]

/-- Testing vertex patterns together with their ten cardinal values.
The ambient extension is proper since at least one vertex is proper. -/
theorem presents_joint {M : CTM.{u}} {D : ForcingDiagram M I}
    (v : I → Fin 10 → ZFSet.{u}) (hv : ∀ i k, v i k ∈ M.carrier)
    (e : I → Pattern 4) (he : ∀ i, Gaps (v i) (e i))
    (ht : HasTables M.carrier) (hD : Presents D v)
    (sites : List I) (tests : I → List (Pattern 4)) :
    value (strict D.full :: D.observations
      (fun i => inspect (D.obj i) (v i) (hv i) (e i) (tests i)) sites) = ⊤ := by
  apply (value_eq_top_iff_forall_generic _).mpr
  intro H hh
  rw [holds_cons, strict_holds_iff hh, D.observations_holds _ _ hh]
  constructor
  · obtain ⟨i⟩ := ‹Nonempty I›
    exact ⟨hh.base_subset, fun h => ((hD.strict H hh).1 i).2 ((D.subset_full hh i).trans h)⟩
  · intro i _
    exact inspect_holds _ _ _ _ _ ht (he i) ((D.incl i).preimage_isGeneric hh)
      ((hD.2 H hh).exactIn i)

/-- Every prescribed finite system with monotone continuum has a
simultaneous certificate of top value. The choices of sites and
questions can be made after the diagram is built. -/
theorem systems_joint [Finite I] (p : I → Targets.{u} 4)
    (hm : Monotone fun i => (p i).c) (e : I → Pattern 4)
    (he : ∀ i, (p i).Matches (e i)) :
    ∀ᶠ s in hulls, ∃ (D : ForcingDiagram s.model I)
      (hv : ∀ i k, entries s (p i) k ∈ s.model.carrier),
      Presents D (entries s ∘ p) ∧ ∀ (sites : List I) (tests : I → List (Pattern 4)),
        value (strict D.full :: D.observations (fun i =>
          inspect (D.obj i) (entries s (p i)) (hv i) (e i) (tests i)) sites) = ⊤ := by
  filter_upwards [systems p hm, eventually_tables,
    eventually_countable_forall.mpr (fun i => eventually_entries (p i)),
    eventually_countable_forall.mpr (fun i => eventually_gaps (he i))] with s h ht hv hg
  obtain ⟨D, hD⟩ := h
  exact ⟨D, fun i k => (hv i k).1, hD, presents_joint (entries s ∘ p) _ e hg ht hD⟩

end TopologyByExample.Forcing.Joint
