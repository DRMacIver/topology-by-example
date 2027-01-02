/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.GeneratingNames

/-!
# Symmetric ranges without symmetric enumerations

A small collection of names closed under the group gives a
symmetric name for its range. The indexing map may have no
support. The elimination rule supplies a local representative
from the collection, up to forced equality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace ForcingOrder

namespace Symmetries

variable {P : ForcingOrder.{u}} {K : P.Symmetries} {g k : P.Aut} {x y z : P.Name}

variable {I : Type u} {f : I → K.Name}

/-- It suffices that each translate of each entry reappears in the family. -/
def Invariant (K : P.Symmetries) (f : I → K.Name) : Prop :=
  ∀ g, ∀ hg : K.group g, ∀ i, ∃ j, K.rename hg (f i) = f j

theorem Invariant.hs (h : K.Invariant f) :
    K.HS (P.family fun i => (f i).val) := by
  refine .intro _ (K.supported_of_fixed ?_) ?_
  · intro g hg
    rw [g.move_family]
    apply name_ext
    intro x p
    rw [edge_family, edge_family]
    constructor
    · rintro ⟨i, rfl⟩
      obtain ⟨j, e⟩ := h _ hg i
      exact ⟨j, congrArg (fun x : K.Name => x.val) e.symm⟩
    rintro ⟨i, rfl⟩
    obtain ⟨j, e⟩ := h _ (K.inverse hg) i
    have he : g.inv.move (f i).val = (f j).val := congrArg (fun x : K.Name => x.val) e
    exact ⟨j, (congrArg g.move he.symm).trans (g.move_inv _)⟩
  rintro x ⟨p, he⟩
  obtain ⟨i, rfl⟩ := (edge_family (P := P) (fun i => (f i).val) x p).mp he
  exact (f i).property

/-- The range as a name in the symmetric model. -/
noncomputable def range (K : P.Symmetries) (f : I → K.Name) (h : K.Invariant f) : K.Name :=
  ⟨_, h.hs⟩

theorem active_range (h : K.Invariant f) (p : P.Condition) (x : K.Name) :
    K.entries.active p x (K.range f h) ↔ ∃ i, f i = x := by
  constructor
  · rintro ⟨q, he, _⟩
    obtain ⟨i, e⟩ := (edge_family (P := P) (fun i => (f i).val) x.val q).mp he
    exact ⟨i, Subtype.ext e⟩
  rintro ⟨i, rfl⟩
  exact ⟨p, (edge_family (P := P) (fun i => (f i).val) _ p).mpr ⟨i, rfl⟩, P.refl _⟩

theorem mem_range (h : K.Invariant f) (p : P.Condition) (i : I) :
    K.model.mem p (f i) (K.range f h) :=
  ((active_range h p _).mpr ⟨i, rfl⟩).mem

theorem read_range (h : K.Invariant f) {p : P.Condition} {x : K.Name}
    (hx : K.model.mem p x (K.range f h)) :
    P.DenseBelow p (fun q => ∃ i, K.model.eq q x (f i)) := by
  apply ((K.entries.mem_iff _ _ _).mp hx).map
  rintro q _ ⟨y, hy, he⟩
  obtain ⟨i, rfl⟩ := (active_range h q y).mp hy
  exact ⟨i, he⟩

end Symmetries

end ForcingOrder

end TopologyByExample.Forcing
