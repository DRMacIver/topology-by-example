/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Covering properties of ordinal spaces

An ordinal space that is not Lindelöf has uncountable cofinality. Its countable subsets are then
bounded, so their closures are compact, no countable family of initial segments is dense, and the
orbit of a point under a homeomorphism accumulates at a fixed point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample

universe u

namespace WellOrderTopology

variable {X : Type u} [TopologicalSpace X] [LinearOrder X] [WellFoundedLT X] [OrderTopology X]

/-- Initial segments of a well order are open. -/
theorem open_initial (x : X) : IsOpen (Iic x) := by
  let : SuccOrder X := SuccOrder.ofLinearWellFoundedLT X
  exact SuccOrder.isOpen_Iic

/-- Initial segments of a well order are compact. -/
theorem compact_initial (x : X) : IsCompact (Iic x) := by
  have : Nonempty X := ⟨x⟩
  let := WellFoundedLT.toOrderBot X
  let := WellFoundedLT.conditionallyCompleteLinearOrderBot X
  rw [← Icc_bot]; exact isCompact_Icc

/-- Without the Lindelöf property every sequence is bounded. -/
theorem bounded (hn : ¬ LindelofSpace X) (f : ℕ → X) : BddAbove (range f) := by
  by_contra h
  apply hn
  have he : ⋃ n, Iic (f n) = Set.univ := by
    apply eq_univ_of_forall
    intro x
    by_contra hx
    apply h
    refine ⟨x, ?_⟩
    rintro _ ⟨n, rfl⟩
    exact le_of_not_ge fun hg ↦ hx (mem_iUnion.mpr ⟨n, hg⟩)
  exact ⟨he ▸ isLindelof_iUnion fun n ↦ (compact_initial (f n)).isLindelof⟩

/-- Without the Lindelöf property every countable set is bounded. -/
theorem bdd_countable (hn : ¬ LindelofSpace X) {s : Set X} (hs : s.Countable) : BddAbove s := by
  rcases s.eq_empty_or_nonempty with rfl | he
  · have : Nonempty X := by
      by_contra! h
      exact hn inferInstance
    exact bddAbove_empty
  · obtain ⟨f, rfl⟩ := hs.exists_eq_range he
    exact bounded hn f

/-- A noncompact well order has no greatest element. -/
theorem noMax (hn : ¬ CompactSpace X) : NoMaxOrder X := by
  refine ⟨fun a ↦ ?_⟩
  by_contra! h
  exact hn ⟨(compact_initial a).of_isClosed_subset isClosed_univ fun x _ ↦ h x⟩

/-- Without the Lindelöf property the closure of every countable set is compact. -/
theorem omegaBounded (hn : ¬ LindelofSpace X) (s : Set X) (hs : s.Countable) :
    IsCompact (closure s) := by
  obtain ⟨b, hb⟩ := bdd_countable hn hs
  exact (compact_initial b).of_isClosed_subset isClosed_closure
    (closure_minimal (fun x hx ↦ hb hx) isClosed_Iic)

/-- Without the Lindelöf property every homeomorphism fixes a common closure point. -/
theorem fixed_point (hn : ¬ LindelofSpace X) (h : X ≃ₜ X) : ∃ x, h x = x := by
  classical
  have : NoMaxOrder X := noMax fun _ ↦ hn inferInstance
  have hne : Nonempty X := by
    by_contra! h
    exact hn inferInstance
  have step (x : X) : ∃ y, x < y ∧ ∀ z ≤ x, h z ≤ y ∧ h.symm z ≤ y := by
    obtain ⟨a, ha⟩ := ((compact_initial x).image h.continuous).bddAbove
    obtain ⟨b, hb⟩ := ((compact_initial x).image h.symm.continuous).bddAbove
    obtain ⟨y, hy⟩ := exists_gt (max x (max a b))
    refine ⟨y, (le_max_left _ _).trans_lt hy, fun z hz ↦ ⟨?_, ?_⟩⟩
    · exact (ha ⟨z, hz, rfl⟩).trans (((le_max_left _ _).trans (le_max_right _ _)).trans hy.le)
    · exact (hb ⟨z, hz, rfl⟩).trans (((le_max_right _ _).trans (le_max_right _ _)).trans hy.le)
  choose g hg hi using step
  let a (n : ℕ) : X := g^[n] hne.some
  have ha (n) : a (n + 1) = g (a n) := Function.iterate_succ_apply' g n _
  have hm : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ ha n ▸ hg _
  let := WellFoundedLT.toOrderBot X
  let := WellFoundedLT.conditionallyCompleteLinearOrderBot X
  have hb := bounded hn a
  have ht := tendsto_atTop_ciSup hm.monotone hb
  set s := ⨆ n, a n
  have hs (n) : a n < s := (hm n.lt_succ_self).trans_le (le_ciSup hb (n + 1))
  refine ⟨s, le_antisymm ?_ ?_⟩
  · exact le_of_tendsto ((h.continuous.tendsto s).comp ht) (Eventually.of_forall fun n ↦
      ((hi (a n) _ le_rfl).1.trans_eq (ha n).symm).trans (hs _).le)
  · by_contra! hc
    obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup hc
    have := (hi (a n) _ hn.le).2
    rw [h.symm_apply_apply, ← ha] at this
    exact (hs _).not_ge this

/-- In a first countable well order every initial segment is countable. -/
theorem countable_initial [FirstCountableTopology X] (x : X) : (Iic x).Countable := by
  refine wellFounded_lt.induction (C := fun x : X ↦ (Iic x).Countable) x fun x ih ↦ ?_
  by_cases hp : ∃ a, a < x
  · obtain ⟨U, hU⟩ := (𝓝 x).exists_antitone_basis
    have hc (n : ℕ) : ∃ a < x, Ioc a x ⊆ U n :=
      exists_Ioc_subset_of_mem_nhds (hU.toHasBasis.mem_of_mem trivial) hp
    choose a ha hs using hc
    refine ((countable_iUnion fun n ↦ ih (a n) (ha n)).union (countable_singleton x)).mono ?_
    intro y hy
    by_cases h : y = x
    · exact Or.inr h
    obtain ⟨n, _, hn⟩ := hU.toHasBasis.mem_iff.mp
      (isClosed_singleton.isOpen_compl.mem_nhds (show x ∈ ({y} : Set X)ᶜ from Ne.symm h))
    exact Or.inl (mem_iUnion.mpr ⟨n, le_of_not_gt fun he ↦ hn (hs n ⟨he, hy⟩) rfl⟩)
  · refine (countable_singleton x).mono fun y hy ↦ ?_
    exact le_antisymm hy (le_of_not_gt fun h ↦ hp ⟨y, h⟩)

end WellOrderTopology

namespace OrdinalTopologySpace

variable {X : Type u} [TopologicalSpace X]

/-- An ordinal space that is not Lindelöf is ω-bounded. -/
theorem omegaBounded_of_not_lindelof [h : OrdinalTopologySpace X] (hn : ¬ LindelofSpace X)
    (s : Set X) (hs : s.Countable) :
    IsCompact (closure s) := by
  obtain ⟨_, _, _⟩ := h.out
  exact WellOrderTopology.omegaBounded hn s hs

/-- Every homeomorphism of an ordinal space that is not Lindelöf has a fixed point. -/
theorem hfpp_of_not_lindelof [h : OrdinalTopologySpace X] (hn : ¬ LindelofSpace X) :
    HomeomorphismFixedPointProperty X := by
  obtain ⟨_, _, _⟩ := h.out
  exact ⟨WellOrderTopology.fixed_point hn⟩

/-- A weakly Lindelöf ordinal space is Lindelöf. -/
theorem lindelof_of_weaklyLindelof [h : OrdinalTopologySpace X] [hw : WeaklyLindelofSpace X] :
    LindelofSpace X := by
  obtain ⟨_, _, _⟩ := h.out
  by_contra hn
  have : NoMaxOrder X := WellOrderTopology.noMax fun _ ↦ hn inferInstance
  exact WeaklyLindelofSpace.not_of_bounded (WellOrderTopology.bdd_countable hn) hw

end OrdinalTopologySpace

end TopologyByExample
