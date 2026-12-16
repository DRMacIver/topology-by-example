/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.SchroederBernstein
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.TietzeExtension
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.General.Bundle01
import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle12
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Spaces.SetTheoretic.Bundle04`

Consolidated from 16 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.NovakAccumulation
section _Consolidated_001

/-!
# Accumulation sets for the Novak recursion

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Cardinal
namespace TopologyByExample.NovakAccumulation

/-- The size of beta N. -/
abbrev κ : Cardinal := 2 ^ continuum

/-- The principal ultrafilters. -/
def principals : Set (Ultrafilter ℕ) := range pure

/-- The principal ultrafilters form a countably infinite set. -/
theorem principals_countable : principals.Countable := countable_range _

/-- The principal ultrafilters are infinite. -/
theorem principals_infinite : principals.Infinite :=
  infinite_range_of_injective Ultrafilter.pure_injective

/-- The size of beta N is strictly uncountable. -/
theorem aleph0_lt_kappa : ℵ₀ < κ := aleph0_lt_continuum.trans (cantor continuum)

/-- The ambient cardinality. -/
theorem cardinal_ambient : #(Ultrafilter ℕ) = κ := by
  rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]

/-- The countably infinite subsets considered in the source recursion. -/
def Family := {S : Set (Ultrafilter ℕ) // S.Countable ∧ S.Infinite}

/-- Eligible points avoid both the enumerated set and the principal ultrafilters. -/
def eligible (S : Family) : Set (Ultrafilter ℕ) := closure S.val \ (S.val ∪ principals)

/-- Deleting the countable forbidden set leaves the full ambient cardinality. -/
theorem cardinal_eligible (S : Family) : #(eligible S) = κ := by
  have hi : (closure S.val).Infinite := S.property.2.mono subset_closure
  have hc := NovakDisjointSupports.cardinal_infinite_closed isClosed_closure hi
  have hs : #(S.val ∪ principals : Set (Ultrafilter ℕ)) < #(closure S.val) := by
    rw [hc]
    exact (le_aleph0_iff_set_countable.mpr
      (S.property.1.union principals_countable)).trans_lt aleph0_lt_kappa
  exact (mk_sdiff_eq_left hi hs).trans hc

/-- The remainder of beta N has full cardinality. -/
theorem cardinal_remainder : #↥(principalsᶜ : Set (Ultrafilter ℕ)) = κ := by
  have hi : (univ : Set (Ultrafilter ℕ)).Infinite := by
    exact principals_infinite.mono (subset_univ _)
  have hs : #principals < #(univ : Set (Ultrafilter ℕ)) := by
    rw [mk_univ, cardinal_ambient]
    exact (le_aleph0_iff_set_countable.mpr principals_countable).trans_lt aleph0_lt_kappa
  simpa only [← compl_eq_univ_sdiff, mk_univ, cardinal_ambient] using mk_sdiff_eq_left hi hs

/-- A countable enumeration chosen for each member of the family. -/
def listing (S : Family) : ℕ → Ultrafilter ℕ :=
  (S.property.1.exists_eq_range S.property.2.nonempty).choose

/-- The listing has exactly the required range. -/
theorem range_listing (S : Family) : range (listing S) = S.val :=
  (S.property.1.exists_eq_range S.property.2.nonempty).choose_spec.symm

/-- Different subsets have different listings. -/
theorem listing_injective : Function.Injective listing := by
  intro S T h
  apply Subtype.ext
  rw [← range_listing S, ← range_listing T, h]

/-- There are at most two to the continuum many countably infinite subsets. -/
theorem cardinal_family_le : #Family ≤ κ := by
  have hc : #(ℕ → Ultrafilter ℕ) = κ := by
    rw [mk_arrow, mk_nat, cardinal_ambient, lift_id, lift_id]
    change ((2 : Cardinal) ^ continuum) ^ ℵ₀ = (2 : Cardinal) ^ continuum
    rw [← power_mul, continuum_mul_aleph0]
  exact hc ▸ mk_le_of_injective listing_injective

/-- Adjoin one nonprincipal ultrafilter to the principal set. -/
def adjoin (p : ↥(principalsᶜ : Set (Ultrafilter ℕ))) : Family :=
  ⟨insert p.val principals, principals_countable.insert _,
    principals_infinite.mono (subset_insert _ _)⟩

/-- The adjoined point can be recovered from the resulting set. -/
theorem adjoin_injective : Function.Injective adjoin := by
  intro p q h
  have he := congrArg Subtype.val h
  change insert p.val principals = insert q.val principals at he
  have hm : p.val ∈ insert q.val principals := he ▸ mem_insert _ _
  rcases hm with h | h
  · exact Subtype.ext h
  · exact False.elim (p.property h)

/-- There are exactly two to the continuum many countably infinite subsets. -/
theorem cardinal_family : #Family = κ := by
  apply le_antisymm cardinal_family_le
  rw [← cardinal_remainder]
  exact mk_le_of_injective adjoin_injective

/-- The source family enumerated once each by the initial ordinal of its cardinality. -/
def enumeration : NovakRecursion.Index κ ≃ Family :=
  (Cardinal.eq.mp ((Cardinal.mk_ord_toType κ).trans cardinal_family.symm)).some

end TopologyByExample.NovakAccumulation

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.NovakSpace
section _Consolidated_002

/-!
# Novak's subspace of beta N

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Cardinal
namespace TopologyByExample.NovakSpace
open NovakAccumulation

/-- One point selected for each countably infinite subset. -/
def chosen : NovakRecursion.Index κ → Ultrafilter ℕ :=
  NovakRecursion.points κ aleph0_lt_kappa.le NovakInvolution.extension
    (fun a ↦ eligible (enumeration a)) (fun a ↦ (cardinal_eligible (enumeration a)).ge)

/-- The set of selected nonprincipal ultrafilters. -/
def selected : Set (Ultrafilter ℕ) := range chosen

/-- Novak's underlying subset of beta N. -/
def underlying : Set (Ultrafilter ℕ) := principals ∪ selected

/-- Novak's space with the subspace topology. -/
abbrev Carrier := underlying

/-- Every chosen point satisfies the prescribed accumulation and avoidance conditions. -/
theorem chosen_mem (a : NovakRecursion.Index κ) : chosen a ∈ eligible (enumeration a) :=
  (NovakRecursion.points_spec κ aleph0_lt_kappa.le NovakInvolution.extension
    (fun a ↦ eligible (enumeration a)) (fun a ↦ (cardinal_eligible (enumeration a)).ge) a).1

/-- The selected set contains no principal ultrafilter. -/
theorem selected_disjoint_principals : Disjoint selected principals := by
  apply disjoint_left.mpr
  rintro _ ⟨a, rfl⟩ hp
  exact (chosen_mem a).2 (Or.inr hp)

/-- The selected set is disjoint from its image under the adjacent-integer involution. -/
theorem selected_disjoint_image : Disjoint selected (NovakInvolution.extension '' selected) :=
  NovakRecursion.disjoint_image κ aleph0_lt_kappa.le NovakInvolution.extension
    NovakInvolution.extension_involutive NovakInvolution.extension_ne
    (fun a ↦ eligible (enumeration a)) (fun a ↦ (cardinal_eligible (enumeration a)).ge)

/-- Every countably infinite ambient subset has a new closure point in the selected set. -/
theorem meets_accumulation (S : Family) : ∃ p ∈ selected, p ∈ closure S.val ∧ p ∉ S.val := by
  obtain ⟨a, rfl⟩ := enumeration.surjective S
  exact ⟨chosen a, mem_range_self a, (chosen_mem a).1,
    fun hp ↦ (chosen_mem a).2 (Or.inl hp)⟩

/-- The selected set already has full ambient cardinality. -/
theorem cardinal_selected : #selected = κ := by
  have hi : Function.Injective chosen :=
    NovakRecursion.points_injective κ aleph0_lt_kappa.le NovakInvolution.extension
      (fun a ↦ eligible (enumeration a)) (fun a ↦ (cardinal_eligible (enumeration a)).ge)
  rw [selected, mk_range_eq _ hi]
  exact Cardinal.mk_ord_toType _

/-- Novak's space has cardinality two to the continuum. -/
theorem cardinal_carrier : #Carrier = κ := by
  apply le_antisymm
  · exact cardinal_ambient ▸ mk_subtype_le (fun x ↦ x ∈ underlying)
  · rw [← cardinal_selected]
    exact mk_le_mk_of_subset (show selected ⊆ underlying from subset_union_right)

/-- The principal ultrafilters form a dense subset of Novak's ambient subset. -/
theorem dense_underlying : Dense underlying :=
  denseRange_pure.mono subset_union_left

/-- Every infinite subset of the carrier has an ambient accumulation point in the carrier. -/
theorem exists_accPt {B : Set (Ultrafilter ℕ)} (hB : B.Infinite) :
    ∃ p ∈ underlying, AccPt p (𝓟 B) := by
  let f := hB.natEmbedding
  let C : Set (Ultrafilter ℕ) := range (fun n ↦ (f n).val)
  have hC : C.Infinite := infinite_range_of_injective (Subtype.val_injective.comp f.injective)
  have hCB : C ⊆ B := by rintro _ ⟨n, rfl⟩; exact (f n).property
  obtain ⟨p, hp, hpc, hpn⟩ := meets_accumulation ⟨C, countable_range _, hC⟩
  refine ⟨p, Or.inr hp, ?_⟩
  apply accPt_iff_nhds.mpr
  intro U hU
  obtain ⟨q, hqU, hqC⟩ := mem_closure_iff_nhds.mp hpc U hU
  exact ⟨q, ⟨hqU, hCB hqC⟩, fun he ↦ hpn (he ▸ hqC)⟩

/-- Novak's subspace is countably compact. -/
theorem isCountablyCompact_underlying : IsCountablyCompact underlying :=
  isCountablyCompact_iff_infinite_subset_has_accPt.mpr fun _ _ hB ↦ exists_accPt hB

/-- Novak's space is countably compact. -/
instance : CountablyCompactSpace Carrier :=
  isCountablyCompact_iff_countablyCompactSpace.mp isCountablyCompact_underlying

end TopologyByExample.NovakSpace

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.NovakSquare
section _Consolidated_003

/-!
# The square of Novak's space is not countably compact

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.NovakSpace
open NovakAccumulation NovakInvolution

/-- A point is principal exactly when its image under the involution is principal. -/
theorem extension_mem_principals_iff (p : Ultrafilter ℕ) :
    extension p ∈ principals ↔ p ∈ principals := by
  constructor
  · rintro ⟨n, hn⟩
    have he := congrArg extension hn
    rw [extension_pure, extension_involutive] at he
    exact ⟨swap n, he⟩
  · rintro ⟨n, rfl⟩
    rw [extension_pure]
    exact mem_range_self _

/-- The involution graph restricted to the square. -/
def graph : Set (Carrier × Carrier) := {z | extension z.1.val = z.2.val}

/-- The restricted graph is closed. -/
theorem isClosed_graph : IsClosed graph :=
  isClosed_eq (continuous_extension.comp (continuous_subtypeVal.comp continuous_fst))
    (continuous_subtypeVal.comp continuous_snd)

/-- The first coordinates on the restricted graph are precisely the principal ultrafilters. -/
theorem image_graph : (fun z : Carrier × Carrier ↦ z.1.val) '' graph = principals := by
  apply Subset.antisymm
  · rintro p ⟨⟨x, y⟩, hxy, rfl⟩
    change extension x.val = y.val at hxy
    rcases x.property with hx | hx
    · exact hx
    · rcases y.property with hy | hy
      · exact (extension_mem_principals_iff x.val).mp (hxy ▸ hy)
      · exact False.elim (disjoint_left.mp selected_disjoint_image hy ⟨x.val, hx, hxy⟩)
  · rintro p ⟨n, rfl⟩
    refine ⟨(⟨pure n, Or.inl (mem_range_self n)⟩,
      ⟨pure (swap n), Or.inl (mem_range_self (swap n))⟩), ?_, rfl⟩
    exact extension_pure n

/-- Novak's square is not countably compact. -/
theorem not_countablyCompactSpace_square : ¬CountablyCompactSpace (Carrier × Carrier) := by
  intro h
  let := h
  have hp : IsCountablyCompact principals := by
    rw [← image_graph]
    exact isClosed_graph.isCountablyCompact.image
      (continuous_subtypeVal.comp continuous_fst)
  have hn : IsCountablyCompact (univ : Set ℕ) := by
    apply isDenseEmbedding_pure.isEmbedding.isCountablyCompact_iff.mpr
    simpa only [principals, image_univ] using hp
  exact DiscreteNat.not_countablyCompactSpace (isCountablyCompact_univ_iff.mp hn)

end TopologyByExample.NovakSpace

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.NovakCompactSets
section _Consolidated_004

/-!
# Compact subsets of Novak's space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.NovakSpace
open NovakAccumulation NovakInvolution

/-- Every ambient closed subset contained in Novak's underlying set is finite. -/
theorem finite_of_closed_subset {K : Set (Ultrafilter ℕ)} (hK : IsClosed K)
    (hsub : K ⊆ underlying) : K.Finite := by
  classical
  by_contra hi
  have hI : K.Infinite := hi
  have hJ : (extension '' K).Infinite := hI.image extension_involutive.injective.injOn
  let f := hJ.natEmbedding
  let B : Set (Ultrafilter ℕ) := range (fun n ↦ (f n).val)
  have hB : B.Infinite := infinite_range_of_injective (Subtype.val_injective.comp f.injective)
  have hBJ : B ⊆ extension '' K := by rintro _ ⟨n, rfl⟩; exact (f n).property
  obtain ⟨p, hp, hpc, -⟩ := meets_accumulation ⟨B, countable_range _, hB⟩
  have hjc : IsClosed (extension '' K) := homeomorph.isClosedMap _ hK
  obtain ⟨q, hqK, hqp⟩ := (closure_minimal hBJ hjc) hpc
  have hq : q ∈ selected := by
    rcases hsub hqK with h | h
    · have hpp : p ∈ principals := hqp ▸ (extension_mem_principals_iff q).mpr h
      exact False.elim (disjoint_left.mp selected_disjoint_principals hp hpp)
    · exact h
  exact disjoint_left.mp selected_disjoint_image hp ⟨q, hq, hqp⟩

/-- Every compact subset of Novak's space is finite. -/
theorem finite_of_isCompact {K : Set Carrier} (hK : IsCompact K) : K.Finite := by
  have hf : (Subtype.val '' K : Set (Ultrafilter ℕ)).Finite :=
    finite_of_closed_subset (hK.image continuous_subtypeVal).isClosed
      (by rintro _ ⟨x, _, rfl⟩; exact x.property)
  exact hf.of_finite_image Subtype.val_injective.injOn

end TopologyByExample.NovakSpace

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.NovakPartition
section _Consolidated_005

/-!
# Completing the Novák selection to a partition

The first selection avoids its involutive image. A matching argument gives a
second selection with range exactly the unused nonprincipal ultrafilters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section
open Set Filter

namespace TopologyByExample.NovakSpace
open NovakAccumulation NovakInvolution

private theorem inj : Function.Injective chosen :=
  NovakRecursion.points_injective κ aleph0_lt_kappa.le extension
    (fun a ↦ eligible (enumeration a)) (fun a ↦ (cardinal_eligible (enumeration a)).ge)

private def reflect (S : Family) : Family :=
  ⟨extension '' S.val, S.property.1.image _,
    S.property.2.image extension_involutive.injective.injOn⟩

private def first (S : Family) := chosen (enumeration.symm S)

private theorem eligible_first (S : Family) : first S ∈ eligible S := by
  simpa only [first, Equiv.apply_symm_apply] using chosen_mem (enumeration.symm S)

private def forward (S : Family) : ↥(underlyingᶜ) :=
  ⟨extension (first (reflect S)), by
    rintro (h | h)
    · exact (eligible_first (reflect S)).2 (Or.inr ((extension_mem_principals_iff _).mp h))
    · exact disjoint_left.mp selected_disjoint_image h ⟨_, mem_range_self _, rfl⟩⟩

private def backward (p : ↥(underlyingᶜ)) : Family :=
  adjoin ⟨extension p.val, fun h ↦ p.property (Or.inl ((extension_mem_principals_iff _).mp h))⟩

/-- The unused ultrafilters can be assigned bijectively to the countably infinite
subsets so that each is a new closure point of its assigned subset. -/
theorem complement_selection :
    ∃ y : Family ≃ ↥(underlyingᶜ), ∀ S, (y S).val ∈ eligible S := by
  have hf : Function.Injective forward := by
    intro S T he
    have h := extension_involutive.injective (congrArg Subtype.val he)
    have h' := enumeration.symm.injective (inj h)
    exact Subtype.ext (Set.image_injective.mpr extension_involutive.injective
      (congrArg Subtype.val h'))
  have hg : Function.Injective backward := by
    intro p q h
    exact Subtype.ext (extension_involutive.injective (congrArg Subtype.val (adjoin_injective h)))
  have hp : ∀ S, (forward S).val ∈ eligible S := by
    intro S
    have h := eligible_first (reflect S)
    refine ⟨?_, ?_⟩
    · have hc := image_closure_subset_closure_image continuous_extension
        (Set.mem_image_of_mem extension h.1)
      apply closure_mono _ hc
      rintro _ ⟨_, ⟨x, hx, rfl⟩, rfl⟩
      rwa [extension_involutive]
    · rintro (hs | hs)
      · apply h.2
        exact Or.inl ⟨_, hs, extension_involutive _⟩
      · exact (forward S).property (Or.inl hs)
  have hq : ∀ p : ↥(underlyingᶜ), p.val ∈ eligible (backward p) := by
    intro p
    refine ⟨closure_mono (subset_insert _ principals) (denseRange_pure p.val), ?_⟩
    rintro ((he | h) | h)
    · exact extension_ne p.val he.symm
    · exact p.property (Or.inl h)
    · exact p.property (Or.inl h)
  obtain ⟨f, hbij, h⟩ := Function.Embedding.schroeder_bernstein_of_rel hf hg
    (fun S p ↦ p.val ∈ eligible S) hp hq
  exact ⟨Equiv.ofBijective f hbij, h⟩

/-- Novák's selected part and its complement in the remainder are both indexed by
the countably infinite subsets of the ambient space, with each indexed point
in the closure of its index but outside the index itself. -/
theorem partition_selection :
    ∃ x : Family ≃ ↥selected, ∃ y : Family ≃ ↥(underlyingᶜ),
      ∀ S, (x S).val ∈ eligible S ∧ (y S).val ∈ eligible S := by
  obtain ⟨y, hy⟩ := complement_selection
  let x := enumeration.symm.trans (Equiv.ofInjective chosen inj)
  exact ⟨x, y, fun S ↦ ⟨eligible_first S, hy S⟩⟩

end TopologyByExample.NovakSpace

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.NovakProperties
section _Consolidated_006

/-!
# Initial grid properties of Novak's space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Cardinal Topology TopologicalSpace
namespace TopologyByExample.NovakSpace

/-- The principal point associated to a natural number. -/
def nat (n : ℕ) : Carrier := ⟨pure n, Or.inl (mem_range_self n)⟩

instance : Nonempty Carrier := ⟨nat 0⟩

/-- Novak's space is separable, with the principal points as a countable dense set. -/
theorem separableSpace : SeparableSpace Carrier := by
  refine ⟨⟨range nat, countable_range _, Subtype.dense_iff.2 ?_⟩⟩
  rw [← range_comp]
  exact fun _ _ ↦ denseRange_pure.closure_range ▸ mem_univ _

/-- Novak's space is extremally disconnected as a dense subspace of beta N. -/
theorem extremallyDisconnected : ExtremallyDisconnected Carrier :=
  have := StoneCechNaturals.extremallyDisconnected
  ExtremallyDisconnected.of_dense dense_underlying

/-- Novak's space is not compact, since its square is not countably compact. -/
theorem not_compactSpace : ¬CompactSpace Carrier := by
  intro h
  let := h
  exact not_countablyCompactSpace_square inferInstance

/-- Novak's space is not sequentially compact. -/
theorem not_seqCompactSpace : ¬SeqCompactSpace Carrier := by
  intro h
  let := h
  exact not_countablyCompactSpace_square inferInstance

/-- Novak's space is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Carrier := by
  intro h
  let := h
  exact not_seqCompactSpace inferInstance

/-- Novak's space is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace Carrier := by
  intro h
  let := h
  have hd : DiscreteTopology Carrier := by
    apply discreteTopology_iff_isOpen_singleton.mpr
    intro x
    obtain ⟨K, hK, hx⟩ := exists_compact_mem_nhds x
    exact isOpen_singleton_of_finite_mem_nhds x hx (finite_of_isCompact hK)
  let := hd
  exact not_firstCountableTopology inferInstance

/-- Novak's space is not sigma compact, since its compact subsets are finite. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Carrier := by
  intro h
  let := h
  have hc : (univ : Set Carrier).Countable := by
    rw [← iUnion_compactCovering]
    exact countable_iUnion fun n ↦
      (finite_of_isCompact (isCompact_compactCovering Carrier n)).countable
  have hm : Cardinal.mk Carrier ≤ ℵ₀ := mk_le_aleph0_iff.mpr (countable_univ_iff.mp hc)
  rw [cardinal_carrier] at hm
  exact NovakAccumulation.aleph0_lt_kappa.not_ge hm

/-- The carrier is larger than the continuum. -/
theorem not_cardinalityContinuum : ¬CardinalityContinuum Carrier := by
  unfold CardinalityContinuum
  rw [cardinal_carrier]
  exact (cantor continuum).ne'

/-- The carrier is not smaller than the continuum. -/
theorem not_cardinalityLessThanContinuum : ¬CardinalityLessThanContinuum Carrier := by
  unfold CardinalityLessThanContinuum
  rw [cardinal_carrier]
  exact (cantor continuum).le.not_gt

/-- The cardinality bound by two to the continuum is attained. -/
theorem cardinalityAtMostTwoToContinuum : CardinalityAtMostTwoToContinuum Carrier :=
  cardinal_carrier.le

/-- Every principal point is isolated. -/
theorem isOpen_singleton_nat (n : ℕ) : IsOpen ({nat n} : Set Carrier) := by
  have he : {nat n} = Subtype.val ⁻¹' {u : Ultrafilter ℕ | {n} ∈ u} := by
    ext x
    constructor
    · rintro rfl
      simp [nat]
    · intro hx
      apply Set.mem_singleton_iff.mpr
      apply Subtype.ext
      exact KatetovSubspace.eq_pure_of_singleton_mem hx
  rw [he]
  exact (ultrafilter_isOpen_basic {n}).preimage continuous_subtypeVal

/-- Novak's space has isolated points. -/
theorem hasIsolatedPoint : HasIsolatedPoint Carrier := ⟨nat 0, isOpen_singleton_nat 0⟩

end TopologyByExample.NovakSpace

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.NovakProducts
section _Consolidated_007

/-!
# The non-pseudocompact square of Novák's space

The restricted involution graph is an infinite closed set of isolated points.
Thus the square admits an unbounded continuous real-valued function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.NovakSpace
open NovakAccumulation NovakInvolution

/-- The restricted involution graph is infinite. -/
theorem infinite_graph : graph.Infinite := by
  intro h
  exact principals_infinite (image_graph ▸ h.image (fun z ↦ z.1.val))

/-- Every point of the restricted involution graph is isolated in the square. -/
theorem isOpen_singleton_of_mem_graph {z : Carrier × Carrier} (hz : z ∈ graph) :
    IsOpen ({z} : Set (Carrier × Carrier)) := by
  have hx : z.1.val ∈ principals := image_graph ▸ mem_image_of_mem _ hz
  obtain ⟨n, hn⟩ := hx
  have hfst : z.1 = nat n := Subtype.ext hn.symm
  have hsnd : z.2 = nat (swap n) := by
    apply Subtype.ext
    change z.2.val = pure (swap n)
    change extension z.1.val = z.2.val at hz
    rw [← hn, extension_pure] at hz
    exact hz.symm
  have hz' : z = (nat n, nat (swap n)) := Prod.ext hfst hsnd
  rw [hz', ← singleton_prod_singleton]
  exact (isOpen_singleton_nat n).prod (isOpen_singleton_nat (swap n))

/-- Novák's square is not pseudocompact. -/
theorem not_pseudocompactSpace_square : ¬PseudocompactSpace (Carrier × Carrier) :=
  not_pseudocompactSpace_of_isClosed_of_isOpen_singleton infinite_graph isClosed_graph
    (fun _ hz ↦ isOpen_singleton_of_mem_graph hz)

end TopologyByExample.NovakSpace

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.NovakPair
section _Consolidated_008

/-!
# The Novák–Terasaka pair

Novák's subspace and its image under the adjacent-integer involution are
countably compact Tychonoff subspaces of βℕ. They intersect precisely in the
principal points, and their product is not pseudocompact. The two factors are
homeomorphic; this construction does not require another space study.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.NovakSpace
open NovakAccumulation NovakInvolution

/-- The second factor of the Novák–Terasaka pair, as a subset of βℕ. -/
def conjugate : Set (Ultrafilter ℕ) := extension '' underlying

/-- The involution identifies Novák's space with the second factor. -/
def conjugateHomeomorph : Carrier ≃ₜ conjugate := homeomorph.image underlying

/-- The second factor is countably compact. -/
theorem isCountablyCompact_conjugate : IsCountablyCompact conjugate :=
  isCountablyCompact_underlying.image continuous_extension

/-- The second factor is a countably compact space. -/
instance : CountablyCompactSpace conjugate :=
  isCountablyCompact_iff_countablyCompactSpace.mp isCountablyCompact_conjugate

/-- The factors intersect precisely in the principal ultrafilters. -/
theorem underlying_inter_conjugate : underlying ∩ conjugate = principals := by
  ext p
  constructor
  · rintro ⟨hp, q, hq, hqp⟩
    rcases hp with hp | hp
    · exact hp
    rcases hq with hq | hq
    · exact hqp ▸ (extension_mem_principals_iff q).mpr hq
    · exact False.elim (disjoint_left.mp selected_disjoint_image hp ⟨q, hq, hqp⟩)
  · intro hp
    exact ⟨Or.inl hp,
      extension p, Or.inl ((extension_mem_principals_iff p).mpr hp), extension_involutive p⟩

/-- The product of the pair is homeomorphic to Novák's square. -/
def pairHomeomorph : (Carrier × Carrier) ≃ₜ (Carrier × conjugate) :=
  (Homeomorph.refl Carrier).prodCongr conjugateHomeomorph

/-- The product of the Novák–Terasaka pair is not pseudocompact. -/
theorem not_pseudocompactSpace_pair : ¬PseudocompactSpace (Carrier × conjugate) := by
  intro h
  let := h
  exact not_pseudocompactSpace_square
    (PseudocompactSpace.of_surjective pairHomeomorph.symm.continuous
      pairHomeomorph.symm.surjective)

/-- The product of the Novák–Terasaka pair is not countably compact. -/
theorem not_countablyCompactSpace_pair : ¬CountablyCompactSpace (Carrier × conjugate) := by
  intro h
  let := h
  exact not_pseudocompactSpace_pair inferInstance

/-- There are countably compact Tychonoff subspaces of βℕ meeting precisely in ℕ
whose product is not countably compact. -/
theorem exists_countablyCompact_pair :
    ∃ X₀ X₁ : Set (Ultrafilter ℕ), IsCountablyCompact X₀ ∧ IsCountablyCompact X₁ ∧
      T35Space X₀ ∧ T35Space X₁ ∧ X₀ ∩ X₁ = principals ∧
      ¬CountablyCompactSpace (X₀ × X₁) :=
  ⟨underlying, conjugate, isCountablyCompact_underlying, isCountablyCompact_conjugate,
    inferInstance, inferInstance, underlying_inter_conjugate, not_countablyCompactSpace_pair⟩

end TopologyByExample.NovakSpace

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.NovakScattered
section _Consolidated_009

/-!
# Novak's space is not scattered

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.NovakSpace
open NovakAccumulation

/-- Every basic neighbourhood of a selected point contains another selected point. -/
theorem selected_basic_neighbour {p : Ultrafilter ℕ} (hp : p ∈ selected)
    {A : Set ℕ} (hA : A ∈ p) : ∃ q ∈ selected, A ∈ q ∧ q ≠ p := by
  classical
  have hAI : A.Infinite := by
    intro hfin
    obtain ⟨n, _, hn⟩ := Ultrafilter.eq_pure_of_finite_mem hfin hA
    exact disjoint_left.mp selected_disjoint_principals hp ⟨n, hn.symm⟩
  let e := hAI.natEmbedding
  let E : Set ℕ := range (fun n ↦ (e (2 * n)).val)
  let O : Set ℕ := range (fun n ↦ (e (2 * n + 1)).val)
  have hi (k : ℕ) : Function.Injective (fun n ↦ (e (2 * n + k)).val) := by
    intro m n he
    have := e.injective (Subtype.ext he)
    omega
  have hEO : Disjoint E O := by
    apply disjoint_left.mpr
    rintro _ ⟨m, rfl⟩ ⟨n, hn⟩
    have := e.injective (Subtype.ext hn)
    omega
  obtain ⟨T, hTA, hTI, hTp⟩ : ∃ T : Set ℕ, T ⊆ A ∧ T.Infinite ∧ T ∉ p := by
    by_cases hE : E ∈ p
    · refine ⟨O, ?_, infinite_range_of_injective (hi 1), ?_⟩
      · rintro _ ⟨n, rfl⟩; exact (e _).property
      · intro hO
        have he := Ultrafilter.nonempty_of_mem (inter_mem hE hO)
        exact he.ne_empty hEO.inter_eq
    · refine ⟨E, ?_, ?_, hE⟩
      · rintro _ ⟨n, rfl⟩; exact (e _).property
      · simpa only [Nat.add_zero] using infinite_range_of_injective (hi 0)
  let B : Set (Ultrafilter ℕ) := (pure : ℕ → Ultrafilter ℕ) '' T
  have hBI : B.Infinite := hTI.image Ultrafilter.pure_injective.injOn
  obtain ⟨q, hq, hqc, -⟩ := meets_accumulation ⟨B, (to_countable T).image _, hBI⟩
  have hBT : B ⊆ {u : Ultrafilter ℕ | T ∈ u} := by
    rintro _ ⟨n, hn, rfl⟩
    exact hn
  have hTq : T ∈ q := closure_minimal hBT (ultrafilter_isClosed_basic T) hqc
  exact ⟨q, hq, mem_of_superset hTq hTA, fun he ↦ hTp (he ▸ hTq)⟩

/-- The selected nonprincipal points have no isolated points in their subspace. -/
theorem preperfect_selected : Preperfect selected := by
  apply preperfect_iff_nhds.mpr
  intro p hp U hU
  obtain ⟨_, ⟨A, rfl⟩, hA, hAU⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp hU
  obtain ⟨q, hq, hAq, hqp⟩ := selected_basic_neighbour hp hA
  exact ⟨q, ⟨hAU hAq, hq⟩, hqp⟩

/-- Novak's space is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace Carrier := by
  intro h
  let := h
  obtain ⟨p, hp, -⟩ := meets_accumulation ⟨principals, principals_countable, principals_infinite⟩
  have hs : selected ⊆ range (Subtype.val : Carrier → Ultrafilter ℕ) := by
    intro q hq
    exact ⟨⟨q, Or.inr hq⟩, rfl⟩
  obtain ⟨q, hq, U, hU, hUs⟩ :=
    ScatteredSpace.exists_isolated_of_isEmbedding IsEmbedding.subtypeVal hs ⟨p, hp⟩
  obtain ⟨r, hr, hrq⟩ := preperfect_iff_nhds.mp preperfect_selected q hq U hU
  exact hrq (hUs hr)

end TopologyByExample.NovakSpace

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.NovakCompleteNormal
section _Consolidated_010

/-!
# A continuum-sized discrete subspace of Novak's space

The binary-branch coding is supplied by `StoneCechNaturals`; here the points
are selected by Novak's recursion rather than by a fixed free ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Cardinal Topology TopologicalSpace
namespace TopologyByExample.NovakSpace
open NovakAccumulation StoneCechNaturals

/-- A selected nonprincipal ultrafilter contains no finite set. -/
theorem selected_notMem_finite {p : Ultrafilter ℕ} (hp : p ∈ selected)
    {A : Set ℕ} (hA : A.Finite) : A ∉ p := by
  intro hm
  obtain ⟨n, _, hn⟩ := Ultrafilter.eq_pure_of_finite_mem hA hm
  exact disjoint_left.mp selected_disjoint_principals hp ⟨n, hn.symm⟩

/-- The countable set of principal points coding the initial segments of a branch. -/
def branchFamily (f : ℕ → Bool) : Family :=
  ⟨range (fun n ↦ (pure (branchCode f n) : Ultrafilter ℕ)), countable_range _,
    infinite_range_of_injective (Ultrafilter.pure_injective.comp (branchCode_injective f))⟩

/-- A selected accumulation point of the principal points coding a branch. -/
def branchPoint (f : ℕ → Bool) : Carrier :=
  ⟨(meets_accumulation (branchFamily f)).choose,
    Or.inr (meets_accumulation (branchFamily f)).choose_spec.1⟩

/-- The branch point belongs to the selected range. -/
theorem branchPoint_selected (f : ℕ → Bool) : (branchPoint f).val ∈ selected :=
  (meets_accumulation (branchFamily f)).choose_spec.1

/-- The branch support belongs to its chosen accumulation point. -/
theorem branchPoint_mem (f : ℕ → Bool) : range (branchCode f) ∈ (branchPoint f).val := by
  have hs : (branchFamily f).val ⊆ {u : Ultrafilter ℕ | range (branchCode f) ∈ u} := by
    rintro _ ⟨n, rfl⟩
    exact mem_range_self n
  exact closure_minimal hs (ultrafilter_isClosed_basic _)
    (meets_accumulation (branchFamily f)).choose_spec.2.1

/-- Among the branch points, a branch support selects exactly its own point. -/
theorem branchPoint_mem_iff {f g : ℕ → Bool} :
    range (branchCode f) ∈ (branchPoint g).val ↔ f = g := by
  constructor
  · intro h
    by_contra hfg
    exact selected_notMem_finite (branchPoint_selected g) (finite_range_branchCode_inter hfg)
      (inter_mem h (branchPoint_mem g))
  · rintro rfl
    exact branchPoint_mem f

/-- Distinct branches give distinct points of Novak's space. -/
theorem branchPoint_injective : Function.Injective branchPoint := by
  intro f g h
  exact branchPoint_mem_iff.mp (h ▸ branchPoint_mem f)

/-- The branch points form a discrete subspace of Novak's space. -/
instance : DiscreteTopology (range branchPoint) := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  rintro ⟨_, f, rfl⟩
  refine isOpen_induced_iff.mpr ⟨{x : Carrier | range (branchCode f) ∈ x.val},
    (ultrafilter_isOpen_basic _).preimage continuous_subtypeVal, ?_⟩
  ext ⟨_, g, rfl⟩
  simp [branchPoint_mem_iff, Subtype.ext_iff, branchPoint_injective.eq_iff, eq_comm]

/-- The discrete branch subspace has cardinality continuum. -/
theorem cardinal_branchPoints : #(range branchPoint) = continuum := by
  rw [mk_range_eq _ branchPoint_injective]
  simp

/-- Novak's space contains a discrete subspace of cardinality continuum. -/
theorem exists_discrete_continuum :
    ∃ S : Set Carrier, DiscreteTopology S ∧ Cardinal.mk S = continuum :=
  ⟨range branchPoint, inferInstance, cardinal_branchPoints⟩

/-- Novak's space is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace Carrier := by
  have := NovakSpace.separableSpace
  exact not_completelyNormalSpace_of_continuum_le_mk cardinal_branchPoints.ge

end TopologyByExample.NovakSpace

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.NovakNormalReduction
section _Consolidated_011

/-!
# An extension obstruction to normality of Novak's space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.NovakSpace
open NovakAccumulation

/-- The principal ultrafilters form an open subset of beta N. -/
theorem isOpen_principals : IsOpen principals := by
  apply isOpen_iff_mem_nhds.mpr
  rintro p ⟨n, rfl⟩
  refine mem_of_superset ((ultrafilter_isOpen_basic {n}).mem_nhds (by simp)) ?_
  intro q hq
  exact ⟨n, (KatetovSubspace.eq_pure_of_singleton_mem hq).symm⟩

/-- The selected points are dense in the nonprincipal remainder. -/
theorem closure_selected : closure selected = principalsᶜ := by
  apply Subset.antisymm
  · exact closure_minimal (disjoint_left.mp selected_disjoint_principals)
      isOpen_principals.isClosed_compl
  · intro p hp
    apply mem_closure_iff_nhds.mpr
    intro U hU
    obtain ⟨_, ⟨A, rfl⟩, hA, hAU⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp hU
    have hi : A.Infinite := by
      intro hfin
      obtain ⟨n, _, hn⟩ := Ultrafilter.eq_pure_of_finite_mem hfin hA
      exact hp ⟨n, hn.symm⟩
    let B : Set (Ultrafilter ℕ) := (pure : ℕ → Ultrafilter ℕ) '' A
    have hB : B.Infinite := hi.image Ultrafilter.pure_injective.injOn
    obtain ⟨q, hq, hqc, -⟩ := meets_accumulation ⟨B, (to_countable A).image _, hB⟩
    have hs : B ⊆ {u : Ultrafilter ℕ | A ∈ u} := by
      rintro _ ⟨n, hn, rfl⟩
      exact hn
    exact ⟨q, hAU (closure_minimal hs (ultrafilter_isClosed_basic A) hqc), hq⟩

/-- The selected set omits a nonprincipal ultrafilter. -/
theorem exists_remainder_not_selected :
    ∃ p : Ultrafilter ℕ, p ∉ principals ∧ p ∉ selected := by
  obtain ⟨q, hq, -, -⟩ :=
    meets_accumulation ⟨principals, principals_countable, principals_infinite⟩
  refine ⟨NovakInvolution.extension q, ?_, ?_⟩
  · intro hp
    exact disjoint_left.mp selected_disjoint_principals hq
      ((extension_mem_principals_iff q).mp hp)
  · intro hp
    exact disjoint_left.mp selected_disjoint_image hp ⟨q, hq, rfl⟩

/-- The selected points as a closed subset of the carrier. -/
def selectedPart : Set Carrier := {x | x.val ∈ selected}

/-- The selected part is closed in Novak's space. -/
theorem isClosed_selectedPart : IsClosed selectedPart := by
  have he : selectedPart = Subtype.val ⁻¹' principalsᶜ := by
    ext x
    constructor
    · intro hx
      exact disjoint_left.mp selected_disjoint_principals hx
    · intro hx
      exact x.property.resolve_left hx
  rw [he]
  exact isOpen_principals.isClosed_compl.preimage continuous_subtypeVal

/-- The principal points are dense in the carrier. -/
theorem denseRange_nat : DenseRange nat := by
  apply Subtype.dense_iff.mpr
  rw [← range_comp]
  exact fun _ _ ↦ denseRange_pure.closure_range ▸ mem_univ _

/-- Maps from Novak's space to a compact Hausdorff target extend across beta N. -/
theorem exists_extension_compact {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    (f : C(Carrier, Y)) : ∃ g : C(Ultrafilter ℕ, Y), ∀ x : Carrier, g x.val = f x := by
  let g : C(Ultrafilter ℕ, Y) :=
    ⟨Ultrafilter.extend (fun n ↦ f (nat n)), continuous_ultrafilter_extend _⟩
  refine ⟨g, ?_⟩
  have he : (fun x : Carrier ↦ g x.val) = f :=
    denseRange_nat.equalizer (g.continuous.comp continuous_subtypeVal) f.continuous
      (by funext n; exact ultrafilter_extend_pure _ n)
  exact congrFun he

/-- Normality would extend every continuous interval-valued map on the selected part to beta N. -/
theorem selected_extension_of_normal (hn : NormalSpace Carrier)
    (f : C(selectedPart, unitInterval)) :
    ∃ g : C(Ultrafilter ℕ, unitInterval), ∀ x : selectedPart, g x.val.val = f x := by
  let := hn
  let fr : C(selectedPart, ℝ) :=
    ⟨fun x ↦ (f x).val, continuous_subtypeVal.comp f.continuous⟩
  obtain ⟨hr, hm, hh⟩ := fr.exists_restrict_eq_forall_mem_of_closed
    (fun x ↦ (f x).property) (show (unitInterval : Set ℝ).Nonempty from ⟨0, by simp⟩)
    isClosed_selectedPart
  let h : C(Carrier, unitInterval) := ⟨fun x ↦ ⟨hr x, hm x⟩, hr.continuous.subtype_mk _⟩
  obtain ⟨g, hg⟩ := exists_extension_compact h
  refine ⟨g, fun x ↦ (hg x.val).trans ?_⟩
  apply Subtype.ext
  exact congrArg (fun k : C(selectedPart, ℝ) ↦ k x) hh

/-- A nonextendible interval-valued function on the selected part obstructs normality. -/
theorem not_normalSpace_of_nonextension
    (h : ∃ f : C(selectedPart, unitInterval),
      ∀ g : C(Ultrafilter ℕ, unitInterval), ∃ x : selectedPart, g x.val.val ≠ f x) :
    ¬ NormalSpace Carrier := by
  intro hn
  obtain ⟨f, hf⟩ := h
  obtain ⟨g, hg⟩ := selected_extension_of_normal hn f
  obtain ⟨x, hx⟩ := hf g
  exact hx (hg x)

end TopologyByExample.NovakSpace

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.NovakNotNormal
section _Consolidated_012

/-!
# Novak's space is not normal

We show, without any set-theoretic hypothesis beyond ZFC, that Novak's space `Carrier` is not
normal. The argument uses only three properties of the selected points: every countably infinite
subset of `βℕ` has a selected point in its closure, no selected point is principal, and the
selected set is disjoint from its image under the adjacent-integer involution.

Write `π m` for the first coordinate of the unpairing of `m`, so that the fibres of `π` partition
`ℕ` into infinitely many infinite sets.

* For each `n` choose a selected point `c n` containing the fibre over `n`.
* Some selected point `p` lies in the closure of the involution's image of `{c n}` without
  belonging to it; its image `q` lies in the closure `K` of `{c n}` and outside the space.
* Every point `y` of `K` is determined by its image under `π`: a set `E` belongs to `y` exactly
  when `y` contains the preimage of `{n | E ∈ c n}`. So `K` meets the closed set `F` of
  ultrafilters with the same image under `π` as `q` only in `q`.
* Every basic neighbourhood of `q` contains infinitely many points of `F`, obtained as images of
  the ultrafilter `map π q` under sections of `π`; hence it contains a selected point of `F`.
* A Urysohn function separating the traces of `K` and `F` on the space would extend over `βℕ`
  and take both values `0` and `1` at `q`.

## Main statements

* `TopologyByExample.NovakSpace.injOn_map_closure_range`: points of the closure of the range of
  `c` are determined by their images under `π`.
* `TopologyByExample.NovakSpace.exists_selected_map_eq`: given a prescribed image `u` under `π`,
  a selected point with image `u` in every basic neighbourhood `{y | E ∈ y}` such that
  `{n | E ∈ c n} ∈ u`.
* `TopologyByExample.NovakSpace.not_normalSpace`: Novak's space is not normal.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.NovakSpace
open NovakAccumulation NovakInvolution

/-- The first coordinate of the unpairing of a natural number. Its fibres partition `ℕ` into
infinitely many infinite sets. -/
def fibreIndex (m : ℕ) : ℕ := (Nat.unpair m).1

/-- The pair `(n, k)` lies in the fibre over `n`. -/
theorem fibreIndex_pair (n k : ℕ) : fibreIndex (Nat.pair n k) = n := by
  simp [fibreIndex]

/-- Each fibre of `fibreIndex` is infinite. -/
theorem infinite_fibreIndex_fibre (n : ℕ) : (fibreIndex ⁻¹' {n}).Infinite := by
  refine (infinite_range_of_injective (f := Nat.pair n)
    fun k j h ↦ (Nat.pair_eq_pair.mp h).2).mono ?_
  rintro _ ⟨k, rfl⟩
  exact fibreIndex_pair n k

/-- If each `c n` contains the fibre of `π` over `n`, then a point `y` of the closure of the range
of `c` contains a set `E` exactly when it contains the preimage of `{n | E ∈ c n}`. -/
theorem mem_iff_of_mem_closure_range {α β : Type*} {π : α → β} {c : β → Ultrafilter α}
    (hc : ∀ n, π ⁻¹' {n} ∈ c n) {y : Ultrafilter α} (hy : y ∈ closure (range c))
    (E : Set α) : E ∈ y ↔ π ⁻¹' {n | E ∈ c n} ∈ y := by
  let W : Set α := {m | m ∈ E ↔ E ∈ c (π m)}
  have hW : W ∈ y := by
    refine closure_minimal ?_ (ultrafilter_isClosed_basic W) hy
    rintro _ ⟨n, rfl⟩
    by_cases hn : E ∈ c n
    · refine mem_of_superset (inter_mem hn (hc n)) ?_
      rintro m ⟨hmE, hm⟩
      change m ∈ E ↔ E ∈ c (π m)
      rw [show π m = n from hm]
      exact iff_of_true hmE hn
    · refine mem_of_superset (inter_mem (Ultrafilter.compl_mem_iff_notMem.mpr hn) (hc n)) ?_
      rintro m ⟨hmE, hm⟩
      change m ∈ E ↔ E ∈ c (π m)
      rw [show π m = n from hm]
      exact iff_of_false hmE hn
  exact Filter.congr_sets hW

/-- If each `c n` contains the fibre of `π` over `n`, then the image under `π` is injective on the
closure of the range of `c`. -/
theorem injOn_map_closure_range {α β : Type*} {π : α → β} {c : β → Ultrafilter α}
    (hc : ∀ n, π ⁻¹' {n} ∈ c n) : InjOn (Ultrafilter.map π) (closure (range c)) := by
  intro y hy z hz h
  refine Ultrafilter.ext fun E ↦ ?_
  rw [mem_iff_of_mem_closure_range hc hy, mem_iff_of_mem_closure_range hc hz,
    ← Ultrafilter.mem_map, ← Ultrafilter.mem_map, h]

/-- The ultrafilters with a given image under a map form a closed set. -/
theorem isClosed_setOf_map_eq {α β : Type*} (π : α → β) (u : Ultrafilter β) :
    IsClosed {y : Ultrafilter α | Ultrafilter.map π y = u} :=
  isClosed_singleton.preimage (NovakInvolution.continuous_map π)

open Classical in
/-- A point of the fibre of `fibreIndex` over `n` indexed by `k`, chosen inside `E` whenever `E`
meets that fibre in an infinite set; different indices give different points. -/
private def fibrePoint (E : Set ℕ) (k n : ℕ) : ℕ :=
  if h : (E ∩ fibreIndex ⁻¹' {n}).Infinite then (h.natEmbedding _ k).val else Nat.pair n k

/-- The point `fibrePoint E k n` lies in the fibre over `n`. -/
private theorem fibreIndex_fibrePoint (E : Set ℕ) (k n : ℕ) :
    fibreIndex (fibrePoint E k n) = n := by
  unfold fibrePoint
  split_ifs with h
  · exact (h.natEmbedding _ k).property.2
  · exact fibreIndex_pair n k

/-- The point `fibrePoint E k n` lies in `E` when `E` meets the fibre over `n` infinitely. -/
private theorem fibrePoint_mem {E : Set ℕ} {n : ℕ} (h : (E ∩ fibreIndex ⁻¹' {n}).Infinite) (k : ℕ) :
    fibrePoint E k n ∈ E := by
  unfold fibrePoint
  split_ifs
  exact (h.natEmbedding _ k).property.1

/-- Different indices `k` give disjoint sets of fibre points. -/
private theorem eq_of_fibrePoint_eq {E : Set ℕ} {k j n m : ℕ}
    (h : fibrePoint E k n = fibrePoint E j m) : k = j := by
  have hnm : n = m := by
    rw [← fibreIndex_fibrePoint E k n, h, fibreIndex_fibrePoint]
  subst hnm
  unfold fibrePoint at h
  split_ifs at h with hi
  · exact (hi.natEmbedding _).injective (Subtype.ext h)
  · exact (Nat.pair_eq_pair.mp h).2

/-- Each fibre of `fibreIndex` is contained in a selected point. -/
theorem exists_selected_fibre (n : ℕ) : ∃ p ∈ selected, fibreIndex ⁻¹' {n} ∈ p := by
  obtain ⟨p, hp, hpc, -⟩ := meets_accumulation ⟨pure '' (fibreIndex ⁻¹' {n}),
    (to_countable _).image _, (infinite_fibreIndex_fibre n).image Ultrafilter.pure_injective.injOn⟩
  refine ⟨p, hp, closure_minimal ?_ (ultrafilter_isClosed_basic _) hpc⟩
  rintro _ ⟨m, hm, rfl⟩
  exact hm

/-- Suppose each `c n` is selected and contains the fibre over `n`. If `E` belongs to `c n` for
`u`-almost every `n`, then some selected point contains `E` and has image `u` under
`fibreIndex`. -/
theorem exists_selected_map_eq {c : ℕ → Ultrafilter ℕ} (hcs : ∀ n, c n ∈ selected)
    (hc : ∀ n, fibreIndex ⁻¹' {n} ∈ c n) {u : Ultrafilter ℕ} {E : Set ℕ}
    (hE : {n | E ∈ c n} ∈ u) :
    ∃ y ∈ selected, Ultrafilter.map fibreIndex y = u ∧ E ∈ y := by
  let w : ℕ → Ultrafilter ℕ := fun k ↦ Ultrafilter.map (fibrePoint E k) u
  have hmap (k : ℕ) : Ultrafilter.map fibreIndex (w k) = u := by
    have he : fibreIndex ∘ fibrePoint E k = id := funext (fibreIndex_fibrePoint E k)
    simp only [w, Ultrafilter.map_map, he, Ultrafilter.map_id]
  have hmem (k : ℕ) : E ∈ w k := by
    refine Ultrafilter.mem_map.mpr (mem_of_superset hE fun n hn ↦ fibrePoint_mem ?_ k)
    exact fun hfin ↦ selected_notMem_finite (hcs n) hfin (inter_mem hn (hc n))
  have hrange (k : ℕ) : range (fibrePoint E k) ∈ w k := by
    exact Filter.range_mem_map
  have hinj : Function.Injective w := by
    intro k j hkj
    have hk := hrange k
    rw [hkj] at hk
    obtain ⟨_, ⟨n, rfl⟩, ⟨m, hm⟩⟩ := Ultrafilter.nonempty_of_mem (inter_mem hk (hrange j))
    exact eq_of_fibrePoint_eq hm.symm
  obtain ⟨y, hy, hyc, -⟩ :=
    meets_accumulation ⟨range w, countable_range w, infinite_range_of_injective hinj⟩
  have hsub : range w ⊆ {y | Ultrafilter.map fibreIndex y = u} ∩ {y | E ∈ y} := by
    rintro _ ⟨k, rfl⟩
    exact ⟨hmap k, hmem k⟩
  have hyK := closure_minimal hsub
    ((isClosed_setOf_map_eq _ _).inter (ultrafilter_isClosed_basic E)) hyc
  exact ⟨y, hy, hyK.1, hyK.2⟩

/-- Novak's space is not normal. -/
theorem not_normalSpace : ¬ NormalSpace Carrier := by
  intro hn
  choose c hcs hc using exists_selected_fibre
  have hcinj : Function.Injective c := by
    intro n m h
    have hm := hc m
    rw [← h] at hm
    obtain ⟨x, hxn, hxm⟩ := Ultrafilter.nonempty_of_mem (inter_mem (hc n) hm)
    exact hxn.symm.trans hxm
  let C : Set (Ultrafilter ℕ) := range c
  have hCi : C.Infinite := infinite_range_of_injective hcinj
  obtain ⟨p, hp, hpc, -⟩ := meets_accumulation ⟨extension '' C, (countable_range c).image _,
    hCi.image extension_involutive.injective.injOn⟩
  have hqC : extension p ∈ closure C := by
    change p ∈ closure (homeomorph '' C) at hpc
    rwa [← homeomorph.image_closure, homeomorph.image_eq_preimage_symm] at hpc
  have hqX : extension p ∉ underlying := by
    rintro (hq | hq)
    · exact disjoint_left.mp selected_disjoint_principals hp
        ((extension_mem_principals_iff p).mp hq)
    · exact disjoint_left.mp selected_disjoint_image hq ⟨p, hp, rfl⟩
  let F : Set (Ultrafilter ℕ) :=
    {y | Ultrafilter.map fibreIndex y = Ultrafilter.map fibreIndex (extension p)}
  have hqF : extension p ∈ closure (selected ∩ F) := by
    refine mem_closure_iff_nhds.mpr fun U hU ↦ ?_
    obtain ⟨_, ⟨E, rfl⟩, hE, hEU⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp hU
    have hN : {n | E ∈ c n} ∈ Ultrafilter.map fibreIndex (extension p) :=
      Ultrafilter.mem_map.mpr ((mem_iff_of_mem_closure_range hc hqC E).mp hE)
    obtain ⟨y, hy, hyF, hyE⟩ := exists_selected_map_eq hcs hc hN
    exact ⟨y, hEU hyE, hy, hyF⟩
  let A : Set Carrier := Subtype.val ⁻¹' closure C
  let B : Set Carrier := Subtype.val ⁻¹' F
  have hA : IsClosed A := isClosed_closure.preimage continuous_subtypeVal
  have hB : IsClosed B := (isClosed_setOf_map_eq _ _).preimage continuous_subtypeVal
  have hAB : Disjoint A B := disjoint_left.mpr fun x hxA hxB ↦
    hqX (injOn_map_closure_range hc hxA hqC hxB ▸ x.property)
  obtain ⟨f, hf0, hf1, hf01⟩ := exists_continuous_zero_one_of_isClosed hA hB hAB
  let h : C(Carrier, unitInterval) := ⟨fun x ↦ ⟨f x, hf01 x⟩, f.continuous.subtype_mk _⟩
  obtain ⟨g, hg⟩ := exists_extension_compact h
  have h0 : extension p ∈ g ⁻¹' {0} := by
    refine closure_minimal ?_ (isClosed_singleton.preimage g.continuous) hqC
    rintro _ ⟨n, rfl⟩
    let x : Carrier := ⟨c n, Or.inr (hcs n)⟩
    change g x.val = 0
    rw [hg x]
    exact Subtype.ext (hf0 (subset_closure (mem_range_self n) : x.val ∈ closure C))
  have h1 : extension p ∈ g ⁻¹' {1} := by
    refine closure_minimal ?_ (isClosed_singleton.preimage g.continuous) hqF
    rintro y ⟨hy, hyF⟩
    let x : Carrier := ⟨y, Or.inr hy⟩
    change g x.val = 1
    rw [hg x]
    exact Subtype.ext (hf1 (show x.val ∈ F from hyF))
  have h01 : (0 : unitInterval) = 1 := (mem_singleton_iff.mp h0).symm.trans h1
  exact zero_ne_one h01

end TopologyByExample.NovakSpace

end

end _Consolidated_012

-- Source: TopologyByExample.Spaces.NovakTightness
section _Consolidated_013

/-!
# Uncountable tightness of Novák's space

Every subspace of `βℕ` meeting every infinite closed set has uncountable tightness.
A continuous surjection of `βℕ` onto its cube gives two spare coordinates. One makes
the fibres of the projection onto the first two coordinates infinite, so they meet the
subspace. The other ensures that a closure point in the first coordinate can be lifted
to a closure point in the subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

private abbrev U := Ultrafilter ℕ

private theorem exists_cube_surjection : ∃ f : U → (U × U) × U, Continuous f ∧
    Function.Surjective f := by
  have : SeparableSpace U := StoneCechNaturals.separableSpace
  obtain ⟨f, ⟨hf, he⟩, -⟩ := StoneCechNaturals.existsUnique_continuous_comp_pure_eq
    (denseSeq ((U × U) × U))
  refine ⟨f, hf, fun x ↦ ?_⟩
  have hx := denseRange_denseSeq ((U × U) × U) x
  rw [← he] at hx
  exact closure_minimal (range_comp_subset_range _ _) (isCompact_range hf).isClosed hx

private theorem infinite_of_image_univ {K : Set U} {g : U → U}
    (hg : ∀ y, ∃ x ∈ K, g x = y) : K.Infinite := by
  intro h
  have hsub : NovakAccumulation.principals ⊆ g '' K := fun y _ ↦ hg y
  exact NovakAccumulation.principals_infinite ((h.image g).subset hsub)

/-- A subspace of the ultrafilter space meeting every infinite closed set cannot have
countable tightness. -/
theorem not_countablyTightSpace_of_meets_infinite_closed {S : Set (Ultrafilter ℕ)}
    (hS : ∀ K : Set (Ultrafilter ℕ), IsClosed K → K.Infinite → ∃ x ∈ S, x ∈ K) :
    ¬CountablyTightSpace S := by
  intro h
  obtain ⟨f, hf, hsur⟩ := exists_cube_surjection
  let g : U → U × U := fun x ↦ (f x).1
  have hg : Continuous g := hf.fst
  have hp : ∀ y, ∃ x ∈ S, g x = y := by
    intro y
    apply hS (g ⁻¹' {y}) (isClosed_singleton.preimage hg)
    apply infinite_of_image_univ (g := fun x ↦ (f x).2)
    intro z
    obtain ⟨x, hx⟩ := hsur (y, z)
    exact ⟨x, congrArg Prod.fst hx, congrArg Prod.snd hx⟩
  apply CompactHausdorff.not_countablyTight_ultrafilter_nat
  refine ⟨fun A p hA ↦ ?_⟩
  let B : Set S := {x | (g x.val).1 ∈ A}
  let L := closure (Subtype.val '' B)
  have hL : IsClosed L := isClosed_closure
  have hcov : A ×ˢ (univ : Set U) ⊆ g '' L := by
    rintro ⟨a, z⟩ ⟨ha, -⟩
    obtain ⟨x, hx, hxg⟩ := hp (a, z)
    refine ⟨x, subset_closure ⟨⟨x, hx⟩, ?_, rfl⟩, hxg⟩
    change (g x).1 ∈ A
    rwa [hxg]
  let K := L ∩ (fun x ↦ (g x).1) ⁻¹' {p}
  have hK : K.Infinite := by
    apply infinite_of_image_univ (g := fun x ↦ (g x).2)
    intro z
    have hz : (p, z) ∈ closure (A ×ˢ (univ : Set U)) := by
      rw [closure_prod_eq, closure_univ]
      exact ⟨hA, trivial⟩
    obtain ⟨x, hx, hxg⟩ := closure_minimal hcov (hL.isCompact.image hg).isClosed hz
    exact ⟨x, ⟨hx, congrArg Prod.fst hxg⟩, congrArg Prod.snd hxg⟩
  obtain ⟨x, hx, hxL, hxp⟩ := hS K (hL.inter (isClosed_singleton.preimage hg.fst)) hK
  have hcl : (⟨x, hx⟩ : S) ∈ closure B := by
    rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
    exact hxL
  obtain ⟨C, hc, hcnt, hmem⟩ := h.out _ _ hcl
  let k : S → U := fun y ↦ (g y.val).1
  refine ⟨k '' C, image_subset_iff.mpr hc, hcnt.image _, ?_⟩
  have he : k ⟨x, hx⟩ = p := hxp
  rw [← he]
  exact image_closure_subset_closure_image (hg.fst.comp continuous_subtypeVal)
    (mem_image_of_mem k hmem)

namespace NovakSpace

/-- Every compact subset of Novák's space is finite. -/
theorem anticompactSpace : AnticompactSpace Carrier :=
  ⟨fun _ ↦ finite_of_isCompact⟩

/-- Novák's space fails countable tightness because it meets every infinite closed subset
of the ambient ultrafilter space. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Carrier := by
  apply not_countablyTightSpace_of_meets_infinite_closed
  intro K hK hi
  obtain ⟨B, hB, hc, hb⟩ := hi.exists_subset_countable_infinite
  obtain ⟨p, hp, hpc, -⟩ := meets_accumulation ⟨B, hc, hb⟩
  exact ⟨p, Or.inr hp, closure_minimal hB hK hpc⟩

end NovakSpace

end TopologyByExample

end

end _Consolidated_013

-- Source: TopologyByExample.Spaces.DoubleNovak
section _Consolidated_014

/-!
# Doubling a nonprincipal point of Novák's space

Splitting one point into finitely many origins preserves both countable compactness
and anticompactness. For a nonprincipal ultrafilter in Novák's space, doubling it also
gives a pair of points without disjoint neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

namespace WithOrigins

variable {X I : Type*} [TopologicalSpace X] {p : X}

/-- The finitely many countably compact sheets cover the space. -/
theorem countablyCompactSpace [CountablyCompactSpace X] [Finite I] :
    CountablyCompactSpace (WithOrigins X p I) := by
  refine ⟨?_⟩
  rw [← iUnion_range_chart]
  apply isCountablyCompact_iUnion
  intro i
  rw [← image_univ]
  exact CountablyCompactSpace.isCountablyCompact_univ.image (continuous_chart i)

/-- Projection sends a compact subset to a finite set, with each point lifted to at most one
point per sheet. -/
theorem anticompactSpace [AnticompactSpace X] [Finite I] :
    AnticompactSpace (WithOrigins X p I) where
  finite_of_isCompact K hK := by
    have h := AnticompactSpace.finite_of_isCompact _ (hK.image continuous_proj)
    have hf : (sheets (proj '' K) : Set (WithOrigins X p I)).Finite :=
      finite_iUnion fun i ↦ h.image (chart i)
    apply hf.subset
    intro q hq
    obtain ⟨x, i, rfl⟩ := exists_mk q
    exact mem_iUnion.mpr ⟨i, x, mem_image_of_mem proj hq, rfl⟩

/-- Projection retracts the space onto any one sheet, so countable tightness descends. -/
theorem countablyTightSpace_of_withOrigins [Nonempty I]
    [h : CountablyTightSpace (WithOrigins X p I)] : CountablyTightSpace X := by
  obtain ⟨i⟩ := ‹Nonempty I›
  refine ⟨fun A x hx ↦ ?_⟩
  have hcl : chart i x ∈ closure (chart i '' A : Set (WithOrigins X p I)) :=
    image_closure_subset_closure_image (continuous_chart i) (mem_image_of_mem _ hx)
  obtain ⟨C, hc, hcnt, hmem⟩ := h.out _ _ hcl
  refine ⟨proj '' C, ?_, hcnt.image _,
    image_closure_subset_closure_image continuous_proj (mem_image_of_mem _ hmem)⟩
  rintro _ ⟨z, hz, rfl⟩
  obtain ⟨y, hy, rfl⟩ := hc hz
  exact hy

end WithOrigins

/-- Countable tightness can be checked on the open sheets. -/
theorem WithOrigins.countablyTightSpace {X I : Type*} [TopologicalSpace X] [T1Space X]
    [h : CountablyTightSpace X] {p : X} : CountablyTightSpace (WithOrigins X p I) := by
  refine ⟨fun A q hq ↦ ?_⟩
  obtain ⟨x, i, rfl⟩ := exists_mk q
  have hx : x ∈ closure (chart i ⁻¹' A) :=
    (isOpenMap_chart i).preimage_closure_subset_closure_preimage hq
  obtain ⟨B, hB, hc, hb⟩ := h.out _ _ hx
  exact ⟨chart i '' B, image_subset_iff.mpr hB, hc.image _,
    image_closure_subset_closure_image (continuous_chart i) (mem_image_of_mem _ hb)⟩

namespace DoubleNovak

open NovakSpace NovakAccumulation

/-- Fix a nonprincipal point of Novák's space. -/
def point : Carrier :=
  let S : Family := ⟨principals, principals_countable, principals_infinite⟩
  ⟨(meets_accumulation S).choose, Or.inr (meets_accumulation S).choose_spec.1⟩

/-- The chosen ultrafilter is in the closure of the principal points. -/
theorem point_neBot : (𝓝[≠] point).NeBot := by
  have hn : point.val ∉ principals :=
    (meets_accumulation ⟨principals, principals_countable, principals_infinite⟩).choose_spec.2.2
  rw [← mem_closure_iff_nhdsWithin_neBot, IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
  refine closure_mono ?_ (denseRange_pure point.val)
  rintro _ ⟨n, rfl⟩
  refine ⟨⟨pure n, Or.inl (mem_range_self n)⟩, ?_, rfl⟩
  intro he
  exact hn ⟨n, congrArg Subtype.val he⟩

/-- Novák's space with a nonprincipal point doubled. -/
abbrev Space := WithOrigins Carrier point Bool

/-- Points are closed in the doubled space. -/
theorem t1Space : T1Space Space := inferInstance

/-- The distinct origins have no disjoint neighbourhoods. -/
theorem not_t2Space : ¬T2Space Space :=
  have := point_neBot
  WithOrigins.not_t2Space

/-- The doubled space is countably compact. -/
theorem countablyCompactSpace : CountablyCompactSpace Space :=
  WithOrigins.countablyCompactSpace

/-- Compact subsets are finite. -/
theorem anticompactSpace : AnticompactSpace Space :=
  have := NovakSpace.anticompactSpace
  WithOrigins.anticompactSpace

/-- The doubled space fails countable tightness, as does either sheet. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Space :=
  fun _ ↦ NovakSpace.not_countablyTightSpace
    (WithOrigins.countablyTightSpace_of_withOrigins (I := Bool) (p := point))

end DoubleNovak

end TopologyByExample

end

end _Consolidated_014

-- Source: TopologyByExample.Spaces.TightNovak
section _Consolidated_015

/-!
# The countable tightness modification of Novák's space

Declare a set closed if it contains the old closure of each of its countable subsets.
This refines the topology while leaving closures of countable sets unchanged. Applied
to Novák's space it gives a countably tight, countably compact, anticompact Hausdorff
space. Doubling one of its nonprincipal points destroys Hausdorffness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- A copy of a space in which one tests closedness on countable subsets. -/
def CountableModification (X : Type*) := X

namespace CountableModification

variable {X : Type*}

/-- The bijection changing only the topology. -/
def of : X ≃ CountableModification X := Equiv.refl _

variable [TopologicalSpace X]

instance : TopologicalSpace (CountableModification X) where
  IsOpen U := ∀ C : Set X, C.Countable → C ⊆ of ⁻¹' Uᶜ → closure C ⊆ of ⁻¹' Uᶜ
  isOpen_univ C _ h := by
    simp only [compl_univ, preimage_empty, subset_empty_iff] at h
    simp [h]
  isOpen_inter U V hu hv C hc h := by
    rw [compl_inter, preimage_union] at h ⊢
    have hs : C ⊆ (C ∩ of ⁻¹' Uᶜ) ∪ (C ∩ of ⁻¹' Vᶜ) := fun _ hx ↦
      (h hx).imp (fun hy ↦ ⟨hx, hy⟩) (fun hy ↦ ⟨hx, hy⟩)
    refine (closure_mono hs).trans ?_
    rw [closure_union]
    exact union_subset_union (hu _ (hc.mono inter_subset_left) inter_subset_right)
      (hv _ (hc.mono inter_subset_left) inter_subset_right)
  isOpen_sUnion S hS C hc h x hx := by
    rintro ⟨U, hu, hxU⟩
    exact hS U hu C hc (h.trans (preimage_mono
      (compl_subset_compl.mpr (subset_sUnion_of_mem hu)))) hx hxU

/-- A set is closed exactly when it contains the original closure of each countable subset. -/
theorem isClosed_iff {A : Set (CountableModification X)} :
    IsClosed A ↔ ∀ C : Set X, C.Countable → C ⊆ of ⁻¹' A → closure C ⊆ of ⁻¹' A := by
  rw [← isOpen_compl_iff]
  change (∀ C : Set X, C.Countable → C ⊆ of ⁻¹' Aᶜᶜ → closure C ⊆ of ⁻¹' Aᶜᶜ) ↔ _
  rw [compl_compl]

/-- The closure in the new topology is the union of the original closures of countable
subsets. -/
theorem mem_closure_iff {x : X} {A : Set (CountableModification X)} :
    of x ∈ closure A ↔ ∃ C ⊆ of ⁻¹' A, C.Countable ∧ x ∈ closure C := by
  constructor
  · let H := {y : CountableModification X | ∃ C ⊆ of ⁻¹' A, C.Countable ∧ of.symm y ∈ closure C}
    have hA : A ⊆ H := by
      intro y hy
      refine ⟨{of.symm y}, singleton_subset_iff.mpr ?_, countable_singleton _,
        subset_closure (mem_singleton _)⟩
      simpa using hy
    have hH : IsClosed H := by
      rw [isClosed_iff]
      intro B hb hs
      have : Countable B := hb.to_subtype
      have hex : ∀ b : B, ∃ C ⊆ of ⁻¹' A, C.Countable ∧ b.val ∈ closure C := by
        intro b
        simpa [H] using hs b.property
      choose C hc hcnt hcl using hex
      intro y hy
      change ∃ C ⊆ of ⁻¹' A, C.Countable ∧ of.symm (of y) ∈ closure C
      rw [Equiv.symm_apply_apply]
      refine ⟨⋃ b, C b, iUnion_subset hc, countable_iUnion hcnt, ?_⟩
      exact closure_minimal (fun z hz ↦ closure_mono (subset_iUnion C ⟨z, hz⟩)
        (hcl ⟨z, hz⟩)) isClosed_closure hy
    exact fun hx ↦ by simpa [H] using closure_minimal hA hH hx
  · rintro ⟨C, hs, hc, hx⟩
    exact isClosed_iff.mp isClosed_closure C hc (hs.trans (preimage_mono subset_closure)) hx

/-- Forgetting the modification is continuous. -/
theorem continuous_symm : Continuous (of.symm : CountableModification X → X) := by
  rw [continuous_iff_isClosed]
  intro A ha
  rw [isClosed_iff]
  intro C _ hs
  exact closure_minimal (show C ⊆ A from hs) ha

/-- Closures of countable sets are unchanged. -/
theorem mem_closure_countable {C : Set X} (hc : C.Countable) {x : X} :
    of x ∈ closure (of '' C) ↔ x ∈ closure C := by
  rw [mem_closure_iff, preimage_image_eq _ of.injective]
  exact ⟨fun ⟨_, hs, _, hx⟩ ↦ closure_mono hs hx, fun hx ↦ ⟨C, subset_refl _, hc, hx⟩⟩

/-- The modification has countable tightness. -/
theorem countablyTightSpace : CountablyTightSpace (CountableModification X) := by
  refine ⟨fun A y hy ↦ ?_⟩
  obtain ⟨x, rfl⟩ := of.surjective y
  obtain ⟨C, hs, hc, hx⟩ := mem_closure_iff.mp hy
  exact ⟨of '' C, image_subset_iff.mpr hs, hc.image _, (mem_closure_countable hc).mpr hx⟩

/-- Hausdorffness is preserved by refinement. -/
instance t2Space [T2Space X] : T2Space (CountableModification X) :=
  T2Space.of_injective_continuous of.symm.injective continuous_symm

/-- Compact subsets remain compact in the original topology. -/
theorem anticompactSpace [AnticompactSpace X] : AnticompactSpace (CountableModification X) where
  finite_of_isCompact _ hk :=
    (AnticompactSpace.finite_of_isCompact _ (hk.image continuous_symm)).of_finite_image
      of.symm.injective.injOn

/-- Each sequence retains its cluster points, since each tail has countable range. -/
theorem mapClusterPt_iff {u : ℕ → X} {x : X} :
    MapClusterPt (of x) atTop (of ∘ u) ↔ MapClusterPt x atTop u := by
  rw [mapClusterPt_atTop_iff_forall_mem_closure, mapClusterPt_atTop_iff_forall_mem_closure]
  exact forall_congr' fun i ↦ by
    simpa only [image_image, Function.comp_def] using
      mem_closure_countable (x := x) ((Ici i).to_countable.image u)

/-- Countable compactness is preserved. -/
theorem countablyCompactSpace [CountablyCompactSpace X] :
    CountablyCompactSpace (CountableModification X) := by
  refine ⟨IsCountablyCompact.of_seq_clusterPt fun u _ ↦ ?_⟩
  obtain ⟨x, -, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
    (of.symm ∘ u) (by simp)
  refine ⟨of x, trivial, ?_⟩
  simpa [Function.comp_def] using mapClusterPt_iff.mpr hx

end CountableModification

namespace TightNovak

/-- The countable tightness modification of Novák's space. -/
abbrev Space := CountableModification NovakSpace.Carrier

/-- The principal points are still present. -/
theorem nonempty : Nonempty Space :=
  ⟨CountableModification.of (⟨pure 0, Or.inl (mem_range_self 0)⟩ : NovakSpace.Carrier)⟩

/-- The space still contains all the natural numbers. -/
theorem not_finite : ¬Finite Space := by
  let f : ℕ → NovakSpace.Carrier := fun n ↦ ⟨pure n, Or.inl (mem_range_self n)⟩
  have hf : Function.Injective f := fun _ _ h ↦ Ultrafilter.pure_injective (congrArg Subtype.val h)
  exact not_finite_iff_infinite.mpr
    (Infinite.of_injective _ (CountableModification.of.injective.comp hf))

/-- The finer topology is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- Countable tightness holds by construction. -/
theorem countablyTightSpace : CountablyTightSpace Space :=
  CountableModification.countablyTightSpace

/-- Every countably infinite set retains its accumulation points. -/
theorem countablyCompactSpace : CountablyCompactSpace Space :=
  CountableModification.countablyCompactSpace

/-- Compact subsets are finite in the original topology. -/
theorem anticompactSpace : AnticompactSpace Space :=
  have := NovakSpace.anticompactSpace
  CountableModification.anticompactSpace

end TightNovak

namespace DoubleTightNovak

/-- The nonprincipal point used in doubled Novák's space, now in the finer topology. -/
noncomputable def point : TightNovak.Space := CountableModification.of DoubleNovak.point

/-- The principal points are countable and dense, so the chosen point remains nonisolated. -/
theorem point_neBot : (𝓝[≠] point).NeBot := by
  let f : ℕ → NovakSpace.Carrier := fun n ↦ ⟨pure n, Or.inl (mem_range_self n)⟩
  have hn : DoubleNovak.point.val ∉ NovakAccumulation.principals :=
    (NovakSpace.meets_accumulation ⟨NovakAccumulation.principals,
      NovakAccumulation.principals_countable,
      NovakAccumulation.principals_infinite⟩).choose_spec.2.2
  have hx : DoubleNovak.point ∈ closure (range f) := by
    rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, ← range_comp]
    exact denseRange_pure DoubleNovak.point.val
  rw [← mem_closure_iff_nhdsWithin_neBot]
  refine closure_mono ?_
    ((CountableModification.mem_closure_countable (countable_range f)).mpr hx)
  rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩ he
  exact hn ⟨n, congrArg Subtype.val (CountableModification.of.injective he)⟩

/-- The modified space with a nonprincipal point doubled. -/
abbrev Space := WithOrigins TightNovak.Space point Bool

/-- The two origins witness nonemptiness. -/
theorem nonempty : Nonempty Space := inferInstance

/-- Each sheet is infinite. -/
theorem not_finite : ¬Finite Space := fun _ ↦
  TightNovak.not_finite (Finite.of_injective (WithOrigins.chart false : TightNovak.Space → Space)
    (WithOrigins.chart_injective false))

/-- All points are closed. -/
theorem t1Space : T1Space Space := inferInstance

/-- The two origins have no disjoint neighbourhoods. -/
theorem not_t2Space : ¬T2Space Space :=
  have := point_neBot
  WithOrigins.not_t2Space

/-- Countable tightness holds on each open sheet. -/
theorem countablyTightSpace : CountablyTightSpace Space :=
  have := TightNovak.countablyTightSpace
  WithOrigins.countablyTightSpace

/-- There are two countably compact sheets. -/
theorem countablyCompactSpace : CountablyCompactSpace Space :=
  have := TightNovak.countablyCompactSpace
  WithOrigins.countablyCompactSpace

/-- Compact subsets project onto finite sets. -/
theorem anticompactSpace : AnticompactSpace Space :=
  have := TightNovak.anticompactSpace
  WithOrigins.anticompactSpace

end DoubleTightNovak

end TopologyByExample

end

end _Consolidated_015

-- Source: TopologyByExample.Spaces.TightNovakSeparation
section _Consolidated_016

/-!
# Regularity of the countable tightness modification

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CountableModification

variable {X : Type*} [TopologicalSpace X] [SeparableSpace X]

omit [SeparableSpace X] in
/-- Countable dense traces determine all closures of open sets. -/
theorem closure_trace {U : Set (CountableModification X)} (hu : IsOpen U)
    {D : Set X} (hd : D.Countable) (he : Dense D) :
    of ⁻¹' closure U = closure (D ∩ of ⁻¹' U) := by
  have hden : Dense (of '' D) := by
    rintro y
    obtain ⟨x, rfl⟩ := of.surjective y
    exact (mem_closure_countable hd).mpr (he x)
  have h : U ⊆ closure (of '' (D ∩ of ⁻¹' U)) := by
    rw [image_inter_preimage]
    exact fun y hy ↦ hu.closure_inter ⟨hden y, hy⟩
  ext x
  change of x ∈ closure U ↔ _
  rw [← mem_closure_countable (hd.mono (inter_subset_left (t := of ⁻¹' U)))]
  exact ⟨fun hx ↦ closure_minimal h isClosed_closure hx,
    fun hx ↦ closure_mono (image_subset_iff.mpr inter_subset_right) hx⟩

/-- A regular countable modification of a separable space has the original topology. -/
theorem continuous_of_regular [RegularSpace (CountableModification X)] :
    Continuous (of : X → CountableModification X) := by
  obtain ⟨D, hd, he⟩ := exists_countable_dense X
  rw [continuous_def]
  intro U hu
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨F, hf, hfc, hfU⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds (show of x ∈ U from hx))
  obtain ⟨V, hvf, hv, hxv⟩ := mem_nhds_iff.mp hf
  let W := (closure (D \ of ⁻¹' V))ᶜ
  have hxo : x ∈ W := fun h ↦
    (isClosed_iff.mp hv.isClosed_compl _ (hd.mono sdiff_subset)
      (sdiff_subset_compl _ (of ⁻¹' V)) h) hxv
  have hwo : IsOpen W := isClosed_closure.isOpen_compl
  refine Filter.mem_of_superset (hwo.mem_nhds hxo) ?_
  have hsub : D ∩ W ⊆ D ∩ of ⁻¹' V := by
    rintro y ⟨hy, hw⟩
    exact ⟨hy, by_contra fun hn ↦ hw (subset_closure ⟨hy, hn⟩)⟩
  have hW : W ⊆ closure (D ∩ of ⁻¹' V) :=
    fun y hy ↦ closure_mono hsub (hwo.closure_inter ⟨he y, hy⟩)
  rw [← closure_trace hv hd he] at hW
  exact hW.trans (preimage_mono ((closure_minimal hvf hfc).trans hfU))

/-- Regularity forces the original space to have countable tightness. -/
theorem tight_of_regular [RegularSpace (CountableModification X)] : CountablyTightSpace X := by
  constructor
  intro A x hx
  have h : of x ∈ closure (of '' A) :=
    closure_minimal (show A ⊆ of ⁻¹' closure (of '' A) from
      image_subset_iff.mp (show of '' A ⊆ closure (of '' A) from subset_closure))
      (isClosed_closure.preimage continuous_of_regular) hx
  rw [mem_closure_iff, preimage_image_eq _ of.injective] at h
  exact h

/-- A countable dense set is still dense after the modification. -/
theorem separableSpace : SeparableSpace (CountableModification X) := by
  obtain ⟨D, hd, he⟩ := exists_countable_dense X
  refine ⟨of '' D, hd.image _, fun y ↦ ?_⟩
  obtain ⟨x, rfl⟩ := of.surjective y
  exact (mem_closure_countable hd).mpr (he x)

/-- In a separable extremally disconnected space the modification preserves open closures. -/
theorem extremallyDisconnected [ExtremallyDisconnected X] :
    ExtremallyDisconnected (CountableModification X) := by
  obtain ⟨D, hd, he⟩ := exists_countable_dense X
  constructor
  intro U hu
  let W := (closure (D \ of ⁻¹' U))ᶜ
  have ho : IsOpen W := isClosed_closure.isOpen_compl
  have huW : of ⁻¹' U ⊆ W := fun x hx h ↦
    (isClosed_iff.mp hu.isClosed_compl _ (hd.mono sdiff_subset)
      (sdiff_subset_compl _ (of ⁻¹' U)) h) hx
  have hsub : D ∩ W ⊆ D ∩ of ⁻¹' U := by
    rintro y ⟨hy, hw⟩
    exact ⟨hy, by_contra fun hn ↦ hw (subset_closure ⟨hy, hn⟩)⟩
  have heq : of ⁻¹' closure U = closure W := by
    rw [closure_trace hu hd he]
    exact le_antisymm (closure_mono (inter_subset_right.trans huW))
      (closure_minimal (fun y hy ↦ closure_mono hsub (ho.closure_inter ⟨he y, hy⟩))
        isClosed_closure)
  have h := (ExtremallyDisconnected.open_closure W ho).preimage continuous_symm
  rw [← heq, preimage_preimage] at h
  exact h

end TopologyByExample.CountableModification

namespace TopologyByExample.TightNovak

open CountableModification

/-- The countable refinement separates distinct points by clopens. -/
theorem totallySeparatedSpace : TotallySeparatedSpace Space := by
  exact totallySeparatedSpace_of_injective (continuous_subtypeVal.comp continuous_symm)
    (Subtype.val_injective.comp of.symm.injective)

/-- Novák's original topology is separable and has uncountable tightness. -/
theorem not_regularSpace : ¬RegularSpace Space := by
  intro h
  have := NovakSpace.separableSpace
  exact NovakSpace.not_countablyTightSpace tight_of_regular

/-- The principal ultrafilters remain dense. -/
theorem separableSpace : SeparableSpace Space :=
  have := NovakSpace.separableSpace
  CountableModification.separableSpace

/-- The modified space is still extremally disconnected. -/
theorem extremallyDisconnected : ExtremallyDisconnected Space :=
  have := NovakSpace.separableSpace
  have := NovakSpace.extremallyDisconnected
  CountableModification.extremallyDisconnected

/-- Principal ultrafilters remain isolated. -/
theorem hasIsolatedPoint : HasIsolatedPoint Space := by
  refine ⟨of (NovakSpace.nat 0), ?_⟩
  exact
    (NovakSpace.isOpen_singleton_nat 0).preimage continuous_symm

open Cardinal

/-- The modification does not change the cardinality. -/
theorem cardinality : #Space = 2 ^ 𝔠 :=
  (mk_congr (of (X := NovakSpace.Carrier)).symm).trans NovakSpace.cardinal_carrier

/-- The cardinality exceeds the continuum. -/
theorem not_cardinalityAtMostContinuum : ¬ #Space ≤ 𝔠 :=
  not_le.mpr (cardinality.symm ▸ cantor 𝔠)

end TopologyByExample.TightNovak

end

end _Consolidated_016
