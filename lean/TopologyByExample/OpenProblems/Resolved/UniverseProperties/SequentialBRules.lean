/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TopologicalPrinciples
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Rules
import TopologyByExample.Theorems.TowerPerfectlyNormal
import TopologyByExample.Theorems.SequentialB.CountableSpread
import TopologyByExample.Theorems.SequentialB.Szentmiklossy

/-!
# Topological properties of universes: sequential compactness of completely normal compacta

Rules which give the property `B`: every completely normal compact Hausdorff space is sequentially
compact. A theorem is named after its rule. The principle `SA` is defined here: every countably
tight compact Hausdorff space is sequentially compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set TopologicalSpace Topology

namespace TopologyByExample.UniversePrinciple

open UniverseProperty

/-- Every countably tight compact Hausdorff space is sequentially compact. -/
@[expose] def SA : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X → CountablyTightSpace X →
    SeqCompactSpace X

/-- Martin's axiom at `ℵ₁` implies `SZ`, by a theorem of Szentmiklóssy. -/
theorem MA1_imp_SZ (h : MA1) : SZ := fun _ _ _ _ _ _ ↦
  CompactHausdorff.hereditarilyLindelofSpace_of_countableSpread_of_maAlephOne h

/-- Rule `Co => SZ`. -/
theorem Co_imp_SZ (h : Co) : SZ := MA1_imp_SZ (Co_imp_MA1 h)

/-- Rule `C, O1, SZ => B`. -/
theorem C_and_O1_and_SZ_imp_B (hc : C) (ho : O1) (hz : SZ) : B := fun _ _ _ _ _ ↦
  seqCompactSpace_of_ocaAleph1 ho
    (aleph_one_lt_pseudoIntersectionNumber_of_lt_towerNumber
      (C_iff.mp hc))
    fun K hK ht hs ↦ hz K (isCompact_iff_compactSpace.mp hK.isCompact) inferInstance ht hs

/-- Rule `Co, O1 => B`. -/
theorem Co_and_O1_imp_B (h : Co) (ho : O1) : B :=
  C_and_O1_and_SZ_imp_B (Co_imp_C h) ho (Co_imp_SZ h)

/-- Rule `SA, J => B`. -/
theorem SA_and_J_imp_B (hs : SA) (hJ : J) : B := by
  intro X _ _ _ _
  refine ⟨fun u _ ↦ ?_⟩
  let K : Set X := closure (range u)
  have : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : SeparableSpace K := by
    refine ⟨range fun n ↦ ⟨u n, subset_closure (mem_range_self n)⟩, countable_range _, fun x ↦ ?_⟩
    rw [closure_subtype, ← range_comp]
    exact x.property
  have : CompletelyNormalSpace K := IsEmbedding.subtypeVal.completelyNormalSpace
  have := hs K inferInstance inferInstance (hJ K)
  obtain ⟨x, -, f, hf, hx⟩ := isSeqCompact_univ (X := K)
    (x := fun n ↦ ⟨u n, subset_closure (mem_range_self n)⟩) (fun _ ↦ mem_univ _)
  exact ⟨x, mem_univ _, f, hf, (continuous_subtypeVal.tendsto x).comp hx⟩

end TopologyByExample.UniversePrinciple
