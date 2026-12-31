/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Theorems.PrivateHomeomorph
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.RigidT0
import TopologyByExample.Theorems.PrivateConvergence
import Mathlib.Order.WellFounded

/-!
# Homeomorphisms of the private extension of a rigid space

A homeomorphism preserves the original points since these are precisely the
nonisolated points. Rigidity fixes each such point, and specialisation then
determines the pair of leaves above it. Thus inversion is the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

namespace PrivateExtension

variable {X : Type*} [TopologicalSpace X]

/-- Every homeomorphism of the extension fixes each point of the rigid base. -/
theorem fix_base [RigidSpace X] (e : PrivateExtension X ≃ₜ PrivateExtension X) (x : X) :
    e (base x) = base x := by
  rw [← base_restrict, RigidSpace.out (restrictHomeomorph e)]
  rfl

variable [RigidSpace X]

/-- Over a rigid base, each autohomeomorphism is its own inverse. -/
theorem symm_eq (e : PrivateExtension X ≃ₜ PrivateExtension X) : e.symm = e := by
  have : T0Space X := RigidT0.t0Space_of_rigidSpace
  exact symm_eq_of_fix e (fix_base e)

/-- The private extension of a rigid locally compact space has a topological
homeomorphism group in the compact-open topology. -/
theorem compactOpen_of_rigid [LocallyCompactSpace X] :
    CompactOpenHomeoGroup (PrivateExtension X) := by
  have : LocallyCompactSpace (PrivateExtension X) := locallyCompact_iff.mpr inferInstance
  let Y := PrivateExtension X
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  constructor
  · rw [continuous_induced_rng]
    have hc : Continuous (fun p : (Y ≃ₜ Y) × (Y ≃ₜ Y) ↦
        (p.1.toContinuousMap, p.2.toContinuousMap)) :=
      (continuous_induced_dom.comp continuous_fst).prodMk
        (continuous_induced_dom.comp continuous_snd)
    exact ContinuousMap.continuous_comp'.comp hc
  exact continuous_id.congr fun e ↦ (symm_eq e).symm

end PrivateExtension

/-- The specialization order on the upper naturals has no nontrivial automorphism. -/
theorem NatUpperSpace.rigidSpace : RigidSpace NatUpperSpace := by
  have h (e : NatUpperSpace ≃ₜ NatUpperSpace) : StrictMono (fun n : ℕ ↦ (e ⟨n⟩).val) := by
    apply Monotone.strictMono_of_injective
    · intro a b hab
      have hs : (⟨b⟩ : NatUpperSpace) ⤳ ⟨a⟩ :=
        specLE_iff_specializes.mp (NatUpperSpace.specLE_iff.mpr hab)
      exact NatUpperSpace.specLE_iff.mp (specLE_iff_specializes.mpr (hs.map e.continuous))
    exact fun a b he ↦ congrArg NatUpperSpace.val (e.injective (NatUpperSpace.ext he))
  refine ⟨fun e ↦ Homeomorph.ext fun x ↦ NatUpperSpace.ext ?_⟩
  have hl : (e x).val ≤ (e.symm (e x)).val := (h e.symm).id_le (e x).val
  rw [e.symm_apply_apply] at hl
  exact hl.antisymm ((h e).id_le x.val)

/-- The private extension of the upper naturals has a compact-open topological
homeomorphism group. -/
theorem NatUpperSpace.privateCompactOpen : CompactOpenHomeoGroup (PrivateExtension NatUpperSpace) :=
  have := NatUpperSpace.rigidSpace
  PrivateExtension.compactOpen_of_rigid

end TopologyByExample
