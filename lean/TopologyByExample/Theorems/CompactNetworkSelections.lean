/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.LocalCompactTests
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.KNetworkPiBase
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.SmallNetworkBases

/-!
# Compact tests and finite selections from k-networks

On open subspaces where compact sets detect closedness, finite selections
escaping an increasing k-network cover cannot accumulate at a prescribed
point. Fan tightness gives first countability and countable π-character
gives a σ-locally finite π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace CompactTests.OnOpens

/-- Testing relative closedness on compact sets passes to open subspaces. -/
theorem of_open (h : OnOpens X) {S : Set X} (hs : IsOpen S) : OnOpens S := by
  intro V A hv ht
  let f : S → X := Subtype.val
  have he : IsOpenEmbedding f := hs.isOpenEmbedding_subtypeVal
  have hc : IsClosed ((f '' V)ᶜ ∪ f '' A) := by
    apply h _ _ (he.isOpenMap _ hv)
    intro L hl hk
    have hp : f '' (f ⁻¹' L) = L :=
      image_preimage_eq_of_subset (hl.trans (image_subset_range _ _))
    have hk' : IsCompact (f ⁻¹' L) := he.isEmbedding.isCompact_iff.mpr (hp.symm ▸ hk)
    obtain ⟨C, hc, hC⟩ := ht _
      ((preimage_mono hl).trans (he.injective.preimage_image V).subset) hk'
    obtain ⟨D, hd, rfl⟩ := isClosed_induced_iff.mp hc
    refine ⟨D, hd, ?_⟩
    ext y
    by_cases hy : y ∈ L
    · obtain ⟨z, _, rfl⟩ := hl hy
      have hz := Set.ext_iff.mp hC z
      simpa only [mem_inter_iff, mem_preimage, he.injective.mem_set_image, f] using hz
    · simp [hy]
  simpa only [preimage_union, preimage_compl, he.injective.preimage_image] using
    hc.preimage he.continuous

/-- After discarding a finite initial segment, finite selections from complements
of the given sets cannot have x in the closure of their union. -/
theorem avoids_finite_choices (h : OnOpens X) {U : Set X} (hu : IsOpen U)
    {D : ℕ → Set X} (hd : ∀ K ⊆ U, IsCompact K → ∀ᶠ n in atTop, K ⊆ D n)
    {x : X} (hx : x ∈ U) :
    ∃ m, ∀ A : ℕ → Set X, (∀ n, (A n).Finite) → (∀ n, A n ⊆ (D (n + m))ᶜ) →
      x ∉ closure (⋃ n, A n) := by
  obtain ⟨m, hm⟩ := eventually_atTop.mp (hd (saturation {x}) (fun _ hy ↦
    hy U ⟨hu, singleton_subset_iff.mpr hx⟩) (isCompact_saturation_singleton x))
  refine ⟨m, fun A hf ha hcl ↦ ?_⟩
  let C (n : ℕ) := ⋃ y ∈ A n, closure ({y} : Set X)
  have hc (n : ℕ) : IsClosed (C n) :=
    (hf n).isClosed_biUnion fun _ _ ↦ isClosed_closure
  have he : IsClosed (Uᶜ ∪ ⋃ n, C n) := by
    apply h U _ hu
    intro K hs hk
    obtain ⟨r, hr⟩ := eventually_atTop.mp
      (hd (saturation K) (fun _ hy ↦ hy U ⟨hu, hs⟩) (IsCompact.saturation hk))
    refine ⟨⋃ n ∈ Iio r, C n, (finite_Iio r).isClosed_biUnion fun n _ ↦ hc n,
      Subset.antisymm (fun z hz ↦ ⟨hz.1, ?_⟩)
        (inter_subset_inter_right _ (iUnion₂_subset_iUnion _ _))⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hz.2
    refine mem_iUnion₂.mpr ⟨n, mem_Iio.mpr (lt_of_not_ge (fun hn' ↦ ?_)), hn⟩
    obtain ⟨y, hy, hz'⟩ := mem_iUnion₂.mp hn
    exact ha n hy (hr _ (hn'.trans (Nat.le_add_right n m))
      (mem_saturation_iff.mpr ⟨z, hz.1, hz'⟩))
  have hmem : x ∈ Uᶜ ∪ ⋃ n, C n := by
    refine closure_minimal ?_ he hcl
    rintro z hz
    obtain ⟨n, hn⟩ := mem_iUnion.mp hz
    exact Or.inr (mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨z, hn, subset_closure rfl⟩⟩)
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hmem.resolve_left (not_not.mpr hx))
  obtain ⟨y, hy, hz⟩ := mem_iUnion₂.mp hn
  exact ha n hy (hm _ (Nat.le_add_left m n) (mem_saturation_iff.mpr ⟨x, rfl, hz⟩))

/-- Fan tightness gives first countability whenever compact subsets test
closedness on open subspaces. -/
theorem firstCountable [SigmaLocallyFiniteKNetwork X] (h : OnOpens X)
    (hf : FanTightness .fin X) : FirstCountableTopology X := by
  apply SigmaLocallyFiniteKNetwork.firstCountable_of_compact_covers
  intro U hu D hd x hx
  obtain ⟨m, hm⟩ := h.avoids_finite_choices hu hd hx
  by_contra! hn
  have hc (n : ℕ) : x ∈ closure ((D (n + m))ᶜ) := by
    rw [closure_compl, mem_compl_iff, mem_interior_iff_mem_nhds]
    exact hn _
  obtain ⟨A, ha, hfin, hcl⟩ := hf.out x _ hc
  exact hm A hfin ha hcl

/-- A countable k-network on a neighbourhood gives a countable base on
its interior under the same compact test and fan tightness. -/
theorem locallySecondCountable [l : LocallyCountableKNetwork X] (h : OnOpens X)
    (hf : FanTightness .fin X) : LocallySecondCountableSpace X := by
  constructor
  intro x
  obtain ⟨S, hs, hk⟩ := l.out x
  have : CountableKNetwork (interior S) := CountableKNetwork.of_isInducing
    (IsEmbedding.inclusion interior_subset).isInducing
  have : SigmaLocallyFiniteKNetwork (interior S) := SigmaLocallyFiniteKNetwork.of_countable
  have : FirstCountableTopology (interior S) :=
    (h.of_open isOpen_interior).firstCountable (hf.of_isEmbedding IsEmbedding.subtypeVal)
  exact ⟨_, interior_mem_nhds.mpr hs, CountableKNetwork.secondCountable_of_firstCountable⟩

/-- Countable π-character suffices for the π-base conclusion. -/
theorem piBase [SigmaLocallyFiniteKNetwork X] [p : CountablePiCharacter X]
    (h : OnOpens X) : SigmaLocallyFinitePiBase X := by
  apply SigmaLocallyFiniteKNetwork.piBase_of_compact_covers
  rintro U hu ⟨x, hx⟩ D hd
  obtain ⟨m, hm⟩ := h.avoids_finite_choices hu hd hx
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := p.out x
  obtain ⟨b, hB, _⟩ := hr _ hu hx
  have : Nonempty B := ⟨⟨b, hB⟩⟩
  have : Countable B := hc.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat B
  by_contra hn
  have pick (n : ℕ) : ∃ y ∈ (e n).val, y ∉ D (n + m) := by
    obtain ⟨ho, hne⟩ := hb _ (e n).property
    exact not_subset.mp fun hs ↦ hn ⟨_, hne.mono (interior_maximal hs ho)⟩
  choose y hy hmiss using pick
  refine hm (fun n ↦ {y n}) (fun _ ↦ finite_singleton _)
    (fun n ↦ singleton_subset_iff.mpr (hmiss n)) (mem_closure_iff.mpr ?_)
  intro V hv hxv
  obtain ⟨b, hb, hs⟩ := hr _ hv hxv
  obtain ⟨n, hn⟩ := he ⟨b, hb⟩
  have hy' := hy n
  rw [hn] at hy'
  exact ⟨_, hs hy', mem_iUnion.mpr ⟨n, rfl⟩⟩

end CompactTests.OnOpens

open CompactTests

section Generated

variable [CompactlyGeneratedSpace X]

/-- In a compactly generated space fan tightness turns a σ-locally finite
k-network into first countability. -/
theorem SigmaLocallyFiniteKNetwork.firstCountable_of_generated [SigmaLocallyFiniteKNetwork X]
    (h : FanTightness .fin X) : FirstCountableTopology X :=
  onOpens_of_compactlyGenerated.firstCountable h

/-- Local countable k-networks give local second countability under the same hypotheses. -/
theorem LocallyCountableKNetwork.locallySecondCountable_of_generated
    [LocallyCountableKNetwork X] (h : FanTightness .fin X) : LocallySecondCountableSpace X :=
  onOpens_of_compactlyGenerated.locallySecondCountable h

/-- A compactly generated space of countable π-character with a σ-locally
finite k-network has a σ-locally finite π-base. -/
theorem SigmaLocallyFiniteKNetwork.piBase_of_generated [SigmaLocallyFiniteKNetwork X]
    [CountablePiCharacter X] : SigmaLocallyFinitePiBase X :=
  onOpens_of_compactlyGenerated.piBase

end Generated

section Coherent

variable [CompactlyCoherentSpace X] [KCSpace X]

/-- The compact test for compactly coherent KC spaces also gives first countability. -/
theorem SigmaLocallyFiniteKNetwork.firstCountable_of_coherent [SigmaLocallyFiniteKNetwork X]
    (h : FanTightness .fin X) : FirstCountableTopology X :=
  onOpens_of_compactlyCoherent.firstCountable h

/-- A compactly coherent KC space with fan tightness and local countable
k-networks is locally second countable. -/
theorem LocallyCountableKNetwork.locallySecondCountable_of_coherent
    [LocallyCountableKNetwork X] (h : FanTightness .fin X) : LocallySecondCountableSpace X :=
  onOpens_of_compactlyCoherent.locallySecondCountable h

/-- A compactly coherent KC space of countable π-character with a
σ-locally finite k-network has a σ-locally finite π-base. -/
theorem SigmaLocallyFiniteKNetwork.piBase_of_coherent [SigmaLocallyFiniteKNetwork X]
    [CountablePiCharacter X] : SigmaLocallyFinitePiBase X :=
  onOpens_of_compactlyCoherent.piBase

end Coherent

end TopologyByExample
