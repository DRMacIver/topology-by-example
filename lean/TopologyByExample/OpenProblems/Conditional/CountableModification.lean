/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Topologies determined by countable sets

Call a set countably closed if it contains the closure of each of its countable subsets. These
sets are the closed sets of a finer topology, which is countably tight and has the same closures
of countable sets. Hence TBE-OP-7304 has a positive answer if and only if some infinite
sequentially discrete space is compact in this finer topology. Countable tightness is thereby
absorbed into a stronger form of compactness.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

namespace TopologyByExample.CountableModification

universe u

variable {X : Type u}

/-- The topology whose closed sets contain the closure of each of their countable subsets. -/
@[expose, instance_reducible]
public def modification (t : TopologicalSpace X) : TopologicalSpace X :=
  TopologicalSpace.ofClosed {F | ∀ C ⊆ F, C.Countable → closure C ⊆ F}
    (fun C hC _ ↦ by rw [subset_empty_iff.mp hC, closure_empty])
    (fun A hA C hC hc ↦ subset_sInter fun F hF ↦ hA hF C (hC.trans (sInter_subset_of_mem hF)) hc)
    (fun A hA B hB C hC hc ↦ by
      rw [← inter_eq_left.mpr hC, inter_union_distrib_left, closure_union]
      exact union_subset_union (hA _ inter_subset_right (hc.mono inter_subset_left))
        (hB _ inter_subset_right (hc.mono inter_subset_left)))

public theorem isClosed_iff (t : TopologicalSpace X) {F : Set X} :
    IsClosed[modification t] F ↔ ∀ C ⊆ F, C.Countable → closure C ⊆ F := by
  rw [← @isOpen_compl_iff _ _ (modification t)]
  change Fᶜᶜ ∈ _ ↔ _
  rw [compl_compl]
  rfl

/-- The new topology is finer. -/
public theorem modification_le (t : TopologicalSpace X) : modification t ≤ t := by
  intro U hu
  rw [← @isClosed_compl_iff _ (modification t), isClosed_iff]
  exact fun C hC _ ↦ closure_minimal hC hu.isClosed_compl

/-- Closures of countable sets do not change. -/
public theorem closure_eq (t : TopologicalSpace X) {C : Set X} (hc : C.Countable) :
    @closure _ (modification t) C = closure C := by
  apply subset_antisymm
  · exact @closure_minimal _ (modification t) _ _ subset_closure
      (isClosed_closure.mono (modification_le t))
  · exact (isClosed_iff t).mp (@isClosed_closure _ (modification t) C) C
      (@subset_closure _ (modification t) C) hc

/-- The new topology is countably tight. -/
public theorem tight (t : TopologicalSpace X) : @CountablyTightSpace X (modification t) := by
  refine @CountablyTightSpace.mk X (modification t) fun A x hx ↦ ?_
  let F : Set X := {y | ∃ C ⊆ A, C.Countable ∧ y ∈ closure C}
  have hF : IsClosed[modification t] F := by
    rw [isClosed_iff]
    intro D hD hd y hy
    choose C hC hc hm using fun d : D ↦ hD d.prop
    have := hd.to_subtype
    refine ⟨⋃ d, C d, iUnion_subset hC, countable_iUnion hc, ?_⟩
    exact closure_minimal (fun d hd ↦ closure_mono (subset_iUnion C ⟨d, hd⟩) (hm ⟨d, hd⟩))
      isClosed_closure hy
  have hs : A ⊆ F := fun a ha ↦
    ⟨{a}, singleton_subset_iff.mpr ha, countable_singleton a, subset_closure rfl⟩
  obtain ⟨C, hC, hc, hm⟩ := @closure_minimal _ (modification t) _ _ hs hF x hx
  exact ⟨C, hC, hc, by rwa [closure_eq t hc]⟩

/-- A countably tight topology is unchanged. -/
public theorem modification_eq (t : TopologicalSpace X) [h : CountablyTightSpace X] :
    modification t = t := by
  refine le_antisymm (modification_le t) fun U hu ↦ ?_
  rw [← isClosed_compl_iff]
  have hc := (isClosed_iff t).mp ((@isClosed_compl_iff _ (modification t) U).mpr hu)
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  obtain ⟨C, hC, hcount, hm⟩ := h.out _ x hx
  exact hc C hC hcount hm

/-- A finer topology has fewer convergent sequences. -/
public theorem sequentiallyDiscrete (t : TopologicalSpace X) [h : SequentiallyDiscreteSpace X] :
    @SequentiallyDiscreteSpace X (modification t) :=
  @SequentiallyDiscreteSpace.mk X (modification t) fun u x hx ↦
    h.eventually_eq_of_tendsto u x (hx.mono_right (nhds_mono (modification_le t)))

/-- TBE-OP-7304 without countable tightness. -/
public theorem op7304_iff : OpenProblems.FrontierMined.Curated100Frontier7304 ↔
    ∃ (X : Type) (t : TopologicalSpace X), Infinite X ∧ SequentiallyDiscreteSpace X ∧
      @CompactSpace X (modification t) := by
  constructor
  · rintro ⟨X, t, hc, hd, hn⟩
    obtain ⟨K, hk, hi⟩ : ∃ K : Set X, IsCompact K ∧ K.Infinite := by
      by_contra! h
      exact hn ⟨h⟩
    have := CountablyTightSpace.subtype K
    refine ⟨K, inferInstance, infinite_coe_iff.mpr hi, SequentiallyDiscreteSpace.subtype K, ?_⟩
    rw [modification_eq]
    exact isCompact_iff_compactSpace.mp hk
  · rintro ⟨X, t, hi, hd, hk⟩
    refine ⟨X, modification t, tight t, sequentiallyDiscrete t, fun ha ↦ ?_⟩
    exact infinite_univ (@AnticompactSpace.finite_of_isCompact X (modification t) ha _
      (@isCompact_univ X (modification t) hk))

assert_standard_axioms tight
assert_standard_axioms modification_eq
assert_standard_axioms op7304_iff

end TopologyByExample.CountableModification
