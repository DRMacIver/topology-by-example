/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.Principle
public import TopologyByExample.Forcing.PnRows.SouslinCode

/-!
# Free or bounded sets imply Souslin's hypothesis

In a Souslin order, two predecessors of any point are comparable. Thus a set whose pairs
have common strict upper bounds is a chain, and a free set is an antichain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A bounded set in an index tree is a chain, since any two of its members have
a common strict upper bound. -/
theorem CoherentTree.IndexTree.countable_bounded {N : Set ZFSet.{u}} [TransitiveModel N]
    {S A : ZFSet.{u}} (ht : CoherentTree.IndexTree N (aleph1In N) S)
    (hA : A ∈ N) (hs : A ⊆ aleph1In N) (hb : BoundedSetIn N (aleph1In N) S A) :
    IsCountableIn N A := by
  refine ht.chain _ hA (fun _ h ↦ hs h) fun x hx y hy hxy ↦ ?_
  have hp := upair_mem (TransitiveModel.trans hA hx) (TransitiveModel.trans hA hy)
  obtain ⟨z, -, hc⟩ := hb {x, y} hp ((finitePartIn_iff hp).mpr
    ⟨fun a ha ↦ (ZFSet.mem_pair.mp ha).elim (· ▸ hx) (· ▸ hy),
      (Set.toFinite {x, y}).subset fun a ha ↦ by simpa using ha⟩)
  exact ht.isTreeOrder.pred x y z (hc x (ZFSet.mem_pair.mpr (.inl rfl))).2
    (hc y (ZFSet.mem_pair.mpr (.inr rfl))).2 hxy

theorem PnRows.IsSouslinOrder.countable_bounded {N : Set ZFSet.{u}} [TransitiveModel N]
    {S A : ZFSet.{u}} (ht : PnRows.IsSouslinOrder N (aleph1In N) S)
    (hA : A ∈ N) (hs : A ⊆ aleph1In N) (hb : BoundedSetIn N (aleph1In N) S A) :
    IsCountableIn N A :=
  ht.indexTree.countable_bounded hA hs hb

/-- Free or bounded sets exclude binary Souslin trees in any transitive model. -/
theorem FreeOrBoundedIn.not_existsBinarySouslinTreeIn {N : Set ZFSet.{u}} [TransitiveModel N]
    (h : FreeOrBoundedIn N) : ¬ ExistsBinarySouslinTreeIn N := by
  rintro ⟨T, hT, hTS⟩
  obtain ⟨S, hS, ht⟩ := PnRows.exists_souslinOrder hT hTS
  obtain ⟨A, hA, hs, hu, hf | hb⟩ := h S hS
  · exact hu (ht.countable_antichain hA hs fun x hx y hy hxy ↦ hf x hx y hy (ht.mem hxy).2.2 hxy)
  · exact hu (ht.countable_bounded hA hs hb)

end TopologyByExample.Forcing
