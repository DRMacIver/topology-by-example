/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermRetracts
public import TopologyByExample.Spaces.SigmaProduct.FiniteDiscrete
public import TopologyByExample.Theorems.TinyBundle043
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.DowkerTransfers
public import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal

/-!
# Closed powers obstructing separation and covering properties

In the unrestricted group use Stone's nonnormal power of the naturals.
In the restricted group the two-element Σ-product is countably compact
but fails to be compact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Cardinal

namespace Data

variable (d : Data)

theorem full_not_normal (h : d.Full) (hi : ¬Countable d.I) :
    ¬NormalSpace d.Space := by
  obtain ⟨e⟩ : Nonempty (d.I × ℕ ≃ d.I) := by
    rw [← Cardinal.eq, mk_prod, lift_id, lift_id, mk_nat, mk_mul_aleph0_eq]
  obtain ⟨_, _, he, -⟩ := d.full_retract e 0 h
  intro hn
  exact StoneProduct.not_normalSpace hi he.normalSpace

theorem restricted_obstruction (hs : d.Supported) (hc : d.ContainsCountable)
    (hi : ¬Countable d.I) :
    ∃ (X : Type) (_ : TopologicalSpace X) (i : X → d.Space),
      IsClosedEmbedding i ∧ CountablyCompactSpace X ∧ ¬ CompactSpace X := by
  let M := Equiv.Perm Bool
  let : TopologicalSpace M := ⊥
  let : DiscreteTopology M := ⟨rfl⟩
  have : Nontrivial M := ⟨1, Equiv.swap true false, fun e ↦ by
    have := congrArg (fun g : Equiv.Perm Bool ↦ g true) e
    simp at this⟩
  obtain ⟨e⟩ : Nonempty (d.I × M ≃ d.I) := by
    rw [← Cardinal.eq, mk_prod, lift_id, lift_id]
    exact mul_eq_left (aleph0_le_mk _) ((mk_le_aleph0 (α := M)).trans
      (aleph0_le_mk _)) (mk_ne_zero_iff.mpr inferInstance)
  obtain ⟨i, _, he, -⟩ := d.restricted_retract e 1 hs hc
  refine ⟨sigmaProduct d.I M, inferInstance, i, he, inferInstance, fun _ ↦ ?_⟩
  exact SigmaProduct.not_lindelofSpace (M := M) hi inferInstance

theorem restricted_not_paracompact (hs : d.Supported) (hc : d.ContainsCountable)
    (hi : ¬Countable d.I) : ¬ParacompactSpace d.Space := by
  obtain ⟨X, _, _, he, _, hn⟩ := d.restricted_obstruction hs hc hi
  intro hp
  have := he.paracompactSpace
  exact hn compactSpace_of_paracompactSpace_of_countablyCompactSpace

theorem restricted_not_dieudonne (hs : d.Supported) (hc : d.ContainsCountable)
    (hi : ¬Countable d.I) : ¬DieudonneCompleteSpace d.Space := by
  obtain ⟨X, _, _, he, _, hn⟩ := d.restricted_obstruction hs hc hi
  intro hp
  have := DieudonneCompleteSpace.of_closedEmbedding he
  exact hn SatV2.compactSpace_of_countablyCompact_dieudonneComplete

end Data

end TopologyByExample.PointwisePerm
