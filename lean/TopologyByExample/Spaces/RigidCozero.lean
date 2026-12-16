/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidRetraction
import all TopologyByExample.Theorems.RigidRetraction
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Spaces.Rationals

/-!
# A rigid space without cozero complements

In the rigid extension each isolated chain top agrees with its attachment
point under continuous real maps. This obstructs cozero complementation
when the attachment point is a non-isolated zero set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

namespace RigidRetraction

open Space

/-- Any cozero complement over a single attachment point must contain that point. -/
theorem isolated_of_cozero {X : Type*} [TopologicalSpace X] [Nonempty X] [SeparableSpace X]
    [PerfectlyNormalSpace X] [T1Space X] (h : CozeroComplementedSpace (Space X)) :
    HasIsolatedPoint X := by
  let p := denseSeq X 0
  have hu : IsCozero ({p}ᶜ : Set X) := by
    unfold IsCozero
    rw [compl_compl]
    exact isZeroSet_of_closed_perfectlyNormal isClosed_singleton
  obtain ⟨V, hv, hd, hc⟩ := h.out _ (hu.preimage continuous_retract)
  have ho : IsOpen ({node 0 0} : Set (Space X)) := by
    convert open_tail (X := X) 0 0 using 1
    ext z
    simp [Fin.eq_zero]
  obtain ⟨_, rfl, hmem⟩ := hc.inter_open_nonempty _ ho (singleton_nonempty _)
  have hn : node 0 0 ∈ V := hmem.resolve_left fun hn ↦ hn (show retract (node 0 0) = p from rfl)
  have hp : includeBase p ∈ V := by
    obtain ⟨f, hf, he⟩ := hv
    have eq : f (node 0 0) = f (includeBase p) :=
      ((node_specializes_base _ _).map hf).eq
    by_contra h
    apply (Set.ext_iff.mp he _).mp _ hn
    exact eq.trans ((Set.ext_iff.mp he _).mpr h)
  refine ⟨p, ?_⟩
  have he : includeBase ⁻¹' V = {p} := by
    ext x
    exact ⟨fun hx ↦ Classical.byContradiction fun hn ↦ disjoint_left.mp hd
      (show retract (includeBase x) ∈ ({p}ᶜ : Set X) from hn) hx, fun h ↦
        (show x = p from h).symm ▸ hp⟩
  rw [← he]
  exact hv.isOpen.preimage continuous_includeBase

end RigidRetraction

namespace RigidRationals

/-- The rational line with a finite chain at each term of a dense sequence. -/
abbrev Space := RigidRetraction.Space ℚ

/-- Attaching distinct finite chains forces rigidity. -/
theorem rigid : RigidSpace Space := RigidRetraction.rigid

/-- No point of the rational line is isolated. -/
theorem not_cozero : ¬ CozeroComplementedSpace Space :=
  fun h ↦ Rationals.not_hasIsolatedPoint (RigidRetraction.isolated_of_cozero h)

end RigidRationals

end TopologyByExample
