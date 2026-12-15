/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Compactness.Paracompact
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.KCSquare

/-!
# Paracompact spaces with KC square are sober

Let `X` have KC square (compact subsets of `X × X` are closed). Then `X` is KC, hence `T₁`. Let `S`
be a nonempty irreducible closed subset, and suppose `S` is paracompact. In an irreducible space any
two nonempty open sets meet, so a locally finite family of open sets has only finitely many
nonempty members (all of them meet a neighbourhood of a fixed point); hence a paracompact
irreducible space is compact. So `S` is compact, its diagonal is compact and therefore closed in
`X × X`, and two distinct points of `S` would have disjoint open neighbourhoods meeting `S`,
contradicting irreducibility. So `S` is a singleton `{x}`, and `x` is a generic point of `S`.

The closedness of `S` is not even needed.

The declarations are in the namespace `TopologyByExample.KCSquareSober`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.KCSquareSober

/-- A paracompact irreducible space is compact. -/
theorem compactSpace_of_paracompact_irreducible {Y : Type*} [TopologicalSpace Y]
    [ParacompactSpace Y] [IrreducibleSpace Y] : CompactSpace Y := by
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_⟩
  obtain ⟨v, hvo, hvc, hvl, hvu⟩ := precise_refinement U hU (univ_subset_iff.1 hcov)
  obtain ⟨y₀⟩ := (inferInstance : Nonempty Y)
  obtain ⟨N, hN, hfin⟩ := hvl y₀
  have hI : {i | (v i).Nonempty}.Finite := by
    refine hfin.subset fun i hi ↦ ?_
    have h := nonempty_preirreducible_inter (hvo i) isOpen_interior hi
      ⟨y₀, mem_interior_iff_mem_nhds.2 hN⟩
    obtain ⟨z, hzv, hzN⟩ := h
    exact ⟨z, hzv, interior_subset hzN⟩
  refine ⟨hI.toFinset, fun y _ ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hvc.symm ▸ mem_univ y : y ∈ ⋃ i, v i)
  exact mem_biUnion (hI.mem_toFinset.2 ⟨y, hi⟩) (hvu i hi)

variable {X : Type*} [TopologicalSpace X] [KCSquare X]

/-- A space with KC square is `T₁`. -/
theorem t1Space_of_kcSquare : T1Space X :=
  ⟨fun _ ↦ (kcSpace_of_kcSquare (X := X)).isClosed_of_isCompact _ isCompact_singleton⟩

/-- In a space with KC square, a paracompact irreducible set is a singleton, and so has a generic
point. -/
theorem exists_isGenericPoint {S : Set X} (hS : IsIrreducible S)
    (hP : ParacompactSpace S) : ∃ x, IsGenericPoint x S := by
  have : IrreducibleSpace S := Subtype.irreducibleSpace hS
  have hK : IsCompact S := isCompact_iff_compactSpace.2 compactSpace_of_paracompact_irreducible
  have hD : IsClosed ((fun x ↦ (x, x)) '' S) :=
    KCSquare.kc.isClosed_of_isCompact _ (hK.image (continuous_id.prodMk continuous_id))
  obtain ⟨x, hx⟩ := hS.nonempty
  have hsub : S ⊆ {x} := by
    intro y hy
    by_contra hne
    have hxy : (x, y) ∈ ((fun x ↦ (x, x)) '' S)ᶜ := by
      rintro ⟨z, -, hz⟩
      simp only [Prod.mk.injEq] at hz
      exact hne (hz.2.symm.trans hz.1)
    obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := isOpen_prod_iff.1 hD.isOpen_compl x y hxy
    obtain ⟨z, hzS, hzU, hzV⟩ := hS.isPreirreducible U V hU hV ⟨x, hx, hxU⟩ ⟨y, hy, hyV⟩
    exact hUV ⟨hzU, hzV⟩ ⟨z, hzS, rfl⟩
  have hSx : S = {x} := hsub.antisymm (singleton_subset_iff.2 hx)
  have := t1Space_of_kcSquare (X := X)
  exact ⟨x, by rw [IsGenericPoint, closure_singleton, hSx]⟩

/-- A paracompact space with KC square is sober. -/
theorem soberSpace_of_paracompactSpace [ParacompactSpace X] : SoberSpace X := by
  have := t1Space_of_kcSquare (X := X)
  exact { sober := fun hS hSc ↦
    exists_isGenericPoint hS hSc.isClosedEmbedding_subtypeVal.paracompactSpace }

/-- A hereditarily paracompact space with KC square is sober. -/
theorem soberSpace_of_hereditarilyParacompactSpace [HereditarilyParacompactSpace X] :
    SoberSpace X := by
  have := t1Space_of_kcSquare (X := X)
  exact { sober := fun hS _ ↦ exists_isGenericPoint hS (HereditarilyParacompactSpace.out _) }

end TopologyByExample.KCSquareSober
