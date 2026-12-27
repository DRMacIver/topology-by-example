/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.QuasiRegular
import Mathlib.Tactic.TypeStar

/-!
# Quasi-regularity and isolated points

In a quasi-regular space each open singleton is closed, so the half separation
axiom gives T₁. Conversely, T₁ makes every isolated singleton clopen. A dense
set of such points suffices for quasi-regularity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.QuasiRegularSpace

variable {X : Type*} [TopologicalSpace X]

/-- Quasi-regularity raises the half separation axiom to T₁. -/
theorem t1_of_tHalf (h : QuasiRegularSpace X) (ht : THalfSpace X) : T1Space X :=
  ⟨fun x ↦ (ht x).elim (fun ho ↦ h.isClosed_singleton ho) id⟩

/-- A T₁ space with a dense set of isolated points is quasi-regular. -/
theorem of_denseIsolated [T1Space X] (h : DenseIsolatedPoints X) : QuasiRegularSpace X :=
  of_dense_clopen (Dense.mono (s₁ := {x : X | IsOpen ({x} : Set X)})
    (fun _ ho ↦ ⟨_root_.isClosed_singleton, ho⟩) h)

end TopologyByExample.QuasiRegularSpace
