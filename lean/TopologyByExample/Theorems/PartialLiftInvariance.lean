/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderTwoLifts
public import Mathlib.Topology.Inseparable
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.HomologyPairs
import Mathlib.Tactic.TypeStar

/-!
# Transporting finite multiplication tables

An isomorphism transports a partial lift by relabelling the free generators.
Consequently the existence of partial lifts at every basepoint is invariant
under homotopy equivalence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

/-- Pull a finite multiplication table through an isomorphism and relabel the
free generators in a lift of the resulting table. -/
theorem PartialLifts.of_mulEquiv {G H : Type*} [Group G] [Group H] (e : G ≃* H)
    (h : PartialLifts H) : PartialLifts G := by
  classical
  intro S
  obtain ⟨l, hr, hm⟩ := h (S.image e)
  have mem (g : G) (hg : g ∈ S) : e g ∈ S.image e := Finset.mem_image_of_mem e hg
  refine ⟨fun g ↦ FreeGroup.map e.symm (l (e g)), fun g hg ↦ ?_, fun a ha b hb hab ↦ ?_⟩
  · have eq : (FreeGroup.lift (id : G → G)).comp (FreeGroup.map e.symm) =
        e.symm.toMonoidHom.comp (FreeGroup.lift (id : H → H)) := by
      apply FreeGroup.ext_hom
      intro x
      rw [MonoidHom.comp_apply, FreeGroup.map.of, FreeGroup.lift_apply_of,
        MonoidHom.comp_apply, FreeGroup.lift_apply_of]
      rfl
    rw [← MonoidHom.comp_apply, eq, MonoidHom.comp_apply, hr _ (mem g hg)]
    exact e.symm_apply_apply _
  · dsimp only
    rw [map_mul, hm _ (mem a ha) _ (mem b hb) (by rw [← map_mul]; exact mem _ hab), map_mul]

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The induced isomorphisms on fundamental groups transport partial lifts. -/
theorem LiftedGroups.of_equiv (e : ContinuousMap.HomotopyEquiv X Y) (h : LiftedGroups Y) :
    LiftedGroups X :=
  fun x ↦ (h (e x)).of_mulEquiv (CWComplexes.homotopyEquivFundamentalGroupMulEquiv e x)

/-- Partial lifts of all fundamental groups are invariant under homeomorphism. -/
theorem LiftedGroups.congr (e : X ≃ₜ Y) : LiftedGroups X ↔ LiftedGroups Y :=
  ⟨LiftedGroups.of_equiv e.toHomotopyEquiv.symm,
    LiftedGroups.of_equiv e.toHomotopyEquiv⟩

/-- Local homotopy of parallel paths is invariant under homeomorphism. -/
theorem CWComplexes.SemilocallySimple.congr (e : X ≃ₜ Y) :
    CWComplexes.SemilocallySimple X ↔ CWComplexes.SemilocallySimple Y :=
  ⟨CWComplexes.SemilocallySimple.of_equiv e.toHomotopyEquiv.symm,
    CWComplexes.SemilocallySimple.of_equiv e.toHomotopyEquiv⟩

/-- A space and its Kolmogorov quotient have isomorphic fundamental groups
at corresponding basepoints. -/
theorem LiftedGroups.quotient_iff : LiftedGroups (SeparationQuotient X) ↔ LiftedGroups X := by
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  exact ⟨LiftedGroups.of_equiv e, LiftedGroups.of_equiv e.symm⟩

/-- The homotopy equivalence with the Kolmogorov quotient preserves
local homotopy of parallel paths in both directions. -/
theorem CWComplexes.SemilocallySimple.quotient_iff :
    CWComplexes.SemilocallySimple (SeparationQuotient X) ↔ CWComplexes.SemilocallySimple X := by
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  exact ⟨CWComplexes.SemilocallySimple.of_equiv e, CWComplexes.SemilocallySimple.of_equiv e.symm⟩

end TopologyByExample
