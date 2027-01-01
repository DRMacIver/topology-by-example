/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.CategoryTheory.Limits.Shapes.Pullback.Mono
public import Mathlib.CategoryTheory.Subobject.Basic
public import TopologyByExample.Theorems.Condensed.Quasiseparated

/-!
# The poset of quasicompact quasiseparated subobjects

Postcomposition with a monomorphism preserves the pullback of any two maps into its
source. Thus every subobject of a quasiseparated condensed set is quasiseparated.
In particular we can transport both properties to the chosen representative of a
subobject and read off factorizations from inequalities in the resulting poset.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open CategoryTheory Limits

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

variable {X Y : CondensedSet.{u}}

/-- Any subobject of a quasiseparated condensed set is quasiseparated. -/
theorem Quasiseparated.of_mono (hY : Quasiseparated Y) (m : X ⟶ Y) [Mono m] :
    Quasiseparated X := by
  intro A B f g hA hB
  exact (hY (f ≫ m) (g ≫ m) hA hB).of_iso
    (limit.isoLimitCone ⟨_, pullbackIsPullbackOfCompMono f g m⟩)

/-- Quasiseparatedness is invariant under isomorphism. -/
theorem Quasiseparated.of_iso (hX : Quasiseparated X) (e : X ≅ Y) : Quasiseparated Y :=
  hX.of_mono e.inv

/-- Quasicompact quasiseparated subobjects of a condensed set, ordered by inclusion. -/
abbrev QcqsSubobject (X : CondensedSet.{u}) :=
  {S : Subobject X // Quasicompact (S : CondensedSet.{u}) ∧ Quasiseparated (S : CondensedSet.{u})}

/-- A monomorphism from a quasicompact quasiseparated source defines a qcqs subobject. -/
noncomputable def QcqsSubobject.mk (m : X ⟶ Y) [Mono m] (hc : Quasicompact X)
    (hs : Quasiseparated X) : QcqsSubobject Y :=
  ⟨Subobject.mk m, hc.of_iso (Subobject.underlyingIso m).symm,
    hs.of_iso (Subobject.underlyingIso m).symm⟩

/-- Containment in a qcqs subobject gives a factorization through its arrow. -/
theorem QcqsSubobject.exists_factor {m : X ⟶ Y} [Mono m] {hc : Quasicompact X}
    {hs : Quasiseparated X} {S : QcqsSubobject Y} (h : mk m hc hs ≤ S) :
    ∃ a : X ⟶ (S.val : CondensedSet.{u}), a ≫ S.val.arrow = m :=
  ⟨Subobject.ofMkLE m S.val h, Subobject.ofMkLE_arrow h⟩

end TopologyByExample.CondensedTopology.Ordinary
