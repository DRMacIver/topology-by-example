/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.PartitionSeparation
public import TopologyByExample.Forcing.Logic.OperationGraphs
public import TopologyByExample.Forcing.Logic.Cube
public import TopologyByExample.Forcing.Logic.Tails

/-!
# Refining partitions of countably indexed cubes

Use an injection of the coordinates into the model's natural numbers.
Fixing the first i positions gives a partition into open classes. For
each open neighbourhood a single i works for all the finitely many
coordinates needed at the point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology.Cube

variable {M : MembershipModel.{u}}
variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]
variable {w I f : M.Domain}

theorem partitions (hw : M.Naturals w) (hi : M.BoundedBy I w) :
    ∃ R, PartitionBase M w (M.power I) (opens w I) R := by
  obtain ⟨f, hf⟩ := hi.witness
  let F := fun i => M.cut I fun x => ∃ k ∈ i, M.Edge f x k
  have memF (i x) : x ∈ F i ↔ x ∈ I ∧ ∃ k ∈ i, M.Edge f x k := mem_cut
  have sub (i) : F i ⊆ I := fun _ hx => ((memF i _).mp hx).1
  have mono {i j} (hj : j ∈ w) (hij : i ∈ j) : F i ⊆ F j := by
    intro x hx
    obtain ⟨hx', k, hk, e⟩ := (memF _ _).mp hx
    exact (memF _ _).mpr ⟨hx', k, hw.transitive hj hij _ hk, e⟩
  have fin : ∀ i ∈ w, FinitePart M w I (F i) := by
    intro i hi
    refine ⟨sub i, i, hi, hf.restrict (sub i) ?_⟩
    intro x hx k e
    obtain ⟨_, j, hj, ej⟩ := (memF _ _).mp hx
    exact hf.1.unique ej e ▸ hj
  have hd : M.TernaryDef (fun i => Agrees M (F i)) := by set_definable
  obtain ⟨R, e⟩ := hd.code w (M.power I) (M.power I)
  refine ⟨R, ?_, ?_, ?_, ?_, ?_⟩
  · exact fun _ hi _ hx => (e _ hi _ hx _ hx).mpr (Agrees.refl _ _)
  · intro i hi x hx y hy z hz hxy hxz
    exact (e _ hi _ hy _ hz).mpr
      (((e _ hi _ hx _ hy).mp hxy).symm.trans ((e _ hi _ hx _ hz).mp hxz))
  · intro i hi j hj hij x hx y hy hxy
    exact (e _ hi _ hx _ hy).mpr (((e _ hj _ hx _ hy).mp hxy).restrict (mono hj hij))
  · intro i hi x hx
    refine ⟨_, cylinder_open (fin i hi) x, fun y => mem_cylinder.trans ?_⟩
    exact ⟨fun ⟨hy, a⟩ => ⟨hy, (e _ hi _ hx _ hy).mpr a.symm⟩,
      fun ⟨hy, a⟩ => ⟨hy, ((e _ hi _ hx _ hy).mp a).symm⟩⟩
  · intro U hu x hx
    obtain ⟨hU, h⟩ := mem_opens.mp hu
    obtain ⟨G, ⟨hs, hg⟩, k⟩ := h x hx
    have ht : OnTail M w w fun i => G ⊆ F i := by
      apply hg.onTail hw (subset_refl w) (R := fun z i => z ∈ F i)
      intro z hz
      obtain ⟨j, hj, ej⟩ := hf.1.total (hs _ hz)
      exact ⟨j, hj, fun i _ hji => (memF i _).mpr ⟨hs _ hz, j, hji, ej⟩⟩
    obtain ⟨i, hi, hgi⟩ := ht.exists (cofinal_self hw)
    exact ⟨i, hi, fun y hy a =>
      k y hy (((e _ hi _ (hU _ hx) _ hy).mp a).symm.restrict hgi)⟩

theorem firstCountable (hw : M.Naturals w) (hi : M.BoundedBy I w) :
    FirstCountable M w (M.power I) (opens w I) := by
  obtain ⟨_, h⟩ := partitions hw hi
  exact h.firstCountable hw

theorem completelyNormal (hw : M.Naturals w) (hi : M.BoundedBy I w) :
    CompletelyNormal M (M.power I) (opens w I) := by
  obtain ⟨_, h⟩ := partitions hw hi
  exact h.completelyNormal hw (isTopology hw I)

theorem perfectlyNormal (hw : M.Naturals w) (hi : M.BoundedBy I w) :
    PerfectlyNormal M w (M.power I) (opens w I) := by
  obtain ⟨_, h⟩ := partitions hw hi
  exact h.perfectlyNormal hw (isTopology hw I)

end Topology.Cube

end TopologyByExample.Forcing.MembershipModel
