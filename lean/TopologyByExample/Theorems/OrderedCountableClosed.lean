/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CWComplexExclusions
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Order.DenselyOrdered
public import Mathlib.Topology.Separation.GDelta
import Mathlib.Topology.Order.T5

/-!
# Ordered spaces in which every countable subset is closed

In the order topology, a countable intersection of neighbourhoods of a point
still contains a neighbourhood. Indeed, shrink to closed intervals and avoid
their countably many endpoints other than the given point. If some interval
has the given point as an endpoint, its corresponding closed ray is already
a neighbourhood.

Thus the space is a regular P-space and has a clopen basis. If there are no
isolated points, no singleton can be a countable intersection of open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableClosed

variable {X : Type} [LinearOrder X] [τ : TopologicalSpace X] [OrderTopology X]

/-- The closures of two disjoint open rays meet at any interior point of a dense order. -/
theorem notExtremallyDisconnected [Nontrivial X] [DenselyOrdered X] :
    ¬ExtremallyDisconnected X := by
  intro _
  obtain ⟨a, b, hab⟩ := exists_pair_lt X
  obtain ⟨x, ha, hb⟩ := exists_between hab
  have hd : Disjoint (Iio x) (Ioi x) :=
    Set.disjoint_left.mpr fun _ h₁ h₂ ↦ (not_lt_of_ge (le_of_lt h₁)) h₂
  have h := ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hd isOpen_Iio isOpen_Ioi
  rw [closure_Iio' ⟨a, ha⟩, closure_Ioi' ⟨b, hb⟩] at h
  exact Set.disjoint_left.mp h self_mem_Iic self_mem_Ici

variable (hc : ∀ s : Set X, s.Countable → IsClosed s)

include hc

private theorem rays {x : X} (a : ℕ → X) (h : ∀ n, Ici (a n) ∈ 𝓝 x) :
    (⋂ n, Ici (a n)) ∈ 𝓝 x := by
  by_cases hx : x ∈ range a
  · obtain ⟨m, hm⟩ := hx
    refine mem_of_superset (h m) (subset_iInter fun n ↦ Ici_subset_Ici.mpr ?_)
    rw [hm]
    exact mem_of_mem_nhds (h n)
  obtain ⟨u, v, huv, hn, hs⟩ := exists_Icc_mem_subset_of_mem_nhds
    ((hc _ (countable_range a)).isOpen_compl.mem_nhds hx)
  refine mem_of_superset hn (subset_iInter fun n y hy ↦ le_trans ?_ hy.1)
  have ha : a n ≤ x := mem_of_mem_nhds (h n)
  exact le_of_not_ge fun hu ↦ hs ⟨hu, ha.trans huv.2⟩ (mem_range_self n)

/-- Closure of countable sets in the order topology implies the P-space property. -/
theorem pSpace : PSpace X where
  isOpen_of_isGδ S hS := by
    obtain ⟨U, ho, rfl⟩ := hS.eq_iInter_nat
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    choose a b _ hn hs using fun n ↦
      exists_Icc_mem_subset_of_mem_nhds ((ho n).mem_nhds (mem_iInter.mp hx n))
    have ha := rays hc (x := x) a fun n ↦ mem_of_superset (hn n) Icc_subset_Ici_self
    have hb := rays (X := Xᵒᵈ) hc (x := x) b fun n ↦
      mem_of_superset (hn n) Icc_subset_Iic_self
    exact mem_of_superset (inter_mem ha hb) fun y hy ↦ mem_iInter.mpr fun n ↦
      hs n ⟨mem_iInter.mp hy.1 n, mem_iInter.mp hy.2 n⟩

theorem totallyDisconnected : TotallyDisconnectedSpace X := by
  have := pSpace hc
  have : ZeroDimensionalSpace X := PSpace.zeroDimensionalSpace
  infer_instance

theorem notPreconnected [Nontrivial X] : ¬PreconnectedSpace X := by
  intro _
  have := totallyDisconnected hc
  obtain ⟨x, y, h⟩ := exists_pair_ne X
  exact h (isPreconnected_univ.subsingleton (mem_univ x) (mem_univ y))

theorem notConnected [Nontrivial X] : ¬ConnectedSpace X :=
  fun _ ↦ notPreconnected hc inferInstance

variable [Nonempty X] (hd : ∀ x : X, ¬IsOpen ({x} : Set X))

include hd

theorem notPerfectlyNormal : ¬PerfectlyNormalSpace X := by
  intro _
  have := pSpace hc
  obtain ⟨x⟩ := ‹Nonempty X›
  exact hd x (isOpen_of_isGδ isClosed_singleton.isGδ)

theorem notSubmetrizable : ¬SubmetrizableSpace X := by
  intro h
  have hp := pSpace hc
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨t, hle, hm⟩ := h.exists_metrizable_le
  have hg : @IsGδ X t {x} := by
    let := t
    exact IsGδ.singleton x
  obtain ⟨U, ho, he⟩ := hg.eq_iInter_nat
  apply hd x
  rw [he]
  apply @PSpace.isOpen_iInter X τ hp
  exact fun n ↦ hle _ (ho n)

theorem notLocallyConnected : ¬LocallyConnectedSpace X := by
  intro _
  have := totallyDisconnected hc
  obtain ⟨x⟩ := ‹Nonempty X›
  apply hd x
  rw [← connectedComponent_eq_singleton]
  exact isOpen_connectedComponent

theorem notLocallyInjectivelyPathConnected : ¬LocallyInjectivelyPathConnectedSpace X :=
  fun _ ↦ notLocallyConnected hc hd inferInstance

theorem notCW : ¬CWComplexSpace X :=
  fun _ ↦ notLocallyConnected hc hd CWComplexes.cw_locallyConnected

end TopologyByExample.CountableClosed
