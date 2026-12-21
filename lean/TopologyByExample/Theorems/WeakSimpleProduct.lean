/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.SparseTwin031
import Mathlib.Tactic.TypeStar

/-!
# Simply connected neighbourhoods in products

The product of two simply connected neighbourhoods is a simply connected
neighbourhood of the pair. The neighbourhoods need not be open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.LocalHomotopy

/-- Weak local simple connectedness is preserved by binary products. -/
theorem WeakLocalSimple.prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (hx : WeakLocalSimple X) (hy : WeakLocalSimple Y) : WeakLocalSimple (X × Y) := by
  rintro ⟨x, y⟩
  obtain ⟨U, hu, hU⟩ := hx x
  obtain ⟨V, hv, hV⟩ := hy y
  refine ⟨U ×ˢ V, prod_mem_nhds hu hv, ?_⟩
  exact (Homeomorph.Set.prod U V).toHomotopyEquiv.simplyConnectedSpace_iff.mpr
    (CWComplexes.prod_simplyConnected_iff.mpr ⟨hU, hV⟩)

end TopologyByExample.LocalHomotopy
