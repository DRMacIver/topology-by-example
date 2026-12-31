/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaNormalLimits
public import TopologyByExample.Theorems.AlphaCompactFirst
public import TopologyByExample.Cardinals.LocalTightness

/-!
# Countable local bases in completely normal spaces

A countable family of compact neighbourhoods takes care of comparable
points. A Lindelöf cover and a finite subcover on a suitable compact set
handle all the remaining points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.NormalLimits

variable {X : Type*} [TopologicalSpace X] [CompletelyNormalSpace X] [LocallyCompactSpace X]

/-- A countable family cofinal on each specialization chain gives first
countability provided that each point has a hereditarily Lindelöf neighbourhood. -/
theorem first_of_local (hg : GenericGDelta X)
    (hl : ∀ x : X, ∃ D ∈ 𝓝 x, ∀ S ⊆ D, IsLindelof S) :
    FirstCountableTopology X := by
  classical
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨D, hd, hl⟩ := hl x
  obtain ⟨K, -, hk, hb⟩ := compact_chain_basis hg hd
  let Z := {z ∈ D | ¬ x ⤳ z ∧ ¬ z ⤳ x}
  have sep (z : Z) := separate z.property.2.1 z.property.2.2
  choose V W hv hw hx hz hd' using sep
  obtain ⟨S, hc, hs⟩ := (hl Z (fun _ h ↦ h.1)).elim_countable_subcover W hw
    (fun z h ↦ mem_iUnion.mpr ⟨⟨z, h⟩, hz _⟩)
  have := hc.to_subtype
  let base (p : ℕ × Finset S) := K p.1 ∩ ⋂ z ∈ p.2, V z.val
  suffices (𝓝 x).HasBasis (fun _ ↦ True) base from this.isCountablyGenerated
  refine ⟨fun T ↦ ⟨fun ht ↦ ?_, ?_⟩⟩
  · obtain ⟨U, hut, hu, hxu⟩ := mem_nhds_iff.mp ht
    obtain ⟨n, hn⟩ := hb U hu hxu
    have hcov : K n \ U ⊆ ⋃ z : S, W z.val := by
      rintro y ⟨hy, hyu⟩
      have hyz : y ∈ Z := ⟨(hk n).2.2 hy, fun h ↦ hyu (hn y hy h),
        fun h ↦ hyu (h.mem_open hu hxu)⟩
      obtain ⟨z, hz, hyw⟩ := mem_iUnion₂.mp (hs hyz)
      exact mem_iUnion.mpr ⟨⟨z, hz⟩, hyw⟩
    obtain ⟨F, hf⟩ := ((hk n).1.diff hu).elim_finite_subcover
      (fun z : S ↦ W z.val) (fun z ↦ hw z.val) hcov
    refine ⟨(n, F), trivial, fun y hy ↦ hut ?_⟩
    by_contra h
    obtain ⟨z, hz, hw'⟩ := mem_iUnion₂.mp (hf ⟨hy.1, h⟩)
    exact disjoint_left.mp (hd' z.val) (mem_iInter₂.mp hy.2 z hz) hw'
  rintro ⟨⟨n, F⟩, -, h⟩
  exact mem_of_superset (inter_mem (hk n).2.1
    ((biInter_mem F.finite_toSet).mpr fun z _ ↦ (hv z.val).mem_nhds (hx z.val))) h

/-- Locally having a countable network is sufficient. -/
theorem first_of_network [h : LocallyCountableNetwork X] : FirstCountableTopology X := by
  have := Cardinals.tightness_of_locallyCountableNetwork (X := X)
  refine first_of_local generic_of_tight fun x ↦ ?_
  obtain ⟨D, hd, hn⟩ := h.out x
  have := CountableNetwork.hereditarilyLindelof (X := D)
  exact ⟨D, hd, fun _ hs ↦ CapturesLimits.lindelof_of_subset hs⟩

omit [LocallyCompactSpace X] in
/-- Four sufficient conditions on the specialization chains. -/
theorem generic (h : CountablyTightSpace X ∨ TDSpace X ∨
    CountableDimensionalSpace X ∨ HasCountableDispersionSet X) : GenericGDelta X := by
  rcases h with _ | _ | _ | _
  · exact generic_of_tight
  · exact GenericGDelta.of_td
  · exact GenericGDelta.of_dimension
  exact GenericGDelta.of_dispersion

/-- In a hereditarily Lindelöf space no local network is needed. -/
theorem first_of_lindelof [HereditarilyLindelofSpace X]
    (h : CountablyTightSpace X ∨ TDSpace X ∨ CountableDimensionalSpace X ∨
      HasCountableDispersionSet X) : FirstCountableTopology X :=
  first_of_local (generic h) fun _ ↦ ⟨univ, univ_mem,
    fun _ _ ↦ HereditarilyLindelofSpace.isLindelof _⟩

end TopologyByExample.Alpha.NormalLimits
