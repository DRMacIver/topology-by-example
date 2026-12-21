/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BlockCover
public import TopologyByExample.Theorems.CompactLevels
public import TopologyByExample.Theorems.CoherentLimits
public import Mathlib.Topology.Maps.Proper.Basic
import all TopologyByExample.Theorems.CompactLevels
import Mathlib.Order.Interval.Finset.Nat

/-!
# Greatest ultrafilter limits for words of partial labels

A convergent ultrafilter concentrates on one level. Its limit in the
product of finite discrete alphabets passes exactly the positive tests
in the ultrafilter and is therefore greatest in the specialisation order.
This yields coherence, which descends along the finite group quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactBlocks

variable {G : Type*} {f : Ultrafilter (Total G)} {x : Total G}

private theorem level_mem (hx : f.toFilter ≤ 𝓝 x) :
    ∃ m, ∀ᶠ y in f.toFilter, Valid y.val m := by
  obtain ⟨n, hn⟩ := x.property
  obtain ⟨i, a, ha⟩ := hn.after n le_rfl
  have h : ∀ᶠ y in f.toFilter, ∃ m ∈ Iic n, Valid y.val m := by
    refine Filter.eventually_of_mem (hx ((open_slice n i a).mem_nhds ha)) fun y hy ↦ ?_
    obtain ⟨m, hm⟩ := y.property
    refine ⟨m, mem_Iic.mpr (le_of_not_gt fun e ↦ ?_), hm⟩
    exact Option.some_ne_none a ((show y.val n i = some a from hy).symm.trans (hm.before n e i))
  obtain ⟨m, -, hm⟩ := (Ultrafilter.eventually_exists_mem_iff (finite_Iic n)).mp h
  exact ⟨m, hm⟩

variable [Finite G]

private theorem level_limit {m : ℕ} (hm : ∀ᶠ y in f.toFilter, Valid y.val m) :
    ∃ y : Total G, ∀ n i g, y.val n i = some g ↔ slice n i g ∈ f := by
  let : TopologicalSpace (Option G) := ⊥
  let : DiscreteTopology (Option G) := ⟨rfl⟩
  let u := f.map (Subtype.val : Total G → Word G)
  have hk : IsCompact {w : Word G | Valid w m} := (closed_valid m).isCompact
  obtain ⟨w, hw, hu⟩ := hk.ultrafilter_le_nhds' u (Ultrafilter.mem_map.mpr hm)
  refine ⟨⟨w, m, hw⟩, fun n i g ↦ ?_⟩
  have hc : Continuous (fun v : Word G ↦ v n i) :=
    (continuous_apply i).comp (continuous_apply n)
  have he : ∀ᶠ y in f.toFilter, y.val n i = w n i :=
    Ultrafilter.mem_map.mp (hu (((isOpen_discrete {w n i}).preimage hc).mem_nhds rfl))
  change w n i = some g ↔ slice n i g ∈ f
  refine ⟨fun h ↦ he.mono fun y hy ↦ hy.trans h, fun h ↦ ?_⟩
  obtain ⟨y, hy, hg⟩ := Filter.nonempty_of_mem (inter_mem he h)
  exact hy.symm.trans hg

/-- Every convergent ultrafilter has a limit specialising to all its other limits. -/
theorem greatest_limit (hx : f.toFilter ≤ 𝓝 x) :
    ∃ y : Total G, f.toFilter ≤ 𝓝 y ∧ ∀ z : Total G, f.toFilter ≤ 𝓝 z → y ⤳ z := by
  obtain ⟨_, hm⟩ := level_mem hx
  obtain ⟨y, hy⟩ := level_limit hm
  refine ⟨y, ?_, fun z hz ↦ specializes_iff.mpr fun n i g hg ↦
    (hy n i g).mpr (hz ((open_slice n i g).mem_nhds hg))⟩
  change f.toFilter ≤ @nhds (Total G) (generateFrom {U | ∃ n i g, U = slice n i g}) y
  rw [nhds_generateFrom]
  refine le_iInf₂ ?_
  rintro _ ⟨h, n, i, g, rfl⟩
  exact le_principal_iff.mpr ((hy n i g).mp h)

/-- The common greatest limit gives compactness of intersections of compact saturated sets. -/
theorem total_coherent : CoherentSpace (Total G) := by
  apply DirectedUltrafilterLimits.coherentSpace
  intro u a b ha hb
  obtain ⟨y, hy, h⟩ := greatest_limit ha
  exact ⟨y, hy, specLE_iff_specializes.mpr (h a ha), specLE_iff_specializes.mpr (h b hb)⟩

variable [Group G]

/-- The finite group quotient is a closed map with compact fibres. -/
theorem proper : IsProperMap (project (G := G)) := by
  refine isProperMap_iff_isClosedMap_and_compact_fibers.mpr
    ⟨quotient_covering.continuous, ?_, ?_⟩
  · intro K hK
    apply quotient_covering.toIsQuotientMap.isClosed_preimage.mp
    have he : project ⁻¹' (project '' K) =
        ⋃ g : G, (fun y : Total G ↦ g • y) ⁻¹' K := by
      ext y
      constructor
      · rintro ⟨z, hz, h⟩
        obtain ⟨g, rfl⟩ := quotient_covering.apply_eq_iff_mem_orbit.mp h
        exact mem_iUnion.mpr ⟨g, hz⟩
      · intro h
        obtain ⟨g, hg⟩ := mem_iUnion.mp h
        exact ⟨g • y, hg, project_smul g y⟩
    rw [he]
    exact isClosed_iUnion_of_finite fun g ↦
      hK.preimage (quotient_covering.continuous_const_smul g)
  · intro y
    obtain ⟨z, hz⟩ := quotient_covering.surjective y
    have : Finite ↥(project ⁻¹' {y}) :=
      Finite.of_injective _ (quotient_covering.fiberEquivGroup ⟨z, hz⟩).injective
    exact (Set.toFinite _).isCompact

/-- Pull the compact saturated sets back to the total space and project their intersection. -/
theorem coherent : CoherentSpace (Space G) where
  isCompact_inter K L hk sk hl sl := by
    have sat {A : Set (Space G)} (hA : IsSaturated A) : IsSaturated (project ⁻¹' A) :=
      isSaturated_iff_forall_specLE.mpr fun _ hx _ h ↦
        isSaturated_iff_forall_specLE.mp hA _ hx _ (SpecLE.map quotient_covering.continuous h)
    have h := total_coherent.isCompact_inter _ _ (proper.isCompact_preimage hk) (sat sk)
      (proper.isCompact_preimage hl) (sat sl)
    have hi := h.image quotient_covering.continuous
    rwa [← preimage_inter, image_preimage_eq _ quotient_covering.surjective] at hi

end TopologyByExample.CompactBlocks
