/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.OpenParts
public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Avoid
import Mathlib.Data.Finset.Range

/-!
# Avoiding nowhere dense sets in a dense subgroup

At each term of a nontrivial convergent sequence, remove a finite union of
closed nowhere dense sets from a neighborhood whose closure omits the limit.
The diagonal property for relatively open parts of the subgroup now gives a
sequence avoiding each nowhere dense set eventually.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function Cardinal

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

namespace OrderTwo

open Nowhere

/-- At any point there is a nontrivial sequence avoiding each of the
given nowhere dense sets eventually. -/
def Avoidance (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (N : ℕ → Set X), (∀ j, IsNowhereDense (N j)) →
    ∃ u : ℕ → X, (∀ n, u n ≠ x) ∧ Tendsto u atTop (𝓝 x) ∧
      ∀ j, ∀ᶠ n in atTop, u n ∉ N j

namespace Witness

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
  {H : Subgroup G} (W : Witness H) (F : Coordinates G) (hs : HasFiniteSequentialOrderLe G 2)
  (hd : Dense (H : Set G))

include W F hs hd

/-- A sequence from the subgroup approaching a given point and eventually
avoiding every member of a countable family of nowhere dense sets. -/
theorem avoid_sequence (x : H) (N : ℕ → Set H) (hn : ∀ j, IsNowhereDense (N j)) :
    ∃ u : ℕ → H, (∀ n, u n ≠ x) ∧ Tendsto u atTop (𝓝 x) ∧
      ∀ j, ∀ᶠ n in atTop, u n ∉ N j := by
  let z (i : ℕ) := (x : G) * W.z i
  have hz (i : ℕ) : z i ≠ x.val := fun he ↦ W.ne_one i (mul_left_cancel
    (show (x : G) * W.z i = (x : G) * 1 by rwa [mul_one]))
  have hzt : Tendsto z atTop (𝓝 x.val) := by
    simpa only [mul_one] using (tendsto_const_nhds (x := x.val)).mul W.tends
  choose U V hu hv hm hx hdis using fun i ↦ t2_separation (hz i)
  let B (i : ℕ) := ⋃ j ∈ Finset.range (i + 1), (Subtype.val : H → G) '' N j
  have hb (i) : IsNowhereDense (B i) :=
    IsNowhereDense.biUnion fun j _ ↦ IsInducing.subtypeVal.isNowhereDense_image (hn j)
  let R (i : ℕ) := U i \ closure (B i)
  have ho (i) : IsOpen (R i) := (hu i).sdiff isClosed_closure
  have hcl (i) : z i ∈ closure ((H : Set G) ∩ R i) := by
    rw [inter_comm]
    apply closure_minimal (hd.open_subset_closure_inter (ho i)) isClosed_closure
    exact interior_closure_sdiff (hb i).closure
      ((interior_maximal subset_closure (hu i)) (hm i))
  obtain ⟨u, hmem, ht⟩ := W.diagonal F hs hzt ho fun i ↦ W.from_open F hs (ho i) (hcl i)
  choose a ha using fun n ↦ mem_iUnion.mp (hmem n)
  let v (n : ℕ) : H := ⟨u n, (ha n).1⟩
  refine ⟨v, fun n he ↦ disjoint_left.mp (hdis (a n)) (ha n).2.1 ?_,
    tendsto_subtype_rng.mpr ht, fun j ↦ ?_⟩
  · have he' : u n = x.val := congrArg Subtype.val he
    exact he'.symm ▸ hx (a n)
  have hm' : ∀ᶠ n in atTop, ∀ i ∈ Iio j, u n ∈ V i :=
    (eventually_all_finite (finite_lt_nat j)).mpr fun i _ ↦
      ht.eventually ((hv i).eventually_mem (hx i))
  filter_upwards [hm'] with n hnv h
  have hj : j ≤ a n := le_of_not_gt fun hlt ↦
    disjoint_left.mp (hdis (a n)) (ha n).2.1 (hnv (a n) hlt)
  exact (ha n).2.2 (subset_closure (mem_biUnion
    (Finset.mem_range.mpr (Nat.lt_succ_of_le hj)) (mem_image_of_mem Subtype.val h)))

theorem avoidance : Avoidance H := W.avoid_sequence F hs hd

end Witness

variable {H : Type} [One H] [TopologicalSpace H] [T2Space H]

/-- Property (C) at the identity. -/
theorem Avoidance.avoid_family (ha : Avoidance H) {ι : Type} [Countable ι] [Nonempty ι]
    (N : ι → Set H) (hn : ∀ j, IsNowhereDense (N j)) :
    ∃ E : Set H, E.Infinite ∧ Converges 1 E ∧ ∀ j, (E ∩ N j).Finite := by
  obtain ⟨f, hf⟩ := exists_surjective_nat ι
  obtain ⟨u, hu, ht, he⟩ := ha 1 (N ∘ f) fun i ↦ hn _
  refine ⟨range u, fun hfin ↦ ?_, converges_range ht, fun j ↦ ?_⟩
  · obtain ⟨n, h⟩ := hfin.isClosed.mem_of_tendsto ht (.of_forall fun n ↦ mem_range_self n)
    exact hu n h
  · obtain ⟨i, rfl⟩ := hf j
    obtain ⟨m, hm⟩ := eventually_atTop.mp (he i)
    refine ((finite_lt_nat m).image u).subset ?_
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    exact ⟨k, lt_of_not_ge fun h ↦ hm k h hk, rfl⟩

end OrderTwo

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
