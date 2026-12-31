/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWRegularCovers
public import TopologyByExample.Theorems.AlphaTypeOneSequential
import all TopologyByExample.Theorems.AlphaTypeOneSequential

/-!
# Sequentiality and the fourth α-property at infinity

Suppose shrinking is possible at x and countable compact subsets have
compact closure. If x has no compact neighbourhood then each neighbourhood
contains a sequence tending to infinity. Apply the W-game to that property
and use the fourth α-property to diagonalise the resulting rows.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.WSpace

open Alpha CollectionwiseHausdorffSpace

variable {X : Type*} [TopologicalSpace X] [WSpace X]
  [SequentialSpace (OnePoint X)] [Space .four (OnePoint X)]

/-- Closed neighbourhoods allow the sequential test at infinity. -/
theorem relative_at_of_four (x : X)
    (h : ∀ U ∈ 𝓝 x, ∃ F ∈ 𝓝 x, IsClosed F ∧ F ⊆ U)
    (hc : ∀ K : Set X, K.Countable → IsCompact K → IsCompact (closure K)) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ IsCompact (closure V) := by
  let j := ((↑) : X → OnePoint X)
  let P (A : Set X) := ∞ ∈ seqClosure (j '' A)
  have hm : Monotone P := by
    rintro _ _ hs ⟨u, hu, ht⟩
    exact ⟨u, fun n ↦ image_mono hs (hu n), ht⟩
  by_contra hn
  have hh (U : Set X) (hu : U ∈ 𝓝 x) : ∃ A ⊆ U, A.Countable ∧ P A := by
    obtain ⟨F, hf, hcl, hs⟩ := h U hu
    have ha : ∞ ∈ closure (j '' F) := by
      by_contra hh
      obtain ⟨K, ⟨hk, hK⟩, hsub⟩ := hasBasis_nhds_infty.mem_iff.mp
        (isClosed_closure.isOpen_compl.mem_nhds hh)
      refine hn ⟨interior F, isOpen_interior, mem_interior_iff_mem_nhds.mpr hf,
        hK.of_isClosed_subset isClosed_closure (closure_minimal (interior_subset.trans ?_) hk)⟩
      intro y hy
      by_contra hn
      exact hsub (Or.inl ⟨y, hn, rfl⟩) (subset_closure ⟨y, hy, rfl⟩)
    obtain ⟨u, hu, ht⟩ := closed_escape hcl ha
    choose v hv he using hu
    exact ⟨range v, (range_subset_iff.mpr hv).trans hs, countable_range _,
      u, fun n ↦ ⟨v n, mem_range_self _, he n⟩, ht⟩
  obtain ⟨B, hb, he, hB⟩ := decreasing_witnesses x hm hh
  choose u hu ht using fun n ↦ (he n).2
  obtain ⟨i, k, hi, ht'⟩ := sequence_diagonal ht
  choose v hv hev using fun n ↦ hu (i n) (k n)
  have hv' : Tendsto v atTop (𝓝 x) := by
    refine tendsto_def.mpr fun U hu ↦ ?_
    obtain ⟨m, hm⟩ := hB U hu
    exact (hi.tendsto_atTop.eventually (eventually_ge_atTop m)).mono fun n hn ↦
      hm (hb hn (hv n))
  have hcl := hc _ ((countable_range v).insert x) hv'.isCompact_insert_range
  have ho := isOpen_compl_image_coe.mpr ⟨isClosed_closure, hcl⟩
  obtain ⟨n, hmiss⟩ := (ht'.eventually (ho.mem_nhds infty_notMem_image_coe)).exists
  exact hmiss ⟨v n, subset_closure (.inr (mem_range_self n)), hev n⟩

/-- Apply the test at every point of a regular space. -/
theorem relative_four_regular [RegularSpace X] : LocallyRelativelyCompactSpace X :=
  ⟨fun x ↦ relative_at_of_four x (fun _ hu ↦ exists_mem_nhds_isClosed_subset hu)
    (fun _ _ hk ↦ hk.closure)⟩

/-- In a collectionwise Hausdorff space with closed specialisations
it suffices to apply the test at closed points. -/
theorem relative_four_cwh [CollectionwiseHausdorffSpace X]
    (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X)) :
    LocallyRelativelyCompactSpace X := by
  constructor
  intro x
  obtain ⟨p, hp, hc⟩ := pts x
  have h (U : Set X) (hu : U ∈ 𝓝 p) : ∃ F ∈ 𝓝 p, IsClosed F ∧ F ⊆ U := by
    obtain ⟨V, hv, ho, hpv⟩ := mem_nhds_iff.mp hu
    obtain ⟨W, hw, hpw, hs⟩ := shrink_closed pts hc ho hpv
    exact ⟨_, mem_of_superset (hw.mem_nhds hpw) subset_closure, isClosed_closure, hs.trans hv⟩
  obtain ⟨V, hv, hpv, hk⟩ := relative_at_of_four p h fun _ hcnt hK ↦
    compact_closure_countable pts hK hcnt
  exact ⟨V, hv, (specializes_iff_mem_closure.mpr hp).mem_open hv hpv, hk⟩

end TopologyByExample.WSpace
