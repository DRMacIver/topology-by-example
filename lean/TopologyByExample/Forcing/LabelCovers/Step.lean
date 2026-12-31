/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Ccc
public import TopologyByExample.Forcing.LabelCovers.Joint
public import TopologyByExample.Forcing.LabelCovers.Left
public import TopologyByExample.Forcing.LabelCovers.Lift
public import TopologyByExample.Forcing.LabelCovers.Right

/-!
# Preservation of the label tests by the finite free set forcing

The block property gives both the countable chain condition and the three combinatorial
criteria for the full order of finite free sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

/-- The finite free set poset meets all three preservation criteria. -/
theorem keeps {V : Set ZFSet.{u}} [TransitiveModel V] {R B H : ZFSet.{u}}
    (h : Good V B H) (hR : R ∈ V) (ht : Blocks V R) : Keeps (poset hR) B H :=
  ⟨h.hits_left hR ht, h.hits_right hR ht,
    fun _ hJ hs hu _ hf hff hh _ hp hpf ↦ h.joint hR ht hJ hs hu hf hff hh hp hpf⟩

/-- The finite free set extension preserves all the label tests. -/
theorem good_of_free {M : CTM.{u}} {R B H : ZFSet.{u}}
    (h : Good M.carrier B H) (hR : R ∈ M.carrier) (ht : Blocks M.carrier R)
    {G : Set ZFSet.{u}} (hG : IsGeneric (poset hR) G) :
    Good (M.extend _ hG).carrier B H :=
  h.lift (keeps h hR ht) (ccc hR ht) hG

end TopologyByExample.Forcing.LabelCovers
