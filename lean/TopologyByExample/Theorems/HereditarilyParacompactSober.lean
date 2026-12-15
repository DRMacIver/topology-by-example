/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.InfiniteNoetherianSubset
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Hereditarily paracompact spaces with unique sequential limits are sober

A space with unique sequential limits is `T₁`. A paracompact preirreducible space is compact: a
locally finite open refinement of a cover has only finitely many nonempty members, since any two
nonempty open sets meet. Let `S` be an irreducible closed set. Every relatively open subset of
`S` is preirreducible and paracompact, hence compact, so `S` is a Noetherian subspace. If `S` is
not a singleton it is infinite (finite irreducible `T₁` sets are singletons), so it contains an
infinite set on which every open set meeting it is cofinite. An injective sequence in that set
converges to each of its points, contradicting uniqueness of limits. Hence every irreducible closed
set is a singleton, the closure of its point.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HereditarilyParacompactSober

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Paracompact preirreducible spaces are compact. -/
theorem compactSpace_of_paracompact_preirreducible [ParacompactSpace X] [PreirreducibleSpace X] :
    CompactSpace X := by
  refine ⟨isCompact_of_finite_subcover fun U hUo hcov ↦ ?_⟩
  obtain ⟨v, hvo, hvc, hlf, hvU⟩ := precise_refinement U hUo (univ_subset_iff.1 hcov)
  rcases isEmpty_or_nonempty X with hX | ⟨⟨y⟩⟩
  · exact ⟨∅, fun x _ ↦ (IsEmpty.false x).elim⟩
  obtain ⟨t, ht, hfin⟩ := hlf y
  have hsub : {i | (v i).Nonempty} ⊆ {i | (v i ∩ t).Nonempty} := by
    intro i hi
    obtain ⟨z, hz⟩ := nonempty_preirreducible_inter (hvo i) isOpen_interior hi
      ⟨y, mem_interior_iff_mem_nhds.2 ht⟩
    exact ⟨z, hz.1, interior_subset hz.2⟩
  refine ⟨(hfin.subset hsub).toFinset, fun x _ ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hvc.symm ▸ mem_univ x : x ∈ ⋃ i, v i)
  exact mem_iUnion₂.2 ⟨i, (Set.Finite.mem_toFinset _).2 ⟨x, hi⟩, hvU i hi⟩

/-- The trace of an open set on a preirreducible set is preirreducible. -/
theorem isPreirreducible_inter_isOpen {S U : Set X} (hS : IsPreirreducible S) (hU : IsOpen U) :
    IsPreirreducible (S ∩ U) := by
  intro a b ha hb ⟨x, hx, hxa⟩ ⟨y, hy, hyb⟩
  obtain ⟨z, hzS, hza, hzb⟩ := hS (a ∩ U) (b ∩ U) (ha.inter hU) (hb.inter hU)
    ⟨x, hx.1, hxa, hx.2⟩ ⟨y, hy.1, hyb, hy.2⟩
  exact ⟨z, ⟨hzS, hza.2⟩, hza.1, hzb.1⟩

/-- Hereditarily paracompact spaces with unique sequential limits are sober. -/
theorem soberSpace [HereditarilyParacompactSpace X] [UniqueSequentialLimitsSpace X] :
    SoberSpace X := by
  have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
  refine { toQuasiSober := ⟨fun {S} hS hSc ↦ ?_⟩, toT0Space := inferInstance }
  obtain ⟨x, hx⟩ := hS.nonempty
  by_cases hSx : S = {x}
  · exact ⟨x, isGenericPoint_def.2 (by rw [hSx, closure_singleton])⟩
  exfalso
  obtain ⟨y, hyS, hyx⟩ : ∃ y ∈ S, y ≠ x := by
    by_contra h
    push Not at h
    exact hSx (eq_singleton_iff_unique_mem.2 ⟨hx, h⟩)
  have hinf : S.Infinite := by
    intro hfin
    obtain ⟨z, hzS, hz1, hz2⟩ := hS.2 (S \ {x})ᶜ {x}ᶜ
      (hfin.subset sdiff_subset).isClosed.isOpen_compl isOpen_compl_singleton
      ⟨x, hx, fun h ↦ h.2 rfl⟩ ⟨y, hyS, hyx⟩
    exact hz1 ⟨hzS, hz2⟩
  have hnoeth : NoetherianSpace S := by
    refine (noetherianSpace_iff_opens _).2 fun o ↦ ?_
    obtain ⟨u, hu, hou⟩ := isOpen_induced_iff.1 o.isOpen
    rw [Subtype.isCompact_iff, ← hou, Subtype.image_preimage_coe, isCompact_iff_compactSpace]
    have : ParacompactSpace (S ∩ u : Set X) := HereditarilyParacompactSpace.out _
    have : PreirreducibleSpace (S ∩ u : Set X) :=
      Subtype.preirreducibleSpace (isPreirreducible_inter_isOpen hS.2 hu)
    exact compactSpace_of_paracompact_preirreducible
  obtain ⟨M, -, hM, hcof⟩ := InfiniteNoetherianSubset.exists_cofinite_subset S hinf
  let e : ℕ ↪ M := hM.natEmbedding
  have he : Function.Injective fun n ↦ (e n : X) := Subtype.val_injective.comp e.injective
  have h0 := InfiniteNoetherianSubset.tendsto_of_cofinite hcof he (fun n ↦ (e n).property)
    (e 0).property
  have h1 := InfiniteNoetherianSubset.tendsto_of_cofinite hcof he (fun n ↦ (e n).property)
    (e 1).property
  exact zero_ne_one (he (UniqueSequentialLimitsSpace.eq_of_tendsto h0 h1))

end TopologyByExample.HereditarilyParacompactSober
