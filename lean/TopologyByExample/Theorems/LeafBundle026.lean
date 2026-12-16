/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Analysis.LocallyConvex.BalancedCoreHull
public import Mathlib.Data.Set.Card.Arithmetic
import Mathlib.Order.Sigma
public import Mathlib.SetTheory.Cardinal.Finsupp
public import Mathlib.SetTheory.Cardinal.Order
public import Mathlib.Topology.Algebra.Module.FiniteDimension
public import Mathlib.Topology.Order.ProjIcc
public import Mathlib.Topology.Spectral.Basic
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Theorems.AlexandrovDSpaceScattered
public import TopologyByExample.Theorems.CoherentTotallyDisconnected
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CountablyMetacompactProducts
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.Developments
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SparseTwin031
import all TopologyByExample.Theorems.SparseTwin031
public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.TriageBatch2Theorems
import all TopologyByExample.Theorems.TriageBatch2Theorems
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# `TopologyByExample.Theorems.LeafBundle026`

Sparse DAG bundle of 13 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.PiAlexandrov
section _Consolidated_001

/-!
# Local finiteness and chain conditions on open sets

Artinian spaces supply minimal open sets meeting a given subspace. In a quasi-sober
Noetherian Alexandrov space one can remove the indistinguishability class of a generic
point and use induction on closed subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Each nonempty subspace meets a finite open scattered subspace. -/
theorem LocallyFiniteSpace.scattered [LocallyFiniteSpace X] [T0Space X] : ScatteredSpace X := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs ↦ ?_
  obtain ⟨x, hx⟩ := hs
  obtain ⟨K, hk, hf⟩ := LocallyFiniteSpace.out x
  have : Finite (interior K) := hf.subset interior_subset
  exact ScatteredSpace.exists_isolated_of_isOpenEmbedding isOpen_interior.isOpenEmbedding_subtypeVal
    ⟨x, hx, ⟨⟨x, mem_interior_iff_mem_nhds.mpr hk⟩, rfl⟩⟩

/-- The singleton network is locally finite. -/
theorem LocallyFiniteSpace.network [LocallyFiniteSpace X] : SigmaLocallyFiniteNetwork X := by
  let B := range (fun x : X ↦ ({x} : Set X))
  refine ⟨fun _ ↦ B, fun x U _ hx ↦
    ⟨{x}, mem_iUnion.mpr ⟨0, mem_range_self x⟩, rfl, singleton_subset_iff.mpr hx⟩, ?_⟩
  intro n x
  obtain ⟨K, hk, hf⟩ := LocallyFiniteSpace.out x
  refine ⟨K, hk, ((hf.image (fun x ↦ ({x} : Set X))).preimage
    Subtype.val_injective.injOn).subset ?_⟩
  rintro ⟨_, y, rfl⟩ ⟨z, rfl, hz⟩
  exact mem_image_of_mem _ hz

/-- A minimal open set meeting an irreducible set meets it only in generic points. -/
theorem ArtinianSpace.quasiSober [h : ArtinianSpace X] : QuasiSober X where
  sober {S} hs hc := by
    obtain ⟨U, ⟨x, hxs, hx⟩, hm⟩ := h.exists_minimal {U : Opens X | (S ∩ (U : Set X)).Nonempty}
      ⟨⊤, hs.1.mono (subset_inter subset_rfl (subset_univ _))⟩
    refine ⟨x, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hxs) hc) ?_⟩
    intro y hy
    refine mem_closure_iff.mpr fun V hv hyv ↦ ?_
    have hi := hs.2 _ _ U.isOpen hv ⟨x, hxs, hx⟩ ⟨y, hy, hyv⟩
    have hle : U ≤ U ⊓ ⟨V, hv⟩ := hm hi inf_le_left
    exact ⟨x, (hle hx).2, rfl⟩

/-- The complement of a dispersion point is a finite dense set in itself. -/
theorem ArtinianSpace.finite_of_dispersion [ArtinianSpace X] [HasDispersionPoint X] : Finite X := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  let S := ({p}ᶜ : Set X)
  have : TotallyDisconnectedSpace S := totallyDisconnectedSpace_subtype_iff.mpr hp
  have : T1Space S := CoherentTotallyDisconnected.t1Space_of_totallyDisconnectedSpace
  obtain ⟨F, hf, hfin, hd⟩ := ArtinianSpace.finite_dense S
  have hs : S ⊆ F := by
    intro y hy
    have hy' : (⟨y, hy⟩ : S) ∈ closure (Subtype.val ⁻¹' F : Set S) := by
      apply closure_subtype.mpr
      rw [image_preimage_eq_of_subset (by simpa using hf : F ⊆ range (Subtype.val : S → X))]
      exact hd hy
    rw [(hfin.preimage Subtype.val_injective.injOn).isClosed.closure_eq] at hy'
    exact hy'
  apply finite_univ_iff.mp
  exact (hfin.insert p).subset (by unfold S at hs; grind)

/-- Sober Alexandrov spaces are scattered by maximality in the specialisation order. -/
theorem scattered_of_sober_alexandrov [SoberSpace X] [AlexandrovDiscrete X] :
    ScatteredSpace X := by
  have : WellFilteredSpace X := wellFilteredSpace_of_soberSpace
  have : DSpace X := dSpace_of_wellFilteredSpace
  exact AlexandrovDSpace.scatteredSpace_of_alexandrov_dSpace

private theorem finite_classes [QuasiSober X] [AlexandrovDiscrete X] [NoetherianSpace X]
    (s : Closeds X) : (SeparationQuotient.mk '' (s : Set X)).Finite := by
  apply wellFounded_lt.induction s
  intro t ih
  by_cases hn : (t : Set X).Nonempty
  · by_cases hir : IsPreirreducible (t : Set X)
    · obtain ⟨x, hx⟩ := QuasiSober.sober ⟨hn, hir⟩ t.isClosed
      let d : Closeds X := ⟨(t : Set X) \ nhdsKer {x}, t.isClosed.sdiff isOpen_nhdsKer⟩
      have hlt : d < t := lt_of_le_not_ge sdiff_subset fun h ↦
        (show x ∈ (d : Set X) from h hx.mem).2 (subset_nhdsKer rfl)
      refine ((ih d hlt).insert (SeparationQuotient.mk x)).subset ?_
      rintro _ ⟨y, hy, rfl⟩
      by_cases h : y ∈ nhdsKer {x}
      · exact .inl (SeparationQuotient.mk_eq_mk.mpr
          ((mem_nhdsKer_singleton.mp h).antisymm ((isGenericPoint_iff_specializes.mp hx y).mpr hy)))
      exact .inr (mem_image_of_mem _ (show y ∈ (d : Set X) from ⟨hy, h⟩))
    · simp only [isPreirreducible_iff_isClosed_union_isClosed, not_forall, not_or] at hir
      obtain ⟨a, b, ha, hb, hc, hna, hnb⟩ := hir
      have h₁ := ih (t ⊓ ⟨a, ha⟩) (inf_lt_left.mpr hna)
      have h₂ := ih (t ⊓ ⟨b, hb⟩) (inf_lt_left.mpr hnb)
      refine (h₁.union h₂).subset ?_
      rintro _ ⟨x, hx, rfl⟩
      exact (hc hx).imp (fun h ↦ ⟨x, ⟨hx, h⟩, rfl⟩) (fun h ↦ ⟨x, ⟨hx, h⟩, rfl⟩)
  · rw [not_nonempty_iff_eq_empty.mp hn, image_empty]
    exact finite_empty

/-- Noetherian induction gives only finitely many distinguishable points and hence opens. -/
theorem finite_opens_of_quasiSober_alexandrov_noetherian [QuasiSober X] [AlexandrovDiscrete X]
    [NoetherianSpace X] : Finite (Opens X) := by
  have h : (Set.univ : Set (SeparationQuotient X)).Finite := by
    simpa [SeparationQuotient.surjective_mk.range_eq] using finite_classes (⊤ : Closeds X)
  have : Finite (SeparationQuotient X) := finite_univ_iff.mp h
  apply Finite.of_injective (fun U : Opens X ↦ SeparationQuotient.mk '' (U : Set X))
  intro U V he
  ext x
  change SeparationQuotient.mk '' (U : Set X) = SeparationQuotient.mk '' (V : Set X) at he
  constructor
  · intro hx
    obtain ⟨y, hy, hyx⟩ :=
      he ▸ (mem_image_of_mem SeparationQuotient.mk (show x ∈ (U : Set X) from hx))
    exact ((SeparationQuotient.mk_eq_mk.mp hyx).mem_open_iff V.isOpen).mp hy
  · intro hx
    obtain ⟨y, hy, hyx⟩ :=
      he.symm ▸ (mem_image_of_mem SeparationQuotient.mk (show x ∈ (V : Set X) from hx))
    exact ((SeparationQuotient.mk_eq_mk.mp hyx).mem_open_iff U.isOpen).mp hy

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.PiDevelopments
section _Consolidated_002

/-!
# Developments and discrete closed refinements

Refining each level of a development by countably many discrete closed families gives
a network. For an arbitrary cover, removing the other closed cells from each open set
makes the refinement unique at points of a cell.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Develop

variable {X : Type*} [TopologicalSpace X]

/-- The symmetry of the stars forces symmetry of specialization. -/
theorem r0 [Developable X] : R0Space X := by
  obtain ⟨B, hs, hb⟩ := stars (X := X)
  refine ⟨⟨fun x y h ↦ ?_⟩⟩
  apply specializes_iff_forall_open.mpr
  intro U ho hx
  obtain ⟨n, -, hn⟩ := (hb x).mem_iff.mp (ho.mem_nhds hx)
  have hy := hs n y x (mem_of_mem_nhds (h ((hb y).mem_of_mem (i := n) trivial)))
  exact hn hy

/-- Squares of the members at a level cover the diagonal. -/
theorem diagonal [Developable X] [T0Space X] : IsGδ (Set.diagonal X) := by
  let : R0Space X := r0
  obtain ⟨V, ho, hb⟩ := Developable.out (X := X)
  have eq : Set.diagonal X = ⋂ n, ⋃ y, V n y ×ˢ V n y := by
    ext ⟨x, z⟩
    constructor
    · rintro (rfl : x = z)
      exact mem_iInter.mpr fun n ↦ mem_iUnion.mpr ⟨x, (ho n x).2, (ho n x).2⟩
    · intro h
      by_contra hx
      obtain ⟨n, hn⟩ := hb x {z}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds hx)
      obtain ⟨y, hy, hz⟩ := mem_iUnion.mp (mem_iInter.mp h n)
      exact hn y hy hz rfl
  rw [eq]
  exact IsGδ.iInter_of_isOpen fun n ↦ isOpen_iUnion fun y ↦ (ho n y).1.prod (ho n y).1

/-- Pass from the neighbourhood assignment to its range at each level. -/
theorem exists_development [Developable X] : Nonempty (Development X) := by
  obtain ⟨V, ho, hb⟩ := Developable.out (X := X)
  refine ⟨⟨fun n ↦ range (V n), ?_, ?_, ?_⟩⟩
  · rintro n _ ⟨x, rfl⟩
    exact (ho n x).1
  · exact fun n ↦ eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self x, (ho n x).2⟩
  · intro x U hU hx
    obtain ⟨n, hn⟩ := hb x U (hU.mem_nhds hx)
    refine ⟨n, ?_⟩
    rintro _ ⟨y, rfl⟩
    exact hn y

/-- Delete all cells except the one assigned to an open set. -/
theorem subparacompact [Developable X] : SubparacompactSpace X := by
  obtain ⟨D⟩ := exists_development (X := X)
  constructor
  intro U ho hc
  obtain ⟨F, hf, hd, hs, he⟩ := D.exists_discrete_closed_refinement
    (fun i : U ↦ i.val) (fun i ↦ ho _ i.property) (fun x ↦ by
      obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hc ▸ mem_univ x : x ∈ ⋃₀ U)
      exact ⟨⟨u, hu⟩, hx⟩)
  let W (n : ℕ) (i : U) := i.val \ ⋃ j ∈ ({i}ᶜ : Set U), F n j
  have unique {n x i} (hx : x ∈ F n i) {j} (hj : x ∈ W n j) : i = j := by
    by_contra hij
    exact hj.2 (mem_iUnion₂.mpr ⟨i, hij, hx⟩)
  refine ⟨fun n ↦ range (W n), fun n ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact (ho _ i.property).sdiff ((hd n).isClosed_biUnion (hf n) _)
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases h : ∃ i, x ∈ F n i
    · obtain ⟨i, hi⟩ := h
      refine mem_sUnion.mpr ⟨_, mem_range_self i, hs n i hi, ?_⟩
      intro hx
      obtain ⟨j, hj, h'⟩ := mem_iUnion₂.mp hx
      exact disjoint_left.mp ((hd n).pairwiseDisjoint hj) h' hi
    · obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hc ▸ mem_univ x : x ∈ ⋃₀ U)
      refine mem_sUnion.mpr ⟨_, mem_range_self (⟨u, hu⟩ : U), hx, ?_⟩
      intro hy
      obtain ⟨j, -, hj⟩ := mem_iUnion₂.mp hy
      exact h ⟨j, hj⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨_, i.property, sdiff_subset⟩
  · intro x
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp (he ▸ mem_univ x : x ∈ ⋃ n, ⋃ i, F n i)
    refine ⟨n, ?_⟩
    rintro _ ⟨⟨j, rfl⟩, hj⟩ _ ⟨⟨k, rfl⟩, hk⟩
    exact congrArg (W n) ((unique hi hj).symm.trans (unique hi hk))

/-- Refine each level by discrete families and enumerate all the resulting layers. -/
theorem network [Developable X] : SigmaLocallyFiniteNetwork X := by
  obtain ⟨D⟩ := exists_development (X := X)
  have step (n : ℕ) := D.exists_discrete_closed_refinement
    (fun i : D.cover n ↦ i.val) (fun i ↦ D.isOpen n _ i.property) (fun x ↦ by
      obtain ⟨u, hu, hx⟩ := D.exists_mem n x
      exact ⟨⟨u, hu⟩, hx⟩)
  choose F _ hd hs he using step
  obtain ⟨e, surj⟩ := exists_surjective_nat (ℕ × ℕ)
  refine ⟨fun k ↦ range (F (e k).1 (e k).2), ?_, ?_⟩
  · intro x U ho hx
    obtain ⟨n, hn⟩ := D.refines x U ho hx
    obtain ⟨m, i, hi⟩ := mem_iUnion₂.mp (he n ▸ mem_univ x : x ∈ ⋃ m, ⋃ i, F n m i)
    obtain ⟨k, hk⟩ := surj (n, m)
    refine ⟨_, mem_iUnion.mpr ⟨k, ?_⟩, hi, (hs n m i).trans
      (hn _ i.property (hs n m i hi))⟩
    rw [hk]
    exact mem_range_self i
  · intro k
    let f := F (e k).1 (e k).2
    choose g hg using fun b : range f ↦ b.property
    have inj : Function.Injective g := fun a b h ↦ Subtype.ext
      ((hg a).symm.trans ((congrArg f h).trans (hg b)))
    have eq : (fun b : range f ↦ b.val) = f ∘ g := funext fun b ↦ (hg b).symm
    rw [eq]
    exact ((hd _ _).comp_injective inj).locallyFinite

/-- Countable subcovers of the levels of a development give a countable base. -/
theorem second_countable [LindelofSpace X] [Developable X] : SecondCountableTopology X := by
  obtain ⟨D⟩ := exists_development (X := X)
  have step (n : ℕ) : ∃ B ⊆ D.cover n, B.Countable ∧ univ ⊆ ⋃ U ∈ B, U := by
    apply isLindelof_univ.elim_countable_subcover_image (c := id) (D.isOpen n)
    intro x _
    obtain ⟨U, hU, hx⟩ := D.exists_mem n x
    exact mem_iUnion₂.mpr ⟨U, hU, hx⟩
  choose B hs hc hu using step
  suffices h : IsTopologicalBasis (⋃ n, B n) from h.secondCountableTopology (countable_iUnion hc)
  refine isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ ?_) fun x U hx ho ↦ ?_
  · obtain ⟨n, hn⟩ := mem_iUnion.mp hU
    exact D.isOpen n U (hs n hn)
  · obtain ⟨n, hn⟩ := D.refines x U ho hx
    obtain ⟨V, hv, hxv⟩ := mem_iUnion₂.mp (hu n (mem_univ x))
    exact ⟨V, mem_iUnion.mpr ⟨n, hv⟩, hxv, hn V (hs n hv) hxv⟩

end TopologyByExample.Develop

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.PiDoors
section _Consolidated_003

/-!
# Door spaces and spaces with one nonisolated point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A nonisolated singleton is closed, so ultraconnectedness makes it unique. -/
theorem DoorSpace.almostDiscrete_of_ultraconnected [DoorSpace X] [UltraconnectedSpace X]
    (h : ¬Subsingleton X) : AlmostDiscreteSpace X := by
  have key (x y : X) (hx : IsClosed ({x} : Set X)) (hy : IsClosed ({y} : Set X)) : x = y := by
    obtain ⟨z, hz, hz'⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x y
    rw [hx.closure_eq] at hz
    rw [hy.closure_eq] at hz'
    exact (mem_singleton_iff.mp hz).symm.trans (mem_singleton_iff.mp hz')
  have hn : ¬DiscreteTopology X := fun hd ↦
    h ⟨fun x y ↦ key x y isClosed_singleton isClosed_singleton⟩
  rw [discreteTopology_iff_isOpen_singleton, not_forall] at hn
  obtain ⟨p, hp⟩ := hn
  exact ⟨p, hp, fun x hx ↦ (out _).resolve_right fun hc ↦
    hx (key x p hc ((out _).resolve_left hp))⟩

namespace AlmostDiscreteSpace

variable [AlmostDiscreteSpace X]

/-- Retain one member of the cover and add singletons outside it. -/
theorem ultraparacompact : UltraparacompactSpace X := by
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  constructor
  intro U ho hc
  obtain ⟨u, hu, hp⟩ := Refinements.member hc p
  let V := insert u ((fun x ↦ ({x} : Set X)) '' uᶜ)
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ (rfl | ⟨x, hx, rfl⟩)
    · exact ho _ hu
    · exact hi x (fun h ↦ hx (h.symm ▸ hp))
  · refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ?_
    by_cases hx : x ∈ u
    · exact ⟨u, Or.inl rfl, hx⟩
    · exact ⟨{x}, Or.inr ⟨x, hx, rfl⟩, rfl⟩
  · rintro _ (rfl | ⟨x, -, rfl⟩)
    · exact ⟨_, hu, subset_rfl⟩
    · obtain ⟨v, hv, hx⟩ := Refinements.member hc x
      exact ⟨v, hv, singleton_subset_iff.mpr hx⟩
  · rintro x _ ⟨rfl | ⟨a, ha, rfl⟩, hx⟩ _ ⟨rfl | ⟨b, hb, rfl⟩, hy⟩
    · rfl
    · exact (hb ((mem_singleton_iff.mp hy) ▸ hx)).elim
    · exact (ha ((mem_singleton_iff.mp hx) ▸ hy)).elim
    · rw [← mem_singleton_iff.mp hx, ← mem_singleton_iff.mp hy]

/-- Only the nonisolated point needs to be removed. -/
theorem dispersion [PreconnectedSpace X] : HasDispersionPoint X := by
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  refine ⟨p, fun t ht hc ↦ hc.isDiscrete_iff_subsingleton.mp ?_⟩
  exact isDiscrete_iff_forall_mem_exists_isOpen.mpr fun y hy ↦
    ⟨{y}, hi y (ht hy), inter_eq_self_of_subset_left (singleton_subset_iff.mpr hy)⟩

/-- Failure of regular openness of an isolated singleton gives a finite neighbourhood. -/
theorem locallyFinite_of_not_semiregular (h : ¬SemiregularSpace X) : LocallyFiniteSpace X := by
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  constructor
  intro x
  by_cases hx : x = p
  · subst x
    by_contra hn
    refine h ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun y U hy ho ↦ ?_⟩
    · rw [← show interior (closure s) = s from hs]
      exact isOpen_interior
    by_cases he : y = p
    · subst y
      have hc := isOpen_compl_iff.mp (isOpen_of_forall_ne_isOpen_singleton hi
        (not_not.mpr hy : p ∉ Uᶜ))
      exact ⟨U, by change interior (closure U) = U; rw [hc.closure_eq, ho.interior_eq],
        hy, subset_rfl⟩
    refine ⟨{y}, ?_, rfl, singleton_subset_iff.mpr hy⟩
    change interior (closure {y}) = {y}
    have hs : closure {y} ⊆ insert p ({y} : Set X) := by
      intro z hz
      by_cases hz' : z = p
      · exact Or.inl hz'
      exact Or.inr ((specializes_iff_mem_closure.mpr hz).mem_open (hi z hz') rfl).symm
    refine Subset.antisymm (fun z hz ↦ ?_) (interior_maximal subset_closure (hi y he))
    exact (hs (interior_subset hz)).resolve_left fun heq ↦
      hn ⟨_, mem_interior_iff_mem_nhds.mp (heq ▸ hz),
        ((finite_singleton y).insert p).subset hs⟩
  exact ⟨{x}, (hi x hx).mem_nhds rfl, finite_singleton _⟩

/-- Shrink precisely the neighbourhoods of isolated points to singletons. -/
theorem monotonicallyNormal [T1Space X] : MonotonicallyNormalSpace X := by
  classical
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  refine ⟨fun x U ↦ if x = p then U else {x}, ?_, ?_⟩
  · intro x U ho hx
    dsimp only
    split
    · exact ⟨ho, hx⟩
    · exact ⟨hi x ‹_›, rfl⟩
  · rintro x U _ hx y V _ hy ⟨z, hz, hz'⟩
    dsimp only at hz hz'
    split at hz <;> split at hz' <;> grind

/-- The isolated terms of a nontrivial convergent sequence supply the local π-base. -/
theorem piCharacter (h : ¬SequentiallyDiscreteSpace X) : CountablePiCharacter X := by
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  have hn : ¬∀ u : ℕ → X, ∀ y, Tendsto u atTop (𝓝 y) → ∀ᶠ n in atTop, u n = y :=
    fun hh ↦ h ⟨hh⟩
  push Not at hn
  obtain ⟨u, y, hu, hy⟩ := hn
  have he : y = p := by
    by_contra hne
    exact hy ((hu.eventually ((hi y hne).mem_nhds rfl)).mono fun _ e h ↦ h e)
  subst y
  constructor
  intro x
  by_cases hx : x = p
  · subst x
    refine ⟨_, ⟨?_, ?_⟩, (countable_range u).mono (sdiff_subset (t := {p}))
      |>.image (fun z ↦ ({z} : Set X))⟩
    · rintro _ ⟨z, ⟨-, hz⟩, rfl⟩
      exact ⟨hi z hz, singleton_nonempty _⟩
    · intro U ho hp
      obtain ⟨n, hn, hn'⟩ := (hy.and_eventually (hu.eventually (ho.mem_nhds hp))).exists
      exact ⟨{u n}, ⟨u n, ⟨mem_range_self _, hn⟩, rfl⟩, singleton_subset_iff.mpr hn'⟩
  exact ⟨{{x}}, ⟨by rintro _ rfl; exact ⟨hi x hx, singleton_nonempty _⟩,
    fun _ _ hU ↦ ⟨_, rfl, singleton_subset_iff.mpr hU⟩⟩, countable_singleton _⟩

end AlmostDiscreteSpace

namespace DoorSpace

private theorem disjoint_nonclosed {K S : Set X} (hc : IsCompact K) (hs : S ⊆ K)
    (hi : S.Infinite) :
    ∃ A B : Set X, A ⊆ S ∧ B ⊆ S ∧ Disjoint A B ∧ ¬IsClosed A ∧ ¬IsClosed B := by
  have key (T : Set X) (ht : T ⊆ S) (hit : T.Infinite) : ∃ A ⊆ T, ¬IsClosed A := by
    by_contra! h
    exact hit ((hc.of_isClosed_subset (h T subset_rfl) (ht.trans hs)).finite
      (isDiscrete_iff_forall_mem_exists_isClosed.mpr fun U hu ↦
        ⟨U, h U hu, inter_eq_self_of_subset_left hu⟩))
  obtain ⟨T, W, he, hd, hcard⟩ := hi.exists_union_disjoint_cardinal_eq_of_infinite
  have hiff : T.Infinite ↔ W.Infinite := by
    rw [← Cardinal.aleph0_le_mk_set, ← Cardinal.aleph0_le_mk_set, hcard]
  have ht : T.Infinite := (infinite_union.mp (he.symm ▸ hi : (T ∪ W).Infinite)).elim id hiff.mpr
  have ht' : T ⊆ S := subset_union_left.trans he.le
  have hw' : W ⊆ S := subset_union_right.trans he.le
  obtain ⟨A, ha, hna⟩ := key T ht' ht
  obtain ⟨B, hb, hnb⟩ := key W hw' (hiff.mp ht)
  exact ⟨A, B, ha.trans ht', hb.trans hw', hd.mono ha hb, hna, hnb⟩

variable [DoorSpace X]

/-- Disjoint infinite parts of a compact set contain disjoint nonempty open subsets. -/
theorem anticompact_of_preirreducible [PreirreducibleSpace X] : AnticompactSpace X := by
  constructor
  intro K hc
  by_contra hi
  obtain ⟨A, B, -, -, hd, ha, hb⟩ := disjoint_nonclosed hc subset_rfl hi
  exact not_disjoint_iff_nonempty_inter.mpr (nonempty_preirreducible_inter
    ((out A).resolve_right ha) ((out B).resolve_right hb)
    (ne_empty_iff_nonempty.mp fun e ↦ ha (e.symm ▸ isClosed_empty))
    (ne_empty_iff_nonempty.mp fun e ↦ hb (e.symm ▸ isClosed_empty))) hd

private theorem nonisolated_mem_closure {p : X} {A : Set X} (hp : ¬IsOpen ({p} : Set X))
    (ha : ¬IsClosed A) : p ∈ closure A := by
  by_contra hn
  have ho := (out (insert p A)).resolve_right fun hc ↦ ha (isClosed_of_closure_subset
    fun x hx ↦ (closure_minimal (subset_insert p A) hc hx).resolve_left fun e ↦ hn (e ▸ hx))
  have he : insert p A ∩ (closure A)ᶜ = {p} := by
    ext x
    exact ⟨fun h ↦ h.1.resolve_right fun hx ↦ h.2 (subset_closure hx),
      fun h ↦ ⟨Or.inl h, (mem_singleton_iff.mp h).symm ▸ hn⟩⟩
  exact hp (he ▸ ho.inter isClosed_closure.isOpen_compl)

private theorem isolate {p q : X} {A B : Set X} (hq : ¬IsOpen ({q} : Set X))
    (hne : q ≠ p) (ha : ¬IsClosed A) (hb : ¬IsClosed B) (hd : Disjoint A B)
    (hqa : q ∉ A) (hqb : q ∉ B) : IsOpen ({p} : Set X) := by
  have key (U : Set X) (hu : ¬IsClosed U) (hqu : q ∉ U) : IsOpen (insert p U) :=
    (out _).resolve_right fun hc ↦ (closure_minimal (subset_insert p U) hc
      (nonisolated_mem_closure hq hu)).elim hne hqu
  simpa [← insert_inter_distrib, disjoint_iff_inter_eq_empty.mp hd] using
    (key A ha hqa).inter (key B hb hqb)

/-- An infinite compact set forces exactly one nonisolated point. -/
theorem almostDiscrete_of_not_anticompact (h : ¬AnticompactSpace X) : AlmostDiscreteSpace X := by
  have hn : ¬∀ K : Set X, IsCompact K → K.Finite := fun hh ↦ h ⟨hh⟩
  push Not at hn
  obtain ⟨K, hc, hi⟩ := hn
  have nd : ¬DiscreteTopology X := fun _ ↦ hi hc.finite_of_discrete
  rw [discreteTopology_iff_isOpen_singleton, not_forall] at nd
  obtain ⟨p, hp⟩ := nd
  refine ⟨p, hp, fun q hq ↦ by_contra fun hno ↦ ?_⟩
  obtain ⟨A, B, hA, hB, hd, ha, hb⟩ :=
    disjoint_nonclosed hc sdiff_subset (hi.sdiff (finite_singleton q))
  exact hp (isolate hno hq ha hb hd (fun hz ↦ (hA hz).2 rfl) (fun hz ↦ (hB hz).2 rfl))

/-- In a connected door space a pair of disjoint nonempty opens forces almost discreteness. -/
theorem preirreducible_of_connected_not_almostDiscrete [PreconnectedSpace X]
    (h : ¬AlmostDiscreteSpace X) : PreirreducibleSpace X := by
  apply PreirreducibleSpace.of_forall_nonempty_inter
  intro U V hu hv hU hV
  by_contra hn
  have hd := not_not.mp (mt not_disjoint_iff_nonempty_inter.mp hn)
  have hnu : ¬IsClosed U := fun hc ↦
    hn (by rw [IsClopen.eq_univ ⟨hc, hu⟩ hU, univ_inter]; exact hV)
  have hnv : ¬IsClosed V := fun hc ↦
    hn (by rw [IsClopen.eq_univ ⟨hc, hv⟩ hV, inter_univ]; exact hU)
  have nd : ¬DiscreteTopology X := fun _ ↦ hnu (isClosed_discrete _)
  rw [discreteTopology_iff_isOpen_singleton, not_forall] at nd
  obtain ⟨p, hp⟩ := nd
  refine h ⟨p, hp, fun q hq ↦ by_contra fun hno ↦ hp (isolate hno hq hnu hnv hd ?_ ?_)⟩
  · exact fun hqU ↦ hn (mem_closure_iff.mp (nonisolated_mem_closure hno hnv) U hu hqU)
  · exact fun hqV ↦ hn ((mem_closure_iff.mp (nonisolated_mem_closure hno hnu) V hv hqV).mono
      (inter_comm _ _).le)

end DoorSpace

/-- A compact set either contains the exceptional point or is finite. -/
theorem AlmostDiscreteSpace.spectral [AlmostDiscreteSpace X] [CompactSpace X] :
    SpectralSpace X := by
  have : DoorSpace X := DoorSpace.of_almostDiscrete
  have : T0Space X := DoorSpace.t0
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  have compact (S : Set X) (hp : p ∈ S) : IsCompact S :=
    (isOpen_compl_iff.mp (isOpen_of_forall_ne_isOpen_singleton hi
      (not_not.mpr hp : p ∉ Sᶜ))).isCompact
  have finite (S : Set X) (hc : IsCompact S) (hp : p ∉ S) : S.Finite :=
    hc.finite (isDiscrete_iff_forall_mem_exists_isOpen.mpr fun y hy ↦
      ⟨{y}, hi y (fun h ↦ hp (h ▸ hy)),
        inter_eq_self_of_subset_left (singleton_subset_iff.mpr hy)⟩)
  have : QuasiSeparatedSpace X := by
    constructor
    intro U V _ hu _ hv
    by_cases h : p ∈ U
    · by_cases h' : p ∈ V
      · exact compact _ ⟨h, h'⟩
      · exact ((finite V hv h').subset inter_subset_right).isCompact
    · exact ((finite U hu h).subset inter_subset_left).isCompact
  have : PrespectralSpace X := by
    refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.1) fun x U hx hu ↦ ?_⟩
    by_cases h : x = p
    · exact ⟨U, ⟨hu, compact U (h ▸ hx)⟩, hx, subset_rfl⟩
    · exact ⟨{x}, ⟨hi x h, isCompact_singleton⟩, rfl, singleton_subset_iff.mpr hx⟩
  have : QuasiSober X := by
    constructor
    intro F hf hc
    by_cases h : ∃ x ∈ F, x ≠ p
    · obtain ⟨x, hx, hn⟩ := h
      refine ⟨x, isGenericPoint_def.mpr (Subset.antisymm
        (closure_minimal (singleton_subset_iff.mpr hx) hc) fun y hy ↦ mem_closure_iff.mpr ?_)⟩
      intro U hu hyU
      obtain ⟨z, -, hz⟩ := hf.2 U {x} hu (hi x hn) ⟨y, hy, hyU⟩ ⟨x, hx, rfl⟩
      exact ⟨z, hz⟩
    · push Not at h
      obtain ⟨x, hx⟩ := hf.nonempty
      exact ⟨x, isGenericPoint_def.mpr (Subset.antisymm
        (closure_minimal (singleton_subset_iff.mpr hx) hc)
        fun y hy ↦ subset_closure ((h y hy).trans (h x hx).symm))⟩
  exact {}

end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.PiPartition
section _Consolidated_004

/-!
# Partition spaces and chain conditions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set SeparationQuotient

namespace TopologyByExample.PartitionTopologySpace

variable {X : Type*} [TopologicalSpace X]

/-- Compact opens have closed image in the Hausdorff separation quotient. -/
theorem of_noetherian_r1 [NoetherianSpace X] [R1Space X] : PartitionTopologySpace X := by
  constructor
  intro U hU
  have hc := ((NoetherianSpace.isCompact U).image continuous_mk).isClosed
  exact preimage_image_mk_open hU ▸ hc.preimage continuous_mk

/-- A compact partition space has a finite discrete Kolmogorov quotient. -/
theorem finite_opens [CompactSpace X] [PartitionTopologySpace X] : Finite (Opens X) := by
  have := regular (X := X)
  have := alexandrov (X := X)
  have : AlexandrovDiscrete (SeparationQuotient X) := inferInstanceAs
    (AlexandrovDiscrete (Quotient (inseparableSetoid X)))
  have : DiscreteTopology (SeparationQuotient X) := inferInstance
  have : CompactSpace (SeparationQuotient X) :=
    Function.Surjective.compactSpace continuous_mk surjective_mk
  have : Finite (SeparationQuotient X) := finite_of_compact_of_discrete
  apply Finite.of_injective (fun U : Opens X ↦ SeparationQuotient.mk '' (U : Set X))
  intro U V he
  dsimp only at he
  apply SetLike.coe_injective
  rw [← preimage_image_mk_open U.isOpen, he, preimage_image_mk_open V.isOpen]

/-- Complementation interchanges the two chain conditions on a partition topology. -/
theorem compact_of_artinian [ArtinianSpace X] [PartitionTopologySpace X] : CompactSpace X := by
  let f (U : Opens X) : Opens X := ⟨(U : Set X)ᶜ, (closed _ U.isOpen).isOpen_compl⟩
  have hf : StrictAnti f := by
    intro U V h
    exact compl_lt_compl_iff_lt.mpr (show (U : Set X) < (V : Set X) from h)
  have : NoetherianSpace X := hf.wellFoundedGT
  infer_instance

end TopologyByExample.PartitionTopologySpace

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.PiGroups
section _Consolidated_005

/-!
# Group structures and local π-bases

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter SeparationQuotient

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A homogeneous partition space is a product of a discrete and an indiscrete space. -/
theorem group_of_partition [PartitionTopologySpace X] [HomogeneousSpace X] (h : ¬ IsEmpty X) :
    AdmitsTopologicalGroupStructure X := by
  classical
  obtain ⟨x⟩ := not_isEmpty_iff.mp h
  let B (q : SeparationQuotient X) := {z : X // mk z = q}
  let F := WithTopology (B (mk x)) ⊤
  have : IndiscreteTopology F := by infer_instance
  have : Nonempty F := ⟨(WithTopology.equiv _ _).symm ⟨x, rfl⟩⟩
  have step (q : SeparationQuotient X) : Nonempty (B q ≃ F) := by
    obtain ⟨y, rfl⟩ := surjective_mk q
    obtain ⟨e, he⟩ := HomogeneousSpace.out y x
    refine ⟨Equiv.trans ?_ (WithTopology.equiv _ _).symm⟩
    refine e.toEquiv.subtypeEquiv fun z ↦ ?_
    rw [← he, mk_eq_mk, mk_eq_mk]
    exact ⟨fun hz ↦ hz.map e.continuous, fun hz ↦ by simpa using hz.map e.symm.continuous⟩
  let f := (Equiv.sigmaFiberEquiv (mk : X → SeparationQuotient X)).symm.trans
    (Equiv.sigmaEquivProdOfEquiv fun q ↦ Classical.choice (step q))
  have hf (z : X) : (f z).1 = mk z := rfl
  have hi : Continuous f.symm := by
    rw [isInducing_mk.continuous_iff]
    have he : mk ∘ f.symm = Prod.fst := by
      ext z
      rw [Function.comp_apply, ← hf, f.apply_symm_apply]
    rw [he]
    exact continuous_fst
  let e : X ≃ₜ SeparationQuotient X × F :=
    ⟨f, continuous_mk.prodMk continuous_of_indiscreteTopology, hi⟩
  have := PartitionTopologySpace.regular (X := X)
  have := PartitionTopologySpace.alexandrov (X := X)
  have : AlexandrovDiscrete (SeparationQuotient X) := inferInstanceAs
    (AlexandrovDiscrete (Quotient (inseparableSetoid X)))
  have : DiscreteTopology (SeparationQuotient X) := inferInstance
  have : Nonempty (SeparationQuotient X) := ⟨mk x⟩
  have : AdmitsTopologicalGroupStructure (SeparationQuotient X) :=
    discrete_nonempty_admitsTopologicalGroupStructure
  have : AdmitsTopologicalGroupStructure F := indiscrete_nonempty_admitsTopologicalGroupStructure
  exact (Homeomorph.admitsTopologicalGroupStructure_iff e).mpr
    PolishSpaces.prod_admitsTopologicalGroupStructure

/-- Translate a local π-base to a neighbourhood basis in a topological group. -/
theorem first_of_group_pi [h : AdmitsTopologicalGroupStructure X] [CountablePiCharacter X] :
    FirstCountableTopology X := by
  obtain ⟨g, hg⟩ := h.out
  obtain ⟨B, ⟨ho, hb⟩, hc⟩ := CountablePiCharacter.out (1 : X)
  have := hc.to_subtype
  choose a ha using fun V : B ↦ (ho V V.property).2
  constructor
  intro x
  let W (V : B) := (fun y ↦ x * ((a V)⁻¹ * y)) '' V.val
  suffices hh : (𝓝 x).HasBasis (fun _ : B ↦ True) W from hh.isCountablyGenerated
  apply hasBasis_iff.mpr
  intro U
  constructor
  · intro hu
    have hf : Continuous (fun p : X × X ↦ x * (p.1⁻¹ * p.2)) :=
      continuous_const.mul (continuous_fst.inv.mul continuous_snd)
    have hm := hf.continuousAt (x := ((1 : X), 1)) |>.preimage_mem_nhds
      (t := U) (by simpa using hu)
    obtain ⟨P, hp, Q, hq, hpq⟩ := mem_nhds_prod_iff.mp hm
    obtain ⟨R, hr, hro, hr1⟩ := mem_nhds_iff.mp (inter_mem hp hq)
    obtain ⟨V, hv, hs⟩ := hb R hro hr1
    refine ⟨⟨V, hv⟩, trivial, ?_⟩
    rintro _ ⟨y, hy, rfl⟩
    exact hpq (mk_mem_prod (hr (hs (ha ⟨V, hv⟩))).1 (hr (hs hy)).2)
  · rintro ⟨V, -, hs⟩
    have hop : IsOpen (W V) :=
      ((isOpenMap_mul_left x).comp (isOpenMap_mul_left (a V)⁻¹)) _ (ho _ V.property).1
    exact mem_of_superset (hop.mem_nhds ⟨a V, ha V, by simp⟩) hs

end TopologyByExample

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.PiGroupDiagonal
section _Consolidated_006

/-!
# Diagonals of hereditarily normal topological groups

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.GroupDiagonal

variable {X : Type*} [TopologicalSpace X]

private theorem singleton [Group X] [IsTopologicalGroup X] [CompletelyNormalSpace X]
    [T2Space X] {x : X} {u : ℕ → X} (hu : Tendsto u atTop (𝓝 x)) (hn : ∀ n, u n ≠ x) :
    IsGδ ({x} : Set X) := by
  choose A B ha hb hua hxb hd using fun n ↦ t2_separation (hn n)
  let C := (⋃ n, A n)ᶜ
  have h1 : Disjoint (closure (range u)) (C \ {x}) := by
    refine disjoint_left.mpr fun y hy h ↦ ?_
    rcases closure_minimal (subset_insert x (range u))
      hu.isCompact_insert_range.isClosed hy with he | ⟨n, rfl⟩
    · exact h.2 he
    exact h.1 (mem_iUnion.mpr ⟨n, hua n⟩)
  have h2 : Disjoint (range u) (closure (C \ {x})) := by
    apply disjoint_left.mpr
    rintro _ ⟨n, rfl⟩ h
    exact closure_minimal sdiff_subset (isOpen_iUnion ha).isClosed_compl h
      (mem_iUnion.mpr ⟨n, hua n⟩)
  obtain ⟨P, Q, hp, hq, hup, hcq, hpq⟩ :=
    separatedNhds_iff_disjoint.mpr (completely_normal h1 h2)
  let f (n : ℕ) (y : X) := u n * x⁻¹ * y
  refine isGδ_iff_eq_iInter_nat.mpr ⟨fun n ↦ B n ∩ f n ⁻¹' P,
    fun n ↦ (hb n).inter (hp.preimage (continuous_const.mul continuous_id)), ?_⟩
  ext y
  rw [mem_iInter]
  constructor
  · intro hy n
    have hxy : y = x := hy
    subst y
    exact ⟨hxb n, show f n x ∈ P by simpa [f] using hup (mem_range_self n)⟩
  intro h
  by_contra hy
  have hyc : y ∈ C := by
    intro he
    obtain ⟨n, he⟩ := mem_iUnion.mp he
    exact disjoint_left.mp (hd n) he (h n).1
  have ht : Tendsto (fun n ↦ f n y) atTop (𝓝 y) := by
    simpa [f] using (hu.mul_const x⁻¹).mul_const y
  obtain ⟨n, hnq⟩ := (ht.eventually (hq.eventually_mem (hcq ⟨hyc, hy⟩))).exists
  exact disjoint_left.mp hpq (h n).2 hnq

/-- A nontrivial convergent sequence gives a Gδ diagonal in a hereditarily normal group. -/
theorem diagonal [h : AdmitsTopologicalGroupStructure X]
    (ht : CompletelyNormalSpace X ∧ T2Space X) (hn : ¬ SequentiallyDiscreteSpace X) :
    IsGδ (Set.diagonal X) := by
  obtain ⟨g, hg⟩ := h.out
  have := ht.1
  have := ht.2
  by_contra bad
  apply hn
  refine ⟨fun u x hu ↦ ?_⟩
  by_contra he
  rw [not_eventually] at he
  obtain ⟨φ, hφ, hne⟩ := extraction_of_frequently_atTop he
  have hx := singleton (hu.comp hφ.tendsto_atTop) hne
  have eq : Set.diagonal X = (fun p : X × X ↦ p.1⁻¹ * p.2 * x) ⁻¹' {x} := by
    ext ⟨a, b⟩
    simp [Set.diagonal, inv_mul_eq_one]
  rw [eq] at bad
  exact bad (hx.preimage ((continuous_fst.inv.mul continuous_snd).mul continuous_const))

end TopologyByExample.GroupDiagonal

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.PiLocal
section _Consolidated_007

/-!
# Compact neighbourhoods, local separation and countable spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace SeparationQuotient

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Compact neighbourhoods and separation of distinguishable points give complete regularity. -/
theorem completelyRegular_of_weak_r1 [WeaklyLocallyCompactSpace X] [R1Space X] :
    CompletelyRegularSpace X :=
  completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace

/-- Countable intersections describing point closures suffice in the presence of compact
neighbourhoods. -/
theorem first_of_weak_r1_gdelta [WeaklyLocallyCompactSpace X] [R1Space X] [GDeltaSpace X] :
    FirstCountableTopology X :=
  firstCountableTopology_of_regularSpace_of_isGδ_closure
    (fun _ ↦ GDeltaSpace.out isClosed_closure) fun x ↦
      let ⟨K, hK, hKx⟩ := exists_compact_mem_nhds x
      ⟨K, hKx, hK.isCountablyCompact⟩

/-- Pseudometrizable open neighbourhoods form a quasi-sober cover. -/
theorem quasiSober_of_local_pseudo [h : LocallyPseudoMetrizableSpace X] : QuasiSober X := by
  let S := {U : Set X | IsOpen U ∧ PseudoMetrizableSpace U}
  have : ∀ U : S, QuasiSober U := by
    intro U
    have := U.property.2
    infer_instance
  refine quasiSober_of_open_cover S (fun U ↦ U.property.1) (eq_univ_of_forall fun x ↦ ?_)
  obtain ⟨s, hs, ht⟩ := h.out x
  obtain ⟨U, hUs, ho, hxu⟩ := mem_nhds_iff.mp hs
  exact mem_sUnion.mpr ⟨U, ⟨ho, (IsEmbedding.inclusion hUs).isInducing.pseudoMetrizableSpace⟩, hxu⟩

/-- The fibres of the Kolmogorov quotient give a countable closed partition. -/
theorem not_sigma_of_countable [Countable X] [R0Space X] (h : ¬ IndiscreteTopology X) :
    ¬ RadialMore.SigmaConnected X := by
  intro hs
  have : Countable (SeparationQuotient X) := surjective_mk.countable
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat (SeparationQuotient X)
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  have hc (n : ℕ) : IsClosed {x : X | f (mk x) = n} :=
    ((finite_singleton n).preimage hf.injOn).isClosed.preimage continuous_mk
  apply h
  exact IndiscreteTopology.of_forall_inseparable fun x y ↦
    mk_eq_mk.mp (hf (hs.out (f ∘ mk) hc x y))

/-- Enumerate pairs of points and basic neighbourhoods, excluding the point closure from
all other members at the corresponding level. -/
theorem developable_of_countable [SecondCountableTopology X] [Countable X] [R0Space X] :
    Develop.Developable X := by
  classical
  cases isEmpty_or_nonempty X with
  | inl h => exact ⟨fun _ _ ↦ univ, fun _ x ↦ isEmptyElim x, fun x ↦ isEmptyElim x⟩
  | inr h =>
    obtain ⟨B, hc, -, hb⟩ := exists_countable_basis X
    have := hc.to_subtype
    let I := {p : X × B // p.1 ∈ p.2.val}
    have : Nonempty I := by
      obtain ⟨x⟩ := h
      obtain ⟨U, hu, hx, -⟩ := hb.mem_nhds_iff.mp (univ_mem (f := 𝓝 x))
      exact ⟨⟨(x, ⟨U, hu⟩), hx⟩⟩
    obtain ⟨e, he⟩ := exists_surjective_nat I
    let V (p : I) (y : X) := if y ∈ p.val.2.val then p.val.2.val else (closure {p.val.1})ᶜ
    refine ⟨fun n ↦ V (e n), fun n y ↦ ?_, fun x U hu ↦ ?_⟩
    · dsimp only [V]
      split
      · exact ⟨hb.isOpen (e n).val.2.property, by assumption⟩
      · rename_i hy
        refine ⟨isClosed_closure.isOpen_compl, fun hcl ↦ hy ?_⟩
        exact (specializes_iff_mem_closure.mpr hcl).symm.mem_open
          (hb.isOpen (e n).val.2.property) (e n).property
    · obtain ⟨W, hw, hx, hs⟩ := hb.mem_nhds_iff.mp hu
      obtain ⟨n, hn⟩ := he ⟨(x, ⟨W, hw⟩), hx⟩
      refine ⟨n, fun y ↦ ?_⟩
      dsimp only
      rw [hn]
      simp only [V]
      split
      · exact fun _ ↦ hs
      · exact fun h ↦ (h (subset_closure rfl)).elim

end TopologyByExample

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.PiOrderTree
section _Consolidated_008

/-!
# Ordering an ultraparacompact metrizable space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter
open Cardinal hiding univ

namespace TopologyByExample.OrderedPartition

universe u

private def Jumps (Y : Type u) [LinearOrder Y] : Prop :=
  (∀ y z : Y, z < y → ∃ p < y, ∀ w < y, w ≤ p) ∧
  (∀ y z : Y, y < z → ∃ p > y, ∀ w > y, p ≤ w)

private theorem jumpsDiscrete (Y : Type u) [LinearOrder Y] [TopologicalSpace Y]
    [OrderTopology Y] [DiscreteTopology Y] : Jumps Y := by
  constructor
  · intro y z hzy
    obtain ⟨p, hp, hs⟩ := exists_Ioc_subset_of_mem_nhds
      ((isOpen_discrete {y}).mem_nhds rfl) ⟨z, hzy⟩
    exact ⟨p, hp, fun w hw ↦ le_of_not_gt fun h ↦ hw.ne (hs ⟨h, hw.le⟩)⟩
  intro y z hyz
  obtain ⟨p, hp, hs⟩ := (nhdsGE_basis_of_exists_gt ⟨z, hyz⟩).mem_iff.mp
    (nhdsWithin_le_nhds ((isOpen_discrete {y}).mem_nhds rfl))
  exact ⟨p, hp, fun w hw ↦ le_of_not_gt fun h ↦ hw.ne' (hs ⟨hw.le, h⟩)⟩

private theorem pullJumps {Y Z : Type u} [LinearOrder Y] [LinearOrder Z]
    (e : Y ≃o Z) (h : Jumps Z) : Jumps Y := by
  constructor
  · intro y z hz
    obtain ⟨p, hp, hh⟩ := h.1 _ _ (e.strictMono hz)
    exact ⟨e.symm p, e.symm_apply_lt.mpr hp,
      fun w hw ↦ e.le_symm_apply.mpr (hh _ (e.strictMono hw))⟩
  intro y z hz
  obtain ⟨p, hp, hh⟩ := h.2 _ _ (e.strictMono hz)
  exact ⟨e.symm p, e.lt_symm_apply.mpr hp,
    fun w hw ↦ e.symm_apply_le.mpr (hh _ (e.strictMono hw))⟩

private theorem transport {Y Z : Type u} [LinearOrder Z] (e : Y ≃ Z)
    (hj : Jumps Z) (a b : Z) (ha : ∀ z, a ≤ z) (hb : ∀ z, z ≤ b) :
    ∃ _ : LinearOrder Y, Jumps Y ∧ (∃ a : Y, ∀ i, a ≤ i) ∧ ∃ b : Y, ∀ i, i ≤ b := by
  let := LinearOrder.lift' e e.injective
  let g : Y ≃o Z := { toEquiv := e, map_rel_iff' := Iff.rfl }
  exact ⟨inferInstance, pullJumps g hj,
    ⟨g.symm a, fun i ↦ g.symm_apply_le.mpr (ha _)⟩,
    ⟨g.symm b, fun i ↦ g.le_symm_apply.mpr (hb _)⟩⟩

private theorem existsAlphabet (Y : Type u) [Nonempty Y] :
    ∃ _ : LinearOrder Y, Jumps Y ∧ (∃ a : Y, ∀ i, a ≤ i) ∧ ∃ b : Y, ∀ i, i ≤ b := by
  obtain ⟨o, -⟩ := exists_wellFoundedLT Y
  cases finite_or_infinite Y with
  | inl hf =>
    let := Preorder.topology Y
    have : OrderTopology Y := ⟨rfl⟩
    exact ⟨o, jumpsDiscrete Y, Finite.exists_min id, Finite.exists_max id⟩
  | inr hi =>
    let A := WithBot (WithTop Y)
    let B := A ×ₗ ULift.{u} ℤ
    let l : B := toLex (⊥, ULift.up 0)
    let r : B := toLex (⊤, ULift.up 0)
    let f (y : Y) : Icc l r := ⟨toLex ((↑(↑y : WithTop Y) : A), ULift.up 0),
      Prod.Lex.toLex_le_toLex.mpr (Or.inl (WithBot.bot_lt_coe _)),
      Prod.Lex.toLex_le_toLex.mpr (Or.inl (WithBot.coe_lt_coe.mpr (WithTop.coe_lt_top y)))⟩
    have he : #Y = #(Icc l r) := by
      apply le_antisymm
      · exact mk_le_of_injective (f := f) fun x y h ↦
          WithTop.coe_injective (WithBot.coe_injective
            (congrArg (fun z : Icc l r ↦ (ofLex z.val).1) h))
      refine (mk_le_of_injective (Subtype.val_injective (p := (· ∈ Icc l r)))).trans ?_
      change #(Option (Option Y) × ULift.{u} ℤ) ≤ #Y
      have hY := aleph0_le_mk Y
      rw [mk_prod, lift_id, lift_id, mk_option, mk_option, add_one_eq hY, add_one_eq hY,
        mk_uLift, mk_int, lift_aleph0, mul_eq_left hY hY aleph0_ne_zero]
    obtain ⟨e⟩ := Cardinal.eq.mp he
    have hj : Jumps (Icc l r) := by
      let := Preorder.topology B
      have : OrderTopology B := ⟨rfl⟩
      have : DiscreteTopology B := prodLex_uLiftInt_discrete
      exact jumpsDiscrete _
    have hlr : l ≤ r := (f (Classical.arbitrary Y)).property.1.trans
      (f (Classical.arbitrary Y)).property.2
    exact transport e hj ⟨l, left_mem_Icc.mpr hlr⟩ ⟨r, right_mem_Icc.mpr hlr⟩
      (fun i ↦ i.property.1) (fun i ↦ i.property.2)

private theorem prescribed (Y : Type u) (a b : Y) (hab : a = b → Subsingleton Y) :
    ∃ _ : LinearOrder Y, Jumps Y ∧ (∀ i, a ≤ i) ∧ ∀ i, i ≤ b := by
  classical
  have : Nonempty Y := ⟨a⟩
  obtain ⟨o, hj, ⟨p, hp⟩, ⟨q, hq⟩⟩ := existsAlphabet Y
  let e := Equiv.swap a p
  let f := e.trans (Equiv.swap (e b) q)
  have hfb : f b = q := Equiv.swap_apply_left _ _
  have hfa : f a = p := by
    by_cases h : a = b
    · exact (hab h).elim _ _
    have hpa : e a = p := Equiv.swap_apply_left _ _
    have hne : p ≠ q := fun he ↦ h ((le_antisymm ((hq _).trans (he ▸ hp b))
      ((hq _).trans (he ▸ hp a))))
    exact (congrArg (Equiv.swap (e b) q) hpa).trans
      (Equiv.swap_apply_of_ne_of_ne (hpa ▸ (e.injective.ne h)) hne)
  let o' := LinearOrder.lift' f f.injective
  refine ⟨o', @pullJumps Y Y o' o { toEquiv := f, map_rel_iff' := Iff.rfl } hj, ?_, ?_⟩
  · exact fun i ↦ show @LE.le Y o.toLE (f a) (f i) from hfa.symm ▸ hp _
  exact fun i ↦ show @LE.le Y o.toLE (f i) (f b) from hfb.symm ▸ hq _

variable {X : Type u} [MetricSpace X]

private structure Layer (A : Set X) where
  I : Type u
  order : LinearOrder I
  cell : I → Set X
  inside : ∀ i, cell i ⊆ A
  cover : ∀ x ∈ A, ∃ i, x ∈ cell i
  uniq : ∀ {i j x}, x ∈ cell i → x ∈ cell j → i = j
  opened : ∀ i, IsOpen (cell i)
  l : I → X
  r : I → X
  left : ∀ i, l i ∈ cell i
  right : ∀ i, r i ∈ cell i
  diff : ∀ i, l i = r i → (cell i).Subsingleton

attribute [local instance] Layer.order

omit [MetricSpace X] in
private theorem marks {S : Set X} (hs : S.Nonempty) (p q : X)
    (he : p = q → S.Subsingleton) :
    ∃ a ∈ S, ∃ b ∈ S, (a = b → S.Subsingleton) ∧ (p ∈ S → a = p) ∧ (q ∈ S → b = q) := by
  by_cases ht : S.Subsingleton
  · obtain ⟨a, ha⟩ := hs
    exact ⟨a, ha, a, ha, fun _ ↦ ht, fun h ↦ ht ha h, fun h ↦ ht ha h⟩
  have hn := not_subsingleton_iff.mp ht
  by_cases hp : p ∈ S
  · by_cases hq : q ∈ S
    · exact ⟨p, hp, q, hq, he, fun _ ↦ rfl, fun _ ↦ rfl⟩
    obtain ⟨b, hb, hne⟩ := hn.exists_ne p
    exact ⟨p, hp, b, hb, fun h ↦ (hne h.symm).elim, fun _ ↦ rfl, fun h ↦ (hq h).elim⟩
  obtain ⟨b, hb⟩ := hs
  by_cases hq : q ∈ S
  · obtain ⟨a, ha, hne⟩ := hn.exists_ne q
    exact ⟨a, ha, q, hq, fun h ↦ (hne h).elim, fun h ↦ (hp h).elim, fun _ ↦ rfl⟩
  obtain ⟨a, ha, hne⟩ := hn.exists_ne b
  exact ⟨a, ha, b, hb, fun h ↦ (hne h).elim, fun h ↦ (hp h).elim, fun h ↦ (hq h).elim⟩

private def Fine {A : Set X} (L : Layer A) (ε : ℝ) : Prop :=
  ∀ i, ∀ x ∈ L.cell i, ∀ y ∈ L.cell i, dist x y < ε

private theorem subdivide [h : UltraparacompactSpace X] {A : Set X} (ha : IsOpen A)
    (p q : X) (hp : p ∈ A) (hq : q ∈ A) (hd : p = q → A.Subsingleton)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ L : Layer A, Fine L ε ∧ Jumps L.I ∧ (∃ a, L.l a = p ∧ ∀ i, a ≤ i) ∧
      ∃ b, L.r b = q ∧ ∀ i, i ≤ b := by
  let U := {W : Set X | IsOpen W ∧ (∀ x ∈ W, ∀ y ∈ W, dist x y < ε) ∧
    (p ∈ W → q ∈ W → p = q)}
  have hu : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    let B := Metric.ball x (ε / 2)
    have hx : x ∈ B := Metric.mem_ball_self (half_pos hε)
    have hs : ∀ y ∈ B, ∀ z ∈ B, dist y z < ε := by
      intro y hy z hz
      exact (dist_triangle_right y z x).trans_lt (by
        linarith [Metric.mem_ball.mp hy, Metric.mem_ball.mp hz])
    by_cases hxp : x = p
    · by_cases hpq : p = q
      · exact mem_sUnion.mpr ⟨B, ⟨Metric.isOpen_ball, hs, fun _ _ ↦ hpq⟩, hx⟩
      exact mem_sUnion.mpr ⟨B ∩ {q}ᶜ, ⟨Metric.isOpen_ball.inter isOpen_compl_singleton,
        fun y hy z hz ↦ hs y hy.1 z hz.1, fun _ h ↦ (h.2 rfl).elim⟩, hx, hxp ▸ hpq⟩
    exact mem_sUnion.mpr ⟨B ∩ {p}ᶜ, ⟨Metric.isOpen_ball.inter isOpen_compl_singleton,
      fun y hy z hz ↦ hs y hy.1 z hz.1, fun h ↦ (h.2 rfl).elim⟩, hx, hxp⟩
  obtain ⟨V, hv, hv'⟩ := h.refineCover U (fun _ h ↦ h.1) hu
  let I := {W : Set X | W ∈ V 0 ∧ (A ∩ W).Nonempty}
  let C (i : I) := A ∩ i.val
  have cover (x : X) (hx : x ∈ A) : ∃ i : I, x ∈ C i := by
    obtain ⟨W, hw, hxw⟩ := mem_sUnion.mp ((hv 0).cover.symm ▸ mem_univ x : x ∈ ⋃₀ V 0)
    exact ⟨⟨W, hw, x, hx, hxw⟩, hx, hxw⟩
  have uniq {i j : I} {x : X} (hi : x ∈ C i) (hj : x ∈ C j) : i = j :=
    Subtype.ext (hv' x ⟨i.property.1, hi.2⟩ ⟨j.property.1, hj.2⟩)
  obtain ⟨a, hpa⟩ := cover p hp
  obtain ⟨b, hqb⟩ := cover q hq
  have he : a = b → Subsingleton I := by
    intro hab
    obtain ⟨W, hw, hsub⟩ := (hv 0).refines a.val a.property.1
    have hA := hd (hw.2.2 (hsub hpa.2) (hsub (show q ∈ C a from hab.symm ▸ hqb).2))
    have eq (i : I) : i = a := by
      obtain ⟨x, hx⟩ := i.property.2
      exact uniq (show p ∈ C i from hA hx.1 hp ▸ hx) hpa
    exact ⟨fun i j ↦ (eq i).trans (eq j).symm⟩
  obtain ⟨o, hj, hl, hr⟩ := prescribed I a b he
  choose l hleft r hright hdiff hl' hr' using fun i : I ↦
    marks i.property.2 p q (fun h _ h₁ _ h₂ ↦ hd h h₁.1 h₂.1)
  let L : Layer A := ⟨I, o, C, fun _ ↦ inter_subset_left, cover, uniq,
    fun i ↦ ha.inter ((hv 0).isOpen i.val i.property.1), l, r, hleft, hright, hdiff⟩
  refine ⟨L, ?_, hj, ⟨a, hl' a hpa, hl⟩, b, hr' b hqb, hr⟩
  intro i x hx y hy
  obtain ⟨W, hw, hsub⟩ := (hv 0).refines i.val i.property.1
  exact hw.2.1 x (hsub hx.2) y (hsub hy.2)

private theorem openPiece {Y J : Type u} [LinearOrder Y] [LinearOrder J]
    (A : Set Y) (C : J → Set Y) (l r : J → Y) (hj : Jumps J)
    (hA : @IsOpen Y (Preorder.topology Y) A) (hsub : ∀ i, C i ⊆ A)
    (hcov : ∀ x ∈ A, ∃ i, x ∈ C i) (hl : ∀ i, l i ∈ C i) (hr : ∀ i, r i ∈ C i)
    (hord : ∀ i j : J, i < j → ∀ x ∈ C i, ∀ y ∈ C j, x < y)
    (hb : ∀ i, ∀ x ∈ C i, l i ≤ x ∧ x ≤ r i) (i : J) :
    @IsOpen Y (Preorder.topology Y) (C i) := by
  let := Preorder.topology Y
  have : OrderTopology Y := ⟨rfl⟩
  have left : ∃ V : Set Y, IsOpen V ∧ C i ⊆ V ∧ ∀ j < i, Disjoint V (C j) := by
    by_cases h : ∃ j, j < i
    · obtain ⟨j, hji⟩ := h
      obtain ⟨p, hp, hmax⟩ := hj.1 i j hji
      refine ⟨Ioi (r p), isOpen_Ioi, fun x hx ↦ hord p i hp _ (hr p) _ hx,
        fun k hk ↦ disjoint_left.mpr fun x hx hxc ↦ ?_⟩
      rcases (hmax k hk).eq_or_lt with rfl | hkp
      · exact hx.not_ge (hb _ x hxc).2
      exact hx.not_ge (hord k p hkp x hxc _ (hr p)).le
    exact ⟨univ, isOpen_univ, subset_univ _, fun j hj ↦ (h ⟨j, hj⟩).elim⟩
  have right : ∃ V : Set Y, IsOpen V ∧ C i ⊆ V ∧ ∀ j > i, Disjoint V (C j) := by
    by_cases h : ∃ j, i < j
    · obtain ⟨j, hij⟩ := h
      obtain ⟨p, hp, hmin⟩ := hj.2 i j hij
      refine ⟨Iio (l p), isOpen_Iio, fun x hx ↦ hord i p hp _ hx _ (hl p),
        fun k hk ↦ disjoint_left.mpr fun x hx hxc ↦ ?_⟩
      rcases (hmin k hk).eq_or_lt with rfl | hpk
      · exact hx.not_ge (hb _ x hxc).1
      exact hx.not_ge (hord p k hpk _ (hl p) x hxc).le
    exact ⟨univ, isOpen_univ, subset_univ _, fun j hj ↦ (h ⟨j, hj⟩).elim⟩
  obtain ⟨L, ho, hs, hd⟩ := left
  obtain ⟨R, ho', hs', hd'⟩ := right
  have he : C i = A ∩ L ∩ R := by
    refine Subset.antisymm (subset_inter (subset_inter (hsub i) hs) hs') ?_
    rintro x ⟨⟨ha, hl⟩, hr⟩
    obtain ⟨j, hx⟩ := hcov x ha
    rcases lt_trichotomy j i with h | rfl | h
    · exact (disjoint_left.mp (hd j h) hl hx).elim
    · exact hx
    exact (disjoint_left.mp (hd' j h) hr hx).elim
  rw [he]
  exact (hA.inter ho).inter ho'

private abbrev Stage (X : Type u) [MetricSpace X] := Layer (univ : Set X)

private def Before (A : Stage X) (x y : X) := ∃ i j : A.I, i < j ∧ x ∈ A.cell i ∧ y ∈ A.cell j

private def Low (A : Stage X) (x y : X) :=
  Before A x y ∨ ∃ i, x = A.l i ∧ y ∈ A.cell i

private def High (A : Stage X) (x y : X) :=
  Before A x y ∨ ∃ i, x ∈ A.cell i ∧ y = A.r i

private def Visible (A : Stage X) [LinearOrder X] :=
  ∀ i, @IsOpen X (Preorder.topology X) (A.cell i)

private def Respects (A : Stage X) [LinearOrder X] :=
  (∀ x y, Before A x y → x < y) ∧ ∀ i, ∀ x ∈ A.cell i, A.l i ≤ x ∧ x ≤ A.r i

private structure Refines (A B : Stage X) : Prop where
  before : ∀ x y, Before A x y → Before B x y
  low : ∀ x y, Low A x y → Low B x y
  high : ∀ x y, High A x y → High B x y
  visible : ∀ [LinearOrder X], Respects B → Visible A → Visible B

private theorem step [UltraparacompactSpace X] (A : Stage X) (ε : ℝ) (hε : 0 < ε) :
    ∃ B : Stage X, Refines A B ∧ Fine B ε := by
  choose C hf hj ha hb using fun i : A.I ↦
    subdivide (A.opened i) _ _ (A.left i) (A.right i) (A.diff i) hε
  let J := Σₗ i : A.I, (C i).I
  let B : Stage X :=
    { I := J
      order := inferInstance
      cell := fun j ↦ (C (ofLex j).1).cell (ofLex j).2
      inside := fun _ ↦ subset_univ _
      cover := fun x _ ↦ by
        obtain ⟨i, hi⟩ := A.cover x (mem_univ _)
        obtain ⟨j, hj⟩ := (C i).cover x hi
        exact ⟨toLex ⟨i, j⟩, hj⟩
      uniq := by
        rintro ⟨i, j⟩ ⟨k, l⟩ x hx hy
        have he : i = k := A.uniq ((C i).inside j hx) ((C k).inside l hy)
        subst k
        exact congrArg (fun a ↦ toLex (Sigma.mk i a)) ((C i).uniq hx hy)
      opened := fun j ↦ (C (ofLex j).1).opened _
      l := fun j ↦ (C (ofLex j).1).l (ofLex j).2
      r := fun j ↦ (C (ofLex j).1).r (ofLex j).2
      left := fun j ↦ (C (ofLex j).1).left _
      right := fun j ↦ (C (ofLex j).1).right _
      diff := fun j ↦ (C (ofLex j).1).diff _ }
  have hbefore : ∀ x y, Before A x y → Before B x y := by
    rintro x y ⟨i, j, hij, hx, hy⟩
    obtain ⟨a, ha⟩ := (C i).cover x hx
    obtain ⟨b, hb⟩ := (C j).cover y hy
    exact ⟨toLex ⟨i, a⟩, toLex ⟨j, b⟩, Sigma.Lex.lt_def.mpr (Or.inl hij), ha, hb⟩
  refine ⟨B, ⟨hbefore, ?_, ?_, ?_⟩, fun j ↦ hf (ofLex j).1 (ofLex j).2⟩
  · rintro x y (h | ⟨i, rfl, hy⟩)
    · exact Or.inl (hbefore _ _ h)
    obtain ⟨a, he, hmin⟩ := ha i
    obtain ⟨b, hb⟩ := (C i).cover y hy
    rcases (hmin b).eq_or_lt with rfl | h
    · exact Or.inr ⟨toLex ⟨i, a⟩, he.symm, hb⟩
    exact Or.inl ⟨toLex ⟨i, a⟩, toLex ⟨i, b⟩, Sigma.Lex.lt_def.mpr (Or.inr ⟨rfl, h⟩),
      he ▸ (C i).left a, hb⟩
  · rintro x y (h | ⟨i, hx, rfl⟩)
    · exact Or.inl (hbefore _ _ h)
    obtain ⟨b, he, hmax⟩ := hb i
    obtain ⟨a, ha⟩ := (C i).cover x hx
    rcases (hmax a).eq_or_lt with rfl | h
    · exact Or.inr ⟨toLex ⟨i, a⟩, ha, he.symm⟩
    exact Or.inl ⟨toLex ⟨i, a⟩, toLex ⟨i, b⟩, Sigma.Lex.lt_def.mpr (Or.inr ⟨rfl, h⟩),
      ha, he ▸ (C i).right b⟩
  · rintro o ⟨hord, hbound⟩ hvis ⟨i, j⟩
    exact openPiece _ _ _ _ (hj i) (hvis i) (C i).inside (C i).cover (C i).left
      (C i).right (fun a b h x hx y hy ↦ hord x y
        ⟨toLex ⟨i, a⟩, toLex ⟨i, b⟩, Sigma.Lex.lt_def.mpr (Or.inr ⟨rfl, h⟩), hx, hy⟩)
      (fun a ↦ hbound (toLex ⟨i, a⟩)) j

private theorem limitOrder (A : ℕ → Stage X) (hs : ∀ n, Refines (A n) (A (n + 1)))
    (hf : ∀ ε > 0, ∃ n, Fine (A n) ε) :
    ∃ _ : LinearOrder X, (∀ x y : X, x < y ↔ ∃ n, Before (A n) x y) ∧
      ∀ n, Respects (A n) := by
  classical
  let R (x y : X) := ∃ n, Before (A n) x y
  have grow (x y : X) {m n : ℕ} (hmn : m ≤ n) (h : Before (A m) x y) : Before (A n) x y := by
    induction n, hmn using Nat.le_induction with
    | base => exact h
    | succ n _ ih => exact (hs n).before _ _ ih
  have : Std.Irrefl R := by
    constructor
    rintro x ⟨n, i, j, hij, hi, hj⟩
    exact hij.ne ((A n).uniq hi hj)
  have : IsTrans X R := by
    constructor
    rintro x y z ⟨m, hxy⟩ ⟨n, hyz⟩
    obtain ⟨i, j, hij, hx, hy⟩ := grow x y (le_max_left m n) hxy
    obtain ⟨j', k, hjk, hy', hz⟩ := grow y z (le_max_right m n) hyz
    have he := (A (max m n)).uniq hy hy'
    subst j'
    exact ⟨_, i, k, hij.trans hjk, hx, hz⟩
  have : IsStrictOrder X R := {}
  have : Std.Trichotomous R := by
    apply Std.trichotomous_of_rel_or_eq_or_rel_swap
    intro x y
    by_cases h : x = y
    · exact Or.inr (Or.inl h)
    obtain ⟨n, hn⟩ := hf _ (dist_pos.mpr h)
    obtain ⟨i, hi⟩ := (A n).cover x (mem_univ _)
    obtain ⟨j, hj⟩ := (A n).cover y (mem_univ _)
    rcases lt_trichotomy i j with hij | rfl | hji
    · exact Or.inl ⟨n, i, j, hij, hi, hj⟩
    · exact (lt_irrefl _ (hn i x hi y hj)).elim
    exact Or.inr (Or.inr ⟨n, j, i, hji, hj, hi⟩)
  have : IsStrictTotalOrder X R := {}
  let := linearOrderOfSTO R
  refine ⟨inferInstance, fun x y ↦ Iff.rfl, fun n ↦ ⟨fun x y h ↦ ?_, ?_⟩⟩
  · exact (show R x y from ⟨n, h⟩)
  intro i x hx
  have lo (m : ℕ) (hm : n ≤ m) : Low (A m) ((A n).l i) x := by
    induction m, hm using Nat.le_induction with
    | base => exact Or.inr ⟨i, rfl, hx⟩
    | succ m _ ih => exact (hs m).low _ _ ih
  have hi (m : ℕ) (hm : n ≤ m) : High (A m) x ((A n).r i) := by
    induction m, hm using Nat.le_induction with
    | base => exact Or.inr ⟨i, hx, rfl⟩
    | succ m _ ih => exact (hs m).high _ _ ih
  constructor
  · apply le_of_not_gt
    rintro ⟨m, h⟩
    obtain ⟨a, b, hab, ha, hb⟩ := grow _ _ (le_max_left m n) h
    rcases lo _ (le_max_right m n) with h' | ⟨j, he, hj⟩
    · exact asymm (r := R) ⟨m, h⟩ ⟨max m n, h'⟩
    have he' : b = j := (A _).uniq hb (he.symm ▸ (A _).left j)
    exact hab.ne (((A _).uniq ha hj).trans he'.symm)
  · apply le_of_not_gt
    rintro ⟨m, h⟩
    obtain ⟨a, b, hab, ha, hb⟩ := grow _ _ (le_max_left m n) h
    rcases hi _ (le_max_right m n) with h' | ⟨j, hj, he⟩
    · exact asymm (r := R) ⟨m, h⟩ ⟨max m n, h'⟩
    have he' : a = j := (A _).uniq ha (he.symm ▸ (A _).right j)
    exact hab.ne (he'.trans ((A _).uniq hj hb))

private theorem agree [LinearOrder X] (A : ℕ → Stage X)
    (ho : ∀ x y : X, x < y ↔ ∃ n, Before (A n) x y)
    (hs : ∀ n, Refines (A n) (A (n + 1))) (hr : ∀ n, Respects (A n))
    (h0 : Visible (A 0)) (hf : ∀ ε > 0, ∃ n, Fine (A n) ε) : OrderTopology X := by
  have hv (n : ℕ) : Visible (A n) := by
    induction n with
    | zero => exact h0
    | succ n ih => exact (hs n).visible (hr _) ih
  have ht : @OrderTopology X (Preorder.topology X) _ :=
    @OrderTopology.mk X (Preorder.topology X) _ rfl
  refine ⟨le_antisymm ((@continuous_id_iff_le X _ (Preorder.topology X)).mp
    ((@OrderTopology.continuous_iff X X (Preorder.topology X) _ ht _ id).mpr fun x ↦ ⟨?_, ?_⟩)) ?_⟩
  · apply isOpen_iff_mem_nhds.mpr
    intro y hy
    obtain ⟨n, i, j, hij, hx, hy'⟩ := (ho x y).mp hy
    exact mem_of_superset (((A n).opened j).mem_nhds hy') fun z hz ↦
      (hr n).1 x z ⟨i, j, hij, hx, hz⟩
  · apply isOpen_iff_mem_nhds.mpr
    intro y hy
    obtain ⟨n, i, j, hij, hy', hx⟩ := (ho y x).mp hy
    exact mem_of_superset (((A n).opened i).mem_nhds hy') fun z hz ↦
      (hr n).1 z x ⟨i, j, hij, hz, hx⟩
  · refine TopologicalSpace.le_def.mpr fun U hu ↦
      (@isOpen_iff_mem_nhds X (Preorder.topology X) U).mpr ?_
    intro x hx
    obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp hu x hx
    obtain ⟨n, hn⟩ := hf ε hε
    obtain ⟨i, hi⟩ := (A n).cover x (mem_univ _)
    have hy := @IsOpen.mem_nhds X (Preorder.topology X) _ _ (hv n i) hi
    exact mem_of_superset hy fun y hy ↦ hsub (Metric.mem_ball.mpr
      (hn i y hy x hi))

private theorem construct [Nontrivial X] [UltraparacompactSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  obtain ⟨p, q, hpq⟩ := exists_pair_ne X
  let root : Stage X :=
    { I := PUnit.{u+1}
      order := inferInstance
      cell := fun _ ↦ univ
      inside := fun _ ↦ subset_rfl
      cover := fun x _ ↦ ⟨PUnit.unit, mem_univ x⟩
      uniq := fun _ _ ↦ Subsingleton.elim _ _
      opened := fun _ ↦ isOpen_univ
      l := fun _ ↦ p
      r := fun _ ↦ q
      left := fun _ ↦ mem_univ _
      right := fun _ ↦ mem_univ _
      diff := fun _ h ↦ (hpq h).elim }
  obtain ⟨ε, -, hε, ht⟩ := exists_seq_strictAnti_tendsto (0 : ℝ)
  choose next hn hf using fun (n : ℕ) (A : Stage X) ↦ step A (ε n) (hε n)
  let A (n : ℕ) : Stage X := Nat.rec root next n
  have hs (n : ℕ) : Refines (A n) (A (n + 1)) := hn n _
  have hb (δ : ℝ) (hd : 0 < δ) : ∃ n, Fine (A n) δ := by
    obtain ⟨n, hlt⟩ := (ht.eventually (gt_mem_nhds hd)).exists
    exact ⟨n + 1, fun i x hx y hy ↦ (hf n (A n) i x hx y hy).trans hlt⟩
  obtain ⟨o, ho, hr⟩ := limitOrder A hs hb
  exact ⟨o, agree A ho hs hr (fun _ ↦ @isOpen_univ X (Preorder.topology X)) hb⟩

variable {Y : Type u} [TopologicalSpace Y]

/-- A compatible metric and disjoint refinements give a sequence of nested partitions.
Ordering their children discretely yields an order inducing the original topology. -/
theorem orderable [UltraparacompactSpace Y] [MetrizableSpace Y] :
    ∃ o : LinearOrder Y, @OrderTopology Y _ o.toPreorder := by
  cases subsingleton_or_nontrivial Y with
  | inl hs => exact discrete_linearlyOrderable
  | inr hn =>
    let := metrizableSpaceMetric Y
    exact construct

end TopologyByExample.OrderedPartition

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.PiRefinements
section _Consolidated_009

/-!
# Countability and pointwise properties of refinements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.Refinements

variable {X : Type*} [TopologicalSpace X]

/-- Keep the stars of each closed set at the first finitely many levels. -/
theorem countablyMetacompact_of_submeta [h : SubmetacompactSpace X] :
    CountablyMetacompactSpace X := by
  apply countablyMetacompactSpace_of_open_envelopes
  intro F hc ha he
  have cov : ⋃₀ range (fun n ↦ (F n)ᶜ) = univ := by
    rw [sUnion_range, ← compl_iInter, he, compl_empty]
  obtain ⟨V, hv, hf⟩ := h.refineCover _ (forall_mem_range.mpr fun n ↦ (hc n).isOpen_compl) cov
  let G (n : ℕ) := ⋂ k ∈ Finset.Iic n, ⋃₀ {v ∈ V k | (v ∩ F n).Nonempty}
  refine ⟨G, fun n ↦ isOpen_biInter_finset fun k _ ↦ isOpen_sUnion fun _ hu ↦
    (hv k).isOpen _ hu.1, ?_, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  · intro n x hx
    refine mem_iInter₂.mpr fun k _ ↦ ?_
    obtain ⟨v, hm, hxm⟩ := member (hv k).cover x
    exact mem_sUnion.mpr ⟨v, ⟨hm, x, hxm, hx⟩, hxm⟩
  obtain ⟨k, hk⟩ := hf x
  have ev : ∀ᶠ n in atTop, ∀ v ∈ {v ∈ V k | x ∈ v}, ¬(v ∩ F n).Nonempty := by
    refine (eventually_all_finite hk).mpr fun v hm ↦ ?_
    obtain ⟨_, ⟨i, rfl⟩, hs⟩ := (hv k).refines v hm.1
    filter_upwards [eventually_ge_atTop i] with n hn
    exact fun ⟨_, hy, hz⟩ ↦ hs hy (ha hn hz)
  obtain ⟨n, hn, hkn⟩ := (ev.and (eventually_ge_atTop k)).exists
  obtain ⟨v, ⟨hm, hne⟩, hy⟩ := mem_sUnion.mp
    (mem_iInter₂.mp (mem_iInter.mp hx n) k (Finset.mem_Iic.mpr hkn))
  exact hn v ⟨hm, hy⟩ hne

private theorem lindelof_of_refinements
    (h : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
      ∃ V, OpenRefinement U V ∧ {v ∈ V | v.Nonempty}.Countable) : LindelofSpace X := by
  refine ⟨isLindelof_of_countable_subcover fun U ho hc ↦ ?_⟩
  obtain ⟨V, hv, hn⟩ := h (range U) (forall_mem_range.mpr ho)
    (by rw [sUnion_range]; exact univ_subset_iff.mp hc)
  let W := {v ∈ V | v.Nonempty}
  have := hn.to_subtype
  have hs (v : W) : ∃ i, v.val ⊆ U i := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hv.refines v.val v.property.1
    exact ⟨i, hi⟩
  choose f hf using hs
  refine ⟨range f, countable_range _, fun x _ ↦ ?_⟩
  obtain ⟨v, hm, hx⟩ := member hv.cover x
  let w : W := ⟨v, hm, x, hx⟩
  exact mem_iUnion₂.mpr ⟨_, mem_range_self w, hf w hx⟩

/-- Each member of a point-countable open refinement meets the dense set if nonempty. -/
theorem lindelof_of_meta_separable [h : MetaLindelofSpace X] [SeparableSpace X] :
    LindelofSpace X := by
  apply lindelof_of_refinements
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  obtain ⟨D, hd, hD⟩ := exists_countable_dense X
  refine ⟨V 0, hv 0, (hd.biUnion fun x _ ↦ hp x).mono fun v hm ↦ ?_⟩
  obtain ⟨x, hx, hxD⟩ := hD.inter_open_nonempty v ((hv 0).isOpen v hm.1) hm.2
  exact mem_iUnion₂.mpr ⟨x, hxD, hm.1, hx⟩

/-- Cover by witnesses to local countability and select a countable family with dense union. -/
theorem lindelof_of_para_weak [h : ParaLindelofSpace X] [WeaklyLindelofSpace X] :
    LindelofSpace X := by
  apply lindelof_of_refinements
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  choose W hw hcount using hp
  obtain ⟨D, hd, hD⟩ := WeaklyLindelofSpace.elim (fun x ↦ interior (W x))
    (fun _ ↦ isOpen_interior) (fun x ↦ ⟨x, mem_interior_iff_mem_nhds.mpr (hw x)⟩)
  refine ⟨V 0, hv 0, (hd.biUnion fun x _ ↦ hcount x).mono fun v hm ↦ ?_⟩
  obtain ⟨y, hy, hyD⟩ := hD.inter_open_nonempty v ((hv 0).isOpen v hm.1) hm.2
  obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp hyD
  exact mem_iUnion₂.mpr ⟨x, hx, hm.1, y, hy, interior_subset hyx⟩

/-- Give each point a stage and remove its closure from all but one member. -/
theorem subpara_of_countable_r0 [Countable X] [R0Space X] : SubparacompactSpace X := by
  constructor
  intro U ho hc
  rcases isEmpty_or_nonempty X with he | hn
  · exact ⟨fun _ ↦ U, fun _ ↦ ⟨ho, hc, fun v hv ↦ ⟨v, hv, subset_rfl⟩⟩,
      fun x ↦ isEmptyElim x⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat X
  choose u hu hx using member hc
  let V (x : X) := insert (u x) ((fun v ↦ v \ closure {x}) '' U)
  refine ⟨fun n ↦ V (f n), fun n ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ (rfl | ⟨v, hv, rfl⟩)
    · exact ho _ (hu _)
    · exact (ho _ hv).sdiff isClosed_closure
  · refine eq_univ_of_forall fun y ↦ mem_sUnion.mpr ?_
    by_cases hy : y ∈ closure {f n}
    · exact ⟨_, Or.inl rfl, (specializes_iff_mem_closure.mpr hy).symm.mem_open
        (ho _ (hu _)) (hx _)⟩
    · exact ⟨_, Or.inr ⟨_, hu y, rfl⟩, hx y, hy⟩
  · rintro _ (rfl | ⟨v, hv, rfl⟩)
    · exact ⟨_, hu _, subset_rfl⟩
    · exact ⟨v, hv, sdiff_subset⟩
  · intro x
    obtain ⟨n, rfl⟩ := hf x
    have eq {v : Set X} (hm : v ∈ V (f n)) (hy : f n ∈ v) : v = u (f n) := by
      rcases hm with e | ⟨w, -, rfl⟩
      · exact e
      · exact (hy.2 (subset_closure rfl)).elim
    exact ⟨n, fun _ ha _ hb ↦ (eq ha.1 ha.2).trans (eq hb.1 hb.2).symm⟩

/-- The stage of order one at a point covers its entire closure with a single member. -/
private theorem closure_in_member [h : SubparacompactSpace X] {U : Set (Set X)}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) (x : X) :
    ∃ u ∈ U, ∀ y, x ⤳ y → y ∈ u := by
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  obtain ⟨n, hn⟩ := hp x
  obtain ⟨v, hm, hx⟩ := member (hv n).cover x
  obtain ⟨u, hu, hs⟩ := (hv n).refines v hm
  refine ⟨u, hu, fun y hy ↦ hs ?_⟩
  obtain ⟨w, hw, hyw⟩ := member (hv n).cover y
  have he : w = v := hn ⟨hw, hy.mem_open ((hv n).isOpen _ hw) hyw⟩ ⟨hm, hx⟩
  exact he ▸ hyw

/-- A generic point would force a cover member equal to the whole space. -/
theorem not_subpara_of_generic_no_focal [h : HasGenericPoint X] (hn : ¬HasFocalPoint X) :
    ¬SubparacompactSpace X := by
  intro hs
  obtain ⟨p, hp⟩ := h.out
  have hcov : ⋃₀ range (fun x : X ↦ (closure {x})ᶜ) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_contra hx
    exact hn ⟨x, fun y ↦ specializes_iff_mem_closure.mpr (by_contra fun hy ↦
      hx (mem_sUnion.mpr ⟨_, mem_range_self y, hy⟩))⟩
  obtain ⟨_, ⟨x, rfl⟩, hx⟩ := closure_in_member
    (forall_mem_range.mpr fun _ ↦ isClosed_closure.isOpen_compl) hcov p
  exact hx x (hp x) (subset_closure rfl)

/-- Common specialization is transitive when each point closure has a focal point. -/
theorem ultraconnected_of_alexandrov_subpara [AlexandrovDiscrete X] [PreconnectedSpace X]
    [SubparacompactSpace X] : UltraconnectedSpace X := by
  have key (x : X) : ∃ z, ∀ y : X, x ⤳ y → y ⤳ z := by
    have cov : ⋃₀ range (fun a : X ↦ nhdsKer {a}) = univ :=
      eq_univ_of_forall fun a ↦ mem_sUnion.mpr ⟨_, mem_range_self a, subset_nhdsKer rfl⟩
    obtain ⟨_, ⟨z, rfl⟩, hz⟩ := closure_in_member
      (forall_mem_range.mpr fun _ ↦ isOpen_nhdsKer) cov x
    exact ⟨z, fun y hy ↦ mem_nhdsKer_singleton.mp (hz y hy)⟩
  refine ultraconnectedSpace_iff_exists_specializes.mpr fun a b ↦ ?_
  let S := {x : X | ∃ p, a ⤳ p ∧ x ⤳ p}
  have ho : IsOpen S := by
    apply isOpen_iff_forall_specializes.mpr
    rintro x y hxy ⟨p, hp, hy⟩
    exact ⟨p, hp, hxy.trans hy⟩
  have hc : IsClosed S := by
    rw [← isOpen_compl_iff]
    apply isOpen_iff_forall_specializes.mpr
    rintro x y hxy hy ⟨p, hp, hx⟩
    obtain ⟨z, hz⟩ := key x
    exact hy ⟨z, hp.trans (hz p hx), hz y hxy⟩
  have he := IsClopen.eq_univ ⟨hc, ho⟩ ⟨a, a, specializes_refl _, specializes_refl _⟩
  exact show b ∈ S from he.symm ▸ mem_univ b

/-- Countably many pairs of cofinite neighbourhoods have a common point on an
uncountable set, preventing a subparacompact refinement. -/
theorem countable_of_cofinite_subpara [HasCofiniteTopology X] [h : SubparacompactSpace X] :
    Countable X := by
  by_contra hn
  have : Uncountable X := not_countable_iff.mp hn
  have := HasCofiniteTopology.t1 (X := X)
  obtain ⟨p, q, hpq⟩ := exists_pair_ne X
  apply not_subpara_of_common_point hpq _ h
  intro A B ha hb
  have cofinite {x : X} {U : Set X} (hu : U ∈ 𝓝 x) : Uᶜ.Finite :=
    ((HasCofiniteTopology.out _).mp isOpen_interior
      ⟨x, mem_interior_iff_mem_nhds.mpr hu⟩).subset (compl_subset_compl.mpr interior_subset)
  have hc : (⋃ n, ((A n)ᶜ ∪ (B n)ᶜ)).Countable :=
    countable_iUnion fun n ↦ ((cofinite (ha n)).union (cofinite (hb n))).countable
  obtain ⟨x, -, hx⟩ := not_subset.mp (fun h ↦ not_countable_univ (hc.mono h))
  exact ⟨x, fun n ↦ ⟨by_contra fun h ↦ hx (mem_iUnion.mpr ⟨n, Or.inl h⟩),
    by_contra fun h ↦ hx (mem_iUnion.mpr ⟨n, Or.inr h⟩)⟩⟩

/-- Repeated point-star refinement gives symmetric stars whose two-step paths shrink. -/
private theorem shrinking_stars [FullyT4Space X] {U : Set (Set X)}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) :
    ∃ B : ℕ → X → Set X, (∀ n x, IsOpen (B n x)) ∧ (∀ n x, x ∈ B n x) ∧
      (∀ n x y, x ∈ B n y → y ∈ B n x) ∧
      (∀ n x y, x ∈ B (n + 1) y → B (n + 1) y ⊆ B n x) ∧
      ∀ x, ∃ u ∈ U, B 1 x ⊆ u := by
  let C := {V : Set (Set X) // (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ}
  have step (V : C) : ∃ W : C, ∀ x : X, ∃ u ∈ V.val,
      ∀ w ∈ W.val, x ∈ w → w ⊆ u := by
    obtain ⟨W, hw, he, hs⟩ := FullyT4Space.pointStar_refinement V.val V.property.1 V.property.2
    exact ⟨⟨W, hw, he⟩, hs⟩
  choose f hf using step
  let V : ℕ → C := Nat.rec ⟨U, ho, hc⟩ (fun _ v ↦ f v)
  let B (n : ℕ) (x : X) := ⋃₀ {v ∈ (V n).val | x ∈ v}
  have hs (n : ℕ) (x : X) : ∃ u ∈ (V n).val, B (n + 1) x ⊆ u := by
    obtain ⟨u, hu, hsub⟩ := hf (V n) x
    exact ⟨u, hu, sUnion_subset fun w hw ↦ hsub w hw.1 hw.2⟩
  refine ⟨B, fun n x ↦ isOpen_sUnion fun v hv ↦ (V n).property.1 v hv.1, ?_, ?_, ?_, hs 0⟩
  · intro n x
    obtain ⟨u, hu, hx⟩ := member (V n).property.2 x
    exact mem_sUnion.mpr ⟨u, ⟨hu, hx⟩, hx⟩
  · rintro n x y ⟨u, ⟨hu, hy⟩, hx⟩
    exact mem_sUnion.mpr ⟨u, ⟨hu, hx⟩, hy⟩
  · intro n x y hx
    obtain ⟨u, hu, hy⟩ := hs n y
    exact hy.trans (subset_sUnion_of_mem ⟨hu, hy hx⟩)

/-- Group small stars according to the first cover member containing the preceding star. -/
theorem subpara_of_fully_t4 [FullyT4Space X] : SubparacompactSpace X := by
  constructor
  intro U ho hc
  obtain ⟨B, hb, hr, hs, ht, hu⟩ := shrinking_stars ho hc
  obtain ⟨horder, hwf⟩ := exists_wellFoundedLT U
  let := horder
  let := horder.toPartialOrder
  let := horder.toPreorder
  let := horder.toLT
  let := horder.toLE
  let := hwf
  have hmono (n : ℕ) (x : X) : B (n + 1) x ⊆ B n x := ht n x x (hr _ _)
  have hsub (n : ℕ) (x : X) : B (n + 1) x ⊆ B 1 x := by
    induction n with
    | zero => exact subset_rfl
    | succ n ih => exact (hmono _ _).trans ih
  have labels (n : ℕ) (x : X) : ∃ i : U, B (n + 1) x ⊆ i.val ∧
      ∀ j : U, B (n + 1) x ⊆ j.val → ¬j < i := by
    obtain ⟨u, h, h'⟩ := hu x
    exact wellFounded_lt.has_min {i : U | B (n + 1) x ⊆ i.val}
      ⟨⟨u, h⟩, (hsub n x).trans h'⟩
  choose label hl hmin using labels
  let W (n : ℕ) (i : U) := ⋃ y ∈ {y | label n y = i}, B (n + 2) y
  refine ⟨fun n ↦ range (W n), fun n ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact isOpen_biUnion fun y _ ↦ hb _ _
  · exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr
      ⟨_, mem_range_self (label n x), mem_iUnion₂.mpr ⟨x, rfl, hr _ _⟩⟩
  · rintro _ ⟨i, rfl⟩
    refine ⟨_, i.property, iUnion₂_subset fun y hy ↦ ?_⟩
    change label n y = i at hy
    rw [← hy]
    exact (hmono _ _).trans (hl n y)
  · intro x
    obtain ⟨u, h, h'⟩ := hu x
    obtain ⟨i, ⟨n, hn⟩, hi⟩ := wellFounded_lt.has_min {i : U | ∃ n, B n x ⊆ i.val}
      ⟨⟨u, h⟩, 1, h'⟩
    have eq {v : Set X} (hv : v ∈ range (W n)) (hx : x ∈ v) : v = W n i := by
      obtain ⟨j, rfl⟩ := hv
      obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp hx
      change label n y = j at hy
      have hleft := (ht (n + 1) y x (hs _ _ _ hxy)).trans (hl n y)
      have hright := (ht n x y (hmono _ _ hxy)).trans hn
      exact congrArg (W n) (hy.symm.trans (le_antisymm
        (le_of_not_gt (hmin n y i hright)) (le_of_not_gt (hi _ ⟨_, hleft⟩))))
    exact ⟨n, fun _ ha _ hb ↦ (eq ha.1 ha.2).trans (eq hb.1 hb.2).symm⟩

end TopologyByExample.Refinements

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.PiToronto
section _Consolidated_010

/-!
# Subspaces of full cardinality in Toronto spaces

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Cardinal Topology

namespace TopologyByExample.TorontoSpace

variable {X : Type*} [TopologicalSpace X] [TorontoSpace X]

private theorem full {s : Set X} (h : #X ≤ #s) : Nonempty (X ≃ₜ s) :=
  out s (Cardinal.eq.mp (le_antisymm h (mk_set_le _)))

private theorem discrete {s : Set X} (h : #X ≤ #s) (hd : IsDiscrete s) :
    DiscreteTopology X := by
  obtain ⟨e⟩ := full h
  exact e.discreteTopology_iff.mpr (isDiscrete_iff_discreteTopology.mp hd)

/-- Deleting a point preserves the homeomorphism type of an infinite Toronto space. -/
theorem no_cut_point (hn : ¬ Finite X) : ¬ HasCutPoint X := by
  have := not_finite_iff_infinite.mp hn
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  obtain ⟨e⟩ := full (mk_compl_of_infinite ({p} : Set X) (by
    rw [mk_singleton]
    exact one_lt_aleph0.trans_le (aleph0_le_mk X))).ge
  exact hp (isPreconnected_iff_preconnectedSpace.mpr
    ((Homeomorph.preconnectedSpace_iff e).mp inferInstance))

/-- A discrete subset of size continuum suffices when the ambient size is continuum. -/
theorem discrete_of_continuum (hd : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s)
    (hc : #X = 𝔠) : DiscreteTopology X := by
  obtain ⟨s, -, h, hs⟩ := hd
  exact discrete (hc.le.trans hs) h

/-- At size ℵ₁ any uncountable discrete subspace has full size. -/
theorem discrete_of_uncountable_spread (hn : ¬ CountableSpread X) (hc : #X = ℵ₁) :
    DiscreteTopology X := by
  have he : ∃ s : Set X, IsDiscrete s ∧ ¬ s.Countable := by
    by_contra! h
    exact hn ⟨h⟩
  obtain ⟨s, hd, hs⟩ := he
  exact discrete (hc.le.trans (aleph_one_le_iff.mpr
    (aleph0_lt_mk_iff.mpr (not_countable_iff.mp (mt countable_coe_iff.mp hs))))) hd

private theorem isolated {s : Set X} (h : #X ≤ #s) {U : Set X} (ho : IsOpen U)
    {x : X} (hx : x ∈ U) (hd : Disjoint s U) : HasIsolatedPoint X := by
  obtain ⟨e⟩ := full (h.trans (mk_le_mk_of_subset (subset_insert x s)))
  apply (Homeomorph.hasIsolatedPoint_iff e).mpr
  let p : ↥(insert x s) := ⟨x, mem_insert _ _⟩
  refine ⟨p, ?_⟩
  have he : ({p} : Set ↥(insert x s)) = Subtype.val ⁻¹' U := by
    ext y
    refine ⟨fun h ↦ (mem_singleton_iff.mp h).symm ▸ hx, fun hy ↦ ?_⟩
    exact Subtype.ext (y.property.resolve_right fun hs ↦ disjoint_left.mp hd hs hy)
  rw [he]
  exact ho.preimage continuous_subtypeVal

/-- Adjoin one isolated point to a large set missing an open set. -/
theorem isolated_of_not_hyperconnected (hh : ¬ PreirreducibleSpace X) (hn : ¬ Finite X) :
    HasIsolatedPoint X := by
  have := not_finite_iff_infinite.mp hn
  by_contra hi
  refine hh ⟨?_⟩
  rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
  rcases lt_or_ge (#U) (#X) with h | h
  · exact (hi (isolated (mk_compl_of_infinite U h).ge hu hx disjoint_compl_left)).elim
  by_contra hd
  exact hi (isolated h hv hy (disjoint_left.mpr fun z hz hz' ↦ hd ⟨z, mem_univ _, hz, hz'⟩))

/-- Immediate successors yield a discrete subset of full cardinality in an infinite well-order. -/
theorem discrete_of_ordinal [OrdinalTopologySpace X] : DiscreteTopology X := by
  obtain ⟨o, hw, ht⟩ := OrdinalTopologySpace.out (X := X)
  cases finite_or_infinite X with
  | inl hf => infer_instance
  | inr hi =>
    let := SuccOrder.ofLinearWellFoundedLT X
    let M : Set X := {x | IsMax x}
    have hm : M.Subsingleton := by
      intro x hx y hy
      exact (le_total x y).elim (fun h ↦ le_antisymm h (hx h)) fun h ↦ le_antisymm (hy h) h
    have he := mk_compl_of_infinite M ((mk_le_one_iff_set_subsingleton.mpr hm).trans_lt
      (one_lt_aleph0.trans_le (aleph0_le_mk X)))
    let f (x : ↥Mᶜ) := Order.succ x.val
    have hf : Function.Injective f := fun x y h ↦ Subtype.ext
      ((Order.succ_eq_succ_iff_of_not_isMax x.property y.property).mp h)
    refine discrete ((mk_range_eq f hf).trans he).ge ?_
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ ⟨x, rfl⟩
    have ho : IsOpen ({f x} : Set X) := SuccOrder.isOpen_singleton_of_not_isSuccLimit
      (Order.not_isSuccLimit_iff.mpr (Or.inr (Order.not_isSuccPrelimit_iff.mpr
        ⟨x.val, Order.covBy_succ_of_not_isMax x.property⟩)))
    exact ⟨_, ho, inter_eq_left.mpr (singleton_subset_iff.mpr (mem_range_self _))⟩

/-- A symmetric relation invariant under embeddings either has no edges or has no
isolated vertices in any subspace of full size. -/
private theorem neighbour [Infinite X] (R : X → X → Prop)
    (hs : ∀ x y, R x y → R y x)
    (he : ∀ f : X → X, IsEmbedding f → ∀ x y, R (f x) (f y) ↔ R x y)
    (hn : ∃ x y, R x y) {s : Set X} (h : #X ≤ #s) (x : X) (hx : x ∈ s) :
    ∃ y ∈ s, R x y := by
  have transfer {A : Set X} (e : X ≃ₜ A) (a b : X) :
      R (e a).val (e b).val ↔ R a b :=
    he (Subtype.val ∘ e) (IsEmbedding.subtypeVal.comp e.isEmbedding) a b
  let D := {x | ∃ y, R x y}
  have hall (a : X) : ∃ b, R a b := by
    rcases lt_or_ge (#D) (#X) with hd | hd
    · obtain ⟨e⟩ := full (mk_compl_of_infinite D hd).ge
      obtain ⟨u, v, huv⟩ := hn
      exact ((e u).property ⟨_, (transfer e u v).mpr huv⟩).elim
    obtain ⟨e⟩ := full hd
    obtain ⟨b, hb⟩ := (e a).property
    obtain ⟨c, hc⟩ := e.surjective ⟨b, _, hs _ _ hb⟩
    exact ⟨c, (transfer e a c).mp (by rw [hc]; exact hb)⟩
  obtain ⟨e⟩ := full h
  obtain ⟨a, ha⟩ := e.surjective ⟨x, hx⟩
  obtain ⟨b, hb⟩ := hall a
  refine ⟨_, (e b).property, ?_⟩
  have hr := (transfer e a b).mpr hb
  rw [ha] at hr
  exact hr

/-- In an infinite Toronto space the specialization preorder is either equality or total. -/
theorem hereditarilyConnected_of_not_t1 (ht : ¬ T1Space X) (hn : ¬ Finite X) :
    HereditarilyConnectedSpace X := by
  have := not_finite_iff_infinite.mp hn
  let R (x y : X) := x ≠ y ∧ (x ⤳ y ∨ y ⤳ x)
  have hR : ∃ x y, R x y := by
    by_contra! h
    refine ht (t1Space_iff_specializes_imp_eq.mpr fun x y hxy ↦ ?_)
    exact by_contra fun he ↦ h x y ⟨he, Or.inl hxy⟩
  have large (x : X) : #X ≤ #{y | x ⤳ y ∨ y ⤳ x} := by
    by_contra! hl
    have hm := (mk_compl_of_infinite _ hl).ge
    have hx : x ∈ {y | R x y}ᶜ := fun h ↦ h.1 rfl
    obtain ⟨y, hy, hxy⟩ := neighbour R (fun _ _ h ↦ ⟨h.1.symm, h.2.symm⟩)
      (fun f hf a b ↦ by simp only [R, hf.injective.ne_iff, hf.isInducing.specializes_iff])
      hR (s := {y | R x y}ᶜ)
        (hm.trans (mk_le_mk_of_subset (compl_subset_compl.mpr fun _ h ↦ h.2))) x hx
    exact hy hxy
  have total (x y : X) : x ⤳ y ∨ y ⤳ x := by
    by_contra h
    obtain ⟨z, hz, hxz⟩ := neighbour (fun a b ↦ ¬ (a ⤳ b ∨ b ⤳ a))
      (fun _ _ h h' ↦ h h'.symm) (fun f hf a b ↦ by simp only [hf.isInducing.specializes_iff])
      ⟨x, y, h⟩ (large x) x (Or.inl (specializes_refl _))
    exact hxz hz
  refine hereditarilyConnectedSpace_iff_isChain_isOpen.mpr ?_
  intro U hu V hv _
  by_cases h : U ⊆ V
  · exact Or.inl h
  obtain ⟨x, hx, hn⟩ := not_subset.mp h
  refine Or.inr fun y hy ↦ ?_
  exact ((total x y).resolve_left fun hxy ↦ hn (hxy.mem_open hv hy)).mem_open hu hx

end TopologyByExample.TorontoSpace

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.PiVectors
section _Consolidated_011

/-!
# Arcs and contractions in real topological vector spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.RealVectorTopologySpace

variable {X : Type*} [TopologicalSpace X]

section
variable [AddCommGroup X] [Module ℝ X] [IsTopologicalAddGroup X] [ContinuousSMul ℝ X]

private theorem star_basis (x : X) {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ StarConvex ℝ x V := by
  have h : (fun z ↦ x + z) ⁻¹' U ∈ 𝓝 (0 : X) :=
    (continuous_const.add continuous_id).continuousAt.preimage_mem_nhds (by simpa using hu)
  obtain ⟨B, ⟨hb, ho, hbal⟩, hs⟩ := (nhds_basis_open_balanced ℝ X).mem_iff.mp h
  exact ⟨_, isOpenMap_add_left x _ ho, ⟨0, mem_of_mem_nhds hb, add_zero x⟩,
    image_subset_iff.mpr hs, by simpa using hbal.starConvex.add_left x⟩

private theorem star_arc {s : Set X} {x : X} (hs : StarConvex ℝ x s) (hx : x ∈ s) :
    InjectivelyPathConnectedSpace s := by
  refine ⟨fun a b hab ↦ ?_⟩
  let S : Set X := {x, a.val, b.val}
  let E := Submodule.span ℝ S
  have : FiniteDimensional ℝ E := FiniteDimensional.span_of_finite ℝ
    (show S.Finite from by simp [S])
  let e := (Module.finBasis ℝ E).equivFun.symm
  let f := E.subtype.comp e.toLinearMap
  have hf : Continuous f := f.continuous_of_finiteDimensional
  have hi : Function.Injective f := Subtype.val_injective.comp e.injective
  have lift (z : X) (hz : z ∈ S) : ∃ w, f w = z :=
    ⟨e.symm ⟨z, Submodule.subset_span hz⟩, congrArg Subtype.val (e.apply_symm_apply _)⟩
  obtain ⟨u, hu⟩ := lift x (by simp [S])
  obtain ⟨v, hv⟩ := lift a (by simp [S])
  obtain ⟨w, hw⟩ := lift b (by simp [S])
  let T := f ⁻¹' s
  have ht : StarConvex ℝ u T := StarConvex.linear_preimage f (by rwa [hu])
  have : PathConnectedSpace T := isPathConnected_iff_pathConnectedSpace.mp
    (ht.isPathConnected (show f u ∈ s by rwa [hu]))
  have : InjectivelyPathConnectedSpace T := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  let g : T → s := fun z ↦ ⟨f z, z.property⟩
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  have hj : Function.Injective g := fun p q h ↦
    Subtype.ext (hi (congrArg (fun z : s ↦ z.val) h))
  let v' : T := ⟨v, show f v ∈ s by rw [hv]; exact a.property⟩
  let w' : T := ⟨w, show f w ∈ s by rw [hw]; exact b.property⟩
  have ha : g v' = a := Subtype.ext hv
  have hb : g w' = b := Subtype.ext hw
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path v' w'
    (fun h ↦ hab (ha.symm.trans ((congrArg g h).trans hb)))
  exact ⟨(p.map hg).cast ha.symm hb.symm, hj.comp hp⟩

end

/-- Translates of open balanced neighbourhoods contract to their centres. -/
theorem local_contractible [h : RealVectorTopologySpace X] :
    LocalHomotopy.LocalContractible X := by
  obtain ⟨g, m, ht, hs⟩ := h.out
  intro x U hu
  obtain ⟨V, ho, hx, hV, hc⟩ := star_basis x hu
  exact ⟨V, ho.mem_nhds hx, ho, hV, hc.contractibleSpace ⟨x, hx⟩⟩

/-- The finite-dimensional span of two points and a centre suffices to find an arc. -/
theorem local_arc [h : RealVectorTopologySpace X] : LocallyInjectivelyPathConnectedSpace X := by
  obtain ⟨g, m, ht, hs⟩ := h.out
  refine ⟨fun x U ho hx ↦ ?_⟩
  obtain ⟨V, hv, hxv, hV, hc⟩ := star_basis x (ho.mem_nhds hx)
  exact ⟨V, hv, hxv, hV, star_arc hc hxv⟩

private theorem transport [IndiscreteTopology X] {E : Type*} [AddCommGroup E] [Module ℝ E]
    (e : X ≃ E) : RealVectorTopologySpace X := by
  let : AddCommGroup X := e.addCommGroup
  let : Module ℝ X := e.addEquiv.module ℝ
  have ht : IsTopologicalAddGroup X :=
    { continuous_add := continuous_of_indiscreteTopology
      continuous_neg := continuous_of_indiscreteTopology }
  exact ⟨‹AddCommGroup X›, ‹Module ℝ X›, ht, ⟨continuous_of_indiscreteTopology⟩⟩

/-- Large indiscrete spaces carry the algebra of a free real vector space. -/
theorem of_large (h : ¬ #X < 𝔠) [IndiscreteTopology X] : RealVectorTopologySpace X := by
  have hl := le_of_not_gt h
  have : Nonempty X := Cardinal.mk_ne_zero_iff.mp (ne_of_gt (continuum_pos.trans_le hl))
  have he : #X = #(X →₀ ℝ) := by
    rw [mk_finsupp_lift_of_infinite', mk_real, lift_continuum, lift_uzero, max_eq_left hl]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  exact transport e

/-- A one-point space is a zero-dimensional real vector space. -/
theorem of_singleton [Subsingleton X] (h : ¬ IsEmpty X) : RealVectorTopologySpace X := by
  have := not_isEmpty_iff.mp h
  let : Unique X := uniqueOfSubsingleton (Classical.arbitrary X)
  exact transport (Equiv.ofUnique X (Fin 0 → ℝ))

end TopologyByExample.RealVectorTopologySpace

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.PiHomotopy
section _Consolidated_012

/-!
# Contractions and based loops

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology ContinuousMap

namespace TopologyByExample.LocalHomotopy

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The smallest open neighbourhood contracts to its distinguished point. -/
theorem local_of_alexandrov [AlexandrovDiscrete X] : LocalContractible X := by
  intro x U hu
  have hx : x ∈ nhdsKer ({x} : Set X) := subset_nhdsKer rfl
  refine ⟨_, isOpen_nhdsKer.mem_nhds hx, isOpen_nhdsKer,
    nhdsKer_singleton_subset_iff_mem_nhds.mpr hu, ?_⟩
  exact SpecializationContractions.contractible_of_extremum ⟨x, hx⟩
    (.inl fun y ↦ (subtype_specializes_iff _ _).mpr (mem_nhdsKer_singleton.mp y.property))

private theorem null_loop {f : C(X, Y)} (hf : f.Nullhomotopic) {x : X} (p : Path x x) :
    (p.map f.continuous).Homotopic (Path.refl (f x)) := by
  obtain ⟨y, ⟨F⟩⟩ := hf
  have h := Path.Homotopic.map_trans_evalAt F p
  have he : p.map (ContinuousMap.const X y).continuous = Path.refl y := Path.ext rfl
  rw [he] at h
  have ht := (h.trans (Path.Homotopic.trans_refl _)).hcomp
    (Path.Homotopic.refl (F.evalAt x).symm)
  exact (Path.Homotopic.trans_refl _).symm.trans
    (((Path.Homotopic.refl _).hcomp (Path.Homotopic.trans_symm _).symm).trans
      ((Path.Homotopic.trans_assoc _ _ _).symm.trans (ht.trans (Path.Homotopic.trans_symm _))))

/-- A nullhomotopic neighbourhood inclusion kills based loops. -/
theorem semi_simple (h : SemiContractible X) : SemiSimple X := by
  intro x
  obtain ⟨s, hs, hc⟩ := h x
  refine ⟨s, hs, fun p hp ↦ ?_⟩
  let q := liftLoop p (mem_of_mem_nhds hs) hp
  have he : p = q.map continuous_subtypeVal := Path.ext rfl
  rw [he]
  exact null_loop hc q

private theorem joined_of_weak (h : WeakContractible X) (x y : X) : Joined x y := by
  let S := Metric.sphere (0 : EuclideanSpace ℝ (Fin 1)) 1
  let v : EuclideanSpace ℝ (Fin 1) := EuclideanSpace.single 0 1
  have hv : ‖v‖ = 1 := by simp [v, EuclideanSpace.single]
  let a : S := ⟨v, by simpa [S, Metric.mem_sphere] using hv⟩
  let b : S := ⟨-v, by simpa [S, Metric.mem_sphere] using hv⟩
  have hfin : S.Finite := by
    apply (Set.toFinite ({v, -v} : Set (EuclideanSpace ℝ (Fin 1)))).subset
    intro z hz
    have hn : z 0 = 1 ∨ z 0 = -1 := by
      simpa [S, Metric.mem_sphere, EuclideanSpace.norm_eq] using hz
    rcases hn with he | he
    · left
      exact PiLp.ext fun i ↦ by rw [Subsingleton.elim i 0]; simp [v, he]
    · right
      exact PiLp.ext fun i ↦ by rw [Subsingleton.elim i 0]; simp [v, he]
  have := hfin.to_subtype
  have hab : b ≠ a := by
    intro he
    have eq := congrArg (fun z : S ↦ z.val 0) he
    norm_num [a, b, v] at eq
  classical
  let f : C(S, X) := ⟨fun z ↦ if z = a then x else y, continuous_of_discreteTopology⟩
  obtain ⟨z, ⟨F⟩⟩ := h.2 0 f
  have hj : Joined (f a) (f b) := ⟨(F.evalAt a).trans (F.evalAt b).symm⟩
  simpa [f, hab] using hj

private theorem loop_of_weak (h : WeakContractible X) (x : X) (p : Path x x) :
    p.Homotopic (Path.refl x) := by
  let g := (p : unitInterval → X) ∘ Set.projIcc 0 1 zero_le_one
  have hg (t : unitInterval) : g t = p t := by
    simp only [g, Function.comp_apply, Set.projIcc_of_mem zero_le_one t.property]
  have he : g 0 = g 1 := (hg 0).trans (p.source.trans (p.target.symm.trans (hg 1).symm))
  let f : C(AddCircle (1 : ℝ), X) := ⟨AddCircle.liftIco 1 0 g,
    AddCircle.liftIco_zero_continuous he (p.continuous.comp continuous_projIcc).continuousOn⟩
  let e := Circle.sphereHomeomorph.trans (AddCircle.homeomorphCircle one_ne_zero).symm
  have hf : f.Nullhomotopic := by
    have hn := (h.2 1 (f.comp e.toContinuousMap)).comp_left e.symm.toContinuousMap
    convert! hn using 1
    ext u
    exact (congrArg f (e.apply_symm_apply u)).symm
  let q : Path (0 : AddCircle (1 : ℝ)) 0 :=
    { toFun := fun t ↦ (t.val : AddCircle (1 : ℝ))
      continuous_toFun := by fun_prop
      source' := by simp
      target' := by simp }
  have hq (t : unitInterval) : p t = f (q t) := by
    change p t = AddCircle.liftIco 1 0 g (t.val : AddCircle (1 : ℝ))
    rcases t.property.2.eq_or_lt with ht | ht
    · have et : t = 1 := Subtype.ext ht
      rw [et, p.target]
      change x = AddCircle.liftIco 1 0 g ((1 : ℝ) : AddCircle (1 : ℝ))
      rw [AddCircle.coe_period, ← AddCircle.coe_zero,
        AddCircle.liftIco_zero_coe_apply (left_mem_Ico.mpr zero_lt_one)]
      exact ((hg 0).trans p.source).symm
    · rw [AddCircle.liftIco_zero_coe_apply (show t.val ∈ Ico 0 1 from ⟨t.property.1, ht⟩)]
      exact (hg t).symm
  exact loop_map (q.map f.continuous) p (ContinuousMap.id _) (p.source.symm.trans
    ((hq 0).trans (congrArg f q.source))) (null_loop hf q) hq

/-- Only the zero- and one-dimensional spheres are needed for simple connectedness. -/
theorem unique_paths (h : WeakContractible X) : IsEmpty X ∨ SimplyConnectedSpace X := by
  have := h.1
  exact .inr (simply_connected_iff_loops_nullhomotopic.mpr
    ⟨⟨h.1, joined_of_weak h⟩, loop_of_weak h⟩)

end TopologyByExample.LocalHomotopy

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.PiWhitehead
section _Consolidated_013

/-!
# Contractions of weakly contractible CW complexes

The gluing step adapts the finite argument in CWWhiteheadContractible, written
by Gemini (Google's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Metric ContinuousMap
open scoped unitInterval

namespace TopologyByExample.WeakCW

variable {X : Type*} [TopologicalSpace X]
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

private noncomputable def directions (e : E ≃L[ℝ] F) :
    C(sphere (0 : E) 1, sphere (0 : F) 1) := by
  have hn (x : sphere (0 : E) 1) : e x ≠ 0 := by
    rw [map_ne_zero_iff _ e.injective]
    exact norm_ne_zero_iff.mp ((mem_sphere_zero_iff_norm.mp x.property).trans_ne one_ne_zero)
  exact ⟨fun x ↦ ⟨‖e x‖⁻¹ • e x, mem_sphere_zero_iff_norm.mpr (by
    rw [norm_smul, Real.norm_eq_abs, abs_inv, abs_norm,
      inv_mul_cancel₀ (norm_ne_zero_iff.mpr (hn x))])⟩,
    (Continuous.smul ((e.continuous.comp continuous_subtypeVal).norm.inv₀
      (fun x ↦ norm_ne_zero_iff.mpr (hn x)))
        (e.continuous.comp continuous_subtypeVal)).subtype_mk _⟩

private theorem dir_inv (e : E ≃L[ℝ] F) (x : sphere (0 : E) 1) :
    directions e.symm (directions e x) = x := by
  have hn : e x ≠ 0 := by
    rw [map_ne_zero_iff _ e.injective]
    exact norm_ne_zero_iff.mp ((mem_sphere_zero_iff_norm.mp x.property).trans_ne one_ne_zero)
  apply Subtype.ext
  change ‖e.symm (‖e x‖⁻¹ • e x)‖⁻¹ • e.symm (‖e x‖⁻¹ • e x) = x.val
  rw [map_smul, e.symm_apply_apply, norm_smul, Real.norm_eq_abs, abs_inv, abs_norm,
    mem_sphere_zero_iff_norm.mp x.property, mul_one, inv_inv,
    smul_inv_smul₀ (norm_ne_zero_iff.mpr hn)]

private theorem extend [FiniteDimensional ℝ E] {n : ℕ} (hn : Module.finrank ℝ E = n + 1)
    (h : LocalHomotopy.WeakContractible X) (f : C(sphere (0 : E) 1, X)) :
    ∃ g : C(closedBall (0 : E) 1, X), ∀ x : sphere (0 : E) 1,
      g ⟨x.val, sphere_subset_closedBall x.property⟩ = f x := by
  let e : E ≃L[ℝ] EuclideanSpace ℝ (Fin (n + 1)) :=
    ContinuousLinearEquiv.ofFinrankEq (by simpa using hn)
  obtain ⟨c, ⟨H⟩⟩ := h.2 n (f.comp (directions e.symm))
  let S := sphere (0 : E) 1
  let B := closedBall (0 : E) 1
  have norm (p : I × S) : ‖p.1.val • p.2.val‖ = p.1.val := by
    rw [norm_smul, mem_sphere_zero_iff_norm.mp p.2.property, mul_one, Real.norm_eq_abs,
      abs_of_nonneg p.1.property.1]
  let q : C(I × S, B) := ⟨fun p ↦ ⟨p.1.val • p.2.val,
    mem_closedBall_zero_iff.mpr ((norm p).le.trans p.1.property.2)⟩, by fun_prop⟩
  have hq : IsQuotientMap q := by
    apply q.continuous.isClosedMap.isQuotientMap q.continuous
    intro y
    by_cases hy : y.val = 0
    · let v : EuclideanSpace ℝ (Fin (n + 1)) := EuclideanSpace.single 0 1
      have hv : v ∈ sphere 0 1 := mem_sphere_zero_iff_norm.mpr (by simp [v])
      refine ⟨(0, directions e.symm ⟨v, hv⟩), Subtype.ext ?_⟩
      simp [q, hy]
    have hn' := norm_ne_zero_iff.mpr hy
    let z : S := ⟨‖y.val‖⁻¹ • y.val, mem_sphere_zero_iff_norm.mpr (by
      rw [norm_smul, Real.norm_eq_abs, abs_inv, abs_norm, inv_mul_cancel₀ hn'])⟩
    exact ⟨(⟨‖y.val‖, norm_nonneg _, mem_closedBall_zero_iff.mp y.property⟩, z),
      Subtype.ext (smul_inv_smul₀ hn' _)⟩
  let g : C(I × S, X) := ⟨fun p ↦ H (unitInterval.symm p.1, directions e p.2), by fun_prop⟩
  have hg : Function.FactorsThrough g q := by
    rintro ⟨s, x⟩ ⟨t, y⟩ hxy
    have heq : s.val • x.val = t.val • y.val := congrArg Subtype.val hxy
    have hst : s = t := Subtype.ext ((norm (s, x)).symm.trans
      ((congrArg (‖·‖) heq).trans (norm (t, y))))
    subst t
    by_cases hs : s.val = 0
    · have hs' : s = 0 := Subtype.ext hs
      subst s
      simp [g]
    have heq' : x = y := Subtype.ext (smul_right_injective E hs heq)
    rw [heq']
  refine ⟨hq.lift g hg, fun x ↦ ?_⟩
  have eq := DFunLike.congr_fun (hq.lift_comp g hg) (1, x)
  have hx : q (1, x) = ⟨x.val, sphere_subset_closedBall x.property⟩ := by
    apply Subtype.ext
    simp [q]
  rw [comp_apply, hx] at eq
  simpa [g, dir_inv] using eq

private noncomputable def time (s : ℝ) : I :=
  ⟨min 1 (max 0 ((s + 1) / 2)), le_min zero_le_one (le_max_left _ _), min_le_left _ _⟩

private theorem cont_time : Continuous time := by unfold time; fun_prop

private def coord (t : I) := 2 * t.val - 1

private theorem time_coord (t : I) : time (coord t) = t := by
  apply Subtype.ext
  change min 1 (max 0 ((2 * t.val - 1 + 1) / 2)) = t.val
  rw [show (2 * t.val - 1 + 1) / 2 = t.val by ring, max_eq_right t.property.1,
    min_eq_right t.property.2]

private theorem fill (h : LocalHomotopy.WeakContractible X) (c : X)
    (n : ℕ) (f : (Fin n → ℝ) → X) (hf : ContinuousOn f (closedBall 0 1))
    (g : I × (Fin n → ℝ) → X) (hg : ContinuousOn g (univ ×ˢ sphere 0 1))
    (h0 : ∀ v ∈ sphere 0 1, g (0, v) = f v)
    (h1 : ∀ v ∈ sphere 0 1, g (1, v) = c) :
    ∃ G : I × (Fin n → ℝ) → X, ContinuousOn G (univ ×ˢ closedBall 0 1) ∧
      (∀ v ∈ closedBall 0 1, G (0, v) = f v) ∧
      (∀ v ∈ closedBall 0 1, G (1, v) = c) ∧
      ∀ t, ∀ v ∈ sphere 0 1, G (t, v) = g (t, v) := by
  classical
  let D := Fin n → ℝ
  let S := sphere (0 : ℝ × D) 1
  let B := closedBall (0 : ℝ × D) 1
  let b (p : ℝ × D) := if p.1 = -1 then f p.2 else if p.1 = 1 then c else g (time p.1, p.2)
  have side (p : ℝ × D) (hp : p.2 ∈ sphere 0 1) : b p = g (time p.1, p.2) := by
    unfold b
    split_ifs with h' h'
    · rw [h', show time (-1) = 0 by ext; norm_num [time], h0 _ hp]
    · rw [h', show time 1 = 1 by ext; norm_num [time], h1 _ hp]
    rfl
  have hb : ContinuousOn b S := by
    have hl : ContinuousOn b ({-1} ×ˢ closedBall (0 : D) 1) := by
      refine (hf.comp (s := ({-1} : Set ℝ) ×ˢ closedBall (0 : D) 1)
        continuousOn_snd fun _ h' ↦ h'.2).congr ?_
      intro p hp
      simp [b, show p.1 = -1 from hp.1]
    have hr : ContinuousOn b ({1} ×ˢ (univ : Set D)) := by
      refine (continuousOn_const (c := c)).congr ?_
      intro p hp
      norm_num [b, show p.1 = 1 from hp.1]
    have hs : ContinuousOn b (univ ×ˢ sphere (0 : D) 1) := by
      refine (hg.comp (s := (univ : Set ℝ) ×ˢ sphere (0 : D) 1)
        ((cont_time.comp continuous_fst).prodMk continuous_snd).continuousOn
        (fun _ hp ↦ ⟨trivial, hp.2⟩)).congr fun p hp ↦ side p hp.2
    refine ((hl.union_of_isClosed hr (isClosed_singleton.prod isClosed_closedBall)
      (isClosed_singleton.prod isClosed_univ)).union_of_isClosed hs
        ((isClosed_singleton.prod isClosed_closedBall).union
          (isClosed_singleton.prod isClosed_univ))
        (isClosed_univ.prod isClosed_sphere)).mono ?_
    intro p hp
    have he := mem_sphere_zero_iff_norm.mp hp
    rw [Prod.norm_def, Real.norm_eq_abs] at he
    rcases le_total |p.1| ‖p.2‖ with hl' | hr'
    · rw [max_eq_right hl'] at he
      exact Or.inr ⟨trivial, mem_sphere_zero_iff_norm.mpr he⟩
    rw [max_eq_left hr'] at he
    rcases (abs_eq (by norm_num : (0 : ℝ) ≤ 1)).mp he with h' | h'
    · exact Or.inl (Or.inr ⟨h', trivial⟩)
    exact Or.inl (Or.inl ⟨h', mem_closedBall_zero_iff.mpr (hr'.trans he.le)⟩)
  have hn : Module.finrank ℝ (ℝ × D) = n + 1 := by simp [D, Module.finrank_prod, Nat.add_comm]
  obtain ⟨G, hG⟩ := extend hn h ⟨_, continuousOn_iff_continuous_domRestrict.mp hb⟩
  let q (p : I × D) := (coord p.1, p.2)
  have hq (p : I × D) (hp : p.2 ∈ closedBall 0 1) : q p ∈ B := by
    rw [show B = closedBall (0 : ℝ × D) 1 from rfl, mem_closedBall_zero_iff, Prod.norm_def]
    refine max_le ?_ (mem_closedBall_zero_iff.mp hp)
    change ‖2 * p.1.val - 1‖ ≤ 1
    rw [Real.norm_eq_abs, abs_le]
    constructor <;> linarith [p.1.property.1, p.1.property.2]
  let H (p : I × D) := if a : q p ∈ B then G ⟨q p, a⟩ else c
  have eq (p : I × D) (hp : q p ∈ S) : H p = b (q p) := by
    unfold H
    rw [dite_eq_left (sphere_subset_closedBall hp)]
    exact hG ⟨q p, hp⟩
  refine ⟨H, ?_, ?_, ?_, ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    let Q : (univ ×ˢ closedBall (0 : D) 1 : Set (I × D)) → B :=
      fun p ↦ ⟨q p.val, hq _ p.property.2⟩
    have hQ : Continuous Q := by unfold Q q coord; fun_prop
    exact (G.continuous.comp hQ).congr fun p ↦ by
      change G (Q p) = H p.val
      unfold H
      rw [dite_eq_left (hq p.val p.property.2)]
  · intro v hv
    rw [eq _ (by
      apply mem_sphere_zero_iff_norm.mpr
      rw [Prod.norm_def]
      simpa [q, coord] using max_eq_left (mem_closedBall_zero_iff.mp hv))]
    simp [b, q, coord]
  · intro v hv
    rw [eq _ (by
      apply mem_sphere_zero_iff_norm.mpr
      rw [Prod.norm_def]
      norm_num [q, coord, max_eq_left (mem_closedBall_zero_iff.mp hv)])]
    norm_num [b, q, coord]
  intro t v hv
  have hs : q (t, v) ∈ S := by
    have hle := mem_closedBall_zero_iff.mp (hq (t, v) (sphere_subset_closedBall hv))
    apply mem_sphere_zero_iff_norm.mpr
    exact le_antisymm hle ((mem_sphere_zero_iff_norm.mp hv).ge.trans (norm_snd_le (q (t, v))))
  rw [eq _ hs, side _ hv]
  simp only [q, time_coord]

open TopologyByExample.CWComplexes

section Glue

variable [T2Space X] [cw : Topology.CWComplex (univ : Set X)]

private theorem glue (S : Set X) (H : I × X → X)
    (cells : ∀ n (i : cw.cell n), (S ∩ cwOpenCell n i).Nonempty →
      cwClosedCell n i ⊆ S ∧ ContinuousOn H (univ ×ˢ cwClosedCell n i)) :
    ContinuousOn H (univ ×ˢ S) := by
  classical
  have hc (x : X) (hx : x ∈ S) : Continuous (fun t ↦ H (t, x)) := by
    have hx' : x ∈ ⋃ n, ⋃ i : cw.cell n, cwOpenCell n i := by
      rw [show (⋃ n, ⋃ i : cw.cell n, cwOpenCell n i) = univ from
        Topology.CWComplex.iUnion_openCell_eq_complex]; trivial
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp hx'
    obtain ⟨_, h⟩ := cells n i ⟨x, hx, hi⟩
    exact h.comp_continuous (continuous_id.prodMk continuous_const)
      fun _ ↦ ⟨trivial,
        RelCWComplex.openCell_subset_closedCell (C := (univ : Set X)) (D := ∅) n i hi⟩
  let P (x : X) : C(I, X) := if h : x ∈ S then ⟨_, hc x h⟩ else ContinuousMap.const I x
  have he (x : X) (hx : x ∈ S) (t : I) : P x t = H (t, x) := by simp [P, hx]
  have hp : ContinuousOn P S := by
    rw [continuousOn_iff_isClosed]
    intro F hf
    refine ⟨S ∩ P ⁻¹' F, ?_, by ext; simp [and_comm]⟩
    refine Topology.CWComplex.isClosed_of_isClosed_inter_openCell_or_isClosed_inter_closedCell
      (subset_univ _) fun n _ i ↦ ?_
    by_cases h : (S ∩ cwOpenCell n i).Nonempty
    · right
      obtain ⟨hs, hh⟩ := cells n i h
      let Q : C((cwClosedCell n i) × I, X) := ⟨fun p ↦ H (p.2, p.1.val),
        hh.comp_continuous (continuous_snd.prodMk (continuous_subtypeVal.comp continuous_fst))
          fun p ↦ ⟨trivial, p.1.property⟩⟩
      have hpc : ContinuousOn P (cwClosedCell n i) := by
        rw [continuousOn_iff_continuous_domRestrict]
        exact Q.curry.continuous.congr fun x ↦ ContinuousMap.ext fun t ↦
          (he _ (hs x.property) t).symm
      have eq : S ∩ P ⁻¹' F ∩ cwClosedCell n i = cwClosedCell n i ∩ P ⁻¹' F := by
        exact Set.ext fun x ↦ ⟨fun hx ↦ ⟨hx.2, hx.1.2⟩,
          fun hx ↦ ⟨⟨hs hx.1, hx.2⟩, hx.1⟩⟩
      rw [eq]
      exact hpc.preimage_isClosed_of_isClosed RelCWComplex.isClosed_closedCell hf
    · left
      have eq : S ∩ P ⁻¹' F ∩ cwOpenCell n i = ∅ :=
        eq_empty_of_forall_notMem fun x hx ↦ h ⟨x, hx.1.1, hx.2⟩
      rw [eq]
      exact isClosed_empty
  exact ((hp.comp continuousOn_snd (s := univ ×ˢ S) (fun _ h ↦ h.2)).eval
    continuousOn_fst).congr fun p h ↦ (he _ h.2 _).symm

private theorem on_skeleton (k : ℕ) (H : I × X → X)
    (cells : ∀ n ≤ k, ∀ i : cw.cell n, ContinuousOn H (univ ×ˢ cwClosedCell n i)) :
    ContinuousOn H (univ ×ˢ skeleton (X := X) k) := by
  refine glue _ _ fun n i h ↦ ?_
  obtain ⟨x, hx, hi⟩ := h
  obtain ⟨m, hm, hmx⟩ := mem_iUnion₂.mp hx
  obtain ⟨j, hj⟩ := mem_iUnion.mp hmx
  obtain ⟨r, hr, hxr⟩ := mem_iUnion₂.mp (closedCell_subset_iUnion_openCell_le m j hj)
  obtain ⟨l, hl⟩ := mem_iUnion.mp hxr
  have hn : n ≤ k := by
    by_contra h'
    have hne : (⟨n, i⟩ : Σ n, cw.cell n) ≠ ⟨r, l⟩ :=
      fun eq ↦ h' ((congrArg Sigma.fst eq).le.trans (hr.trans hm))
    exact Set.disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ _) (mem_univ _) hne) hi hl
  exact ⟨fun _ h ↦ mem_iUnion₂.mpr ⟨n, hn, mem_iUnion.mpr ⟨i, h⟩⟩, cells n hn i⟩

end Glue

private def Good [cw : Topology.CWComplex (univ : Set X)] (c : X) (k : ℕ)
    (H : I × X → X) : Prop :=
  ContinuousOn H (univ ×ˢ skeleton (X := X) k) ∧
  (∀ x ∈ skeleton (X := X) k, H (0, x) = x) ∧
  (∀ x ∈ skeleton (X := X) k, H (1, x) = c)

-- The cellwise gluing argument is adapted from CWWhiteheadContractible.
private theorem advance [T2Space X] [hCW : Topology.CWComplex (univ : Set X)]
    (h : LocalHomotopy.WeakContractible X) (x₀ : X) (k : ℕ)
    (H : I × X → X) (hh : Good x₀ k H) :
    ∃ H', Good x₀ (k + 1) H' ∧ EqOn H' H (univ ×ˢ skeleton (X := X) k) := by
  obtain ⟨hH_cont, hH0, hH1⟩ := hh
  classical
  have hcell_ext : ∀ i : hCW.cell (k + 1),
      ∃ G : I × (Fin (k + 1) → ℝ) → X,
        ContinuousOn G (univ ×ˢ Metric.closedBall 0 1) ∧
        (∀ v ∈ Metric.closedBall 0 1, G (0, v) = hCW.map (k + 1) i v) ∧
        (∀ v ∈ Metric.closedBall 0 1, G (1, v) = x₀) ∧
        (∀ (t : I), ∀ v ∈ Metric.sphere 0 1, G (t, v) = H (t, hCW.map (k + 1) i v)) := fun i ↦ by
    refine fill h x₀ (k + 1)
      (hCW.map (k + 1) i) (hCW.continuousOn (k + 1) i)
      (fun p ↦ H (p.1, hCW.map (k + 1) i p.2)) ?_ ?_ ?_
    · refine hH_cont.comp
        (continuousOn_fst.prodMk ((hCW.continuousOn (k + 1) i).comp continuousOn_snd
          (fun p hp ↦ Metric.sphere_subset_closedBall hp.2))) ?_
      rintro ⟨t, v⟩ ⟨_, hv⟩
      exact ⟨mem_univ t, cellFrontier_subset_skeleton k i ⟨v, hv, rfl⟩⟩
    · intro v hv
      exact hH0 _ (cellFrontier_subset_skeleton k i ⟨v, hv, rfl⟩)
    · intro v hv
      exact hH1 _ (cellFrontier_subset_skeleton k i ⟨v, hv, rfl⟩)
  choose G hG_cont hG0 hG1 hGS using hcell_ext
  let H' : I × X → X := fun p ↦
    if p.2 ∈ skeleton (X := X) k then H p
    else if h : ∃ i : hCW.cell (k + 1), p.2 ∈ cwOpenCell (k + 1) i then
      G h.choose (p.1, (hCW.map (k + 1) h.choose).symm p.2)
    else x₀
  have hdisj_sk : ∀ (i : hCW.cell (k + 1)) (x : X),
      x ∈ cwOpenCell (k + 1) i → x ∉ skeleton (X := X) k := by
    intro i x hxi hsk
    simp only [skeleton, mem_iUnion] at hsk
    obtain ⟨m, hm, j, hxj⟩ := hsk
    have hcov := closedCell_subset_iUnion_openCell_le m j hxj
    simp only [mem_iUnion] at hcov
    obtain ⟨r, hr, l, hxl⟩ := hcov
    have hne : (⟨k + 1, i⟩ : Σ n, hCW.cell n) ≠ ⟨r, l⟩ := by
      intro heq
      have : k + 1 = r := congrArg Sigma.fst heq
      omega
    exact Set.disjoint_left.mp (hCW.pairwiseDisjoint' (mem_univ _) (mem_univ _) hne) hxi hxl
  have hH'_cell : ∀ (i : hCW.cell (k + 1)) (t : I) (v : Fin (k + 1) → ℝ),
      v ∈ Metric.closedBall 0 1 → H' (t, hCW.map (k + 1) i v) = G i (t, v) := by
    intro i t v hv
    by_cases hball : v ∈ Metric.ball (0 : Fin (k + 1) → ℝ) 1
    · have hopen : hCW.map (k + 1) i v ∈ cwOpenCell (k + 1) i := ⟨v, hball, rfl⟩
      have hnot_sk : hCW.map (k + 1) i v ∉ skeleton (X := X) k := hdisj_sk i _ hopen
      have hex : ∃ j : hCW.cell (k + 1), hCW.map (k + 1) i v ∈ cwOpenCell (k + 1) j := ⟨i, hopen⟩
      have huniq : hex.choose = i := by
        by_contra hne
        have hne' : (⟨k + 1, hex.choose⟩ : Σ n, hCW.cell n) ≠ ⟨k + 1, i⟩ := fun h ↦
          hne (eq_of_heq (Sigma.mk.inj h).2)
        exact Set.disjoint_left.mp (hCW.pairwiseDisjoint' (mem_univ _) (mem_univ _) hne')
          hex.choose_spec hopen
      simp only [H', hnot_sk, ↓reduceIte, hex, ↓reduceDIte, huniq]
      have hv_src : v ∈ (hCW.map (k + 1) i).source := by rw [hCW.source_eq]; exact hball
      rw [(hCW.map (k + 1) i).left_inv hv_src]
    · have hsph : v ∈ Metric.sphere (0 : Fin (k + 1) → ℝ) 1 := by
        rw [Metric.mem_sphere, dist_zero_right]
        rw [Metric.mem_ball, dist_zero_right, not_lt] at hball
        exact le_antisymm (mem_closedBall_zero_iff.mp hv) hball
      have hsk : hCW.map (k + 1) i v ∈ skeleton (X := X) k :=
        cellFrontier_subset_skeleton k i ⟨v, hsph, rfl⟩
      simp only [H', hsk, ↓reduceIte]
      exact (hGS i t v hsph).symm
  have hH'_cont_cell : ∀ i : hCW.cell (k + 1),
      ContinuousOn H' (univ ×ˢ cwClosedCell (k + 1) i) := by
    intro i
    let Φ : (I × (Fin (k + 1) → ℝ)) → I × X := fun p ↦ (p.1, hCW.map (k + 1) i p.2)
    have hΦ_cont : ContinuousOn Φ (univ ×ˢ Metric.closedBall 0 1) :=
      continuousOn_fst.prodMk ((hCW.continuousOn (k + 1) i).comp continuousOn_snd fun _ hp ↦ hp.2)
    have hcomp_dom : IsCompact ((univ : Set I) ×ˢ Metric.closedBall (0 : Fin (k + 1) → ℝ) 1) :=
      isCompact_univ.prod (isCompact_closedBall 0 1)
    rw [continuousOn_iff_isClosed]
    intro F hF
    let S := Φ '' ((univ ×ˢ Metric.closedBall 0 1) ∩ (G i) ⁻¹' F)
    have hpre : (univ ×ˢ cwClosedCell (k + 1) i) ∩ H' ⁻¹' F = S := by
      ext ⟨t, x⟩
      constructor
      · rintro ⟨⟨_, ⟨v, hv, rfl⟩⟩, hxF⟩
        refine ⟨(t, v), ⟨⟨mem_univ t, hv⟩, ?_⟩, rfl⟩
        change G i (t, v) ∈ F
        rw [← hH'_cell i t v hv]
        exact hxF
      · rintro ⟨⟨t', v⟩, ⟨⟨_, hv⟩, hvF⟩, hteq⟩
        rcases Prod.mk.inj hteq with ⟨rfl, rfl⟩
        refine ⟨⟨mem_univ t', ⟨v, hv, rfl⟩⟩, ?_⟩
        change H' (t', hCW.map (k + 1) i v) ∈ F
        rw [hH'_cell i t' v hv]
        exact hvF
    refine ⟨S, ?_, ?_⟩
    · have hsub_comp : IsCompact ((univ ×ˢ Metric.closedBall 0 1) ∩ (G i) ⁻¹' F) :=
        hcomp_dom.of_isClosed_subset
          ((hG_cont i).preimage_isClosed_of_isClosed (isClosed_univ.prod isClosed_closedBall) hF)
          inter_subset_left
      exact (hsub_comp.image_of_continuousOn (hΦ_cont.mono inter_subset_left)).isClosed
    · rw [← hpre]
      ext p
      simp [and_comm]
  have hsk_eq : skeleton (X := X) (k + 1) =
      skeleton (X := X) k ∪ ⋃ i : hCW.cell (k + 1), cwClosedCell (k + 1) i := by
    ext x
    simp only [skeleton, mem_union, mem_iUnion]
    constructor
    · rintro ⟨m, hm, i, hxi⟩
      rcases Nat.lt_or_eq_of_le hm with hlt | rfl
      · exact Or.inl ⟨m, Nat.lt_succ_iff.mp hlt, i, hxi⟩
      · exact Or.inr ⟨i, hxi⟩
    · rintro (⟨m, hm, i, hxi⟩ | ⟨i, hxi⟩)
      · exact ⟨m, hm.trans (Nat.le_succ k), i, hxi⟩
      · exact ⟨k + 1, le_rfl, i, hxi⟩
  have heq : EqOn H' H (univ ×ˢ skeleton (X := X) k) := fun p hp ↦ by simp [H', hp.2]
  refine ⟨H', ⟨on_skeleton _ _ ?_, ?_, ?_⟩, heq⟩
  · intro n hn i
    rcases Nat.lt_or_eq_of_le hn with hl | rfl
    · exact (hH_cont.congr heq).mono (prod_mono_right fun _ hx ↦
        mem_iUnion₂.mpr ⟨n, Nat.le_of_lt_succ hl, mem_iUnion.mpr ⟨i, hx⟩⟩)
    exact hH'_cont_cell i
  · intro x hx
    rw [hsk_eq] at hx
    rcases hx with hxk | hx_cell
    · simp only [H', hxk, ↓reduceIte]; exact hH0 x hxk
    · obtain ⟨i, v, hv, rfl⟩ := mem_iUnion.mp hx_cell
      change H' (0, hCW.map (k + 1) i v) = hCW.map (k + 1) i v
      rw [hH'_cell i 0 v hv, hG0 i v hv]
  · intro x hx
    rw [hsk_eq] at hx
    rcases hx with hxk | hx_cell
    · simp only [H', hxk, ↓reduceIte]; exact hH1 x hxk
    · obtain ⟨i, v, hv, rfl⟩ := mem_iUnion.mp hx_cell
      change H' (1, hCW.map (k + 1) i v) = x₀
      rw [hH'_cell i 1 v hv, hG1 i v hv]

private theorem contract [T2Space X] [cw : Topology.CWComplex (univ : Set X)]
    (h : LocalHomotopy.WeakContractible X) (c : X) : ContractibleSpace X := by
  classical
  have : SimplyConnectedSpace X :=
    (LocalHomotopy.unique_paths h).resolve_left fun hi ↦ hi.false c
  let γ (x : X) : Path x c := PathConnectedSpace.somePath x c
  have base : Good c 0 (fun p ↦ γ p.2 p.1) := by
    refine ⟨on_skeleton _ _ ?_, fun x _ ↦ (γ x).source, fun x _ ↦ (γ x).target⟩
    intro n hn i
    obtain rfl := Nat.eq_zero_of_le_zero hn
    refine ((γ (cw.map 0 i 0)).continuous.comp continuous_fst).continuousOn.congr ?_
    rintro ⟨t, y⟩ ⟨_, v, _, rfl⟩
    have hv : v = 0 := Subsingleton.elim _ _
    rw [hv]
    rfl
  choose f hf he using fun k (H : {H // Good c k H}) ↦ advance h c k H.val H.property
  let A : (k : ℕ) → {H // Good c k H} := Nat.rec ⟨_, base⟩ fun k H ↦ ⟨_, hf k H⟩
  have hm {j k : ℕ} (hjk : j ≤ k) : skeleton (X := X) j ⊆ skeleton (X := X) k := by
    intro x hx
    obtain ⟨n, hn, hi⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨n, hn.trans hjk, hi⟩
  have eq {j k : ℕ} (hjk : j ≤ k) (p : I × X) (hp : p.2 ∈ skeleton (X := X) j) :
      (A k).val p = (A j).val p := by
    induction k, hjk using Nat.le_induction with
    | base => rfl
    | succ k hk ih => exact (he k (A k) (show p ∈ univ ×ˢ skeleton k from
        ⟨trivial, hm hk hp⟩)).trans ih
  have cover (x : X) : ∃ k, x ∈ skeleton (X := X) k := by
    have hx := mem_univ x
    rw [← cw.union'] at hx
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp hx
    exact ⟨n, mem_iUnion₂.mpr ⟨n, le_rfl, mem_iUnion.mpr ⟨i, hi⟩⟩⟩
  choose d hd using cover
  let H (p : I × X) := (A (d p.2)).val p
  have hh : Continuous H := by
    rw [← continuousOn_univ, ← univ_prod_univ]
    refine glue _ _ fun n i _ ↦ ⟨subset_univ _, ?_⟩
    have hs : cwClosedCell n i ⊆ skeleton (X := X) n :=
      fun _ hx ↦ mem_iUnion₂.mpr ⟨n, le_rfl, mem_iUnion.mpr ⟨i, hx⟩⟩
    refine ((A n).property.1.mono (prod_mono_right hs)).congr ?_
    intro p hp
    rcases le_total n (d p.2) with hle | hle
    · exact eq hle p (hs hp.2)
    exact (eq hle p (hd p.2)).symm
  exact ⟨⟨{
    toFun := ContinuousMap.const X ()
    invFun := ContinuousMap.const Unit c
    left_inv := ⟨{
      toContinuousMap := ⟨fun p ↦ H (σ p.1, p.2),
        hh.comp ((unitInterval.continuous_symm.comp continuous_fst).prodMk continuous_snd)⟩
      map_zero_left := fun x ↦ by
        simp only [unitInterval.symm_zero]
        exact (A (d x)).property.2.2 x (hd x)
      map_one_left := fun x ↦ by
        simp only [unitInterval.symm_one]
        exact (A (d x)).property.2.1 x (hd x) }⟩
    right_inv := ⟨ContinuousMap.Homotopy.refl _⟩ }⟩⟩

/-- A weakly contractible CW complex is contractible. -/
theorem contractible [hc : CWComplexSpace X] (h : LocalHomotopy.WeakContractible X) :
    ContractibleSpace X := by
  have := hc.t2
  obtain ⟨cw⟩ := hc.cw
  exact contract h h.1.some

end TopologyByExample.WeakCW

end
end _Consolidated_013
