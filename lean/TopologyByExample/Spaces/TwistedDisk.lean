/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedDisk.Local
public import TopologyByExample.Theorems.TwistedDisk.Normal
public import TopologyByExample.Theorems.TwistedDisk.Sphere
public import TopologyByExample.Axioms.BinarySouslinTree
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.TwistedDisk.Selection
public import TopologyByExample.Theorems.TwistedDisk.Block
import TopologyByExample.Theorems.SparseTwin007

/-!
# A twisted disk under CH with no path from an interior fibre to another fibre

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TwistedDisk

open FilippovDiskConstructions

open Cardinal

/-- Choose a separate obstructing rotation for each request. -/
def plan (hCH : continuum.{0} = aleph 1) : Plan :=
  let S := (exists_selection hCH).some
  { toSelection := S
    u := fun i ↦ (exists_block S i).choose
    cont := fun i ↦ (exists_block S i).choose_spec.1
    rich := fun i ↦ (exists_block S i).choose_spec.2.1
    block := fun i ↦ (exists_block S i).choose_spec.2.2 }

namespace Plan

variable (P : Plan)

/-- Even a path with pauses cannot leave its initial fibre if it meets the interior. -/
theorem paths (g : unitInterval → P.Space) (hg : Continuous g) (t s : unitInterval)
    (ht : ‖(base (g t)).val‖ < 1) : base (g t) = base (g s) := by
  by_contra h
  let i : Request := ⟨⟨pos ∘ g, continuous_pos.comp hg⟩, t, s, ht, fun he ↦ h (Subtype.ext he)⟩
  exact P.block i (coord i ∘ g) ((continuous_coord i).comp hg)
    fun w hw ↦ coord_eq (g w) i hw

theorem not_pathConnected : ¬PathConnectedSpace P.Space := by
  intro h
  obtain ⟨q, hq, _⟩ := P.exists_circle
  obtain ⟨x, hx⟩ := P.onto q
  obtain ⟨y, hy⟩ := P.onto oneDisk
  obtain ⟨g⟩ := h.joined x y
  have h0 : base (g 0) = q := by rw [g.source, hx]
  have he := P.paths g g.continuous 0 1 (by rwa [h0])
  rw [h0, g.target, hy] at he
  exact oneDisk_notMem_ball (he ▸ Metric.mem_ball.mpr ((dist_zero_right _).trans_lt hq))

theorem not_locallyPathConnected : ¬LocallyPathConnectedSpace P.Space :=
  fun _ ↦ P.not_pathConnected PathConnectedSpace.of_locallyPathConnectedSpace

theorem not_metrizable : ¬MetrizableSpace P.Space := by
  intro h
  let _ := metrizableSpaceMetric P.Space
  exact P.not_locallyPathConnected
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected

theorem not_totallyPathDisconnected : ¬TotallyPathDisconnectedSpace P.Space := by
  intro h
  obtain ⟨q, _, ⟨e⟩⟩ := P.exists_circle
  have : PathConnectedSpace Circle := pathConnectedSpace_S1
  have hj : Joined (-1 : Circle) 1 := PathConnectedSpace.joined _ _
  have he := h.eq_of_joined _ _ ((hj.map e.symm.continuous).map continuous_subtypeVal)
  exact Circle.neg_ne_self 1 (e.symm.injective (Subtype.ext he))

end Plan

/-- CH gives a connected counterexample to local path connectedness among locally
connected perfectly normal compact Hausdorff spaces. -/
theorem exists_disk (hCH : continuum.{0} = aleph 1) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      PerfectlyNormalSpace X ∧ ConnectedSpace X ∧ LocallyConnectedSpace X ∧
      ¬PathConnectedSpace X ∧ ¬LocallyPathConnectedSpace X ∧
      ¬TotallyPathDisconnectedSpace X ∧ ¬MetrizableSpace X :=
  let P := plan hCH
  ⟨P.Space, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, P.not_pathConnected, P.not_locallyPathConnected,
    P.not_totallyPathDisconnected, P.not_metrizable⟩

/-- Collapsing the boundary gives a map onto the Riemann sphere whose path components
are precisely its fibres. Both singleton and circular fibres occur. -/
theorem exists_over_sphere (hCH : continuum.{0} = aleph 1) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (p : Y → OnePoint ℂ),
      CompactSpace Y ∧ T2Space Y ∧ PerfectlyNormalSpace Y ∧ ConnectedSpace Y ∧
      LocallyConnectedSpace Y ∧ Continuous p ∧ Function.Surjective p ∧
      (∀ y z, Joined y z ↔ p y = p z) ∧
      (∀ d, Subsingleton ↥(p ⁻¹' {d}) ∨ Nonempty (↥(p ⁻¹' {d}) ≃ₜ Circle)) ∧
      (∃ d, Subsingleton ↥(p ⁻¹' {d})) ∧ (∃ d, Nonempty (↥(p ⁻¹' {d}) ≃ₜ Circle)) :=
  let P := plan hCH
  exists_sphere Plan.base Plan.continuous_base P.onto (fun d _ ↦ P.fibres d)
    P.exists_circle P.paths

/-- Under CH and Suslin's hypothesis the proposed tree implication fails.
The joint consistency of the two hypotheses is a separate set-theoretic input. -/
theorem not_tree_implication (hCH : continuum.{0} = aleph 1)
    (hSH : ¬SuslinLine.ExistsBinarySouslinTree) :
    ¬(∀ (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X]
      [PerfectlyNormalSpace X] [LocallyConnectedSpace X] [ConnectedSpace X],
      ¬LocallyPathConnectedSpace X → SuslinLine.ExistsBinarySouslinTree) :=
  fun h ↦ hSH (h (plan hCH).Space (plan hCH).not_locallyPathConnected)

end TopologyByExample.TwistedDisk
