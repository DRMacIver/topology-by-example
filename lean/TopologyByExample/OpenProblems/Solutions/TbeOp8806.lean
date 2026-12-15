/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04

/-!
# Hereditarily paracompact KC-spaces are sober (TBE-OP-8806)

An irreducible paracompact space is compact: in an irreducible space every nonempty open set
meets every neighbourhood of a point, so a locally finite open cover has only finitely many
nonempty members. Let `S` be an irreducible closed set of a hereditarily paracompact KC-space and
`p ∈ S`. If `S \ {p}` were nonempty it would be irreducible, hence compact, hence closed; but it is
dense in `S`, so it would contain `p`. Thus `S = {p}`, and `p` is its generic point. Since a
KC-space is `T₁`, the space is sober.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8806

/-- An irreducible paracompact space is compact. -/
theorem compactSpaceOfIrreducibleParacompact {Y : Type} [TopologicalSpace Y] [ParacompactSpace Y]
    [IrreducibleSpace Y] : CompactSpace Y := by
  rw [← isCompact_univ_iff, isCompact_iff_finite_subcover]
  intro ι U hU hcov
  obtain ⟨v, hvo, hvc, hvl, hvU⟩ := precise_refinement U hU (univ_subset_iff.1 hcov)
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  obtain ⟨t, ht, hfin⟩ := hvl y
  refine ⟨hfin.toFinset, ?_⟩
  intro z _
  have hz : z ∈ ⋃ i, v i := hvc ▸ mem_univ z
  obtain ⟨i, hi⟩ := mem_iUnion.1 hz
  have hmem : i ∈ {i | (v i ∩ t).Nonempty} := by
    obtain ⟨w, hw⟩ := nonempty_preirreducible_inter (hvo i) isOpen_interior ⟨z, hi⟩
      ⟨y, mem_interior_iff_mem_nhds.2 ht⟩
    exact ⟨w, hw.1, interior_subset hw.2⟩
  exact mem_biUnion (hfin.mem_toFinset.2 hmem) (hvU i hi)

variable {X : Type} [TopologicalSpace X]

/-- In a hereditarily paracompact KC-space every irreducible set is a singleton. -/
theorem eqSingletonOfIrreducible (hP : HereditarilyParacompactSpace X) (hK : KCSpace X)
    {S : Set X} (hS : IsIrreducible S) {p : X} (hp : p ∈ S) : S = {p} := by
  have hT1 : T1Space X :=
    ⟨fun x => hK.isClosed_of_isCompact _ isCompact_singleton⟩
  by_contra hne
  set T : Set X := S \ {p} with hTdef
  have hTne : T.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at h
    exact hne (Subset.antisymm h (singleton_subset_iff.2 hp))
  have hTirr : IsIrreducible T := by
    refine ⟨hTne, ?_⟩
    intro u v hu hv ⟨a, ha, hau⟩ ⟨b, hb, hbv⟩
    obtain ⟨c, hcS, hcu, hcv⟩ := hS.2 (u ∩ {p}ᶜ) (v ∩ {p}ᶜ) (hu.inter isOpen_compl_singleton)
      (hv.inter isOpen_compl_singleton) ⟨a, ha.1, hau, ha.2⟩ ⟨b, hb.1, hbv, hb.2⟩
    exact ⟨c, ⟨hcS, hcu.2⟩, hcu.1, hcv.1⟩
  have hTc : IsCompact T := by
    rw [isCompact_iff_compactSpace]
    have := Subtype.irreducibleSpace hTirr
    have := hP.out T
    exact compactSpaceOfIrreducibleParacompact
  have hTclosed : IsClosed T := hK.isClosed_of_isCompact T hTc
  have hpT : p ∈ closure T := by
    rw [mem_closure_iff]
    intro o ho hpo
    obtain ⟨a, ha⟩ := hTne
    obtain ⟨c, hcS, hco, hcp⟩ := hS.2 o {p}ᶜ ho isOpen_compl_singleton ⟨p, hp, hpo⟩
      ⟨a, ha.1, ha.2⟩
    exact ⟨c, hco, hcS, hcp⟩
  rw [hTclosed.closure_eq] at hpT
  exact hpT.2 rfl

/-- Every hereditarily paracompact KC-space is sober. -/
theorem soberSpaceOfHereditarilyParacompactKC (hP : HereditarilyParacompactSpace X)
    (hK : KCSpace X) : SoberSpace X := by
  have : T1Space X := ⟨fun x => hK.isClosed_of_isCompact _ isCompact_singleton⟩
  refine { sober := ?_ }
  intro S hS _
  obtain ⟨p, hp⟩ := hS.nonempty
  refine ⟨p, ?_⟩
  rw [isGenericPoint_def, closure_singleton, eqSingletonOfIrreducible hP hK hS hp]

/-- TBE-OP-8806 has a negative answer: every hereditarily paracompact KC-space is sober. -/
theorem not_curated100Frontier8806 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8806 := by
  rintro ⟨X, _, hP, hK, hS⟩
  exact hS (soberSpaceOfHereditarilyParacompactKC hP hK)

end TopologyByExample.OpenProblems.Solutions.TbeOp8806
