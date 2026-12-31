/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.TightnessNetworkBounds
public import TopologyByExample.Theorems.CompactTestDispersion
import all TopologyByExample.Theorems.CompactTestLayers
import all TopologyByExample.Theorems.CompactTestDispersion
import Mathlib.Tactic.TypeStar

/-!
# Countable open constraints in compact tests

For a stable set that fails a compact Hausdorff test, countably many
opens meeting the minimal closed set can all be met simultaneously by
a point in the trace. This is impossible if the trace is countable or
if closed sets are Gδ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CompactRadialLayers

universe u

variable {X : Type u} [TopologicalSpace X] {A : Set X}

private theorem stable_countable (hcpt : CompactSetsCountable X) (ha : IsSeqClosed A) :
    StableOnCompact A := by
  refine stable_of_compact (fun C hc ↦ ?_) ha
  have := (hcpt C hc).to_subtype
  exact ⟨fun s _ ↦ s.to_countable.isLindelof⟩

private theorem stable_gdelta [GDeltaSpace X] (ha : IsSeqClosed A) : StableOnCompact A := by
  refine stable_of_compact (fun C hc ↦ ?_) ha
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc
  have : GDeltaSpace C := GDeltaSpace.of_isInducing IsInducing.subtypeVal
  exact GDeltaSpace.hereditarilyLindelof

/-- If closedness fails although all compact traces are compact and compact
tests have countably compact preimages, then every countable family of opens
meeting a certain closed set has a common point in one fixed compact trace. -/
theorem constraints_of_compact_tests [CompactlyGeneratedSpace X]
    (hcomp : ∀ {C : Set X}, IsCompact C → IsCompact (A ∩ C))
    (hcc : ∀ {K : Type u} [TopologicalSpace K] [CompactSpace K] [T2Space K]
      {f : K → X}, Continuous f → IsCountablyCompact (f ⁻¹' A))
    (hn : ¬ IsClosed A) :
    ∃ (C D : Set X) (p : X), IsCompact C ∧ IsClosed D ∧ p ∈ C ∧ p ∈ D ∧ p ∉ A ∧
      ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → (∀ n, (D ∩ U n).Nonempty) →
        ∃ x ∈ A ∩ C ∩ D, ∀ n, x ∈ U n := by
  by_contra h
  apply hn
  refine CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦
    isClosed_of_closure_subset fun t ht ↦ ?_
  by_contra hp
  obtain ⟨D, hd, hm, hmin⟩ := minimal_closed_of_compact_inter hf hcomp ht
  refine h ⟨range f, D, f t, isCompact_range hf, hd, mem_range_self t,
    mem_of_meets hf hd hm, hp, ?_⟩
  intro U ho he
  choose N hnt hnc hsub using fun n ↦ hmin (U n) (ho n) (he n)
  obtain ⟨x, hx, hn⟩ := countable_constraints_of_preimage hf (hcc hf) hd hm N hnt hnc
  exact ⟨x, ⟨⟨hx.1, image_subset_range _ _ (hn 0)⟩, hx.2⟩,
    fun n ↦ hsub n ⟨⟨hx.1, hn n⟩, hx.2⟩⟩

/-- Countability on compact subspaces suffices for sequentiality in a k₂-space. -/
theorem sequential_of_compactCountable [CompactlyGeneratedSpace X] (hcpt : CompactSetsCountable X) :
    SequentialSpace X := by
  constructor
  intro A ha
  by_contra hn
  have hs := stable_countable hcpt ha
  obtain ⟨C, D, p, hc, -, -, hp, hp', h⟩ := constraints_of_compact_tests hs.compact
    (fun hf ↦ hs.preimage_countablyCompact hf) hn
  obtain ⟨x, hx, -⟩ := h (fun _ ↦ univ) (fun _ ↦ isOpen_univ)
    (fun _ ↦ ⟨p, hp, mem_univ p⟩)
  have hct : (A ∩ C).Countable := (hcpt C hc).mono inter_subset_right
  obtain ⟨g, hg⟩ := hct.exists_eq_range ⟨x, hx.1⟩
  have hg' := range_subset_iff.mp (hg.symm.subset.trans inter_subset_left)
  choose U ho hu hmiss using fun n ↦ open_omitting ha hp' (hg' n)
  obtain ⟨y, hy, hyu⟩ := h U ho (fun n ↦ ⟨p, hp, hu n⟩)
  obtain ⟨n, rfl⟩ := show y ∈ range g from hg ▸ hy.1
  exact hmiss n (hyu n)

/-- A locally countable compactly generated space is sequential. -/
theorem sequential_of_locallyCountable [CompactlyGeneratedSpace X] [LocallyCountableSpace X] :
    SequentialSpace X :=
  sequential_of_compactCountable fun _ hk ↦ SatN.LocallyCountableSpace.countable_of_isCompact hk

/-- A compactly generated space whose closed sets are Gδ is sequential. -/
theorem sequential_of_gdelta [CompactlyGeneratedSpace X] [GDeltaSpace X] :
    SequentialSpace X := by
  constructor
  intro A ha
  by_contra hn
  have hs := stable_gdelta ha
  obtain ⟨C, D, p, -, -, -, hp, hp', h⟩ := constraints_of_compact_tests hs.compact
    (fun hf ↦ hs.preimage_countablyCompact hf) hn
  obtain ⟨x, hx, -⟩ := h (fun _ ↦ univ) (fun _ ↦ isOpen_univ)
    (fun _ ↦ ⟨p, hp, mem_univ p⟩)
  obtain ⟨V, hv, hpv, hxv⟩ := open_omitting ha hp' hx.1.1
  obtain ⟨U, ho, he⟩ := isGδ_iff_eq_iInter_nat.mp (GDeltaSpace.out hv.isClosed_compl)
  have hxU : x ∈ ⋂ n, U n := he ▸ (show x ∈ Vᶜ from hxv)
  obtain ⟨y, -, hyu⟩ := h (Nat.casesOn · V U)
    (by
      rintro (_ | n)
      · exact hv
      · exact ho n)
    (by
      rintro (_ | n)
      · exact ⟨p, hp, hpv⟩
      · exact ⟨x, hx.2, mem_iInter.mp hxU n⟩)
  have hy : y ∈ Vᶜ := he.symm ▸ mem_iInter.mpr (fun n ↦ hyu (n + 1))
  exact hy (hyu 0)

/-- Countable compact subsets suffice in a compactly coherent KC space. -/
theorem sequential_kc_of_compactCountable [CompactlyCoherentSpace X] [KCSpace X]
    (hcpt : CompactSetsCountable X) : SequentialSpace X :=
  ⟨fun _ ha ↦ closed_of_kc (stable_countable hcpt ha)⟩

/-- A locally countable compactly coherent KC space is sequential. -/
theorem sequential_kc_of_locallyCountable [CompactlyCoherentSpace X] [KCSpace X]
    [LocallyCountableSpace X] : SequentialSpace X :=
  sequential_kc_of_compactCountable fun _ hk ↦ SatN.LocallyCountableSpace.countable_of_isCompact hk

/-- A compactly coherent KC space whose closed sets are Gδ is sequential. -/
theorem sequential_kc_of_gdelta [CompactlyCoherentSpace X] [KCSpace X] [GDeltaSpace X] :
    SequentialSpace X :=
  ⟨fun _ ha ↦ closed_of_kc (stable_gdelta ha)⟩

end TopologyByExample.CompactRadialLayers
