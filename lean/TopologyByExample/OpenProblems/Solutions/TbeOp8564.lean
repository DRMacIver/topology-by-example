/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact

/-!
# Hereditarily paracompact sequentially discrete spaces are sober (TBE-OP-8564)

Constant sequences show that a sequentially discrete space is `T₁`. In an irreducible paracompact
space a locally finite family of nonempty open sets is finite, so the space is compact. Hence in a
hereditarily paracompact space every irreducible set `S` has all its relatively open subsets
compact, so `S` is a Noetherian space. If `S` had two points it would be infinite, and a minimal
infinite closed subset `Z` of `S` carries the cofinite topology; an injective sequence in `Z` then
converges to every point of `Z`, which sequential discreteness forbids. So irreducible sets are
singletons and the space is sober, and `TBE-OP-8564` has a negative answer.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8564

variable {X : Type*} [TopologicalSpace X]

/-- An irreducible paracompact space is compact: a locally finite family of nonempty open sets in
an irreducible space is finite. -/
theorem compactSpace_of_irreducible_paracompact [IrreducibleSpace X] [ParacompactSpace X] :
    CompactSpace X := by
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU hcov => ?_⟩
  obtain ⟨v, hvo, hvc, hvlf, hvu⟩ := precise_refinement U hU (univ_subset_iff.1 hcov)
  obtain ⟨x₀⟩ := (inferInstance : Nonempty X)
  obtain ⟨W, hW, hWfin⟩ := hvlf x₀
  obtain ⟨W', hW'W, hW'o, hx₀⟩ := mem_nhds_iff.1 hW
  have hF : {i | (v i).Nonempty}.Finite := hWfin.subset fun i hi =>
    (nonempty_preirreducible_inter (hvo i) hW'o hi ⟨x₀, hx₀⟩).mono
      (inter_subset_inter_right _ hW'W)
  refine ⟨hF.toFinset, fun x _ => ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hvc ▸ mem_univ x : x ∈ ⋃ i, v i)
  exact mem_biUnion (hF.mem_toFinset.2 ⟨x, hi⟩) (hvu i hi)

/-- In a hereditarily paracompact space every irreducible set is a Noetherian subspace. -/
theorem noetherianSpace_of_isIrreducible [HereditarilyParacompactSpace X] {S : Set X}
    (hS : IsIrreducible S) : NoetherianSpace S := by
  have : IrreducibleSpace S := Subtype.irreducibleSpace hS
  refine (noetherianSpace_iff_opens S).2 fun O => ?_
  rcases (O : Set S).eq_empty_or_nonempty with h | h
  · rw [h]
    exact isCompact_empty
  have hO : IsIrreducible (O : Set S) :=
    ⟨h, (IrreducibleSpace.isIrreducible_univ S).isPreirreducible.open_subset O.isOpen
      (subset_univ _)⟩
  have hT : IsIrreducible (((↑) : S → X) '' O) := hO.image _ continuous_subtypeVal.continuousOn
  have : IrreducibleSpace (((↑) : S → X) '' O) := Subtype.irreducibleSpace hT
  have : ParacompactSpace (((↑) : S → X) '' O) := HereditarilyParacompactSpace.out _
  have := compactSpace_of_irreducible_paracompact (X := ((↑) : S → X) '' O)
  exact Subtype.isCompact_iff.2 (isCompact_iff_compactSpace.2 inferInstance)

/-- In a sequentially discrete space, a `T₁` Noetherian subspace is finite. -/
theorem finite_of_noetherian [SequentiallyDiscreteSpace X] (S : Set X) [NoetherianSpace S] :
    S.Finite := by
  by_contra hinf
  have hSinf : (univ : Set S).Infinite := by
    have : Infinite S := Set.infinite_coe_iff.2 hinf
    exact infinite_univ
  obtain ⟨Z, hZ, hmin⟩ := (wellFounded_lt (α := Closeds S)).has_min
    {Z : Closeds S | (Z : Set S).Infinite} ⟨⊤, hSinf⟩
  have hZ' : (Z : Set S).Infinite := hZ
  obtain ⟨z, hz⟩ := hZ'.nonempty
  set u := hZ'.natEmbedding
  have hu : Tendsto (fun n => ((u n : S) : X)) atTop (𝓝 (z : X)) := by
    refine (continuous_subtypeVal.tendsto z).comp ?_
    refine tendsto_nhds.2 fun W hW hzW => ?_
    let C : Closeds S := ⟨(Z : Set S) \ W, Z.isClosed.sdiff hW⟩
    have hC : C < Z := lt_of_le_of_ne (fun y hy => hy.1) fun h =>
      (show z ∉ (C : Set S) from fun h' => h'.2 hzW) (h ▸ hz)
    have hCfin : ((C : Set S)).Finite := by
      by_contra h
      exact hmin C h hC
    have hfin : {n | (u n : S) ∉ W}.Finite :=
      (hCfin.preimage (Subtype.val_injective.comp u.injective).injOn).subset
        fun n hn => ⟨(u n).property, hn⟩
    rw [← Nat.cofinite_eq_atTop]
    exact Filter.eventually_cofinite.2 (by simpa using hfin)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hu)
  have : u N = u (N + 1) := Subtype.val_injective (Subtype.val_injective
    ((hN N le_rfl).trans (hN (N + 1) (Nat.le_succ N)).symm))
  exact absurd (u.injective this) (Nat.ne_of_lt (Nat.lt_succ_self N))

/-- In a hereditarily paracompact sequentially discrete space every irreducible set is a
singleton. -/
theorem subsingleton_of_isIrreducible [HereditarilyParacompactSpace X]
    [SequentiallyDiscreteSpace X] {S : Set X} (hS : IsIrreducible S) : S.Subsingleton := by
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := noetherianSpace_of_isIrreducible hS
  have hfin := finite_of_noetherian S
  intro a ha b hb
  by_contra hab
  have hc := fun x => (hfin.subset (sdiff_subset (t := {x}))).isClosed.isOpen_compl
  obtain ⟨c, hcS, hca, hcb⟩ := hS.isPreirreducible _ _ (hc a) (hc b)
    ⟨a, ha, fun h => h.2 (mem_singleton a)⟩ ⟨b, hb, fun h => h.2 (mem_singleton b)⟩
  have h1 : c = a := by_contra fun h => hca ⟨hcS, h⟩
  have h2 : c = b := by_contra fun h => hcb ⟨hcS, h⟩
  exact hab (h1.symm.trans h2)

/-- A hereditarily paracompact sequentially discrete space is sober. -/
theorem soberSpace [HereditarilyParacompactSpace X] [SequentiallyDiscreteSpace X] :
    SoberSpace X := by
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  refine { sober := fun {S} hS hSc => ?_ }
  obtain ⟨x, hx⟩ := hS.nonempty
  have hSx : S = {x} := (subsingleton_of_isIrreducible hS).eq_singleton_of_mem hx
  exact ⟨x, by rw [IsGenericPoint, closure_singleton, hSx]⟩

/-- `TBE-OP-8564` has a negative answer: every hereditarily paracompact sequentially discrete
space is sober. -/
theorem not_curated100Frontier8564 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8564 := by
  rintro ⟨X, _, hHP, hSD, hS⟩
  exact hS soberSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp8564
