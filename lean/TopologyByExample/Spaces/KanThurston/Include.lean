/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Adjoin

/-!
# Lower sets containing the adjoined element

All strict predecessors of p belong to any lower set containing p.
Consequently the common domain, the second end and the attaching
products are the same as for the full orders. Only the first ends
need to be restricted.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.KanThurston.Diagram

open Set FinitePoset

variable {P : Type} [PartialOrder P] (T : Diagram P) {A L : Set P} {p : P} (D : Seed)

/-- The new replacement restricted to a lower set containing p. -/
def partInclude (h : Iio p ⊆ A) (hp : p ∈ A) :
    Passage (T.incl h) (T.destination p) D.loop.l D.loop.r ≃o (T.adjoin p D).part A :=
  let k : Passage (T.incl h) (T.destination p) D.loop.l D.loop.r → (T.adjoin p D).part A
    | .left (.left x) => ⟨.left (.left x.val), x.property⟩
    | .left (.right y) => ⟨.left (.right y), hp⟩
    | .left (.mid z) => ⟨.left (.mid z), hp⟩
    | .right w => ⟨.right w, hp⟩
    | .mid z => ⟨.mid z, hp⟩
  isoOfSurjective k (by
    rintro ((x | y | z) | w | z) ((x' | y' | z') | w' | z') <;> rfl) (by
    rintro ⟨((x | y | z) | w | z), hx⟩
    · exact ⟨.left (.left ⟨x, hx⟩), rfl⟩
    · exact ⟨.left (.right y), rfl⟩
    · exact ⟨.left (.mid z), rfl⟩
    · exact ⟨.right w, rfl⟩
    · exact ⟨.mid z, rfl⟩)

/-- The new ambient order restricted to a lower set containing p. -/
def ambientInclude (hA : IsLowerSet A) (h : Iio p ⊆ A) (hp : p ∈ A) :
    Band ((T.link hA).comp (T.incl h)) D.loop.b ≃o (T.adjoin p D).ambient A :=
  let k : Band ((T.link hA).comp (T.incl h)) D.loop.b → (T.adjoin p D).ambient A
    | .left w => ⟨.left w.val, w.property⟩
    | .right y => ⟨.right y, hp⟩
    | .mid z => ⟨.mid z, hp⟩
  isoOfSurjective k (by rintro (x | y | z) (x' | y' | z') <;> rfl) (by
    rintro ⟨(x | y | z), hx⟩
    · exact ⟨.left ⟨x, hx⟩, rfl⟩
    · exact ⟨.right y, rfl⟩
    · exact ⟨.mid z, rfl⟩)

variable {T}

theorem Valid.envelope_include (h : T.Valid L) (hA : IsLowerSet A) (hp : p ∈ A) :
    Envelope ((T.adjoin p D).link hA) := by
  have hF := IsLowerSet.Iio p
  have hi : Iio p ⊆ A := fun _ hx ↦ hA (mem_Iio.mp hx).le hp
  have he := (h.envelope hA).attach D.loop D.splits (T.incl hi) (h.envelope hF)
    ((h.retracts hF).actions hi) (fun _ ↦ rfl)
  refine he.congr (T.partInclude D hi hp) (T.ambientInclude D hA hi hp) ?_
  rintro ((x | y | z) | w | z) <;> rfl

end TopologyByExample.KanThurston.Diagram
