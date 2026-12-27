/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerOrder
public import TopologyByExample.Spaces.SplitPowerWitness
public import Mathlib.Topology.Order.Basic
import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# Orderability of the split Cantor compactum

The rays are open. The identity map from the compactum to its
order topology is therefore a continuous bijection from a compact
space to a Hausdorff space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open OpenProblems.Solutions.TbeOp0149

variable {Y : Set Cantor}

theorem rays (p : Space Y) :
    IsOpen {q | Before p q} ∧ IsOpen {q | Before q p} := by
  constructor
  · apply isOpen_iff_mem_nhds.mpr
    intro q hq
    rcases before_iff.mp hq with h | ⟨v, hv, hv'⟩
    · exact mem_of_superset
        (((isOpen_lexLt_right (base p)).preimage continuous_base).mem_nhds h)
        (fun _ h ↦ before_iff.mpr (.inl h))
    exact mem_of_superset
      (((isOpen_discrete ({true} : Set Bool)).preimage (continuous_coord v)).mem_nhds hv')
      (fun _ h ↦ before_iff.mpr (.inr ⟨v, hv, h⟩))
  apply isOpen_iff_mem_nhds.mpr
  intro q hq
  rcases before_iff.mp hq with h | ⟨v, hv, hv'⟩
  · exact mem_of_superset
      (((isOpen_lexLt_left (base p)).preimage continuous_base).mem_nhds h)
      (fun _ h ↦ before_iff.mpr (.inl h))
  exact mem_of_superset
    (((isOpen_discrete ({false} : Set Bool)).preimage (continuous_coord v)).mem_nhds hv)
    (fun _ h ↦ before_iff.mpr (.inr ⟨v, h, hv'⟩))

theorem compact_order {X : Type} [t : TopologicalSpace X] [CompactSpace X] [LinearOrder X]
    (ho : ∀ p : X, IsOpen (Ioi p) ∧ IsOpen (Iio p)) : OrderTopology X := by
  let _ : TopologicalSpace (ULift.{0} X) := Preorder.topology _
  have : OrderTopology (ULift.{0} X) := ⟨rfl⟩
  have hc : Continuous (ULift.up : X → ULift.{0} X) :=
    OrderTopology.continuous_iff.mpr (fun p ↦ ho p.down)
  have he := hc.isClosedEmbedding ULift.up_injective
  exact ⟨he.isEmbedding.isInducing.eq_induced.trans
    (induced_topology_eq_preorder (fun {_ _} ↦ Iff.rfl)
      (fun {_ b _} h _ ↦ ⟨b.down, h, le_rfl⟩)
      (fun {_ b _} h _ ↦ ⟨b.down, h, le_rfl⟩))⟩

theorem orderable (Y : Set Cantor) :
    ∃ o : LinearOrder (Space Y), @OrderTopology (Space Y) _ o.toPreorder := by
  classical
  have := before_order (Y := Y)
  let o : LinearOrder (Space Y) := linearOrderOfSTO Before
  exact ⟨o, compact_order rays⟩

theorem SplitSet.orderable_single (A : SplitSet) (I : Type) [Nonempty I] (h : Subsingleton I) :
    ∃ o : LinearOrder (I → A.Point), @OrderTopology (I → A.Point) _ o.toPreorder := by
  let _ : Unique I := ⟨⟨Classical.arbitrary I⟩, fun _ ↦ Subsingleton.elim _ _⟩
  exact (Homeomorph.linearlyOrderable_iff (Homeomorph.funUnique I A.Point)).mpr (orderable _)

end TopologyByExample.SplitPower
