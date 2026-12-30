/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.DenselyOrdered
import Mathlib.Topology.Order.Compact

/-!
# Open maps preserve endpoints

A short initial segment mapped into the interior of an interval
would have extrema both attained at its right endpoint. This proves
an endpoint obstruction for continuous open maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

/-- The image of a least element under a continuous open map between
densely ordered spaces with the order topology must be an endpoint,
provided the domain has compact closed bounded intervals. -/
theorem open_map_bot {A B : Type*} [LinearOrder A] [OrderBot A] [Nontrivial A]
    [DenselyOrdered A] [TopologicalSpace A] [OrderTopology A] [CompactIccSpace A]
    [LinearOrder B] [BoundedOrder B] [DenselyOrdered B] [TopologicalSpace B]
    [OrderTopology B] {f : A → B} (hf : Continuous f) (ho : IsOpenMap f) :
    f ⊥ = ⊥ ∨ f ⊥ = ⊤ := by
  by_contra! h
  have hi : f ⊥ ∈ Ioo ⊥ ⊤ := ⟨bot_lt_iff_ne_bot.mpr h.1,lt_top_iff_ne_top.mpr h.2⟩
  obtain ⟨b,hb,hs⟩ := nhds_bot_basis_Iic.mem_iff.mp
    ((isOpen_Ioo.preimage hf).mem_nhds hi)
  have hn (a : A) (ha : a < b) : (∃ x ≤ b, f x < f a) ∧ ∃ x ≤ b, f a < f x := by
    have ht : f a ∈ Ioo ⊥ ⊤ := hs ha.le
    have hl := nhdsLT_neBot_of_exists_lt ⟨_,ht.1⟩
    have hu := nhdsGT_neBot_of_exists_gt ⟨_,ht.2⟩
    have hm := (ho _ isOpen_Iio).mem_nhds (mem_image_of_mem f (show a ∈ Iio b from ha))
    obtain ⟨_,hx,x,hx',rfl⟩ := Filter.nonempty_of_mem
      (inter_mem_nhdsWithin (Iio (f a)) hm)
    obtain ⟨_,hy,y,hy',rfl⟩ := Filter.nonempty_of_mem
      (inter_mem_nhdsWithin (Ioi (f a)) hm)
    exact ⟨⟨x,le_of_lt hx',hx⟩,y,le_of_lt hy',hy⟩
  have hc : IsCompact (Iic b) := by
    rw [← Icc_bot]
    exact isCompact_Icc
  obtain ⟨m,hm,hmin⟩ := hc.exists_isMinOn (nonempty_Iic) hf.continuousOn
  obtain ⟨M,hM,hmax⟩ := hc.exists_isMaxOn (nonempty_Iic) hf.continuousOn
  have he : m = b := by
    rcases (show m ≤ b from hm).eq_or_lt with e | e
    · exact e
    obtain ⟨x,hx,hx'⟩ := (hn m e).1
    exact (hx'.not_ge (hmin hx)).elim
  have he' : M = b := by
    rcases (show M ≤ b from hM).eq_or_lt with e | e
    · exact e
    obtain ⟨x,hx,hx'⟩ := (hn M e).2
    exact (hx'.not_ge (hmax hx)).elim
  subst m M
  obtain ⟨x,hx,hx'⟩ := (hn ⊥ hb).1
  exact hx'.not_ge ((hmax hb.le).trans (hmin hx))

/-- Every continuous open endomap of the unit interval sends endpoints
to endpoints. -/
theorem open_map_endpoints {f : unitInterval → unitInterval} (hf : Continuous f)
    (ho : IsOpenMap f) {x : unitInterval} (hx : x = 0 ∨ x = 1) :
    f x = 0 ∨ f x = 1 := by
  rcases hx with rfl | rfl
  · exact open_map_bot hf ho
  let e := unitInterval.symmHomeomorph
  have he : f (e 0) = f 1 := congrArg f unitInterval.symm_zero
  rw [← he]
  exact open_map_bot (hf.comp e.continuous) (ho.comp e.isOpenMap)

end TopologyByExample.ColourGraph
