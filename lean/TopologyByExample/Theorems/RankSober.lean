/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RankCover
public import TopologyByExample.Theorems.RankCompact
public import TopologyByExample.Theorems.CoherentLimits
public import TopologyByExample.Theorems.LimitSober
public import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Order.Interval.Finset.Nat

/-!
# Greatest ultrafilter limits of bounded rank labellings

One occupied position bounds the levels of a converging ultrafilter.
A limit in the product of discrete alphabets extends every limit in the
topology of positive tests. Properness lifts all limits of an ultrafilter
of orbits to limits of a single ultrafilter of words. The greatest limit
therefore descends, giving coherence and quasi-sobriety.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RankLabels

variable {G : Type}

/-- Positive tests separate different words. -/
theorem total_t0 : T0Space (Total G) := by
  refine ⟨fun x y h ↦ Subtype.ext (funext fun n ↦ Option.ext fun a ↦ ?_)⟩
  exact h.mem_open_iff (open_slice n a)

/-- Each orbit has an open chart in the space of words. -/
theorem t0 [Group G] : T0Space (Space G) := by
  have : T0Space (Total G) := total_t0
  apply T0Space.of_open_cover
  intro x
  obtain ⟨y, rfl⟩ := quotient_covering.surjective x
  obtain ⟨e, hy, he⟩ := quotient_covering.isCoveringMap.isLocalHomeomorph y
  exact ⟨e.target, he.symm ▸ e.map_source hy, e.open_target, e.toHomeomorphSourceTarget.t0Space⟩

variable [Finite G]

/-- A limit in the finer product topology extends every limit in the positive tests. -/
theorem greatest_limit {u : Ultrafilter (Total G)} {x : Total G} (hx : u.toFilter ≤ 𝓝 x) :
    ∃ y, u.toFilter ≤ 𝓝 y ∧ ∀ z, u.toFilter ≤ 𝓝 z → y ⤳ z := by
  let : TopologicalSpace (Option G) := ⊥
  let : DiscreteTopology (Option G) := ⟨rfl⟩
  obtain ⟨n, a, ha⟩ := tail x
  let K := ⋃ m ∈ Iic n, {w : Word G | Valid w m}
  have hk : IsCompact K := (finite_Iic n).isCompact_biUnion fun m _ ↦ compact_valid m
  let v := u.map (Subtype.val : Total G → Word G)
  have hu : K ∈ v := by
    apply Ultrafilter.mem_map.mpr
    refine mem_of_superset (hx ((open_slice n a).mem_nhds (ha n le_rfl))) ?_
    intro y hy
    obtain ⟨m, hm⟩ := y.property
    refine mem_iUnion₂.mpr ⟨m, mem_Iic.mpr (le_of_not_gt fun h ↦ ?_), hm⟩
    exact Option.some_ne_none a ((show y.val n = some a from hy).symm.trans (hm.1 n h))
  obtain ⟨w, hw, hv⟩ := hk.ultrafilter_le_nhds' v hu
  obtain ⟨m, _, hm⟩ := mem_iUnion₂.mp hw
  let y : Total G := ⟨w, m, hm⟩
  have h (j : ℕ) : ∀ᶠ z in u.toFilter, z.val j = y.val j := by
    have he : Continuous (fun p : Word G ↦ p j) := continuous_apply j
    exact Ultrafilter.mem_map.mp (hv (((isOpen_discrete {w j}).preimage he).mem_nhds rfl))
  refine ⟨y, ?_, ?_⟩
  · change u.toFilter ≤ @nhds (Total G) (generateFrom {U | ∃ n g, U = slice n g}) y
    rw [nhds_generateFrom]
    refine le_iInf₂ ?_
    rintro _ ⟨hy, j, g, rfl⟩
    exact le_principal_iff.mpr ((h j).mono fun _ hz ↦ hz.trans hy)
  intro z hz
  apply specializes_iff.mpr
  intro j g hg
  obtain ⟨_, ht, ht'⟩ := Filter.nonempty_of_mem
    (inter_mem (h j) (hz ((open_slice j g).mem_nhds hg)))
  exact ht.symm.trans ht'

/-- Every irreducible closed family of words has a generic point. -/
theorem total_quasiSober : QuasiSober (Total G) :=
  quasiSober_of_limit fun _ _ h ↦ greatest_limit h

variable [Group G]

/-- A finite orbit projection is closed, with finite fibres. -/
theorem proper : IsProperMap (project (G := G)) := by
  have hq := quotient_covering (G := G)
  refine isProperMap_iff_isClosedMap_and_compact_fibers.mpr ⟨hq.continuous, ?_, ?_⟩
  · intro A hA
    apply hq.toIsQuotientMap.isClosed_preimage.mp
    have he : project ⁻¹' (project '' A) = ⋃ g : G, (fun y : Total G ↦ g • y) ⁻¹' A := by
      ext y
      constructor
      · rintro ⟨z, hz, h⟩
        obtain ⟨g, rfl⟩ := hq.apply_eq_iff_mem_orbit.mp h
        exact mem_iUnion.mpr ⟨g, hz⟩
      · intro h
        obtain ⟨g, hg⟩ := mem_iUnion.mp h
        exact ⟨g • y, hg, project_smul g y⟩
    rw [he]
    exact isClosed_iUnion_of_finite fun g ↦ hA.preimage (hq.continuous_const_smul g)
  intro y
  obtain ⟨x, hx⟩ := hq.surjective y
  have : Finite ↥(project ⁻¹' {y}) := Finite.of_injective _
    (hq.fiberEquivGroup ⟨x, hx⟩).injective
  exact (Set.toFinite _).isCompact

/-- Properness lifts every limit to the same ultrafilter on words. -/
theorem orbit_greatest_limit {u : Ultrafilter (Space G)} {x : Space G}
    (hx : u.toFilter ≤ 𝓝 x) :
    ∃ y, u.toFilter ≤ 𝓝 y ∧ ∀ z, u.toFilter ≤ 𝓝 z → y ⤳ z := by
  obtain ⟨s, hs⟩ := (quotient_covering (G := G)).surjective.hasRightInverse
  have lift : ∃ v : Ultrafilter (Total G), v.map project = u :=
    ⟨u.map s, by rw [Ultrafilter.map_map, hs.comp_eq_id, Ultrafilter.map_id]⟩
  obtain ⟨v, rfl⟩ := lift
  obtain ⟨a, _, ha⟩ := proper.ultrafilter_le_nhds_of_tendsto (𝒰 := v) hx
  obtain ⟨b, hb, h⟩ := greatest_limit ha
  refine ⟨project b, (quotient_covering.continuous.tendsto b).mono_left hb, fun z hz ↦ ?_⟩
  obtain ⟨c, rfl, hc⟩ := proper.ultrafilter_le_nhds_of_tendsto (𝒰 := v) hz
  exact (h c hc).map quotient_covering.continuous

/-- A greatest limit provides an upper bound for every pair of limits. -/
theorem coherent : CoherentSpace (Space G) := by
  apply DirectedUltrafilterLimits.coherentSpace
  intro u a b ha hb
  obtain ⟨z, hz, h⟩ := orbit_greatest_limit ha
  exact ⟨z, hz, specLE_iff_specializes.mpr (h a ha), specLE_iff_specializes.mpr (h b hb)⟩

/-- The greatest limit criterion gives a generic point for every irreducible closed set. -/
theorem quasiSober : QuasiSober (Space G) :=
  quasiSober_of_limit fun _ _ h ↦ orbit_greatest_limit h

/-- Images of compact neighbourhoods give compact neighbourhoods in the quotient. -/
theorem locallyCompact : LocallyCompactSpace (Space G) := by
  have := total_locallyCompact (G := G)
  exact quotient_covering.isOpenQuotientMap.locallyCompactSpace

end TopologyByExample.RankLabels
