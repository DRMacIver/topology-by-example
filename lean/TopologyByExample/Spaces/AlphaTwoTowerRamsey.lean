/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoTower
public import TopologyByExample.Theorems.AlphaTwoRamseyTargets

/-!
# Ramsey selection for the group on the sparse tower

The countable powers embed into countable powers of the full space
of continuous binary functions. Regard this product as a single
pointwise space with metrizable target.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Topology

namespace TopologyByExample.Alpha.TowerGroup

variable (h : Cardinal.continuum.{0} = Cardinal.aleph 1)

/-- The countable Boolean group has the iterated-limit Ramsey property. -/
theorem ramsey : Ramsey (Carrier h) := by
  obtain ⟨e, he⟩ := induced (base h)
  exact (PointwiseFunctionSpace.ramsey_of_gamma (gamma h)).inducing he.isInducing

/-- Ramsey selection holds in every countable power of the group. -/
theorem ramsey_power (ι : Type*) [Countable ι] : Ramsey (ι → Carrier h) := by
  obtain ⟨e, he⟩ := induced (base h)
  have hR : Ramsey (PointwiseFunctionSpace (base h) (ι → ZMod 2)) :=
    PointwiseFunctionSpace.ramsey_of_gamma (gamma h)
  have hp := hR.inducing
    (PointwiseFunctionSpace.piTargetHomeomorph (Y := fun _ : ι ↦ ZMod 2)).symm.isInducing
  exact hp.inducing (IsEmbedding.piMap fun _ : ι ↦ he).isInducing

end TopologyByExample.Alpha.TowerGroup
