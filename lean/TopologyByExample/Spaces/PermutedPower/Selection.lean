/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PermutedPower.Base
public import TopologyByExample.Spaces.PermutedPower.Sheets

/-!
# Reading one coordinate and its marked lift

For a given letter, translate the lift of the base point to put that
letter first. Reading this marked lift and the chosen fibre coordinate
gives a family of maps permuted by the deck group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.PermutedPower

open Letters (Gamma)

local notation "U" => PairedPlanes.Cover
local notation "M" => PairedPlanes.Space

/-- Lift the base point to its chosen sheet and read the corresponding
coordinate of the fibre. -/
def readCoordinate (i : Fin 17) : C(U × Fibre, Marked × M) :=
  ⟨fun z ↦ (mark (relabel i • z.1), z.2 i),
    (mark_cover.continuous.comp ((continuous_const_smul (relabel i)).comp continuous_fst)).prodMk
      ((continuous_apply i).comp continuous_snd)⟩

theorem read_permuted (g : Gamma) :
    ∃ σ : Equiv.Perm (Fin 17), ∀ i z, readCoordinate i (g • z) = readCoordinate (σ i) z :=
  ⟨(ρ g)⁻¹, fun i z ↦ Prod.ext (mark_relabel i g z.1) rfl⟩

end TopologyByExample.TriangleGroups.PermutedPower
