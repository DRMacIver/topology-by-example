/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.NSVTower.Amalgamation
public import TopologyByExample.Forcing.NSVTower.ChainCondition
public import TopologyByExample.Forcing.NSVTower.CohenTower
public import TopologyByExample.Forcing.NSVTower.Conditions
public import TopologyByExample.Forcing.NSVTower.Model
public import TopologyByExample.Forcing.NSVTower.Product
public import TopologyByExample.Forcing.NSVTower.Stabilise
public import TopologyByExample.Forcing.Preservation.CCCClubs
public import TopologyByExample.OpenProblems.Resolved.TightModel.BanClub

/-!
# Avoiding all bans at the height of a countable submodel

All club parameters can be chosen inside the model since the rejected
labels have a bounded definition. The label to be inserted need not
itself be in the model.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open CoherentTree SouslinPair PPointLimit PartitionTight

namespace BranchLadder

variable (B : BranchLadder V)
  {s t d r i j p q a b x y z w u v e f α β γ δ : ZFSet.{u}}

variable {θ K c C : ZFSet.{u}}

/-- A club belonging to a countable model contains its height. -/
theorem height_in_club (H : Model V θ K) (hC : C ∈ K) (h : IsClubIn V C) :
    Model.height V K ∈ C := by
  apply h.2.2 _ H.height_mem
  · intro he
    have ho : ZFSet.omega ∈ Model.height V K :=
      ZFSet.mem_inter.mpr ⟨H.omega_mem hC, omega_mem_aleph1In⟩
    exact ZFSet.notMem_empty _ (he ▸ ho)
  intro i hi
  obtain ⟨hk, hi'⟩ := ZFSet.mem_inter.mp hi
  have hn : ∃ x, x ∈ K := ⟨_, hC⟩
  obtain ⟨j, hj, hjc, hij⟩ := pick_bounded H hC (R := fun j ↦ i ∈ j)
    (by bdef hn) (h.2.1 _ hi')
  exact ⟨_, hjc, hij, ZFSet.mem_inter.mpr ⟨hj, h.1 hjc⟩⟩

/-- Extra parameters included when seeking a master inserting the height. -/
structure Ready (K : ZFSet.{u}) : Prop where
  /-- The forcing belongs to K. -/
  poset : B.poset.P ∈ K
  /-- The family of clubs belongs to K. -/
  clubs : clubsIn V ∈ K
  /-- The prefix change table belongs to K. -/
  changes : B.changes ∈ K
  /-- The comparison table belongs to K. -/
  lengths : B.lengths ∈ K

/-- The submodel height is outside the range of the rejection relation. -/
theorem no_block (h : B.Thick) (H : Model V θ K) (hK : B.Ready K)
    (hp : p ∈ side B.table.forcing K) (hx : B.table.ticket b u f a ∈ p)
    (hv : v ∈ u) (hc : c ∈ B.T) (he : dom v = dom c) (hy : y ∈ B.T) :
    ¬ B.Block p b u f a v c y (Model.height V K) := by
  obtain ⟨hk, hp'⟩ := ZFSet.mem_inter.mp hp
  have hm := B.table.forcing.mem_conds.mp hp'
  have hu : u ∈ finSubsetsIn V B.T := (B.table.issued.mp (hm.2.2.2 _ hx)).2.1
  have hxk := H.countable_subset hk hm.2.2.1 hx
  obtain ⟨hf', ha⟩ := H.unpair (H.unpair (H.unpair hxk).2).2
  obtain ⟨hb', hf⟩ := H.unpair hf'
  obtain ⟨hb, huk⟩ := H.unpair hb'
  have hvk := fin_subset H B.tree hu huk hv
  have hck := B.node_mem H hK.poset hc (by
    rw [← he]
    exact ZFSet.mem_inter.mpr ⟨TreePoset.model_dom_mem H hvk,
      B.souslin.isOrdinal_dom (((mem_finSubsetsIn_iff B.tree).mp hu).1 hv)⟩)
  obtain ⟨hP, hX, -⟩ := B.parameters H hK.poset
  have ht : B.T ∈ K := hP.tree
  have hs := hP.sets
  have hg := hK.changes
  have hl := hK.lengths
  have hn : ∃ x, x ∈ K := ⟨_, hk⟩
  obtain ⟨C, hcV, hcl, hgood⟩ := B.ban_club h hp' hx hv hc he
  obtain ⟨D, hd, hd', hgood'⟩ := pick_bounded H hK.clubs
    (R := fun D ↦ ∀ y ∈ B.T, ∀ i ∈ D, ¬ B.Block p b u f a v c y i)
    (by unfold Block Avoid; bdef hn) ⟨_, mem_clubsIn.mpr ⟨hcV, hcl⟩, hgood⟩
  exact hgood' _ hy _ (height_in_club H hd (mem_clubsIn.mp hd').2)

end BranchLadder

end TopologyByExample.Forcing.TreePromises
