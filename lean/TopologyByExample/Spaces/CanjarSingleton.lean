/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarBaire
public import TopologyByExample.Spaces.CanjarCantor
public import TopologyByExample.Spaces.CanjarGroup
import all TopologyByExample.Theorems.ReznichenkoUltrafilter
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# The ultrafilter itself

Transport along evaluation of a single coordinate applies the results
for arrays to the original subspace of the Cantor cube.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

open ReznichenkoUltrafilter CoverGames Cardinal

variable (p : Ultrafilter ℕ)

private def eval : Power p Unit ≃ₜ Space p := _root_.Homeomorph.funUnique Unit _

/-- The ultrafilter is a Baire space. -/
theorem single_baire : BaireSpace (Space p) := by
  have := baire p Unit
  exact (eval p).baireSpace

/-- A compatible group operation on the original subspace. -/
theorem single_group : AdmitsTopologicalGroupStructure (Space p) :=
  (Homeomorph.admitsTopologicalGroupStructure_iff (eval p)).mp (topological_group p Unit)

/-- Cylinder-supported automorphisms act transitively within each cylinder. -/
theorem single_homogeneous : StronglyLocallyHomogeneousSpace (Space p) :=
  (Homeomorph.stronglyLocallyHomogeneousSpace_iff (eval p)).mp
    (strongly_locally_homogeneous p Unit)

/-- Every ultrafilter on the natural numbers has the size of the continuum. -/
theorem single_cardinality : #(Space p) = 𝔠 :=
  (Cardinal.mk_congr (eval p).toEquiv.symm).trans (cardinality p Unit)

/-- No ultrafilter on the natural numbers has the Rothberger property. -/
theorem single_not_rothberger : ¬ Wins .point .one .sequence (Space p) :=
  fun h ↦ not_rothberger p Unit ((wins_iff (eval p)).mpr h)

end TopologyByExample.Canjar
