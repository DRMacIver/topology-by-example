/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Adjoin

/-!
# Lower sets omitting the adjoined element

These parts are unchanged up to canonical order isomorphisms. Collapse
the new band to the old ambient order before applying the old retraction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.KanThurston.Diagram

open Set FinitePoset

variable {P : Type} [PartialOrder P] (T : Diagram P) {A L : Set P} {p : P} (D : Seed)

/-- The old replacement over a set omitting p. -/
def partOmit (hp : p ∉ A) : T.part A ≃o (T.adjoin p D).part A :=
  isoOfSurjective (fun x ↦ ⟨.left (.left x.val), x.property⟩) (fun _ _ ↦ Iff.rfl) (by
    rintro ⟨((x | y | z) | w | z), hx⟩
    · exact ⟨⟨x, hx⟩, rfl⟩
    all_goals exact (hp hx).elim)

/-- The old ambient order over a set omitting p. -/
def ambientOmit (hp : p ∉ A) : T.ambient A ≃o (T.adjoin p D).ambient A :=
  isoOfSurjective (fun x ↦ ⟨.left x.val, x.property⟩) (fun _ _ ↦ Iff.rfl) (by
    rintro ⟨(x | y | z), hx⟩
    · exact ⟨⟨x, hx⟩, rfl⟩
    all_goals exact (hp hx).elim)

variable {T}

theorem Valid.envelope_omit (h : T.Valid L) (hA : IsLowerSet A) (hp : p ∉ A) :
    Envelope ((T.adjoin p D).link hA) :=
  (h.envelope hA).congr (T.partOmit D hp) (T.ambientOmit D hp) (fun _ ↦ rfl)

theorem Valid.retract_omit (h : T.Valid L) (hA : IsLowerSet A) (hp : p ∉ A) :
    (T.adjoin p D).Retracts A := by
  obtain ⟨r, hr⟩ := h.retracts hA
  let i := T.ambientOmit D hp
  let c := Band.collapse (T.u.comp (T.source p)) D.loop.b
  refine ⟨⟨fun x ↦ i (r (c x)), fun _ _ h ↦ i.monotone (r.monotone (c.monotone h))⟩, ?_⟩
  rintro (x | y | z) hx
  · exact congrArg DoubleCylinder.left (hr x hx)
  all_goals exact (hp hx).elim

theorem Valid.principal_omit (h : T.Valid L) (hL : IsLowerSet L) (hp : p ∉ L)
    (x : P) (hx : x ∈ L) : AcyclicSpace ((T.adjoin p D).part (Iic x)) := by
  have hn : p ∉ Iic x := fun he ↦ hp (hL (mem_Iic.mp he) hx)
  exact (Homeomorph.acyclicSpace_iff (homeomorphOfOrderIso (T.partOmit D hn))).mp
    (h.principal x hx)

end TopologyByExample.KanThurston.Diagram
