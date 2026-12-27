/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.LocalCountability
import Mathlib.Tactic.TypeStar

/-!
# Lindelöf interpolation in core-compact spaces

Every way-below interval between open sets in a core-compact space
contains a Lindelöf open set. In particular there is a basis of
Lindelöf open neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A union of countably many sets, each way below the next, is Lindelöf. -/
theorem isLindelof_iUnion_of_wayBelow {A : ℕ → Set X}
    (h : ∀ n, WayBelowOpen (A n) (A (n + 1))) : IsLindelof (⋃ n, A n) := by
  refine isLindelof_iff_countable_subcover.mpr ?_
  intro ι U ho hu
  have aux (n : ℕ) : ∃ s : Set ι, s.Countable ∧ A n ⊆ ⋃ i ∈ s, U i := by
    obtain ⟨F, hF, hf, hs⟩ := (h n).2 (range U) (forall_mem_range.mpr ho)
      (by rw [sUnion_range]; exact (subset_iUnion A (n + 1)).trans hu)
    choose f he using fun W : F ↦ hF W.property
    have := hf.to_subtype
    refine ⟨range f, countable_range f, fun x hx ↦ ?_⟩
    obtain ⟨W, hw, hm⟩ := mem_sUnion.mp (hs hx)
    exact mem_iUnion₂.mpr ⟨_, mem_range_self ⟨W, hw⟩, by rw [he]; exact hm⟩
  choose s hc hs using aux
  refine ⟨_, countable_iUnion hc, iUnion_subset fun n ↦ (hs n).trans ?_⟩
  exact iUnion₂_mono' fun i hi ↦ ⟨i, mem_iUnion.mpr ⟨n, hi⟩, Subset.rfl⟩

namespace CoreCompactSpace

variable [CoreCompactSpace X] {U V : Set X}

/-- Interpolate a Lindelöf open set in any way-below interval. -/
theorem interpolate_lindelof (hu : IsOpen U) (hv : WayBelowOpen V U) :
    ∃ W : Set X, IsOpen W ∧ IsLindelof W ∧ WayBelowOpen V W ∧ WayBelowOpen W U := by
  obtain ⟨T, ht, hvt, htu⟩ := interpolate hu hv
  obtain ⟨W, hw, hvw, hwt⟩ := interpolate ht hvt
  let S := {A : Set X // IsOpen A ∧ WayBelowOpen A T}
  have step (A : S) : ∃ B : S, WayBelowOpen A.val B.val := by
    obtain ⟨B, hb, hab, hbt⟩ := interpolate ht A.property.2
    exact ⟨⟨B, hb, hbt⟩, hab⟩
  choose next hnext using step
  let A (n : ℕ) : S := next^[n] ⟨W, hw, hwt⟩
  have ha (n : ℕ) : WayBelowOpen (A n).val (A (n + 1)).val := by
    rw [show A (n + 1) = next (A n) from Function.iterate_succ_apply' _ _ _]
    exact hnext _
  refine ⟨⋃ n, (A n).val, isOpen_iUnion fun n ↦ (A n).property.1,
    isLindelof_iUnion_of_wayBelow ha, hvw.mono Subset.rfl ?_,
    htu.mono (iUnion_subset fun n ↦ (A n).property.2.1) Subset.rfl⟩
  exact subset_iUnion (fun n ↦ (A n).val) 0

/-- A core-compact space has a basis of Lindelöf open sets. -/
theorem lindelof_basis (hu : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ IsLindelof W ∧ WayBelowOpen W U := by
  obtain ⟨V, _, hxv, hv⟩ := exists_wayBelowOpen U hu x hx
  obtain ⟨W, hw, hl, hvw, hwu⟩ := interpolate_lindelof hu hv
  exact ⟨W, hw, hvw.1 hxv, hl, hwu⟩

/-- Core-compact spaces are locally Lindelöf. -/
theorem locallyLindelof : LocallyLindelofSpace X := by
  constructor
  intro x
  obtain ⟨W, hw, hx, hl, _⟩ := lindelof_basis isOpen_univ (mem_univ x)
  exact ⟨W, hw.mem_nhds hx, hl⟩

end CoreCompactSpace

end TopologyByExample
