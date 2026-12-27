/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Diagram

/-!
# The initial replacement diagram

Before any element has been processed, start with the empty order and
use a single point as ambient order over every lower set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.KanThurston

open Set CWComplexes

/-- Every action on the empty order extends. -/
theorem Extends.of_empty {X Y : Type} [PartialOrder X] [PartialOrder Y] [IsEmpty X]
    (u : X →o Y) : Extends u := by
  intro G _ L
  let T : Flat Y (Equiv.Perm Unit) := ⟨fun _ ↦ 1, fun _ ↦ rfl, fun _ _ ↦ (one_mul _).symm⟩
  exact ⟨Unit, inferInstance, T, fun x ↦ isEmptyElim x, fun x ↦ isEmptyElim x⟩

namespace Diagram

local instance : Topology.IsUpperSet Unit := ⟨Subsingleton.elim _ _⟩

variable (P : Type) [PartialOrder P]

/-- The empty replacement and its one-point ambient order. -/
def empty : Diagram P where
  X := ↥(∅ : Set Unit)
  W := Unit
  q := ⟨fun x ↦ isEmptyElim x, fun x ↦ isEmptyElim x⟩
  ambient _ := univ
  mono _ _ _ := Subset.rfl
  u := OrderHom.const _ ()
  restricts _ _ _ := mem_univ _

theorem valid_empty : (empty P).Valid ∅ where
  support x := x.property
  envelope := by
    intro A hA
    have : IsEmpty ((empty P).part A) := ⟨fun x ↦ x.val.property⟩
    have : ContractibleSpace ((empty P).ambient A) :=
      (Homeomorph.Set.univ Unit).contractibleSpace_iff.mpr inferInstance
    exact ⟨⟨fun x ↦ isEmptyElim x⟩, contractible_aspherical, contractible_acyclic,
      Extends.of_empty _⟩
  retracts := by
    intro A hA
    exact ⟨⟨fun w ↦ ⟨w, mem_univ w⟩, fun _ _ h ↦ h⟩, fun _ _ ↦ rfl⟩
  principal x hx := False.elim hx

end Diagram

end TopologyByExample.KanThurston
