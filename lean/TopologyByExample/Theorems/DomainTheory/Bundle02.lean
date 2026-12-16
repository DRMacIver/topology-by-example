/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Lucas Wiman
-/
module

public import Mathlib.Order.Filter.Cofinite
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.DomainTheory.Bundle01
import all TopologyByExample.Theorems.DomainTheory.Bundle01
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.DomainTheory.Bundle02`

Consolidated from 24 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.HomogeneousNoetherian
section _Consolidated_001

/-!
# Homogeneous Noetherian spaces are extremally disconnected

Every homogeneous Noetherian topological space is extremally disconnected:

1. A Noetherian space has finitely many irreducible components, each closed.
2. Autohomeomorphisms permute the irreducible components.
3. If two distinct irreducible components met at a point `p`, homogeneity would place every point
   of the space in at least two distinct irreducible components; then any irreducible component `C`
   would be covered by the finitely many other closed irreducible components, forcing `C` to be
   contained in one of them, a contradiction.
4. Hence the finitely many irreducible components are pairwise disjoint, so each is clopen.
5. For any open set `U`, `closure U` is the union of those irreducible components meeting `U`,
   hence open.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

private theorem homeomorph_image_mem_irreducibleComponents {X : Type*} [TopologicalSpace X]
    (h : X ≃ₜ X) {C : Set X} (hC : C ∈ irreducibleComponents X) :
    h '' C ∈ irreducibleComponents X := by
  refine ⟨hC.1.image h h.continuous.continuousOn, fun D hD hsub ↦ ?_⟩
  have hpre : C ⊆ h.symm '' D := by
    intro x hx
    exact ⟨h x, hsub (mem_image_of_mem h hx), h.symm_apply_apply x⟩
  have hEq := hC.2 (hD.image h.symm h.symm.continuous.continuousOn) hpre
  intro y hyD
  have hyC : h.symm y ∈ C := hEq (mem_image_of_mem h.symm hyD)
  exact ⟨h.symm y, hyC, h.apply_symm_apply y⟩

/-- Every homogeneous Noetherian topological space is extremally disconnected. -/
theorem homogeneous_noetherian_extremallyDisconnected {X : Type*} [TopologicalSpace X]
    [hHom : HomogeneousSpace X] [NoetherianSpace X] : ExtremallyDisconnected X := by
  have hfin : (irreducibleComponents X).Finite := NoetherianSpace.finite_irreducibleComponents
  -- Step 1: distinct irreducible components are pairwise disjoint.
  have hdisj : ∀ C₁ ∈ irreducibleComponents X, ∀ C₂ ∈ irreducibleComponents X,
      C₁ ≠ C₂ → Disjoint C₁ C₂ := by
    intro C₁ hC₁ C₂ hC₂ hne
    by_contra hnot
    rw [Set.not_disjoint_iff] at hnot
    obtain ⟨p, hp1, hp2⟩ := hnot
    -- By homogeneity, every point of `C₁` lies in some other irreducible component `D ≠ C₁`.
    have hcov : C₁ ⊆ ⋃ D ∈ (irreducibleComponents X \ {C₁}), D := by
      intro x _
      obtain ⟨h, hhp⟩ := hHom.out p x
      have h1 : h '' C₁ ∈ irreducibleComponents X :=
        homeomorph_image_mem_irreducibleComponents h hC₁
      have h2 : h '' C₂ ∈ irreducibleComponents X :=
        homeomorph_image_mem_irreducibleComponents h hC₂
      have hne' : h '' C₁ ≠ h '' C₂ := fun heq ↦
        hne (h.injective.image_injective heq)
      have hx1 : x ∈ h '' C₁ := hhp ▸ mem_image_of_mem h hp1
      have hx2 : x ∈ h '' C₂ := hhp ▸ mem_image_of_mem h hp2
      by_cases hEq1 : h '' C₁ = C₁
      · exact mem_iUnion₂.2 ⟨h '' C₂, ⟨h2, fun hEq2 ↦ hne' (hEq1.trans hEq2.symm)⟩, hx2⟩
      · exact mem_iUnion₂.2 ⟨h '' C₁, ⟨h1, hEq1⟩, hx1⟩
    have hfin' : (irreducibleComponents X \ {C₁}).Finite := hfin.sdiff
    -- An irreducible set covered by finitely many closed sets is contained in one of them.
    have hsub_fin : ∀ (S : Finset (Set X)), (∀ K ∈ S, IsClosed K) →
        C₁ ⊆ ⋃ K ∈ S, K → ∃ K ∈ S, C₁ ⊆ K := by
      intro S
      induction S using Finset.induction_on with
      | empty =>
        intro _ hcov0
        obtain ⟨x, hx⟩ := hC₁.1.1
        have := hcov0 hx
        simp at this
      | @insert A T hAT ih =>
        intro hcl hcovA
        have hcov' : C₁ ⊆ A ∪ ⋃ K ∈ T, K := fun x hx ↦ by
          obtain ⟨K, hK, hxK⟩ := mem_iUnion₂.1 (hcovA hx)
          rcases Finset.mem_insert.1 hK with rfl | hKT
          · exact Or.inl hxK
          · exact Or.inr (mem_iUnion₂.2 ⟨K, hKT, hxK⟩)
        have hT_closed : IsClosed (⋃ K ∈ T, K) :=
          T.finite_toSet.isClosed_biUnion fun K hKT ↦ hcl K (Finset.mem_insert_of_mem hKT)
        have hsplit : C₁ ⊆ A ∨ C₁ ⊆ ⋃ K ∈ T, K := by
          by_contra h
          obtain ⟨hA, hT⟩ := not_or.1 h
          obtain ⟨x, hxC, hxA⟩ := Set.not_subset.1 hA
          obtain ⟨y, hyC, hyT⟩ := Set.not_subset.1 hT
          obtain ⟨z, hzC, hzA, hzT⟩ := hC₁.1.2 Aᶜ (⋃ K ∈ T, K)ᶜ
            (hcl A (Finset.mem_insert_self A T)).isOpen_compl hT_closed.isOpen_compl
            ⟨x, hxC, hxA⟩ ⟨y, hyC, hyT⟩
          rcases hcov' hzC with hA | hT
          · exact hzA hA
          · exact hzT hT
        rcases hsplit with hA | hT
        · exact ⟨A, Finset.mem_insert_self A T, hA⟩
        · obtain ⟨K, hKT, hCK⟩ := ih (fun K hKT ↦ hcl K (Finset.mem_insert_of_mem hKT)) hT
          exact ⟨K, Finset.mem_insert_of_mem hKT, hCK⟩
    obtain ⟨D, hDmem, hC1D⟩ := hsub_fin hfin'.toFinset
      (fun K hK ↦ isClosed_of_mem_irreducibleComponents K (hfin'.mem_toFinset.1 hK).1)
      (by simpa [hfin'.mem_toFinset] using hcov)
    obtain ⟨hD, hDne⟩ := hfin'.mem_toFinset.1 hDmem
    exact hDne (Subset.antisymm (hC₁.2 hD.1 hC1D) hC1D)
  -- Step 2: every irreducible component is open (complement of the finite union of the others).
  have hopen_comp : ∀ C ∈ irreducibleComponents X, IsOpen C := by
    intro C hC
    have hEq : C = (⋃ D ∈ (irreducibleComponents X \ {C}), D)ᶜ := by
      ext x
      simp only [mem_compl_iff, mem_iUnion, exists_prop, not_exists, not_and]
      constructor
      · intro hxC D ⟨hD, hDne⟩ hxD
        have hne : C ≠ D := fun h ↦ hDne (by simp [h])
        exact Set.disjoint_left.1 (hdisj C hC D hD hne) hxC hxD
      · intro hnot
        have hmem : x ∈ irreducibleComponent x := mem_irreducibleComponent
        have hcomp : irreducibleComponent x ∈ irreducibleComponents X :=
          irreducibleComponent_mem_irreducibleComponents x
        by_contra hxC
        exact hnot (irreducibleComponent x) ⟨hcomp, fun hEq ↦ hxC (hEq ▸ hmem)⟩ hmem
    rw [hEq]
    exact ((hfin.sdiff).isClosed_biUnion fun D hD ↦
      isClosed_of_mem_irreducibleComponents D hD.1).isOpen_compl
  -- Step 3: for any open `U`, `closure U` is the union of all irreducible components meeting `U`.
  refine ⟨fun U hU ↦ ?_⟩
  let S : Set (Set X) := {C ∈ irreducibleComponents X | (C ∩ U).Nonempty}
  have hS_sub : S ⊆ irreducibleComponents X := fun _ h ↦ h.1
  have hcl_eq : closure U = ⋃ C ∈ S, C := by
    apply Subset.antisymm
    · refine closure_minimal (fun x hxU ↦ ?_) ?_
      · exact mem_iUnion₂.2 ⟨irreducibleComponent x,
          ⟨irreducibleComponent_mem_irreducibleComponents x, x, mem_irreducibleComponent, hxU⟩,
          mem_irreducibleComponent⟩
      · exact (hfin.subset hS_sub).isClosed_biUnion fun C hC ↦
          isClosed_of_mem_irreducibleComponents C hC.1
    · refine iUnion₂_subset fun C ⟨hC, y, hyC, hyU⟩ x hxC ↦ ?_
      rw [mem_closure_iff]
      intro V hV hxV
      obtain ⟨z, _, hzV, hzU⟩ := hC.1.2 V U hV hU ⟨x, hxC, hxV⟩ ⟨y, hyC, hyU⟩
      exact ⟨z, hzV, hzU⟩
  rw [hcl_eq]
  exact isOpen_biUnion fun C hC ↦ hopen_comp C hC.1

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.InfiniteNoetherianSubset
section _Consolidated_002

/-!
# Infinite Noetherian subsets contain cofinite subsets

If a subset `A` of a topological space is infinite and Noetherian as a subspace, a minimal
infinite closed subset `m` of `A` exists, and every proper relatively closed subset of `m` is
finite. Hence every open set meeting `m` contains all but finitely many points of `m`. Such a set
is preconnected, and an injective sequence in it converges to each of its points.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.InfiniteNoetherianSubset

variable {X : Type*} [TopologicalSpace X]

/-- An infinite Noetherian subset contains an infinite subset on which every open set meeting it
is cofinite. -/
theorem exists_cofinite_subset (A : Set X) [NoetherianSpace A] (hA : A.Infinite) :
    ∃ M ⊆ A, M.Infinite ∧ ∀ u : Set X, IsOpen u → (M ∩ u).Nonempty → (M \ u).Finite := by
  have hinf : (univ : Set A).Infinite := by
    rw [infinite_univ_iff]
    exact hA.to_subtype
  obtain ⟨m, hm, hmin⟩ := (wellFounded_lt (α := Closeds A)).has_min
    {c | (c : Set A).Infinite} ⟨⊤, hinf⟩
  refine ⟨Subtype.val '' (m : Set A), by simp, hm.image Subtype.val_injective.injOn, ?_⟩
  rintro u hu ⟨_, ⟨a, ham, rfl⟩, hau⟩
  let c : Closeds A := ⟨(m : Set A) ∩ (Subtype.val ⁻¹' u)ᶜ,
    m.isClosed.inter (hu.preimage continuous_subtypeVal).isClosed_compl⟩
  have hc : ¬ (c : Set A).Infinite := by
    intro hci
    refine hmin c hci (lt_of_le_of_ne (fun x hx ↦ hx.1) fun h ↦ ?_)
    have : a ∈ (c : Set A) := h ▸ ham
    exact this.2 hau
  have heq : Subtype.val '' (m : Set A) \ u = Subtype.val '' (c : Set A) := by
    ext x
    constructor
    · rintro ⟨⟨y, hy, rfl⟩, hyu⟩
      exact ⟨y, ⟨hy, hyu⟩, rfl⟩
    · rintro ⟨y, ⟨hy, hyu⟩, rfl⟩
      exact ⟨⟨y, hy, rfl⟩, hyu⟩
  rw [heq]
  exact (Set.not_infinite.1 hc).image _

/-- An infinite set on which every open set meeting it is cofinite is preconnected. -/
theorem isPreconnected_of_cofinite {M : Set X} (hM : M.Infinite)
    (h : ∀ u : Set X, IsOpen u → (M ∩ u).Nonempty → (M \ u).Finite) : IsPreconnected M := by
  intro u v hu hv _ hMu hMv
  have hfin : ((M \ u) ∪ (M \ v)).Finite := (h u hu hMu).union (h v hv hMv)
  obtain ⟨x, hxM, hx⟩ := (hM.sdiff hfin).nonempty
  refine ⟨x, hxM, ?_, ?_⟩
  · by_contra hxu
    exact hx (Or.inl ⟨hxM, hxu⟩)
  · by_contra hxv
    exact hx (Or.inr ⟨hxM, hxv⟩)

/-- On an infinite set on which every open set meeting it is cofinite, an injective sequence
converges to every point of the set. -/
theorem tendsto_of_cofinite {M : Set X}
    (h : ∀ u : Set X, IsOpen u → (M ∩ u).Nonempty → (M \ u).Finite) {e : ℕ → X}
    (he : Function.Injective e) (heM : ∀ n, e n ∈ M) {x : X} (hx : x ∈ M) :
    Tendsto e atTop (𝓝 x) := by
  rw [← Nat.cofinite_eq_atTop]
  refine (nhds_basis_opens x).tendsto_right_iff.2 fun u ⟨hxu, hu⟩ ↦ ?_
  have hfin := (h u hu ⟨x, hx, hxu⟩).preimage he.injOn
  refine hfin.subset fun n hn ↦ ⟨heM n, hn⟩

end TopologyByExample.InfiniteNoetherianSubset

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.HereditarilyParacompactSober
section _Consolidated_003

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

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.KCSquareSober
section _Consolidated_004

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

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.NoetherianAction
section _Consolidated_005

/-!
# Sharp transitivity on Noetherian spaces

In a Noetherian T₁ space the complement of a point is both compact and open.
It follows that stabilisers are open in the compact-open topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T1Space X] [NoetherianSpace X]
  [UniquelyHomogeneousSpace X]

/-- A sharply transitive action has discrete compact-open topology in this case. -/
theorem discreteHomeo_of_noetherian_unique :
    let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
    DiscreteTopology (X ≃ₜ X) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  refine discreteTopology_iff_isOpen_singleton.mpr fun f ↦ ?_
  cases isEmpty_or_nonempty X with
  | inl h =>
    have he : ({f} : Set (X ≃ₜ X)) = univ := eq_univ_of_forall fun g ↦
      Homeomorph.ext fun x ↦ isEmptyElim x
    rw [he]
    exact isOpen_univ
  | inr h =>
    let x := Classical.arbitrary X
    have he : ({f} : Set (X ≃ₜ X)) =
        {g : X ≃ₜ X | MapsTo g ({x}ᶜ) ({f x}ᶜ)} := by
      ext g
      constructor
      · rintro (rfl : g = f) y hy
        exact fun e ↦ hy (g.injective e)
      · intro hg
        apply (UniquelyHomogeneousSpace.out x (f x)).unique _ rfl
        by_contra hn
        have hh : g.symm (f x) ≠ x := fun e ↦ hn ((congrArg g e.symm).trans (g.apply_symm_apply _))
        exact hg hh (g.apply_symm_apply _)
    rw [he]
    exact isOpen_induced (ContinuousMap.isOpen_setOfPred_mapsTo
      (NoetherianSpace.isCompact ({x}ᶜ)) isClosed_singleton.isOpen_compl)

/-- Homeomorphism group operations are continuous because the group is discrete. -/
theorem compactOpen_of_noetherian_unique : CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have : DiscreteTopology (X ≃ₜ X) := discreteHomeo_of_noetherian_unique
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.NoetherianCountability
section _Consolidated_006

/-!
# Countability of first-countable Noetherian d-spaces

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5147

open TopologyByExample

private theorem closed_wf_of_noetherian (X : Type*) [TopologicalSpace X]
    [TopologicalSpace.NoetherianSpace X] :
    WellFounded (fun (A B : TopologicalSpace.Closeds X) ↦ A < B) := by
  have hwf : WellFounded (fun (U V : TopologicalSpace.Opens X) ↦ V < U) :=
    wellFounded_gt
  refine Subrelation.wf (r := InvImage (fun U V : TopologicalSpace.Opens X ↦ V < U)
      (fun F : TopologicalSpace.Closeds X ↦ F.compl)) ?_ (InvImage.wf _ hwf)
  intro A B hAB
  change B.compl < A.compl
  rw [lt_iff_le_and_exists_mem_notMem] at hAB ⊢
  obtain ⟨hle, x, hxB, hxA⟩ := hAB
  exact ⟨compl_subset_compl.mpr hle, x, hxA, not_not.mpr hxB⟩

/-- Every Noetherian first-countable $d$-space is countable. -/
public theorem countable_of_noetherian_of_dSpace_of_firstCountable {X : Type*} [TopologicalSpace X]
    [TopologicalSpace.NoetherianSpace X] [DSpace X] [FirstCountableTopology X] :
    Countable X := by
  classical
  have : T0Space X := DSpace.t0
  by_contra hunc
  have hwf := closed_wf_of_noetherian X
  let S : Set (TopologicalSpace.Closeds X) := { F | ¬ (F.carrier : Set X).Countable }
  have hS_ne : S.Nonempty := ⟨⊤, fun hc ↦ hunc (Set.countable_univ_iff.mp hc)⟩
  let F := hwf.min S hS_ne
  have hF_unc : ¬ (F.carrier : Set X).Countable := hwf.min_mem S hS_ne
  have hF_min : ∀ G : TopologicalSpace.Closeds X, G < F → (G.carrier : Set X).Countable := by
    intro G hGF; by_contra hG_unc; exact @WellFounded.not_lt_min _ _ hwf S G hG_unc hGF
  have hstep : ∀ C : Set X, C ⊆ F.carrier → C.Countable →
      ∃ y ∈ F.carrier, ∀ x ∈ C, SpecLE x y ∧ x ≠ y := by
    intro C hCF hCcnt
    have hbasis : ∀ x : C, ∃ U : ℕ → Set X,
        (∀ n, x.val ∈ U n ∧ IsOpen (U n)) ∧ (𝓝 x.val).HasAntitoneBasis U :=
      fun x ↦ (nhds_basis_opens x.val).exists_antitone_subbasis
    choose U hU_mem hU_basis using hbasis
    have hdiff_cnt : ∀ (x : C) (n : ℕ), ((F.carrier : Set X) \ U x n).Countable := by
      intro x n
      let G : TopologicalSpace.Closeds X := ⟨F.carrier \ U x n, F.isClosed.sdiff (hU_mem x n).2⟩
      have hlt : G < F := lt_of_le_of_ne Set.sdiff_subset (fun heq ↦ by
        have hxG : x.val ∈ G.carrier := by rw [heq]; exact hCF x.property
        exact hxG.2 (hU_mem x n).1)
      exact hF_min G hlt
    have : Countable C := hCcnt.to_subtype
    have hbad_cnt : (C ∪ ⋃ x : C, ⋃ n : ℕ, (F.carrier : Set X) \ U x n).Countable :=
      hCcnt.union (countable_iUnion fun x ↦ countable_iUnion fun n ↦ hdiff_cnt x n)
    have hnot_sub : ¬ (F.carrier : Set X) ⊆ C ∪ ⋃ x : C, ⋃ n : ℕ, (F.carrier : Set X) \ U x n :=
      fun hsub ↦ hF_unc (hbad_cnt.mono hsub)
    obtain ⟨y, hyF, hyNot⟩ := not_subset.mp hnot_sub
    refine ⟨y, hyF, fun x hxC ↦ ?_⟩
    have hyx : y ≠ x := fun h ↦ hyNot (Or.inl (h ▸ hxC))
    have hyU : ∀ n, y ∈ U ⟨x, hxC⟩ n := by
      intro n
      by_contra hyn
      exact hyNot (Or.inr (mem_iUnion.mpr ⟨⟨x, hxC⟩, mem_iUnion.mpr ⟨n, hyF, hyn⟩⟩))
    have hxy : SpecLE x y := by
      rw [specLE_iff_forall_isOpen]
      intro V hV hxV
      obtain ⟨n, hnV⟩ := (hU_basis ⟨x, hxC⟩).mem_iff.mp (hV.mem_nhds hxV)
      exact hnV (hyU n)
    exact ⟨hxy, hyx.symm⟩
  let f : OmegaOne → { x : X // x ∈ F.carrier } :=
    wellFounded_lt.fix fun α ih ↦
      let C : Set X := (fun β : Set.Iio α ↦ (ih β.val β.property).val) '' univ
      have hCF : C ⊆ F.carrier := by
        rintro _ ⟨β, -, rfl⟩; exact (ih β.val β.property).property
      have hCcnt : C.Countable := by
        have : Countable (Set.Iio α) := (OmegaOne.countable_Iio α).to_subtype
        exact countable_univ.image _
      let h := hstep C hCF hCcnt
      ⟨h.choose, h.choose_spec.1⟩
  have hf_lt : ∀ {α β : OmegaOne}, α < β → SpecLE (f α).val (f β).val ∧ (f α).val ≠ (f β).val := by
    intro α β hαβ
    have hfix : f β =
        let C : Set X := (fun γ : Set.Iio β ↦ (f γ.val).val) '' univ
        have hCF : C ⊆ F.carrier := by rintro _ ⟨γ, -, rfl⟩; exact (f γ.val).property
        have hCcnt : C.Countable := by
          have : Countable (Set.Iio β) := (OmegaOne.countable_Iio β).to_subtype
          exact countable_univ.image _
        let h := hstep C hCF hCcnt
        ⟨h.choose, h.choose_spec.1⟩ := by
      simpa [f] using wellFounded_lt.fix_eq (C := fun _ ↦ { x : X // x ∈ F.carrier }) _ β
    have hspec := (hstep ((fun γ : Set.Iio β ↦ (f γ.val).val) '' univ)
      (by rintro _ ⟨γ, -, rfl⟩; exact (f γ.val).property)
      (by
        have : Countable (Set.Iio β) := (OmegaOne.countable_Iio β).to_subtype
        exact countable_univ.image _)).choose_spec.2
    have hval : (f β).val =
        (hstep ((fun γ : Set.Iio β ↦ (f γ.val).val) '' univ)
          (by rintro _ ⟨γ, -, rfl⟩; exact (f γ.val).property)
          (by
            have : Countable (Set.Iio β) := (OmegaOne.countable_Iio β).to_subtype
            exact countable_univ.image _)).choose := congrArg Subtype.val hfix
    rw [hval]
    exact hspec (f α).val ⟨⟨α, hαβ⟩, trivial, rfl⟩
  have hf_le : ∀ {α β : OmegaOne}, α ≤ β → SpecLE (f α).val (f β).val := by
    intro α β hαβ
    rcases eq_or_lt_of_le hαβ with rfl | hlt
    · exact specLE_refl _
    · exact (hf_lt hlt).1
  let D : Set X := range (fun α : OmegaOne ↦ (f α).val)
  have hD_ne : D.Nonempty := ⟨(f ⊥).val, ⊥, rfl⟩
  have hD_dir : DirectedOn SpecLE D := by
    rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩
    exact ⟨(f (max α β)).val, ⟨max α β, rfl⟩, hf_le (le_max_left α β), hf_le (le_max_right α β)⟩
  obtain ⟨s, hsLUB, hsCl⟩ := DSpace.exists_lub_and_mem_closure D hD_ne hD_dir
  obtain ⟨V, hV_mem, hV_basis⟩ := (nhds_basis_opens s).exists_antitone_subbasis
  have hmeet : ∀ n : ℕ, ∃ α : OmegaOne, (f α).val ∈ V n := by
    intro n
    obtain ⟨_, hxV, ⟨α, rfl⟩⟩ := mem_closure_iff.mp hsCl (V n) (hV_mem n).2 (hV_mem n).1
    exact ⟨α, hxV⟩
  choose αs hαs using hmeet
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (countable_range αs)
  have hfaV : ∀ n : ℕ, (f α).val ∈ V n := fun n ↦
    specLE_iff_forall_isOpen.mp (hf_le (hα ⟨n, rfl⟩)) (V n) (hV_mem n).2 (hαs n)
  have hs_le_fa : SpecLE s (f α).val := by
    rw [specLE_iff_forall_isOpen]
    intro W hW hsW
    obtain ⟨n, hnW⟩ := hV_basis.mem_iff.mp (hW.mem_nhds hsW)
    exact hnW (hfaV n)
  obtain ⟨γ, hαγ⟩ := exists_gt α
  have hfg_le_s : SpecLE (f γ).val s := hsLUB.1 _ ⟨γ, rfl⟩
  have hfg_le_fa : SpecLE (f γ).val (f α).val := hfg_le_s.trans hs_le_fa
  exact (hf_lt hαγ).2 (SpecLE.antisymm (hf_lt hαγ).1 hfg_le_fa)

end TopologyByExample.OpenProblems.Solutions.TbeOp5147

end _Consolidated_006

-- Source: TopologyByExample.Theorems.NoetherianParacompact
section _Consolidated_007

/-!
# Hereditary paracompactness in hyperconnected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- All subspaces of a Noetherian space are paracompact. -/
theorem hereditarilyParacompactSpace_of_noetherianSpace [NoetherianSpace X] :
    HereditarilyParacompactSpace X :=
  ⟨fun _ ↦ paracompactSpace_of_compactSpace⟩

/-- Hyperconnected hereditarily paracompact spaces are Noetherian. -/
theorem noetherianSpace_of_hereditarilyParacompactSpace_of_preirreducibleSpace
    [HereditarilyParacompactSpace X] [PreirreducibleSpace X] : NoetherianSpace X := by
  apply (noetherianSpace_iff_opens X).mpr
  intro U
  have : ParacompactSpace U := HereditarilyParacompactSpace.out (U : Set X)
  have : PreirreducibleSpace U := U.isOpen.isOpenEmbedding_subtypeVal.preirreducibleSpace
  have : CountablyCompactSpace U :=
    countablyCompactSpace_of_countablyParacompactSpace_of_preirreducibleSpace
  exact isCompact_iff_compactSpace.mpr compactSpace_of_paracompactSpace_of_countablyCompactSpace

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.NoetherianWellFiltered
section _Consolidated_008

/-!
# Noetherian well-filtered and sober spaces are separable

Every Noetherian well-filtered topological space is quasi-sober, and every Noetherian
quasi-sober (in particular, Noetherian sober) topological space is separable (in fact, admits
a finite dense subset consisting of one generic point per irreducible component).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Every Noetherian well-filtered topological space is quasi-sober: for any irreducible closed
set `S`, the family of open sets meeting `S` is a filtered family of compact saturated sets whose
intersection cannot miss `S`, yielding a generic point of `S`. -/
theorem noetherian_wellFiltered_quasiSober {X : Type*} [TopologicalSpace X]
    [NoetherianSpace X] [hWF : WellFilteredSpace X] : QuasiSober X := by
  refine ⟨fun {S} hSirr hScl ↦ ?_⟩
  let 𝒦 : Set (Set X) := {U : Set X | IsOpen U ∧ (U ∩ S).Nonempty}
  have h𝒦ne : 𝒦.Nonempty := ⟨univ, isOpen_univ, hSirr.nonempty.imp fun x hx ↦ ⟨trivial, hx⟩⟩
  have h𝒦dir : DirectedOn (· ⊇ ·) 𝒦 := by
    intro U hU V hV
    have hinter : (S ∩ (U ∩ V)).Nonempty :=
      hSirr.isPreirreducible U V hU.1 hV.1 (by rw [inter_comm]; exact hU.2)
        (by rw [inter_comm]; exact hV.2)
    refine ⟨U ∩ V, ⟨hU.1.inter hV.1, by rwa [inter_comm]⟩, inter_subset_left, inter_subset_right⟩
  have h𝒦cs : ∀ K ∈ 𝒦, IsCompact K ∧ IsSaturated K := fun K hK ↦
    ⟨NoetherianSpace.isCompact K, IsOpen.isSaturated hK.1⟩
  by_contra hno
  have hsInter : ⋂₀ 𝒦 ⊆ Sᶜ := by
    intro x hx hxS
    have hcl_sub : closure ({x} : Set X) ⊆ S :=
      hScl.closure_subset_iff.2 (singleton_subset_iff.2 hxS)
    have hcl_ne : closure ({x} : Set X) ≠ S := fun hEq ↦ hno ⟨x, hEq⟩
    have hne : (S \ closure ({x} : Set X)).Nonempty :=
      sdiff_nonempty.2 fun hsub ↦ hcl_ne (subset_antisymm hcl_sub hsub)
    have hUmem : (closure ({x} : Set X))ᶜ ∈ 𝒦 := by
      refine ⟨isClosed_closure.isOpen_compl, ?_⟩
      obtain ⟨y, hyS, hycl⟩ := hne
      exact ⟨y, hycl, hyS⟩
    exact hx _ hUmem (subset_closure rfl)
  obtain ⟨U, hU𝒦, hUsub⟩ := hWF.exists_subset_of_sInter_subset 𝒦 h𝒦ne h𝒦dir h𝒦cs Sᶜ
    hScl.isOpen_compl hsInter
  obtain ⟨y, hyU, hyS⟩ := hU𝒦.2
  exact hUsub hyU hyS

/-- Every Noetherian quasi-sober topological space is separable: it has only finitely many
irreducible components, and choosing a generic point in each yields a finite dense subset. -/
theorem noetherian_quasiSober_separable {X : Type*} [TopologicalSpace X]
    [NoetherianSpace X] [hQS : QuasiSober X] : SeparableSpace X := by
  have hfin : (irreducibleComponents X).Finite := NoetherianSpace.finite_irreducibleComponents
  have hgen : ∀ C ∈ irreducibleComponents X, ∃ x : X, IsGenericPoint x C := fun C hC ↦
    hQS.sober hC.1 (isClosed_of_mem_irreducibleComponents C hC)
  choose g hg using hgen
  let D : Set X := range fun C : irreducibleComponents X ↦ g C.val C.property
  have hDcnt : D.Countable := by
    have : Finite (irreducibleComponents X) := hfin.to_subtype
    exact (finite_range _).countable
  have hDdense : Dense D := by
    intro x
    obtain ⟨C, hCmem, hxC⟩ : ∃ C ∈ irreducibleComponents X, x ∈ C := by
      have : x ∈ ⋃₀ irreducibleComponents X := by rw [sUnion_irreducibleComponents]; trivial
      exact mem_sUnion.1 this
    have hgx : g C hCmem ∈ D := ⟨⟨C, hCmem⟩, rfl⟩
    have hcl_eq : closure ({g C hCmem} : Set X) = C := hg C hCmem
    exact closure_mono (singleton_subset_iff.2 hgx) (hcl_eq.symm ▸ hxC)
  exact ⟨⟨D, hDcnt, hDdense⟩⟩

/-- Every Noetherian well-filtered topological space is separable. -/
theorem noetherian_wellFiltered_separable {X : Type*} [TopologicalSpace X]
    [NoetherianSpace X] [WellFilteredSpace X] : SeparableSpace X :=
  have _ : QuasiSober X := noetherian_wellFiltered_quasiSober
  noetherian_quasiSober_separable

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.NoetherianLocallyPathConnected
section _Consolidated_009

/-!
# Noetherian well-filtered spaces are locally path connected

A Noetherian well-filtered space is quasi-sober (`noetherian_wellFiltered_quasiSober`), and so
is each of its open subspaces. Let `U` be an open neighbourhood of `x`. The subspace `U` has
finitely many irreducible components; removing those that do not contain `x` leaves an open
neighbourhood `W` of `x`. Every point `y ∈ W` lies in a component `C` containing `x`, and the
generic point `η` of `C` lies in `W`. Both `x` and `y` lie in the closure of `η`, so each is
joined to `η` by a path that jumps to `η` immediately. Hence `W` lies in the path component of
`x` in `U`. No separation axiom is used.

Main result: `TopologyByExample.locallyPathConnectedSpace_of_noetherian_wellFiltered`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A Noetherian quasi-sober space is locally path connected. -/
theorem locallyPathConnectedSpace_of_noetherian_quasiSober [NoetherianSpace X] [QuasiSober X] :
    LocallyPathConnectedSpace X := by
  rw [locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds]
  intro x U hU hxU
  have : QuasiSober U := hU.isOpenEmbedding_subtypeVal.quasiSober
  let x' : U := ⟨x, hxU⟩
  let 𝒵 : Set (Set U) := {C | C ∈ irreducibleComponents U ∧ x' ∉ C}
  have h𝒵 : IsClosed (⋃₀ 𝒵) :=
    ((NoetherianSpace.finite_irreducibleComponents (α := U)).subset
      fun (C : Set U) (hC : C ∈ 𝒵) ↦ hC.1).isClosed_sUnion
      fun C hC ↦ isClosed_of_mem_irreducibleComponents C hC.1
  have hx' : x' ∉ ⋃₀ 𝒵 := fun ⟨_, hC, hxC⟩ ↦ hC.2 hxC
  have hWo : IsOpen (Subtype.val '' (⋃₀ 𝒵)ᶜ : Set X) :=
    hU.isOpenMap_subtypeVal _ h𝒵.isOpen_compl
  refine mem_of_superset (hWo.mem_nhds ⟨x', hx', rfl⟩) ?_
  rintro _ ⟨y, hy, rfl⟩
  set C := irreducibleComponent y
  have hC : C ∈ irreducibleComponents U := irreducibleComponent_mem_irreducibleComponents y
  have hxC : x' ∈ C := by
    by_contra h
    exact hy ⟨C, ⟨hC, h⟩, mem_irreducibleComponent⟩
  obtain ⟨η, hη⟩ := QuasiSober.sober hC.1 (isClosed_of_mem_irreducibleComponents C hC)
  have hηx : (η : X) ⤳ x := (hη.specializes hxC).map continuous_subtypeVal
  have hηy : (η : X) ⤳ y := (hη.specializes mem_irreducibleComponent).map continuous_subtypeVal
  exact (hηx.joinedIn η.property hxU).symm.trans (hηy.joinedIn η.property y.property)

/-- A Noetherian well-filtered space is locally path connected. -/
theorem locallyPathConnectedSpace_of_noetherian_wellFiltered [NoetherianSpace X]
    [WellFilteredSpace X] : LocallyPathConnectedSpace X :=
  have : QuasiSober X := noetherian_wellFiltered_quasiSober
  locallyPathConnectedSpace_of_noetherian_quasiSober

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.OpenOrbitDomain
section _Consolidated_010

/-!
# Open orbits in d-spaces and countable Baire spaces

Maximality in the specialisation order propagates along an orbit. In a
countable Baire space, each open orbit contains a point whose closure
has nonempty interior, which gives a least open neighbourhood at each point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A d-space with open homeomorphism orbits is T₁. -/
theorem t1Space_of_dSpace_openOrbits [DSpace X] [OpenOrbitsSpace X] : T1Space X where
  t1 x := by
    have : T0Space X := DSpace.t0
    let := specializationPreorder X
    apply closure_subset_iff_isClosed.mp
    intro y hy
    have bound (c : Set X) (_ : c ⊆ Ici y) (hc : IsChain (· ≤ ·) c)
        (z : X) (hz : z ∈ c) : ∃ u, ∀ p ∈ c, p ≤ u := by
      have hd : DirectedOn SpecLE c := fun a ha b hb ↦ by
        obtain ⟨d, hd, had, hbd⟩ := hc.directedOn a ha b hb
        exact ⟨d, hd, specLE_iff_specializes.mpr had, specLE_iff_specializes.mpr hbd⟩
      obtain ⟨u, hu, -⟩ := DSpace.exists_lub_and_mem_closure c ⟨z, hz⟩ hd
      exact ⟨u, fun p hp ↦ specLE_iff_specializes.mp (hu.1 p hp)⟩
    obtain ⟨m, hym, hmax⟩ := zorn_le_nonempty_Ici₀ y bound y le_rfl
    obtain ⟨e, he⟩ := specializes_iff_forall_open.mp (show m ⤳ y from hym)
      _ (OpenOrbitsSpace.out y) ⟨Homeomorph.refl X, rfl⟩
    have hexy := (specializes_iff_mem_closure.mpr hy).map e.continuous
    rw [he] at hexy
    have hrev : e y ⤳ e x := he.symm ▸ (show m ⤳ e x from hmax hexy)
    exact SpecLE.antisymm hy (specLE_iff_specializes.mpr
      (e.isEmbedding.isInducing.specializes_iff.mp hrev))

section Baire

variable [Countable X] [BaireSpace X] [OpenOrbitsSpace X]

private theorem interior_closure_contains (x : X) : x ∈ interior (closure {x}) := by
  let O := {y : X | ∃ e : X ≃ₜ X, e x = y}
  have hO : ¬IsMeagre O := not_isMeagre_of_isOpen (OpenOrbitsSpace.out x)
    ⟨x, Homeomorph.refl X, rfl⟩
  by_contra hn
  apply hO
  have hd (y : O) : IsNowhereDense ({y.val} : Set X) := by
    change interior (closure {y.val}) = ∅
    apply eq_empty_of_forall_notMem
    intro z hz
    have hy : y.val ∈ interior (closure {y.val}) :=
      specLE_iff_forall_isOpen.mp (interior_subset hz) _ isOpen_interior hz
    obtain ⟨e, he⟩ := y.property
    apply hn
    rw [← he] at hy
    exact interior_maximal (fun a ha ↦ specLE_iff_specializes.mpr
      (e.isEmbedding.isInducing.specializes_iff.mp
        (specLE_iff_specializes.mp (interior_subset ha))))
      (isOpen_interior.preimage e.continuous) hy
  exact (isMeagre_iUnion fun y : O ↦ (hd y).isMeagre).mono
    fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, rfl⟩

/-- A countable Baire space with open orbits has symmetric specialisation. -/
theorem r0Space_of_countable_baire_openOrbits : R0Space X := by
  refine ⟨⟨fun x y h ↦ specializes_iff_mem_closure.mpr (interior_subset ?_)⟩⟩
  exact specializes_iff_forall_open.mp h _ isOpen_interior (interior_closure_contains y)

/-- A countable Baire space with open orbits is Alexandrov. -/
theorem alexandrov_of_countable_baire_openOrbits : AlexandrovDiscrete X where
  isOpen_sInter S hS := by
    have : R0Space X := r0Space_of_countable_baire_openOrbits
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    apply Filter.mem_of_superset (mem_interior_iff_mem_nhds.mp (interior_closure_contains x))
    intro y hy
    exact mem_sInter.mpr fun U hu ↦ specializes_iff_forall_open.mp
      (specializes_iff_mem_closure.mpr hy).symm U (hS U hu) (mem_sInter.mp hx U hu)

end Baire

/-- In an Alexandrov R₀ space the least neighbourhoods are clopen. -/
theorem zeroDimensional_of_alexandrov_r0 [AlexandrovDiscrete X] [R0Space X] :
    ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.2) fun x U hx ho ↦ ?_
  have he : nhdsKer {x} = closure {x} := by
    ext
    rw [mem_nhdsKer_singleton, ← specializes_iff_mem_closure]
    exact ⟨fun h ↦ h.symm, fun h ↦ h.symm⟩
  exact ⟨_, ⟨he.symm ▸ isClosed_closure, isOpen_nhdsKer⟩, mem_nhdsKer_singleton.mpr specializes_rfl,
    fun _ h ↦ specializes_iff_forall_open.mp (mem_nhdsKer_singleton.mp h) _ ho hx⟩

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.OrderScott
section _Consolidated_011

/-!
# Scott topology on chains and the Baire property of hyperconnected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample

/-- Every nonmeagre hyperconnected space is Baire. -/
theorem baireSpace_of_preirreducible_not_meagre {X : Type*} [TopologicalSpace X]
    [PreirreducibleSpace X] (h : ¬ IsMeagre (univ : Set X)) : BaireSpace X where
  baire_property f ho hd := by
    rw [dense_iff_inter_open]
    intro U hu hne
    have hh := inter_mem (residual_of_dense_open hu (hu.dense hne))
      (countable_iInter_mem.mpr fun n ↦ residual_of_dense_open (ho n) (hd n))
    by_contra! he
    apply h
    simpa [IsMeagre, he] using hh

/-- The upper topology of a linear order is its Scott topology. -/
theorem RightOrderTopologies.scottTopologySpace {X : Type*} [LinearOrder X] :
    ScottTopologySpace (WithUpper X) where
  isOpen_iff_isScottOpenSpec U := by
    have spec {x y : WithUpper X} : SpecLE x y ↔ x ≤ y := by
      rw [specLE_iff_specializes, Topology.IsUpper.specializes_iff]
    constructor
    · intro ho
      refine ⟨IsOpen.isSaturated ho, fun D hn _ x hx hxu ↦ ?_⟩
      rcases IsUpper.exists_Ioi_subset_of_mem_nhds (ho.mem_nhds hxu) with ⟨a, ha, hs⟩ | rfl
      · by_contra h
        exact ha.not_ge (spec.mp (hx.2 a fun d hd ↦
          spec.mpr (le_of_not_gt fun had ↦ h ⟨d, hd, hs had⟩)))
      · simpa using hn
    · rintro ⟨hs, hl⟩
      by_cases he : U = univ
      · exact he.symm ▸ isOpen_univ
      have hn := nonempty_compl.mpr he
      have dir : DirectedOn SpecLE Uᶜ := by
        intro a ha b hb
        rcases le_total a b with h | h
        · exact ⟨b, hb, spec.mpr h, specLE_refl _⟩
        · exact ⟨a, ha, specLE_refl _, spec.mpr h⟩
      refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
      by_contra h
      have lub : IsSpecLUB Uᶜ x := by
        refine ⟨fun y hy ↦ spec.mpr (le_of_not_gt fun hxy ↦
          hy (isSaturated_iff_forall_specLE.mp hs x hx y (spec.mpr hxy.le))), ?_⟩
        intro a ha
        apply spec.mpr
        by_contra! hax
        exact h (mem_of_superset (isOpen_Ioi.mem_nhds hax) fun y hy ↦
          by_contra fun hn' ↦ hy.not_ge (spec.mp (ha y hn')))
      obtain ⟨d, hd, hd'⟩ := hl _ hn dir x lub hx
      exact hd hd'

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.ScottFusion
section _Consolidated_012

/-!
# Fusion of finite chains with countable certificates

Keep witnesses of unbounded countable rank at every finite stage. A countable
colouring suffices to fix the next index and all the certificates in a finite
square. Reading one chain from each stage gives eventual constancy separately
at each pair of indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter

namespace TopologyByExample.SecondScott

private theorem cofinal_colour {C : Type} [Countable C] (f : OmegaOne → C) :
    ∃ a, ∀ b, ∃ d ≥ b, f d = f a := by
  by_contra! h
  have hb : ∀ c : C, ∃ b : OmegaOne, ∀ d ≥ b, f d ≠ c := by
    intro c
    by_cases hc : c ∈ range f
    · obtain ⟨a, rfl⟩ := hc
      exact h a
    exact ⟨⊥, fun d _ hd ↦ hc ⟨d, hd⟩⟩
  choose b hb using hb
  obtain ⟨d, hd⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  exact hb (f d) d (hd (mem_range_self _)) rfl

variable {X : Type*} (r : X → X → Prop) (M : ℕ → Set X) (cert : ℕ → ℕ → X → ℕ)
  (D : OmegaOne → Set X)

private structure Stage (n : ℕ) where
  k : ℕ → ℕ
  c : ℕ → ℕ → ℕ
  bound : ∀ i ≤ n, i ≤ k i
  large : ∀ a : OmegaOne, ∃ f : ℕ → X,
    (∀ i ≤ n, f i ∈ M (k i)) ∧ (∀ i < n, r (f i) (f (i + 1))) ∧
    (∀ i < n, ∀ j < n, cert (k i) j (f i) = c i j) ∧ f n ∈ D a

private theorem extend_m012 (hd : Antitone D)
    (hs : ∀ i x a, x ∈ M i → x ∈ D a → ∀ β < a, ∃ j ≥ i + 1, ∃ y ∈ M j ∩ D β, r x y)
    (n : ℕ) (s : Stage r M cert D n) :
    ∃ t : Stage r M cert D (n + 1), (∀ i ≤ n, t.k i = s.k i) ∧
      ∀ i < n, ∀ j < n, t.c i j = s.c i j := by
  classical
  have he : ∀ a : OmegaOne, ∃ (f : ℕ → X) (l : ℕ) (y : X),
      (∀ i ≤ n, f i ∈ M (s.k i)) ∧ (∀ i < n, r (f i) (f (i + 1))) ∧
      (∀ i < n, ∀ j < n, cert (s.k i) j (f i) = s.c i j) ∧
      s.k n + 1 ≤ l ∧ y ∈ M l ∩ D a ∧ r (f n) y := by
    intro a
    obtain ⟨b, hab⟩ := exists_gt a
    obtain ⟨f, hm, hr, hc, hfb⟩ := s.large b
    obtain ⟨l, hl, y, hy, hf⟩ := hs _ _ _ (hm n le_rfl) hfb a hab
    exact ⟨f, l, y, hm, hr, hc, hl, hy, hf⟩
  choose f l y hm hr hc hl hy hf using he
  let col (a : OmegaOne) : ℕ × (Fin (n + 1) → Fin (n + 1) → ℕ) :=
    (l a, fun i j ↦ cert (s.k i) j (f a i))
  obtain ⟨a, ha⟩ := cofinal_colour col
  let k : ℕ → ℕ := fun i ↦ if i ≤ n then s.k i else l a
  let c : ℕ → ℕ → ℕ := fun i j ↦ cert (s.k i) j (f a i)
  refine ⟨⟨k, c, ?_, ?_⟩, fun i hi ↦ ite_eq_left hi, hc a⟩
  · intro i hi
    by_cases h : i ≤ n
    · simpa [k, h] using s.bound i h
    have hb := s.bound n le_rfl
    have hla := hl a
    simp only [k, ite_eq_right h]
    omega
  intro b
  obtain ⟨d, hbd, heq⟩ := ha b
  have hed : l d = l a := congrArg Prod.fst heq
  let g := fun i ↦ if i ≤ n then f d i else y d
  refine ⟨g, ?_, ?_, ?_, by simpa [g] using hd hbd (hy d).2⟩
  · intro i hi
    by_cases h : i ≤ n
    · simpa [g, k, h] using hm d i h
    simpa [g, k, h, hed] using (hy d).1
  · intro i hi
    rcases (Nat.lt_succ_iff.mp hi).eq_or_lt with h | h
    · subst i
      simpa [g] using hf d
    simpa [g, h.le, Nat.succ_le_of_lt h] using hr d i h
  · intro i hi j hj
    have e := congrFun (congrFun (congrArg Prod.snd heq) ⟨i, hi⟩) ⟨j, hj⟩
    simpa [g, k, c, col, Nat.lt_succ_iff.mp hi] using e

/-- Descending rank sets with arbitrarily extendible finite chains admit
an array of finite chains with eventually constant certificates. -/
theorem fusion (hd : Antitone D) (h0 : ∀ a, (M 0 ∩ D a).Nonempty)
    (hs : ∀ i x a, x ∈ M i → x ∈ D a → ∀ β < a, ∃ j ≥ i + 1, ∃ y ∈ M j ∩ D β, r x y) :
    ∃ (k : ℕ → ℕ) (f : ℕ → ℕ → X), (∀ i, i ≤ k i) ∧
      (∀ i, ∀ᶠ n in atTop, f n i ∈ M (k i) ∧ r (f n i) (f n (i + 1))) ∧
      (∀ i j, ∃ c, ∀ᶠ n in atTop, cert (k i) j (f n i) = c) := by
  classical
  let start : Stage r M cert D 0 :=
    ⟨fun _ ↦ 0, fun _ _ ↦ 0, fun _ h ↦ h, fun a ↦ by
      obtain ⟨x, hx, hy⟩ := h0 a
      exact ⟨fun _ ↦ x, fun _ _ ↦ hx, by simp, by simp, hy⟩⟩
  choose nextStep hk hc using extend_m012 r M cert D hd hs
  let s : ∀ n, Stage r M cert D n := Nat.rec start nextStep
  let k (i : ℕ) := (s i).k i
  have hki (i n : ℕ) (hin : i ≤ n) : (s n).k i = k i := by
    induction n, hin using Nat.le_induction with
    | base => rfl
    | succ n hn ih => exact (hk n (s n) i hn).trans ih
  choose f hm hr he _ using fun n ↦ (s n).large ⊥
  refine ⟨k, f, fun i ↦ (s i).bound i le_rfl, ?_, ?_⟩
  · intro i
    filter_upwards [eventually_gt_atTop i] with n hn
    rw [← hki i n hn.le]
    exact ⟨hm n i hn.le, hr n i hn⟩
  intro i j
  let m := max i j + 1
  have hi : i < m := Nat.lt_succ_of_le (le_max_left _ _)
  have hj : j < m := Nat.lt_succ_of_le (le_max_right _ _)
  refine ⟨(s m).c i j, ?_⟩
  filter_upwards [eventually_ge_atTop m] with n hn
  rw [← hki i n (hi.le.trans hn), he n i (hi.trans_le hn) j (hj.trans_le hn)]
  induction n, hn using Nat.le_induction with
  | base => rfl
  | succ n hn ih => exact (hc n (s n) i (hi.trans_le hn) j (hj.trans_le hn)).trans ih

end TopologyByExample.SecondScott

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.ScottKOneSpace
section _Consolidated_013

/-!
# Scott topologies are compactly coherent

A space carrying the Scott topology of its specialisation preorder is a `k₁`-space: a set which
meets every compact set in a relatively closed set is a down-set closed under directed suprema,
hence closed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.SatM

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A set with a least element for the specialisation preorder is compact. -/
theorem isCompact_of_forall_specLE {K : Set X} {m : X} (hm : m ∈ K) (h : ∀ x ∈ K, SpecLE m x) :
    IsCompact K := by
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hm)
  exact ⟨{i}, fun x hx ↦ by simpa using specLE_iff_forall_isOpen.1 (h x hx) (U i) (hU i) hi⟩

/-- If `A` meets the set `K` in a relatively closed set, a point of `K` in the closure of
`A ∩ K` lies in `A`. -/
theorem mem_of_mem_closure_inter {A K : Set X} (hA : IsClosed (Subtype.val ⁻¹' A : Set K))
    {z : X} (hzK : z ∈ K) (hz : z ∈ closure (A ∩ K)) : z ∈ A := by
  obtain ⟨C, hC, hCA⟩ := isClosed_induced_iff.1 hA
  have hsub : A ∩ K ⊆ C := fun a ⟨haA, haK⟩ ↦ by
    have : (⟨a, haK⟩ : K) ∈ Subtype.val ⁻¹' C := by rw [hCA]; exact haA
    exact this
  have hzC : z ∈ C := closure_minimal hsub hC hz
  have : (⟨z, hzK⟩ : K) ∈ Subtype.val ⁻¹' C := hzC
  rw [hCA] at this
  exact this

/-- A space with the Scott topology of its specialisation preorder is compactly coherent
(a `k₁`-space). -/
theorem compactlyCoherentSpace_of_scott [ScottTopologySpace X] : CompactlyCoherentSpace X := by
  refine CompactlyCoherentSpace.of_isClosed fun A hA ↦ ?_
  rw [← isOpen_compl_iff, ScottTopologySpace.isOpen_iff_isScottOpenSpec]
  refine ⟨isSaturated_iff_forall_specLE.2 fun x hx y hxy ↦ ?_, ?_⟩
  · -- the complement is an up-set
    by_contra hy
    have hyA : y ∈ A := not_not.1 hy
    have hxK : x ∈ ({x, y} : Set X) := by simp
    have hcl : x ∈ closure (A ∩ ({x, y} : Set X)) :=
      closure_mono (show ({y} : Set X) ⊆ A ∩ {x, y} from
        singleton_subset_iff.2 ⟨hyA, by simp⟩) hxy
    exact hx (mem_of_mem_closure_inter (hA _ (Set.toFinite _).isCompact) hxK hcl)
  · intro D hD hdir s hs hsc
    by_contra hno
    have hDA : D ⊆ A := fun d hd ↦ by
      by_contra hdA
      exact hno ⟨d, hd, hdA⟩
    obtain ⟨d₀, hd₀⟩ := hD
    set D' : Set X := D ∩ {x | SpecLE d₀ x} with hD'
    have hd₀' : d₀ ∈ D' := ⟨hd₀, specLE_refl d₀⟩
    have hdir' : DirectedOn SpecLE D' := by
      rintro x ⟨hxD, hx₀⟩ y ⟨hyD, hy₀⟩
      obtain ⟨z, hzD, hxz, hyz⟩ := hdir x hxD y hyD
      exact ⟨z, ⟨hzD, hx₀.trans hxz⟩, hxz, hyz⟩
    have hlub : IsSpecLUB D' s := by
      refine ⟨fun d hd ↦ hs.1 d hd.1, fun u hu ↦ hs.2 u fun d hd ↦ ?_⟩
      obtain ⟨z, hzD, hdz, hd₀z⟩ := hdir d hd d₀ hd₀
      exact hdz.trans (hu z ⟨hzD, hd₀z⟩)
    set K : Set X := D' ∪ {s} with hK
    have hKc : IsCompact K := by
      refine isCompact_of_forall_specLE (m := d₀) (Or.inl hd₀') fun x hx ↦ ?_
      rcases hx with hx | hx
      · exact hx.2
      · rw [mem_singleton_iff.1 hx]
        exact hs.1 d₀ hd₀
    have hsK : s ∈ K := Or.inr rfl
    have hcl : s ∈ closure (A ∩ K) := by
      rw [mem_closure_iff]
      intro U hU hsU
      have hUs := (ScottTopologySpace.isOpen_iff_isScottOpenSpec U).1 hU
      obtain ⟨d, hdD', hdU⟩ := hUs.2 D' ⟨d₀, hd₀'⟩ hdir' s hlub hsU
      exact ⟨d, hdU, hDA hdD'.1, Or.inl hdD'⟩
    exact hsc (mem_of_mem_closure_inter (hA K hKc) hsK hcl)

end TopologyByExample.SatM

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.ScottLimit
section _Consolidated_014

/-!
# Limits of finite chains of minimal elements

Encode minimal points by their membership in basic open sets together with
finite covers witnessing minimality. This implements the countability step
in He and Zhang, arXiv:2610.17759, Theorem 4.13, by a direct diagonal argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter TopologicalSpace

namespace TopologyByExample.SecondScott

variable {X : Type*} [TopologicalSpace X]

/-- A chain through the selected compact sets, possibly skipping indices. -/
theorem compact_chain (K M : ℕ → Set X) (b : ℕ → Set X) (hb : IsTopologicalBasis (range b))
    (hk : ∀ i, IsCompact (K i))
    (hm : ∀ i, ∀ y ∈ M i, y ∈ K i ∧ ∀ z ∈ K i, SpecLE z y → z = y)
    (D : OmegaOne → Set X) (hd : Antitone D) (h0 : ∀ a, (M 0 ∩ D a).Nonempty)
    (hs : ∀ i x a, x ∈ M i → x ∈ D a → ∀ β < a, ∃ j ≥ i + 1, ∃ y ∈ M j ∩ D β, SpecLE x y) :
    ∃ z : ℕ → X, (∀ i, ∃ j ≥ i, z i ∈ K j) ∧ ∀ i, SpecLE (z i) (z (i+1)) := by
  classical
  have cover (i j : ℕ) (x : X) : ∃ s : Finset ℕ, x ∈ M i → x ∈ b j →
      K i \ b j ⊆ ⋃ l ∈ s, b l ∧ ∀ l ∈ s, x ∉ b l := by
    by_cases h : x ∈ M i ∧ x ∈ b j
    · obtain ⟨s, h'⟩ := minimal_finite_cover (hk i) hb (hm i x h.1).2 h.2
      exact ⟨s, fun _ _ ↦ h'⟩
    · exact ⟨∅, fun h₁ h₂ ↦ (h ⟨h₁, h₂⟩).elim⟩
  choose s hs' using cover
  obtain ⟨e, he⟩ := Countable.exists_injective_nat (Bool × Finset ℕ)
  let cert := fun i j x ↦ e (decide (x ∈ b j), s i j x)
  obtain ⟨k, f, hki, hf, hc⟩ := fusion SpecLE M cert D hd h0 hs
  have lim (i : ℕ) : ∃ z ∈ K (k i), ∀ j, z ∈ b j ↔ ∀ᶠ n in atTop, f n i ∈ b j := by
    let y := fun n ↦ if h : f n i ∈ M (k i) then f n i else f (hf i).exists.choose i
    have hy (n) : y n ∈ M (k i) := by
      unfold y
      split
      · assumption
      · exact (hf i).exists.choose_spec.1
    have eq : ∀ᶠ n in atTop, y n = f n i := (hf i).mono fun n hn ↦ dite_eq_left hn.1
    have fix (j) : ∃ x ∈ M (k i), ∀ᶠ n in atTop,
        (y n ∈ b j ↔ x ∈ b j) ∧ s (k i) j (y n) = s (k i) j x := by
      obtain ⟨c, h⟩ := hc i j
      have ev : ∀ᶠ n in atTop, cert (k i) j (y n) = c := by
        filter_upwards [eq, h] with n hn h' using hn.symm ▸ h'
      obtain ⟨m, hm'⟩ := ev.exists
      refine ⟨y m, hy m, ev.mono fun n hn ↦ ?_⟩
      have hpair := he (hn.trans hm'.symm)
      simpa using hpair
    have stable (j) : (∀ᶠ n in atTop, y n ∈ b j) ∨ (∀ᶠ n in atTop, y n ∉ b j) := by
      obtain ⟨x, _, h⟩ := fix j
      by_cases hx : x ∈ b j
      · exact Or.inl (h.mono fun _ hn ↦ hn.1.mpr hx)
      · exact Or.inr (h.mono fun _ hn h' ↦ hx (hn.1.mp h'))
    have covers (j) (hj : ∀ᶠ n in atTop, y n ∈ b j) :
        ∃ t : Finset ℕ, K (k i) \ b j ⊆ ⋃ l ∈ t, b l ∧ ∀ l ∈ t, ∀ᶠ n in atTop, y n ∉ b l := by
      obtain ⟨x, hx, h⟩ := fix j
      obtain ⟨m, hm', hm''⟩ := (h.and hj).exists
      refine ⟨s (k i) j x, (hs' _ _ _ hx (hm'.1.mp hm'')).1, fun l hl ↦ ?_⟩
      filter_upwards [h, hj] with n hn hn'
      exact (hs' _ _ _ (hy n) hn').2 l (hn.2.symm ▸ hl)
    obtain ⟨z, hz, h⟩ := exists_limit_trace (hk (k i)) hb
      (fun n ↦ (hm _ _ (hy n)).1) stable covers
    exact ⟨z, hz, fun j ↦ (h j).trans (eventually_congr (eq.mono fun n hn ↦ by rw [hn]))⟩
  choose z hz h using lim
  refine ⟨z, fun i ↦ ⟨_, hki i, hz i⟩, fun i ↦ specLE_iff_forall_isOpen.mpr ?_⟩
  intro U ho hu
  obtain ⟨_, ⟨j, rfl⟩, hj, hsub⟩ := hb.exists_subset_of_mem_open hu ho
  apply hsub
  apply (h (i+1) j).mpr
  filter_upwards [hf i, (h i j).mp hj] with n hn hn'
  exact specLE_iff_forall_isOpen.mp hn.2 _ (hb.isOpen (mem_range_self j)) hn'

end TopologyByExample.SecondScott

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.ScottProductCore
section _Consolidated_015

/-!
# Scott products with a core-compact factor

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A directed open cover of an open set has one member covering any set way below it. -/
theorem WayBelowOpen.directed_cover {V U : Set X} (h : WayBelowOpen V U)
    {S : Set (Set X)} (hn : S.Nonempty) (hd : DirectedOn (· ⊆ ·) S)
    (ho : ∀ W ∈ S, IsOpen W) (hc : U ⊆ ⋃₀ S) : ∃ W ∈ S, V ⊆ W := by
  obtain ⟨F, hf, hfin, hcov⟩ := h.2 S ho hc
  have step (T : Set (Set X)) (ht : T.Finite) (hs : T ⊆ S) : ∃ W ∈ S, ⋃₀ T ⊆ W := by
    induction T, ht using Set.Finite.induction_on with
    | empty =>
      obtain ⟨W, hw⟩ := hn
      exact ⟨W, hw, by simp⟩
    | @insert a T _ _ ih =>
      obtain ⟨W, hw, he⟩ := ih ((subset_insert _ _).trans hs)
      obtain ⟨Z, hz, ha, hwz⟩ := hd a (hs (mem_insert _ _)) W hw
      exact ⟨Z, hz, by rw [sUnion_insert]; exact union_subset ha (he.trans hwz)⟩
  obtain ⟨W, hw, he⟩ := step F hfin hf
  exact ⟨W, hw, hcov.trans he⟩

/-- For a separately Scott-open relation, the sections in a core-compact Scott space
which dominate a fixed open set in the way-below relation form a Scott-open family. -/
theorem isScottOpenSpec_wayBelow [CoreCompactSpace X] [ScottTopologySpace X]
    {R : X → Y → Prop} (hx : ∀ y, IsScottOpenSpec {x | R x y})
    (hy : ∀ x, IsScottOpenSpec {y | R x y}) (V : Set X) :
    IsScottOpenSpec {y | WayBelowOpen V {x | R x y}} := by
  let A (y : Y) := {x | R x y}
  have ho (y) : IsOpen (A y) := (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr (hx y)
  have hm {y z} (h : SpecLE y z) : A y ⊆ A z :=
    fun x hxy ↦ isSaturated_iff_forall_specLE.mp (hy x).1 _ hxy _ h
  refine ⟨isSaturated_iff_forall_specLE.mpr fun y (h : WayBelowOpen V (A y)) z h' ↦
    h.mono Subset.rfl (hm h'), ?_⟩
  intro D hn hd s hs hv
  obtain ⟨W, -, hvw, hws⟩ := CoreCompactSpace.interpolate (ho s) hv
  have hc : A s ⊆ ⋃₀ (A '' D) := by
    intro x hxs
    obtain ⟨d, hD, hdx⟩ := (hy x).2 D hn hd s hs hxs
    exact mem_sUnion.mpr ⟨A d, ⟨d, hD, rfl⟩, hdx⟩
  have hdir : DirectedOn (· ⊆ ·) (A '' D) := by
    rintro _ ⟨x, hx', rfl⟩ _ ⟨y, hy', rfl⟩
    obtain ⟨z, hz, hxz, hyz⟩ := hd x hx' y hy'
    exact ⟨A z, ⟨z, hz, rfl⟩, hm hxz, hm hyz⟩
  obtain ⟨_, ⟨d, hd', rfl⟩, hw⟩ :=
    hws.directed_cover (hn.image A) hdir (by rintro _ ⟨y, -, rfl⟩; exact ho y) hc
  exact ⟨d, hd', hvw.mono Subset.rfl hw⟩

private theorem prod_le {x y : X × Y} :
    SpecLE x y ↔ SpecLE x.1 y.1 ∧ SpecLE x.2 y.2 := by
  cases x
  cases y
  simp only [specLE_iff_specializes, specializes_prod]

/-- Continuous images preserve directedness in the specialisation preorder. -/
theorem directed_image_spec {f : X → Y} (hf : Continuous f) {D : Set X}
    (hd : DirectedOn SpecLE D) : DirectedOn SpecLE (f '' D) := by
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  obtain ⟨z, hz, hxz, hyz⟩ := hd x hx y hy
  exact ⟨_, ⟨z, hz, rfl⟩, hxz.map hf, hyz.map hf⟩

private theorem proj_hits [ScottTopologySpace X] {D : Set Y} (hn : D.Nonempty)
    (hd : DirectedOn SpecLE D) (f : Y → X) (hf : Continuous f)
    {s : X} (hs : IsSpecLUB (f '' D) s) {U : Set X} (ho : IsOpen U) (hu : s ∈ U) :
    ∃ d ∈ D, f d ∈ U := by
  have h := directed_image_spec hf hd
  obtain ⟨_, ⟨d, hd', rfl⟩, hu'⟩ := ((ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mp ho).2
    _ (hn.image f) h _ hs hu
  exact ⟨d, hd', hu'⟩

/-- Scott-open sets pull back along continuous maps preserving nonempty suprema. -/
theorem IsScottOpenSpec.preimage_of_lub {U : Set Y} (h : IsScottOpenSpec U) (f : X → Y)
    (hf : Continuous f)
    (hs : ∀ D : Set X, D.Nonempty → ∀ s, IsSpecLUB D s → IsSpecLUB (f '' D) (f s)) :
    IsScottOpenSpec (f ⁻¹' U) := by
  refine ⟨isSaturated_iff_forall_specLE.mpr fun x hx y hxy ↦
    isSaturated_iff_forall_specLE.mp h.1 _ hx _ (hxy.map hf), ?_⟩
  intro D hn hd s hsup hu
  have hdir := directed_image_spec hf hd
  obtain ⟨_, ⟨d, hd', rfl⟩, hdU⟩ := h.2 _ (hn.image f) hdir _ (hs D hn s hsup) hu
  exact ⟨d, hd', hdU⟩

/-- Products of two Scott spaces are Scott if the first factor is core-compact. -/
theorem scott_prod_of_coreCompact_left [ScottTopologySpace X] [ScottTopologySpace Y]
    [CoreCompactSpace X] : ScottTopologySpace (X × Y) where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro ho
      refine ⟨IsOpen.isSaturated ho, ?_⟩
      intro D hn hd s hs hu
      obtain ⟨A, B, ha, hb, hsa, hsb, he⟩ := isOpen_prod_iff.mp ho _ _ hu
      have hl : IsSpecLUB (Prod.fst '' D) s.1 := by
        refine ⟨?_, fun a h ↦ (prod_le.mp (hs.2 (a, s.2) fun d hd' ↦ prod_le.mpr
          ⟨h _ ⟨d, hd', rfl⟩, (prod_le.mp (hs.1 d hd')).2⟩)).1⟩
        rintro _ ⟨x, hx, rfl⟩
        exact (prod_le.mp (hs.1 x hx)).1
      have hr : IsSpecLUB (Prod.snd '' D) s.2 := by
        refine ⟨?_, fun b h ↦ (prod_le.mp (hs.2 (s.1, b) fun d hd' ↦ prod_le.mpr
          ⟨(prod_le.mp (hs.1 d hd')).1, h _ ⟨d, hd', rfl⟩⟩)).2⟩
        rintro _ ⟨x, hx, rfl⟩
        exact (prod_le.mp (hs.1 x hx)).2
      obtain ⟨x, hx, hx'⟩ := proj_hits hn hd Prod.fst continuous_fst hl ha hsa
      obtain ⟨y, hy, hy'⟩ := proj_hits hn hd Prod.snd continuous_snd hr hb hsb
      obtain ⟨z, hz, hxz, hyz⟩ := hd x hx y hy
      exact ⟨z, hz, he ⟨specLE_iff_forall_isOpen.mp (prod_le.mp hxz).1 A ha hx',
        specLE_iff_forall_isOpen.mp (prod_le.mp hyz).2 B hb hy'⟩⟩
    intro h
    have ha (y : Y) : IsScottOpenSpec {x | (x, y) ∈ U} := by
      apply h.preimage_of_lub (fun x ↦ (x, y)) (continuous_id.prodMk continuous_const)
      rintro D ⟨a, ha⟩ s hs
      refine ⟨?_, fun z hz ↦ prod_le.mpr ⟨hs.2 _ fun x hx ↦
        (prod_le.mp (hz _ ⟨x, hx, rfl⟩)).1, (prod_le.mp (hz _ ⟨a, ha, rfl⟩)).2⟩⟩
      rintro _ ⟨x, hx, rfl⟩
      exact prod_le.mpr ⟨hs.1 x hx, specLE_refl _⟩
    have hb (x : X) : IsScottOpenSpec {y | (x, y) ∈ U} := by
      apply h.preimage_of_lub (fun y ↦ (x, y)) (continuous_const.prodMk continuous_id)
      rintro D ⟨a, ha'⟩ s hs
      refine ⟨?_, fun z hz ↦ prod_le.mpr ⟨(prod_le.mp (hz _ ⟨a, ha', rfl⟩)).1,
        hs.2 _ fun y hy ↦ (prod_le.mp (hz _ ⟨y, hy, rfl⟩)).2⟩⟩
      rintro _ ⟨y, hy, rfl⟩
      exact prod_le.mpr ⟨specLE_refl _, hs.1 y hy⟩
    apply isOpen_prod_iff.mpr
    intro x y hxy
    obtain ⟨V, hv, hx, hv'⟩ := CoreCompactSpace.exists_wayBelowOpen _
      ((ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr (ha y)) x hxy
    have hw := (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr
      (isScottOpenSpec_wayBelow (R := fun a b ↦ (a, b) ∈ U) ha hb V)
    exact ⟨V, _, hv, hw, hx, hv', fun p hp ↦ hp.2.1 hp.1⟩

/-- Products of two Scott spaces are Scott if the second factor is core-compact. -/
theorem scott_prod_of_coreCompact_right [ScottTopologySpace X] [ScottTopologySpace Y]
    [CoreCompactSpace Y] : ScottTopologySpace (X × Y) :=
  (Homeomorph.scottTopologySpace_iff (_root_.Homeomorph.prodComm X Y)).mpr
    scott_prod_of_coreCompact_left

end TopologyByExample

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.ScottRanks
section _Consolidated_016

/-!
# Countable ranks for sequences in Scott spaces

Following He and Zhang (arXiv:2610.17759, Lemma 4.1 and Theorem 4.13),
we use compactness to find a common lower bound of arbitrarily late terms
inside an open set. This lets us realise each countable rank in each layer
of a suitable sequence of subsets of a closed set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.SecondScott

variable {X : Type*} [TopologicalSpace X] (M : ℕ → Set X)

/-- Use strict ordinal comparison for recursion on the rank. -/
local instance : WellFoundedRelation OmegaOne := ⟨(· < ·), wellFounded_lt⟩

/-- A point survives rank `α` if at each smaller rank it lies below surviving
points of arbitrarily late layers. -/
def survivors (α : OmegaOne) : Set X :=
  {x | ∀ β < α, ∀ n : ℕ, ∃ j ≥ n, ∃ y ∈ M j ∩ survivors β, SpecLE x y}
termination_by α
decreasing_by assumption

/-- Surviving a given rank provides extensions at every smaller rank. -/
theorem extend {α : OmegaOne} {x : X} (hx : x ∈ survivors M α) :
    ∀ β < α, ∀ n : ℕ, ∃ j ≥ n, ∃ y ∈ M j ∩ survivors M β, SpecLE x y := by
  rw [survivors] at hx
  exact hx

/-- The survivors decrease with the rank. -/
theorem survivors_antitone : Antitone (survivors M) := by
  intro α β h x hx
  rw [survivors]
  exact fun γ hγ ↦ extend M hx γ (hγ.trans_le h)

private theorem lower_bound [ScottTopologySpace X] {K U : Set X}
    (hk : IsCompact K) (ho : IsOpen U) (hs : K ⊆ U) (a : ℕ → X) (ha : ∀ n, a n ∈ K) :
    ∃ d ∈ U, ∀ n : ℕ, ∃ j ≥ n, SpecLE d (a j) := by
  by_contra! h
  have hcov : K ⊆ ⋃ k, CountableScott.avoid U a k := by
    intro d hd
    obtain ⟨k, hk⟩ := h d (hs hd)
    exact mem_iUnion.mpr ⟨k, hs hd, hk⟩
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover _ (CountableScott.isOpen_avoid ho a h) hcov
  obtain ⟨n, hn⟩ := s.finite_toSet.bddAbove
  obtain ⟨k, hk, hm⟩ := mem_iUnion₂.mp (hs (ha n))
  exact hm.2 n (hn hk) (specLE_refl _)

/-- Every layer contains survivors of every countable rank if the layers lie
in a closed set and, locally above each layer, the tail is trapped in a
compact set. -/
theorem survivors_nonempty [ScottTopologySpace X] (K : ℕ → Set X)
    (hk : ∀ i, IsCompact (K i)) (hm : ∀ i, (M i).Nonempty)
    (A : Set X) (hA : IsClosed A) (hsub : ∀ i, M i ⊆ A)
    (ht : ∀ i, ∃ U : Set X, IsOpen U ∧ (∀ x ∈ U ∩ A, ∃ y ∈ M i, SpecLE y x) ∧
      ∃ j, K j ⊆ U ∧ ∀ᶠ n in atTop, M n ⊆ K j)
    (α : OmegaOne) : ∀ i, (M i ∩ survivors M α).Nonempty := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro i
    rcases (Iio α).eq_empty_or_nonempty with he | hne
    · obtain ⟨x, hx⟩ := hm i
      refine ⟨x, hx, ?_⟩
      rw [survivors]
      exact fun β hβ ↦ False.elim (he.subset (show β ∈ Iio α from hβ))
    obtain ⟨U, ho, hu, j, hju, ht⟩ := ht i
    obtain ⟨N, hN⟩ := eventually_atTop.1 ht
    let r (n : ℕ) := (Finset.Iic n).sup (OmegaOne.enumIio α)
    have hr (n : ℕ) : r n < α :=
      (Finset.sup_lt_iff (bot_lt_of_lt hne.choose_spec)).mpr fun k _ ↦ OmegaOne.enumIio_lt hne k
    choose a ha using fun n ↦ ih (r n) (hr n) (N + n)
    obtain ⟨d, hd, hda⟩ := lower_bound (hk j) ho hju a
      (fun n ↦ hN (N + n) (Nat.le_add_right _ _) (ha n).1)
    obtain ⟨k, -, hk⟩ := hda 0
    have hdA : d ∈ A := closure_minimal (singleton_subset_iff.mpr (hsub _ (ha k).1)) hA hk
    obtain ⟨x, hx, hxd⟩ := hu d ⟨hd, hdA⟩
    refine ⟨x, hx, ?_⟩
    rw [survivors]
    intro β hβ n
    obtain ⟨l, hl⟩ := OmegaOne.exists_enumIio_eq hβ
    obtain ⟨k, hk, hdk⟩ := hda (max n l)
    have hle : β ≤ r k := hl ▸ Finset.le_sup (f := OmegaOne.enumIio α)
      (Finset.mem_Iic.mpr (le_trans (le_max_right _ _) hk))
    exact ⟨N + k, by omega, a k, ⟨(ha k).1, survivors_antitone M hle (ha k).2⟩, hxd.trans hdk⟩

end TopologyByExample.SecondScott

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.NoetherianScott
section _Consolidated_017

/-!
# Sobriety of Scott spaces with a compact open basis and directed suprema

In a compact Scott-open set the minimal points are finite in number by
the subsequence lower bound of He and Zhang (arXiv:2610.17759, Lemma 4.1).
They generate the set as an upper set. This gives finite approximations
when compact opens form a basis, in particular in Noetherian spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.SecondScott

variable {X : Type*} [TopologicalSpace X] [ScottTopologySpace X]

/-- A compact open subset of a T₀ Scott space is generated by finitely many points. -/
theorem compact_open_finitely_generated [T0Space X] {U : Set X} (ho : IsOpen U)
    (hk : IsCompact U) : ∃ F : Set X, F.Finite ∧ F ⊆ U ∧ U = saturation F := by
  let F := {x ∈ U | ∀ y ∈ U, SpecLE y x → y = x}
  have hf : F.Finite := by
    by_contra h
    let a : ℕ ↪ F := Set.Infinite.natEmbedding F h
    obtain ⟨d, hd, hda⟩ := lower_bound hk ho Subset.rfl (fun n ↦ (a n).val)
      (fun n ↦ (a n).property.1)
    obtain ⟨i, -, hi⟩ := hda 0
    obtain ⟨j, hj, hj'⟩ := hda (i + 1)
    have he : i = j := a.injective (Subtype.ext
      (((a i).property.2 d hd hi).symm.trans ((a j).property.2 d hd hj')))
    omega
  have hs : F ⊆ U := fun _ h ↦ h.1
  refine ⟨F, hf, hs, Subset.antisymm ?_ (fun _ hx ↦ hx U ⟨ho, hs⟩)⟩
  intro x hx
  obtain ⟨y, hy, hyx, hmin⟩ := exists_minimal_below hk hx
  exact mem_saturation_iff.mpr ⟨y, ⟨hy, hmin⟩, hyx⟩

/-- A dcpo with a basis of compact Scott opens in its Scott topology is sober. -/
theorem soberSpace_of_compactOpenBasis [DSpace X] [PrespectralSpace X] : SoberSpace X := by
  have : T0Space X := DSpace.t0
  apply CountableScott.soberSpace_of_approx
  intro U ho x hx
  obtain ⟨K, ⟨hko, hk⟩, hxk, hku⟩ :=
    PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hx ho
  obtain ⟨F, hf, hs, he⟩ := compact_open_finitely_generated hko hk
  exact ⟨F, hf, hs.trans hku, he ▸ hko.interior_eq.symm ▸ hxk⟩

/-- A Noetherian dcpo in its Scott topology is sober. -/
theorem soberSpace_of_noetherian [DSpace X] [NoetherianSpace X] : SoberSpace X :=
  soberSpace_of_compactOpenBasis

end TopologyByExample.SecondScott

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.SecondScottSobriety
section _Consolidated_018

/-!
# Sobriety of second-countable locally compact dcpos

He and Zhang, arXiv:2610.17759, Theorem 4.13. In each irreducible closed set,
take minimal points in compact sets refining all the basic opens it meets.
A diagonal choice of finite chains of unbounded countable rank gives a
dense increasing sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.SecondScott

variable {X : Type*} [TopologicalSpace X] [SecondCountableTopology X]
  [LocallyCompactSpace X] {A : Set X}

private theorem compact_sets (hi : IsIrreducible A) :
    ∃ K : ℕ → Set X, (∀ i, IsCompact (K i)) ∧ (∀ i, (A ∩ interior (K i)).Nonempty) ∧
      ∀ U : Set X, IsOpen U → (A ∩ U).Nonempty → ∀ᶠ i in atTop, K i ⊆ U := by
  classical
  obtain ⟨B, hb, _, hb'⟩ := exists_countable_basis X
  let C := {U ∈ B | (A ∩ U).Nonempty}
  have fine (U : Set X) (ho : IsOpen U) (hn : (A ∩ U).Nonempty) : ∃ V ∈ C, V ⊆ U := by
    obtain ⟨x, hx, hx'⟩ := hn
    obtain ⟨V, hv, hxv, hsub⟩ := hb'.exists_subset_of_mem_open hx' ho
    exact ⟨V, ⟨hv, x, hx, hxv⟩, hsub⟩
  obtain ⟨U, hu, -⟩ := fine univ isOpen_univ (by simpa using hi.nonempty)
  obtain ⟨u, he⟩ := (hb.mono (show C ⊆ B from fun _ h ↦ h.1)).exists_eq_range ⟨U, hu⟩
  have hmem (n) : u n ∈ C := he.symm ▸ mem_range_self n
  let V := fun n ↦ ⋂ j ∈ Finset.range (n+1), u j
  have hv (n) : IsOpen (V n) := isOpen_biInter_finset fun j _ ↦ hb'.isOpen (hmem j).1
  have ne (s : Finset ℕ) : (A ∩ ⋂ j ∈ s, u j).Nonempty := by
    induction s using Finset.induction_on with
    | empty => simpa using hi.nonempty
    | @insert n s _ ih =>
      rw [Finset.set_biInter_insert]
      exact hi.isPreirreducible _ _ (hb'.isOpen (hmem n).1)
        (isOpen_biInter_finset fun j _ ↦ hb'.isOpen (hmem j).1) (hmem n).2 ih
  have sel (n) : ∃ K : Set X, IsCompact K ∧ (A ∩ interior K).Nonempty ∧ K ⊆ V n := by
    obtain ⟨x, hx, hx'⟩ := ne (Finset.range (n+1))
    obtain ⟨K, hn, hs, hk⟩ := LocallyCompactSpace.local_compact_nhds x _ ((hv n).mem_nhds hx')
    exact ⟨K, hk, ⟨x, hx, mem_interior_iff_mem_nhds.mpr hn⟩, hs⟩
  choose K hk hn hs using sel
  refine ⟨K, hk, hn, fun W ho hw ↦ ?_⟩
  obtain ⟨T, ht, htw⟩ := fine W ho hw
  rw [he] at ht
  obtain ⟨j, rfl⟩ := ht
  filter_upwards [eventually_ge_atTop j] with n hj
  exact fun x hx ↦ htw (mem_iInter₂.mp (hs n hx) j (Finset.mem_range.mpr (Nat.lt_succ_of_le hj)))

/-- Every second-countable locally compact dcpo in its Scott topology is sober. -/
theorem soberSpace [ScottTopologySpace X] [DSpace X] : SoberSpace X where
  toT0Space := DSpace.t0
  sober {A} hi ha := by
    let : T0Space X := DSpace.t0
    obtain ⟨K, hk, hn, ht⟩ := compact_sets hi
    let L := fun n ↦ K n ∩ A
    have hl (i) : IsCompact (L i) := (hk i).inter_right ha
    let M := fun i ↦ {x ∈ L i | ∀ y ∈ L i, SpecLE y x → y = x}
    have hm (i) (x) (hx : x ∈ L i) : ∃ y ∈ M i, SpecLE y x := by
      obtain ⟨y, hy, hxy, hmin⟩ := exists_minimal_below (hl i) hx
      exact ⟨y, ⟨hy, hmin⟩, hxy⟩
    have hne (i) : (M i).Nonempty := by
      obtain ⟨x, hx, hx'⟩ := hn i
      obtain ⟨y, hy, -⟩ := hm i x ⟨interior_subset hx', hx⟩
      exact ⟨y, hy⟩
    have h0 (a) : (M 0 ∩ survivors M a).Nonempty := by
      apply survivors_nonempty M K hk hne A ha (fun _ _ h ↦ h.1.2) _ a 0
      intro i
      obtain ⟨j, hj⟩ := (ht _ isOpen_interior (hn i)).exists
      refine ⟨_, isOpen_interior, fun x hx ↦ hm i x ⟨interior_subset hx.1, hx.2⟩, j, hj, ?_⟩
      filter_upwards [ht _ isOpen_interior (hn j)] with n hnj
      exact fun _ h ↦ interior_subset (hnj h.1.1)
    obtain ⟨B, hc, _, hB⟩ := exists_countable_basis X
    obtain ⟨x, hx⟩ := hi.nonempty
    obtain ⟨U, hu, -⟩ := hB.exists_subset_of_mem_open (mem_univ x) isOpen_univ
    obtain ⟨b, rfl⟩ := hc.exists_eq_range ⟨U, hu⟩
    obtain ⟨z, hz, hs⟩ := compact_chain L M b hB hl (fun _ _ h ↦ h)
      (survivors M) (survivors_antitone M) h0 (fun i _ _ _ h β hβ ↦ extend M h β hβ (i+1))
    have hle (i j : ℕ) (hij : i ≤ j) : SpecLE (z i) (z j) := by
      induction hij with
      | refl => exact specLE_refl _
      | step h ih => exact ih.trans (hs _)
    have hd : DirectedOn SpecLE (range z) :=
      directedOn_range.mpr fun i j ↦
        ⟨max i j, hle i _ (le_max_left _ _), hle j _ (le_max_right _ _)⟩
    obtain ⟨p, hp, hp'⟩ := DSpace.exists_lub_and_mem_closure _ (range_nonempty z) hd
    have sub : range z ⊆ A := by
      rintro _ ⟨i, rfl⟩
      obtain ⟨j, -, hj⟩ := hz i
      exact hj.2
    refine ⟨p, subset_antisymm
      (closure_minimal (singleton_subset_iff.mpr (closure_minimal sub ha hp')) ha) ?_⟩
    intro y hy
    apply specLE_iff_forall_isOpen.mpr
    intro V ho hv
    obtain ⟨i, hi'⟩ := eventually_atTop.mp (ht V ho ⟨y, hy, hv⟩)
    obtain ⟨j, hij, hj⟩ := hz i
    exact specLE_iff_forall_isOpen.mp (hp.1 _ (mem_range_self i)) V ho (hi' j hij hj.1)

end TopologyByExample.SecondScott

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.SoberAndWellFiltered
section _Consolidated_019

/-!
# Sobriety, saturated sets and well-filtered spaces

These definitions were written by Antigravity (Google's AI model) and factored out by
Codex (OpenAI's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems

universe u

/-- A topological space `X` is *sober* if every nonempty irreducible closed subset is the closure
of a unique point. -/
def IsSoberSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F → IsIrreducible F → ∃! x : X, closure ({x} : Set X) = F

/-- A subset `K` of `X` is *saturated* if it equals the intersection of all open sets containing
it. -/
def IsSaturatedSet {X : Type u} [TopologicalSpace X] (K : Set X) : Prop :=
  K = ⋂₀ {U : Set X | IsOpen U ∧ K ⊆ U}

/-- A topological space `X` is *well-filtered* if whenever a downward-directed family of compact
saturated sets has intersection inside an open set `U`, some member already lies inside `U`. -/
def IsWellFilteredSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (ℱ : Set (Set X)) (U : Set X), ℱ.Nonempty → IsOpen U →
    (∀ K ∈ ℱ, IsCompact K ∧ IsSaturatedSet K) →
    (∀ K₁ ∈ ℱ, ∀ K₂ ∈ ℱ, ∃ K₃ ∈ ℱ, K₃ ⊆ K₁ ∩ K₂) →
    ⋂₀ ℱ ⊆ U → ∃ K ∈ ℱ, K ⊆ U

end TopologyByExample.OpenProblems

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.ScottBoolBridge
section _Consolidated_020

/-!
# The catalogue's sobriety agrees with the library's

The open-problem catalogue states sobriety as the predicate `IsSoberSpace` (every irreducible
closed set is the closure of exactly one point), while the domain theory part of the library
has the class `TopologyByExample.SoberSpace` (quasi-sober and `T₀`). They are the same notion
(`isSoberSpace_iff_soberSpace`), so the non-sobriety results of `ScottBool.Real` can be read in
terms of the class.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.ScottBool

/-- The catalogue predicate `IsSoberSpace` is the library class `SoberSpace`. -/
theorem isSoberSpace_iff_soberSpace {X : Type*} [TopologicalSpace X] :
    OpenProblems.IsSoberSpace X ↔ TopologyByExample.SoberSpace X := by
  constructor
  · intro h
    have hT0 : T0Space X := (t0Space_iff_inseparable X).2 fun x y hxy ↦
      (h _ isClosed_closure isIrreducible_singleton.closure).unique
        (inseparable_iff_closure_eq.1 hxy) rfl
    have hQ : QuasiSober X := ⟨fun hS hC ↦ (h _ hC hS).exists⟩
    exact { toQuasiSober := hQ, toT0Space := hT0 }
  · intro h F hF hirr
    obtain ⟨x, hx⟩ := QuasiSober.sober hirr hF
    exact ⟨x, hx, fun y hy ↦ (inseparable_iff_closure_eq.2 (hy.trans hx.symm)).eq⟩

end TopologyByExample.OpenProblems.Solutions.ScottBool

end

end _Consolidated_020

-- Source: TopologyByExample.Theorems.ScottDefinitions
section _Consolidated_021

/-!
# Scott topologies and co-sobriety

These definitions were written by Antigravity (Google's AI model) and factored out by
Codex (OpenAI's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.SpmAndArxivSurveys

universe u

/-- Specialization preorder `x ≤_τ y` in a topological space (`x ∈ closure {y}`). -/
abbrev SpecLe {X : Type u} [TopologicalSpace X] (x y : X) : Prop :=
  x ∈ closure ({y} : Set X)

/-- A poset `P` is a *dcpo* if every nonempty directed subset has a least upper bound. -/
abbrev IsDCPO (P : Type u) [PartialOrder P] : Prop :=
  ∀ D : Set P, D.Nonempty → DirectedOn (· ≤ ·) D → ∃ s : P, IsLUB D s

/-- A subset `U` of a poset `P` is *Scott open*. -/
abbrev IsScottOpen {P : Type u} [PartialOrder P] (U : Set P) : Prop :=
  (∀ x ∈ U, ∀ y : P, x ≤ y → y ∈ U) ∧
  ∀ D : Set P, D.Nonempty → DirectedOn (· ≤ ·) D → ∀ s : P, IsLUB D s → s ∈ U → (D ∩ U).Nonempty

/-- A topology `t` on a poset `P` is its *Scott topology* `ΣP`. -/
abbrev IsScottTopology {P : Type u} [PartialOrder P] (t : TopologicalSpace P) : Prop :=
  ∀ U : Set P, @IsOpen P t U ↔ IsScottOpen U

/-- A `T₀` space `X` is *co-sober* if every `k`-irreducible nonempty compact saturated set is
the upper set `↑x` of a unique point `x ∈ X`. -/
abbrev IsCoSoberSpace (X : Type u) [TopologicalSpace X] : Prop :=
  T0Space X ∧ ∀ K : Set X, K.Nonempty → IsCompact K → IsSaturatedSet K →
    (∀ K₁ K₂ : Set X, K₁.Nonempty → IsCompact K₁ → IsSaturatedSet K₁ →
      K₂.Nonempty → IsCompact K₂ → IsSaturatedSet K₂ → K = K₁ ∪ K₂ → K = K₁ ∨ K = K₂) →
    ∃! x : X, K = {y : X | SpecLe x y}

end TopologyByExample.OpenProblems.SpmAndArxivSurveys

end

end _Consolidated_021

-- Source: TopologyByExample.Theorems.ScottBridge
section _Consolidated_022

/-!
# The Scott topology of a poset as a Scott space of its specialisation order

The catalogue states the Scott topology of a poset as the predicate `IsScottTopology t`, while the
domain theory part of the library has the class `ScottTopologySpace` (the open sets are the
Scott-open sets of the specialisation preorder). For the Scott topology of a poset:

* `ScottBridge.specLE_iff_le`: the specialisation order is the given order;
* `ScottBridge.t0Space`: the topology is `T₀`;
* `ScottBridge.scottTopologySpace`: the space is a `ScottTopologySpace`.

These are routine facts, proved here directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.ScottBridge

open TopologyByExample TopologyByExample.OpenProblems SpmAndArxivSurveys

section Poset

variable {P : Type*} [PartialOrder P] [t : TopologicalSpace P]

/-- For the Scott topology of a poset, the specialisation order is the given order. -/
theorem specLE_iff_le (h : IsScottTopology t) {x y : P} : SpecLE x y ↔ x ≤ y := by
  constructor
  · intro hxy
    by_contra hn
    have hopen : IsOpen {z : P | ¬z ≤ y} := by
      refine (h _).2 ⟨fun a ha b hab hb ↦ ha (hab.trans hb), ?_⟩
      intro D _ _ s hs hsU
      by_contra hD
      refine hsU (hs.2 fun d hd ↦ ?_)
      by_contra hdy
      exact hD ⟨d, hd, hdy⟩
    exact specLE_iff_forall_isOpen.1 hxy _ hopen hn le_rfl
  · intro hxy
    exact specLE_iff_forall_isOpen.2 fun U hU hx ↦ ((h U).1 hU).1 x hx y hxy

/-- The Scott topology of a poset is `T₀`. -/
theorem t0Space (h : IsScottTopology t) : T0Space P :=
  ⟨fun x y hxy ↦ by
    rw [inseparable_iff_specializes_and] at hxy
    exact le_antisymm ((specLE_iff_le h).1 (specLE_iff_specializes.2 hxy.2))
      ((specLE_iff_le h).1 (specLE_iff_specializes.2 hxy.1))⟩

/-- For the Scott topology of a poset, `SpecLE`-directed sets are the directed sets. -/
theorem directedOn_specLE_iff (h : IsScottTopology t) {D : Set P} :
    DirectedOn SpecLE D ↔ DirectedOn (· ≤ ·) D := by
  simp only [DirectedOn, specLE_iff_le h]

/-- For the Scott topology of a poset, `SpecLE`-least upper bounds are least upper bounds. -/
theorem isSpecLUB_iff (h : IsScottTopology t) {D : Set P} {s : P} :
    IsSpecLUB D s ↔ IsLUB D s := by
  simp only [IsSpecLUB, specLE_iff_le h]
  exact Iff.rfl

/-- A poset with its Scott topology carries the Scott topology of its specialisation order. -/
theorem scottTopologySpace (h : IsScottTopology t) : ScottTopologySpace P where
  isOpen_iff_isScottOpenSpec U := by
    rw [h U, IsScottOpenSpec, isSaturated_iff_forall_specLE]
    simp only [directedOn_specLE_iff h, isSpecLUB_iff h, specLE_iff_le h]

end Poset

end TopologyByExample.OpenProblems.Solutions.ScottBridge

end

end _Consolidated_022

-- Source: TopologyByExample.Theorems.WellFilteredBridge
section _Consolidated_023

/-!
# The catalogue's well-filteredness agrees with the library's

The open-problem catalogue states well-filteredness as the predicate `IsWellFilteredSpace`
(with saturation `IsSaturatedSet`, filteredness written as `K₃ ⊆ K₁ ∩ K₂`), while the domain
theory part of the library has the class `TopologyByExample.WellFilteredSpace` (with
`TopologyByExample.IsSaturated` and `DirectedOn (· ⊇ ·)`). They are the same notion
(`isWellFilteredSpace_iff_wellFilteredSpace`), so `isWellFilteredSpace_prod` can be read in
terms of the class.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1852

/-- The catalogue predicate `IsWellFilteredSpace` is the library class `WellFilteredSpace`. -/
theorem isWellFilteredSpace_iff_wellFilteredSpace {X : Type*} [TopologicalSpace X] :
    OpenProblems.IsWellFilteredSpace X ↔ TopologyByExample.WellFilteredSpace X := by
  have hsat (K : Set X) : OpenProblems.IsSaturatedSet K ↔ TopologyByExample.IsSaturated K :=
    eq_comm
  constructor
  · refine fun h ↦ ⟨fun 𝒦 hne hdir h𝒦 U hU hsub ↦ h 𝒦 U hne hU
      (fun K hK ↦ ⟨(h𝒦 K hK).1, (hsat K).2 (h𝒦 K hK).2⟩) (fun K₁ h₁ K₂ h₂ ↦ ?_) hsub⟩
    obtain ⟨K₃, h₃, h13, h23⟩ := hdir K₁ h₁ K₂ h₂
    exact ⟨K₃, h₃, subset_inter h13 h23⟩
  · intro h 𝒦 U hne hU h𝒦 hfilt hsub
    refine h.exists_subset_of_sInter_subset 𝒦 hne (fun K₁ h₁ K₂ h₂ ↦ ?_)
      (fun K hK ↦ ⟨(h𝒦 K hK).1, (hsat K).1 (h𝒦 K hK).2⟩) U hU hsub
    obtain ⟨K₃, h₃, hs⟩ := hfilt K₁ h₁ K₂ h₂
    exact ⟨K₃, h₃, hs.trans inter_subset_left, hs.trans inter_subset_right⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1852

end

end _Consolidated_023

-- Source: TopologyByExample.Theorems.WellFilteredKC
section _Consolidated_024

/-!
# No first-countable well-filtered coherent $T_1$ space fails to be KC

The statement asks for a first-countable $T_1$ space that is well-filtered and coherent but not a
KC-space. No such space exists. If a compact set $K$ were not closed, first countability would give
a sequence $u_n$ in $K$ converging to a point $x$ outside $K$; by $T_1$ each point other than $x$
occurs only finitely often in the sequence. Each tail $\{u_n : n \ge N\}$ is the intersection of $K$
with the compact set formed by the tail and its limit, hence compact by coherence (all sets are
saturated in a $T_1$ space). These tails form a filtered family of compact saturated sets with empty
intersection, so well-filteredness would make one of them empty, which is absurd. A short argument;
not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5145

open TopologyByExample TopologyByExample.OpenProblems
open Set Filter Topology

private theorem isSaturated_of_t1Space {X : Type*} [TopologicalSpace X] [T1Space X] (S : Set X) :
    IsSaturated S :=
  isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ by
    have hEq : a = b := by simpa [SpecLE] using hab
    exact hEq ▸ ha

/-- A first-countable well-filtered coherent $T_1$ space is a KC-space: every compact subset is
closed. -/
theorem kcSpace_of_t1_wellFiltered_coherent_firstCountable {X : Type*} [TopologicalSpace X]
    [T1Space X] [WellFilteredSpace X] [CoherentSpace X] [FirstCountableTopology X] :
    KCSpace X := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hcl
  rw [← closure_subset_iff_isClosed] at hcl
  obtain ⟨x, hxcl, hxK⟩ := Set.not_subset.1 hcl
  obtain ⟨u, huK, hux⟩ := mem_closure_iff_seq_limit.1 hxcl
  have hev : ∀ c, c ≠ x → ∀ᶠ n in atTop, u n ≠ c := fun c hc ↦
    hux (isOpen_compl_singleton.mem_nhds hc.symm)
  let L : ℕ → Set X := fun N ↦ u '' Ici N
  have hLc : ∀ N, IsCompact (L N) := by
    intro N
    have h1 : Tendsto (fun n ↦ u (n + N)) atTop (𝓝 x) := hux.comp (tendsto_add_atTop_nat N)
    have h3 : L N = K ∩ insert x (range fun n ↦ u (n + N)) := by
      ext y
      constructor
      · rintro ⟨n, hn, rfl⟩
        exact ⟨huK n, Or.inr ⟨n - N, by simp [Nat.sub_add_cancel (mem_Ici.1 hn)]⟩⟩
      · rintro ⟨hyK, rfl | ⟨n, rfl⟩⟩
        · exact absurd hyK hxK
        · exact ⟨n + N, mem_Ici.2 (Nat.le_add_left _ _), rfl⟩
    rw [h3]
    exact CoherentSpace.isCompact_inter _ _ hK (isSaturated_of_t1Space _)
      h1.isCompact_insert_range (isSaturated_of_t1Space _)
  have hdir : DirectedOn (· ⊇ ·) (range L) := by
    rintro _ ⟨M, rfl⟩ _ ⟨N, rfl⟩
    exact ⟨L (max M N), ⟨_, rfl⟩, image_mono (Ici_subset_Ici.2 (le_max_left M N)),
      image_mono (Ici_subset_Ici.2 (le_max_right M N))⟩
  have hinter : ⋂₀ range L ⊆ ∅ := by
    intro y hy
    simp only [mem_sInter, mem_range, forall_exists_index, forall_apply_eq_imp_iff] at hy
    have hyx : y ≠ x := by
      obtain ⟨n, -, hn⟩ := hy 0
      exact fun h ↦ hxK (h ▸ hn ▸ huK n)
    obtain ⟨N, hN⟩ := (hev y hyx).exists_forall_of_atTop
    obtain ⟨n, hn, hny⟩ := hy N
    exact hN n hn hny
  obtain ⟨K', hK'mem, hK'⟩ := WellFilteredSpace.exists_subset_of_sInter_subset (range L)
    (range_nonempty L) hdir (by rintro _ ⟨N, rfl⟩; exact ⟨hLc N, isSaturated_of_t1Space _⟩)
    ∅ isOpen_empty hinter
  obtain ⟨N, rfl⟩ := hK'mem
  exact hK' ⟨N, mem_Ici.2 le_rfl, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5145

end

end _Consolidated_024
