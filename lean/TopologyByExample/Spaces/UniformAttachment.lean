/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiagonalSequenceLine
public import TopologyByExample.Spaces.UniformUltrafilterOmegaOne
public import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Theorems.SizeTwoGapResolutions
import Batteries.Linter.Basic
import Batteries.Linter.Misc
import Mathlib.Tactic.TypeStar

/-!
# Attaching an ultrafilter along a subset of a totally disconnected space

We allow the ultrafilter in the cap construction to live on any set. A uniform
ultrafilter on an uncountable set obstructs every countable dispersion set.
The closed subspace can independently obstruct countable metacompactness,
coherence and uniqueness of sequential limits.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample

/-- Coherence descends along closed embeddings. Saturating in the ambient space
preserves compactness and does not enlarge the trace of a saturated subset. -/
theorem _root_.Topology.IsClosedEmbedding.coherentSpace {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [CoherentSpace Y] {e : X → Y}
    (he : IsClosedEmbedding e) : CoherentSpace X where
  isCompact_inter K L hK hsK hL hsL := by
    have trace (S : Set X) (hs : IsSaturated S) : e ⁻¹' saturation (e '' S) = S := by
      refine Subset.antisymm (fun x hx ↦ ?_) (fun x hx ↦
        subset_saturation _ (mem_image_of_mem e hx))
      rw [← show saturation S = S from hs]
      apply mem_sInter.mpr
      rintro U ⟨hu, hsu⟩
      obtain ⟨V, hv, rfl⟩ := he.isOpen_iff.mp hu
      exact mem_sInter.mp hx V ⟨hv, image_subset_iff.mpr hsu⟩
    have hc := CoherentSpace.isCompact_inter _ _
      (IsCompact.saturation (hK.image he.continuous)) (isSaturated_saturation _)
      (IsCompact.saturation (hL.image he.continuous)) (isSaturated_saturation _)
    simpa only [preimage_inter, trace K hsK, trace L hsL] using he.isCompact_preimage hc

/-- Adjoin the carrier of an ultrafilter to a space along a marked subset. -/
@[nolint unusedArguments]
def UltrafilterAttachment {A : Type*} {D : Type*} (_F : Ultrafilter A) (_K : Set D) := A ⊕ D

namespace UltrafilterAttachment

variable {A : Type*} {D : Type*} {F : Ultrafilter A} {K : Set D}

/-- The ultrafilter part. -/
def core (a : A) : UltrafilterAttachment F K := Sum.inl a

/-- The closed copy of the given space. -/
def base (d : D) : UltrafilterAttachment F K := Sum.inr d

/-- Points at which every neighbourhood must have large trace in the core. -/
def marked : UltrafilterAttachment F K → Prop := Sum.elim (fun _ ↦ True) (· ∈ K)

instance [Nontrivial D] : Nontrivial (UltrafilterAttachment F K) :=
  (show Function.Injective (base (F := F) (K := K)) from Sum.inr_injective).nontrivial

variable [TopologicalSpace D]

instance : TopologicalSpace (UltrafilterAttachment F K) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ ∀ x ∈ U, marked x → core ⁻¹' U ∈ F
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ univ_mem⟩
  isOpen_inter U V hu hv := ⟨hu.1.inter hv.1, fun x hx hm ↦
    inter_mem (hu.2 x hx.1 hm) (hv.2 x hx.2 hm)⟩
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    · rintro x ⟨U, hu, hx⟩ hm
      exact mem_of_superset ((hs U hu).2 x hx hm) (preimage_mono (subset_sUnion_of_mem hu))

/-- The two tests defining openness. -/
theorem isOpen_iff {U : Set (UltrafilterAttachment F K)} :
    IsOpen U ↔ IsOpen (base ⁻¹' U) ∧ ∀ x ∈ U, marked x → core ⁻¹' U ∈ F := Iff.rfl

/-- The original space embeds as a closed subspace. -/
theorem isClosedEmbedding_base : IsClosedEmbedding (base (F := F) (K := K)) := by
  apply IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
  refine ⟨continuous_def.mpr (fun U hu ↦ hu.1), Sum.inr_injective, ?_⟩
  intro C hc
  apply isOpen_compl_iff.mp
  refine ⟨?_, fun _ _ _ ↦ ?_⟩
  · rw [preimage_compl, preimage_image_eq _ (show Function.Injective base from Sum.inr_injective)]
    exact hc.isOpen_compl
  · refine mem_of_superset univ_mem ?_
    rintro a _ ⟨d, _, h⟩
    exact Sum.inr_ne_inl h

/-- If every nonempty clopen set meets the marked subset, the attachment is connected. -/
theorem preconnected_of_hits (hits : ∀ S : Set D, IsClopen S → S.Nonempty → (S ∩ K).Nonempty) :
    PreconnectedSpace (UltrafilterAttachment F K) := by
  have large (U : Set (UltrafilterAttachment F K)) (hu : IsClopen U) (hne : U.Nonempty) :
      core ⁻¹' U ∈ F := by
    obtain ⟨a | d, hx⟩ := hne
    · exact hu.isOpen.2 _ hx trivial
    · obtain ⟨k, hk, hm⟩ := hits _ (hu.preimage isClosedEmbedding_base.continuous) ⟨d, hx⟩
      exact hu.isOpen.2 (base k) hk hm
  apply preconnectedSpace_iff_clopen.mpr
  intro U hu
  by_cases h : U.Nonempty
  · right
    rw [← compl_empty_iff, ← not_nonempty_iff_eq_empty]
    exact fun hc ↦ F.compl_notMem_iff.mpr (large U hu h) (large _ hu.compl hc)
  · exact Or.inl (not_nonempty_iff_eq_empty.mp h)

/-- A preconnected subset meeting the core in a small set is a singleton or empty. -/
theorem subsingleton_of_small [TotallyDisconnectedSpace D]
    {S : Set (UltrafilterAttachment F K)} (hs : IsPreconnected S) (h : core ⁻¹' S ∉ F) :
    S.Subsingleton := by
  have hc : (core ⁻¹' S)ᶜ ∈ F := F.compl_mem_iff_notMem.mpr h
  by_cases ha : ∃ a, core a ∈ S
  · obtain ⟨a, ha⟩ := ha
    let U : Set (UltrafilterAttachment F K) := core '' insert a (core ⁻¹' S)ᶜ
    have hu : IsOpen U := by
      refine ⟨?_, fun _ _ _ ↦ mem_of_superset hc fun b hb ↦
        mem_image_of_mem core (mem_insert_of_mem _ hb)⟩
      have he : base ⁻¹' U = ∅ := by
        apply eq_empty_iff_forall_notMem.mpr
        rintro d ⟨_, _, he⟩
        exact Sum.inl_ne_inr he
      rw [he]
      exact isOpen_empty
    have hv : IsOpen ({core a}ᶜ : Set (UltrafilterAttachment F K)) := by
      refine ⟨?_, fun _ _ _ ↦ mem_of_superset hc fun b hb he ↦
        hb (show core b ∈ S by rwa [show core b = core a from he])⟩
      have he : base ⁻¹' ({core a}ᶜ : Set (UltrafilterAttachment F K)) = univ :=
        eq_univ_of_forall fun _ h ↦ Sum.inr_ne_inl h
      rw [he]
      exact isOpen_univ
    apply (subsingleton_singleton (a := core a)).anti
    intro x hx
    by_contra hne
    have hmem : core a ∈ U := mem_image_of_mem core (mem_insert a _)
    have hcov : S ⊆ U ∪ {core a}ᶜ := fun y _ ↦
      or_iff_not_imp_right.mpr fun h' ↦ (show y = core a from not_not.mp h') ▸ hmem
    obtain ⟨_, hz, ⟨b, hb, rfl⟩, hba⟩ := hs _ _ hu hv hcov ⟨_, ha, hmem⟩ ⟨x, hx, hne⟩
    exact hb.elim (fun he ↦ hba (congrArg core he)) (fun h' ↦ h' hz)
  · have hsub : S ⊆ range base := by
      rintro (a | d) hx
      · exact (ha ⟨a, hx⟩).elim
      · exact mem_range_self d
    rw [← image_preimage_eq_of_subset hsub] at hs ⊢
    exact ((isClosedEmbedding_base.isInducing.isPreconnected_image.mp hs).subsingleton).image _

/-- Two disjoint nondegenerate connected subsets would have intersecting core traces. -/
theorem biconnectedSpace [TotallyDisconnectedSpace D]
    (hits : ∀ S : Set D, IsClopen S → S.Nonempty → (S ∩ K).Nonempty) :
    BiconnectedSpace (UltrafilterAttachment F K) where
  toPreconnectedSpace := preconnected_of_hits hits
  partition_subsingleton S T hs ht hd _ := by
    by_cases h : core ⁻¹' S ∈ F
    · right
      apply subsingleton_of_small ht
      intro h'
      obtain ⟨a, ha, ha'⟩ := F.nonempty_of_mem (inter_mem h h')
      exact disjoint_left.mp hd ha ha'
    · exact Or.inl (subsingleton_of_small hs h)

/-- Deleting a countable set still leaves a large hyperconnected part of the uniform core. -/
theorem not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet (UltrafilterAttachment UniformUltrafilterOmegaOne.ultra K) := by
  rintro ⟨S, hc, ht⟩
  let U := core ⁻¹' Sᶜ
  have hu : U ∈ UniformUltrafilterOmegaOne.ultra := by
    apply UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
    rw [show U = (core ⁻¹' S)ᶜ from rfl, compl_compl]
    exact hc.preimage Sum.inl_injective
  have hp : IsPreconnected (core (K := K) (F := UniformUltrafilterOmegaOne.ultra) '' U) := by
    intro V W hv hw _ hV hW
    obtain ⟨_, ⟨a, _, rfl⟩, ha⟩ := hV
    obtain ⟨_, ⟨b, _, rfl⟩, hb⟩ := hW
    obtain ⟨c, hc', hv', hw'⟩ := Ultrafilter.nonempty_of_mem
      (inter_mem hu (inter_mem (hv.2 _ ha trivial) (hw.2 _ hb trivial)))
    exact ⟨_, mem_image_of_mem _ hc', hv', hw'⟩
  have hs := ht _ (image_preimage_subset core Sᶜ) hp
  apply UniformUltrafilterOmegaOne.notMem_ultra_of_countable _ hu
  exact (hs.preimage Sum.inl_injective).countable.mono (subset_preimage_image _ _)

/-- The single adjoined point disperses the space if the entire base is totally disconnected. -/
theorem hasDispersionPoint [TotallyDisconnectedSpace D]
    (hits : ∀ S : Set D, IsClopen S → S.Nonempty → (S ∩ K).Nonempty) :
    HasDispersionPoint (UltrafilterAttachment (pure () : Ultrafilter Unit) K) where
  toPreconnectedSpace := preconnected_of_hits hits
  exists_point := by
    refine ⟨core (), fun S hS hs ↦ subsingleton_of_small hs ?_⟩
    exact fun h ↦ hS (show core () ∈ S from h) rfl

open SizeTwoGapResolutions

/-- Three summands obstructing covering, separation and cardinality conditions. -/
abbrev Base := DiagonalSequenceLine ⊕ TwoLimitSequence ⊕ DiscreteSuperContinuum

section Obstructions

variable {Y : Type} [TopologicalSpace Y] {e : Base → Y}

/-- A closed copy of the diagonal sequence line prevents countable metacompactness. -/
theorem not_countablyMetacompact (he : IsClosedEmbedding e) :
    ¬ CountablyMetacompactSpace Y := fun _ ↦
  DiagonalSequenceLine.not_countablyMetacompactSpace
    (he.comp IsClosedEmbedding.inl).countablyMetacompactSpace

/-- The two-limit summand prevents coherence. -/
theorem not_coherent (he : IsClosedEmbedding e) : ¬ CoherentSpace Y := fun _ ↦
  DomainTheorySeedValues.twoLimitSequence_not_coherentSpace
    ((he.comp IsClosedEmbedding.inr).comp IsClosedEmbedding.inl).coherentSpace

/-- The two-limit summand prevents uniqueness of sequential limits. -/
theorem not_uniqueSequentialLimits (he : IsClosedEmbedding e) :
    ¬ UniqueSequentialLimitsSpace Y := by
  let f : TwoLimitSequence → Y := e ∘ Sum.inr ∘ Sum.inl
  have hf : IsClosedEmbedding f := (he.comp IsClosedEmbedding.inr).comp IsClosedEmbedding.inl
  intro h
  have hl (i : Bool) := (hf.continuous.tendsto _).comp (TwoLimitSequence.tendsto_nat i)
  have := hf.injective (h.eq_of_tendsto (hl false) (hl true))
  contradiction

/-- The last summand has more than the power of the continuum many points. -/
theorem large (he : IsClosedEmbedding e) : ¬ #Y ≤ 2 ^ Cardinal.continuum := by
  intro h
  apply discreteSuperContinuum_not_cardinalityAtMostTwoToContinuum
  exact (Cardinal.mk_le_of_injective
    ((he.comp IsClosedEmbedding.inr).comp IsClosedEmbedding.inr).injective).trans h

end Obstructions

end UltrafilterAttachment
end TopologyByExample
