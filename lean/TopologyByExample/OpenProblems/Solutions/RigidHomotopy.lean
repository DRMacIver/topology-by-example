/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.RigidBouquetPlane

/-!
# Rigid spaces with nontrivial homotopy

Attach finite chains of different lengths along a dense sequence in the sum of
a figure-eight and a projective plane. The sum is a retract of the rigid extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.RigidHomotopy

open FrontierMined

/-- The projective plane supplies torsion in the fundamental group. -/
theorem op10899 : Curated100Frontier10899 :=
  ⟨RigidBouquetPlane.Space, inferInstance, RigidBouquetPlane.rigid,
    RigidBouquetPlane.not_torsionFree⟩

/-- The figure-eight supplies a nonabelian fundamental group. -/
theorem op10903 : Curated100Frontier10903 :=
  ⟨RigidBouquetPlane.Space, inferInstance, RigidBouquetPlane.rigid,
    RigidBouquetPlane.not_abelian⟩

/-- The projective plane obstructs asphericity. -/
theorem op10906 : Curated100Frontier10906 :=
  ⟨RigidBouquetPlane.Space, inferInstance, RigidBouquetPlane.rigid,
    RigidBouquetPlane.not_aspherical⟩

end TopologyByExample.OpenProblems.Solutions.RigidHomotopy
