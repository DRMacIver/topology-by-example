/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.SigmaCompact
public import TopologyByExample.Theorems.CompleteLocallyConnected

/-!
# A countable path cover of local cut points

In each member of a countable basis, choose a path for every pair of points
of a fixed countable dense set that can be joined there. Every local cut point
lies on one of these paths.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X]

private theorem meets_side [T1Space X] {V W A B : Set X} {x : X}
    (hv : IsPreconnected V) (hx : x ∈ V) (hw : IsOpen W) (hxw : x ∈ W)
    (ha : IsOpen A) (hb : IsOpen B) (hcov : V \ {x} ⊆ A ∪ B)
    (hne : ((V \ {x}) ∩ A).Nonempty) (hdis : ¬ ((V \ {x}) ∩ (A ∩ B)).Nonempty) :
    ((W \ {x}) ∩ A).Nonempty := by
  obtain ⟨a, ⟨hav, hax⟩, haa⟩ := hne
  have hsub : V ⊆ (A \ {x}) ∪ (B ∪ W) := by
    intro z hz
    by_cases he : z = x
    · exact Or.inr (Or.inr (he.symm ▸ hxw))
    rcases hcov ⟨hz, he⟩ with h | h
    · exact Or.inl ⟨h, he⟩
    · exact Or.inr (Or.inl h)
  obtain ⟨z, hzv, ⟨hza, hzx⟩, hz⟩ := hv _ _ (ha.sdiff isClosed_singleton) (hb.union hw)
    hsub ⟨a, hav, haa, hax⟩ ⟨x, hx, Or.inr hxw⟩
  rcases hz with hzb | hzw
  · exact (hdis ⟨z, ⟨hzv, hzx⟩, hza, hzb⟩).elim
  · exact ⟨z, ⟨hzw, hzx⟩, hza⟩

/-- A locally connected Polish space in which every point disconnects some
connected open neighbourhood is σ-compact. -/
theorem sigmaCompact_of_locallyConnected_localCut [IsCompletelyMetrizableSpace X]
    [SeparableSpace X] [LocallyConnectedSpace X]
    (hcut : ∀ x : X, ∃ V : Set X, IsOpen V ∧ IsPreconnected V ∧ x ∈ V ∧
      ¬ IsPreconnected (V \ {x})) : SigmaCompactSpace X := by
  have : LocallyPathConnectedSpace X :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense X
  let := upgradeIsCompletelyMetrizable X
  have : SecondCountableTopology X := UniformSpace.secondCountable_of_separable X
  obtain ⟨B, hb, _, hbase⟩ := exists_countable_basis X
  have := hd.to_subtype
  have := hb.to_subtype
  let I := {i : B × D × D // JoinedIn i.1.val i.2.1.val i.2.2.val}
  let K (i : I) : Set X := range i.property.somePath
  have hcomp := isSigmaCompact_iUnion_of_isCompact K
    (fun i ↦ isCompact_range i.property.somePath.continuous)
  suffices hcover : (⋃ i, K i) = univ by
    exact isSigmaCompact_univ_iff.mp (hcover ▸ hcomp)
  apply eq_univ_of_forall
  intro x
  obtain ⟨V, hv, hconn, hx, hnot⟩ := hcut x
  unfold IsPreconnected at hnot
  push Not at hnot
  obtain ⟨A, C, ha, hc, hcov, hna, hnc, hdis⟩ := hnot
  rw [← not_nonempty_iff_eq_empty] at hdis
  obtain ⟨U, hu, hxu, huv⟩ := hbase.exists_subset_of_mem_open hx hv
  have hw := (hbase.isOpen hu).pathComponentIn x
  have hxw := mem_pathComponentIn_self hxu
  have hw' := hw.sdiff (isClosed_singleton (x := x))
  obtain ⟨a, had, ⟨haw, _⟩, haa⟩ := hdense.exists_mem_open (hw'.inter ha)
    (meets_side hconn hx hw hxw ha hc hcov hna hdis)
  obtain ⟨c, hcd, ⟨hcw, _⟩, hcc⟩ := hdense.exists_mem_open (hw'.inter hc)
    (meets_side hconn hx hw hxw hc ha (by rwa [union_comm]) hnc
      (by rwa [inter_comm C A]))
  have hj : JoinedIn U a c := (show JoinedIn U x a from haw).symm.trans hcw
  let i : I := ⟨(⟨U, hu⟩, ⟨a, had⟩, ⟨c, hcd⟩), hj⟩
  refine mem_iUnion.mpr ⟨i, ?_⟩
  change x ∈ range hj.somePath
  by_contra hmiss
  have hsub : range hj.somePath ⊆ V \ {x} := by
    rintro _ ⟨t, rfl⟩
    exact ⟨huv (hj.somePath_mem t), fun e ↦ hmiss ⟨t, e⟩⟩
  obtain ⟨z, hz, hzac⟩ := isPreconnected_range hj.somePath.continuous A C ha hc
    (hsub.trans hcov) ⟨a, ⟨0, hj.somePath.source⟩, haa⟩ ⟨c, ⟨1, hj.somePath.target⟩, hcc⟩
  exact hdis ⟨z, hsub hz, hzac⟩

end TopologyByExample.PolishSpaces
