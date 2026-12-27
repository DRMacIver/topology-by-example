/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinitePathThreshold
public import TopologyByExample.Theorems.TorontoRanks
import TopologyByExample.Theorems.TorontoHomotopy
import Mathlib.Data.Set.Card

/-!
# Large cofinite subspaces and closed initial segments

If every proper closed set has closed initial segments, every uncountable
cofinite subspace is dense. For Toronto spaces at regular cardinals
with a gap in the power set function this yields a contraction whenever
there is a cofinite subspace of size at least the compact partition number.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample

open CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X] {S : Set X} [HasCofiniteTopology S]

/-- In an injectively ranked space with closed initial segments in all
proper closed sets, an uncountable cofinite subspace must be dense. -/
theorem HasClosedInitialSegments.dense_cofinite {α : Type*} [LinearOrder α] {r : X → α}
    (hr : HasClosedInitialSegments r) (hi : Function.Injective r)
    (hu : ¬S.Countable) : Dense S := by
  by_contra hd
  have hn := mt dense_iff_closure_eq.mpr hd
  let A (x : S) := {y : S | r y.val < r x.val}
  have hf (x : S) : (A x).Finite := by
    have h : IsClosed (A x) := by
      convert (hr _ isClosed_closure hn (r x.val)).preimage
        (continuous_subtypeVal (p := fun y ↦ y ∈ S)) using 1
      ext y
      exact (and_iff_right (subset_closure y.property)).symm
    have hne : (A x)ᶜ.Nonempty := ⟨x, lt_irrefl _⟩
    simpa only [compl_compl] using (HasCofiniteTopology.out _).mp h.isOpen_compl hne
  have hlt (x y : S) (h : r x.val < r y.val) : (A x).ncard < (A y).ncard :=
    ncard_lt_ncard ⟨fun _ hz ↦ lt_trans hz h, fun he ↦ lt_irrefl _ (he h)⟩ (hf y)
  apply hu
  apply countable_coe_iff.mp
  apply Function.Injective.countable (f := fun x ↦ (A x).ncard)
  intro x y he
  exact Subtype.ext (hi (le_antisymm
    (le_of_not_gt fun h ↦ (hlt y x h).ne he.symm)
    (le_of_not_gt fun h ↦ (hlt x y h).ne he)))

/-- Under the power-set gap at a regular cardinal, a sufficiently large
cofinite subspace makes a Toronto space contractible. -/
theorem TorontoSpace.contractible_of_cofinite [TorontoSpace X]
    (hreg : (#X).IsRegular)
    (gap : ∀ A : Set X, #A < #X → (2 : Cardinal) ^ #A < (2 : Cardinal) ^ #X)
    (hs : lift.{u} compactPartitionNumber ≤ #S) : ContractibleSpace X := by
  have ha := aleph0_lt_of_compactPartitionNumber_le hs
  have : Uncountable S := aleph0_lt_mk_iff.mp ha
  have : Infinite X := Infinite.of_injective (Subtype.val : S → X) Subtype.val_injective
  by_cases ht : T1Space X
  · have := HasCofiniteTopology.contractible_of_compactPartitionNumber_le hs
    obtain ⟨x, y, hxy⟩ := exists_pair_ne S
    have := pathConnected_of_joined (Subtype.val_injective.ne hxy)
      ((PathConnectedSpace.joined x y).map continuous_subtypeVal)
    have hi : ¬HasIsolatedPoint X := by
      rintro ⟨z, hz⟩
      have h : IsClopen ({z} : Set X) := ⟨isClosed_singleton, hz⟩
      obtain ⟨w, hw⟩ := exists_ne z
      exact hw (show w ∈ ({z} : Set X) by rw [h.eq_univ (singleton_nonempty _)]; trivial)
    obtain ⟨r, hr⟩ := exists_rank hi hreg gap
    exact CommonLimit.contractible_of_dense_cofinite
      (hr.dense_cofinite r.injective (fun h ↦ ha.not_ge (mk_le_aleph0_iff.mpr h.to_subtype))) hs
  exact contractible_of_not_t1 ht

end TopologyByExample
