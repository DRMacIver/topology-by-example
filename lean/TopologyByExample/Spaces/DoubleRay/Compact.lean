/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Compact sets on two open sides and the closed base

Compact saturated sets meet a side in the entire cap or in a compact
subset of its open copy. This describes the tests needed for coherence
and for the compact-open topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.DoubleRay

open Space

variable {X : Type} [TopologicalSpace X] {K : Set (Space X)}

/-- Compact sets have compact trace on the closed base. -/
theorem base_trace (hk : IsCompact K) : IsCompact (base ⁻¹' K) :=
  base_emb.isCompact_preimage hk

/-- Both poles force the entire side into any saturated set. -/
theorem cap_subset (hs : IsSaturated K) {b i : Bool} (h : pole b i ∈ K) : cap b ⊆ K :=
  fun _ hz ↦ isSaturated_iff_forall_specLE.mp hs _ h _
    (specLE_iff_specializes.mpr (spec_pole hz i))

private theorem bool_eq {a b : Bool} (h : a ≠ !b) : a = b := by
  cases a <;> cases b <;> simp_all

/-- Away from the poles, a cover of the wing trace lifts to bands covering
the part of the compact saturated set outside the opposite cap. -/
theorem wing_trace (hk : IsCompact K) (hs : IsSaturated K) (b : Bool)
    (h : pole b false ∉ K) : IsCompact (wing b ⁻¹' K) := by
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  have sub : K \ cap (!b) ⊆ ⋃ i, band (U i) := by
    rintro (x | ⟨a, x⟩ | ⟨a, i⟩) ⟨hx, ha⟩
    · have hw : wing b x ∈ K :=
        isSaturated_iff_forall_specLE.mp hs _ hx _ (specLE_iff_specializes.mpr (wing_base b x))
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hw)
      exact mem_iUnion.mpr ⟨i, base_mem_band.mpr hi⟩
    · have e : a = b := bool_eq (mt wing_mem_cap.mpr ha)
      subst a
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
      exact mem_iUnion.mpr ⟨i, wing_mem_band.mpr hi⟩
    · have e : a = b := bool_eq (mt pole_mem_cap.mpr ha)
      subst a
      exact (h (cap_subset hs hx (by simp))).elim
  obtain ⟨t, ht⟩ := (hk.diff (cap_open (!b))).elim_finite_subcover
    (fun i ↦ band (U i)) (fun i ↦ band_open (ho i)) sub
  refine ⟨t, fun x hx ↦ ?_⟩
  obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp (ht (show wing b x ∈ K \ cap (!b) from
    ⟨hx, by simp⟩))
  exact mem_iUnion₂.mpr ⟨i, hi, wing_mem_band.mp he⟩

/-- A countably compact base and the two compact caps cover the space. -/
theorem countablyCompact [CountablyCompactSpace X] : CountablyCompactSpace (Space X) := by
  have e : (univ : Set (Space X)) = base '' (univ : Set X) ∪ cap false ∪ cap true := by
    ext z
    cases z with
    | base x => simp
    | wing b x | pole b i => cases b <;> simp
  constructor
  rw [e]
  exact ((CountablyCompactSpace.isCountablyCompact_univ.image base_cont).union
    (cap_compact false).isCountablyCompact).union (cap_compact true).isCountablyCompact

end TopologyByExample.DoubleRay
