/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.Separation
import all TopologyByExample.Theorems.SigmaCompactPathlessRudin

/-!
# Localizing the obstruction to local path connectedness

A connected open set contained in a compact subset of a perfectly normal Hausdorff
space is σ-compact. Its one-point compactification retains local connectedness
and perfect normality.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LocalPathCompactification

open FrontierMined

private theorem small_open {X : Type} [TopologicalSpace X] [PerfectlyNormalSpace X]
    {U K : Set X} (ho : IsOpen U) (hk : IsCompact K) (h : U ⊆ K) : SigmaCompactSpace U := by
  obtain ⟨V, hv, e⟩ := isGδ_iff_eq_iInter_nat.mp ho.isClosed_compl.isGδ
  have he : U = ⋃ n, (V n)ᶜ := by rw [← compl_iInter, ← e, compl_compl]
  refine ⟨⟨fun n ↦ (Subtype.val : U → X) ⁻¹' (V n)ᶜ, fun n ↦ ?_, ?_⟩⟩
  · have hn : (V n)ᶜ ⊆ U := he.symm ▸ subset_iUnion (fun i ↦ (V i)ᶜ) n
    have hc := hk.inter_left (hv n).isClosed_compl
    rw [inter_eq_left.mpr (hn.trans h)] at hc
    exact IsInducing.subtypeVal.isCompact_preimage' hc fun y hy ↦ ⟨⟨y, hn hy⟩, rfl⟩
  · apply eq_univ_of_forall
    rintro ⟨x, hx⟩
    rw [he] at hx
    obtain ⟨n, hy⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨n, hy⟩

private theorem local_paths {X : Type} [TopologicalSpace X] [T2Space X]
    [PerfectlyNormalSpace X] [LocallyConnectedSpace X] [WeaklyLocallyCompactSpace X]
    (hn : ¬ ConnectednessSeparationCoveringRowMUA4x001PerfectlyNormalAndLocallyConnecHD38729) :
    LocallyPathConnectedSpace X := by
  constructor
  intro x
  rw [hasBasis_self]
  intro W hw
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  obtain ⟨U, hu, ho, hxu, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
    (inferInstance : LocallyConnectedSpace X) x _ (inter_mem hw hx)
  have : Nonempty U := ⟨⟨x, hxu⟩⟩
  have : PreconnectedSpace U := isPreconnected_iff_preconnectedSpace.mp hc.isPreconnected
  have : LocallyCompactSpace U := ho.locallyCompactSpace
  have : LocallyConnectedSpace U := ho.locallyConnectedSpace
  have := small_open ho hk (hu.trans inter_subset_right)
  have : LocallyPathConnectedSpace (OnePoint U) := by
    by_contra h
    exact hn ⟨OnePoint U, inferInstance, inferInstance, locallyConnected_onePoint_of_connected,
      h, perfectlyNormal_onePoint_of_sigmaCompact⟩
  have : LocallyPathConnectedSpace U := OnePoint.isOpenEmbedding_coe.locallyPathConnectedSpace
  have : ConnectedSpace U := { toNonempty := inferInstance }
  have : PathConnectedSpace U := PathConnectedSpace.of_locallyPathConnectedSpace
  exact ⟨U, ho.mem_nhds hxu, isPathConnected_iff_pathConnectedSpace.mpr inferInstance,
    hu.trans inter_subset_left⟩

/-- The weakly locally compact obstruction is equivalent to the compact one. -/
public theorem op5181 :
    OtherPropertiesRowMUA4x040PerfectlyNormalAndLocallyConnectedAndNotLocallyH506100 ↔
    ConnectednessSeparationCoveringRowMUA4x001PerfectlyNormalAndLocallyConnecHD38729 := by
  constructor
  · rintro ⟨X, t, hl, hn, hp, hk⟩
    by_contra h
    have := KolmogorovQuotient.perfectlyNormalSpace_iff.mpr hp
    have := KolmogorovQuotient.locallyConnectedSpace_iff.mpr hl
    have := KolmogorovQuotient.weaklyLocallyCompactSpace_iff.mpr hk
    have : T1Space (SeparationQuotient X) := t1Space_of_t0Space_of_perfectlyNormalSpace
    exact hn (KolmogorovQuotient.locallyPathConnectedSpace_iff.mp (local_paths h))
  · rintro ⟨X, t, hc, hl, hn, hp⟩
    exact ⟨X, t, hl, hn, hp, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.LocalPathCompactification
