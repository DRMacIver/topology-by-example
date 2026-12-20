/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedCoarseningMaps
public import TopologyByExample.Theorems.CoarseningLift
public import TopologyByExample.Theorems.CoarseningSingular
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Compact tests on a marked coarsening

All markings of a metrizable space have the same compact sets and admit
the same maps from compactly generated spaces. The compact coincidence
test holds. In contrast, for a nonempty marking weak Hausdorffness is
equivalent to every compact subset of the original space being countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.MarkedCoarsening

open CompactTests

variable {X D : Type*} [TopologicalSpace X] [TopologicalSpace D] {A : Set X}

/-- The equivalence on sequences induces the isomorphisms on the singular
simplicial set, singular homology and homotopy groups via the SeqEquiv API. -/
def seqEquiv [SequentialSpace X] [UniqueSequentialLimitsSpace X] (A : Set X) :
    SeqEquiv X (MarkedCoarsening A) :=
  ⟨of A, continuous_of.seqContinuous, seqContinuous_val⟩

/-- A countable closed set has closed image under the coarsening. -/
theorem isClosed_image (C : Set X) (hc : C.Countable) (hd : IsClosed C) :
    IsClosed (of A '' C) := by
  rw [Equiv.image_eq_preimage_symm]
  exact isClosed_val_preimage hc hd

section Compact

variable [SequentialSpace X] [UniqueSequentialLimitsSpace X]
  (hc : ∀ C : Set X, IsClosed C → IsCountablyCompact C → IsCompact C)

include hc

/-- The compact subsets are unchanged when closed countably compact subsets
of the old space are compact. -/
theorem isCompact_image_iff (C : Set X) : IsCompact (of A '' C) ↔ IsCompact C :=
  isCompact_image_iff_of_countable_closed_images (of A) continuous_of isClosed_image hc C

/-- The same criterion preserves continuity on compactly generated domains. -/
theorem continuous_comp_iff [CompactlyGeneratedSpace D] (f : D → X) :
    Continuous (of A ∘ f) ↔ Continuous f :=
  continuous_comp_iff_of_countable_closed_images (of A) continuous_of isClosed_image hc f

end Compact

variable [MetrizableSpace X]

/-- The equivalence of compact subsets on metrizable inputs. -/
theorem isCompact_iff (C : Set X) : IsCompact (of A '' C) ↔ IsCompact C := by
  have := kcSpace_of_t2Space (X := X)
  have := uniqueSequentialLimitsSpace_of_kcSpace (X := X)
  exact isCompact_image_iff (fun _ _ ↦ isCompact_of_countablyCompact_metrizable) C

/-- Equivalently, the inverse identity preserves compact sets. -/
theorem isCompact_val_image (K : Set (MarkedCoarsening A)) :
    IsCompact (val '' K) ↔ IsCompact K := by
  have h := isCompact_iff (A := A) (val '' K)
  rw [image_image, show (fun x : MarkedCoarsening A ↦ of A x.val) = id from rfl, image_id] at h
  exact h.symm

/-- Maps into a marked metrizable space from compactly generated domains see
exactly the original topology. -/
theorem continuous_iff [CompactlyGeneratedSpace D] (f : D → X) :
    Continuous (of A ∘ f) ↔ Continuous f := by
  have := kcSpace_of_t2Space (X := X)
  have := uniqueSequentialLimitsSpace_of_kcSpace (X := X)
  exact continuous_comp_iff (fun _ _ ↦ isCompact_of_countablyCompact_metrizable) f

/-- The compact Hausdorff coincidence test survives arbitrary markings. -/
theorem kTwoHausdorff : KTwoHausdorff (MarkedCoarsening A) := by
  have := t2_k1h (X := X)
  have := k1h_k2h (X := X)
  exact kTwoHausdorff_of_countable_closed_preimages (f := val) (of A).symm.injective
    (fun _ ↦ isClosed_val_preimage) (fun _ _ ↦ isCompact_of_countablyCompact_metrizable)

/-- In fact any two compact subsets have compact intersection. -/
theorem compact_inter {K L : Set (MarkedCoarsening A)} (hk : IsCompact K) (hl : IsCompact L) :
    IsCompact (K ∩ L) := by
  apply (isCompact_val_image _).mp
  change IsCompact ((of A).symm '' (K ∩ L))
  rw [image_inter (of A).symm.injective]
  exact ((isCompact_val_image _).mpr hk).inter ((isCompact_val_image _).mpr hl)

/-- In particular each marked coarsening of a metrizable space is coherent. -/
theorem coherent : CoherentSpace (MarkedCoarsening A) :=
  ⟨fun _ _ hk _ hl _ ↦ compact_inter hk hl⟩

/-- Countable cofinal families of compact subsets transfer in both directions. -/
theorem hemicompact_iff : Hemicompact (MarkedCoarsening A) ↔ Hemicompact X := by
  constructor
  · rintro ⟨K, hk, h⟩
    refine ⟨fun n ↦ val '' K n, fun n ↦ (isCompact_val_image _).mpr (hk n), fun C hc ↦ ?_⟩
    obtain ⟨n, hn⟩ := h _ ((isCompact_iff (A := A) C).mpr hc)
    exact ⟨n, fun x hx ↦ ⟨mk x, hn (mem_image_of_mem _ hx), rfl⟩⟩
  rintro ⟨K, hk, h⟩
  refine ⟨fun n ↦ of A '' K n, fun n ↦ (isCompact_iff _).mpr (hk n), fun C hc ↦ ?_⟩
  obtain ⟨n, hn⟩ := h _ ((isCompact_val_image C).mpr hc)
  exact ⟨n, fun x hx ↦ ⟨x.val, hn (mem_image_of_mem _ hx), rfl⟩⟩

/-- Compact generation holds exactly in the cases with no change of topology. -/
theorem compactlyGenerated_iff :
    CompactlyGeneratedSpace (MarkedCoarsening A) ↔ A = ∅ ∨ Countable X := by
  constructor
  · intro h
    by_cases ha : A = ∅
    · exact Or.inl ha
    right
    obtain ⟨a, ha⟩ := ne_empty_iff_nonempty.mp ha
    have hv := (continuous_iff (A := A) (val : MarkedCoarsening A → X)).mp continuous_id
    by_contra hc
    have : Uncountable X := ⟨hc⟩
    apply not_isGδ_singleton (subset_closure ha)
    convert (isClosed_singleton (x := a)).isGδ.preimage hv using 1
    ext y
    exact ⟨fun h ↦ congrArg val h, fun h ↦ congrArg mk h⟩
  intro h
  apply compactlyGeneratedSpace_of_coinduced continuous_of
  apply TopologicalSpace.ext
  funext U
  apply propext
  refine ⟨fun ho ↦ ho.1, fun ho ↦ ⟨ho, fun _ ha _ ↦ ?_⟩⟩
  rcases h with rfl | h
  · exact ha.elim
  exact to_countable _

private theorem countable_of_weak [WeakHausdorffSpace (MarkedCoarsening A)]
    {a : X} (ha : a ∈ A) {K : Set X} (hk : IsCompact K) (hn : a ∉ K) : K.Countable := by
  have := isCompact_iff_compactSpace.mp hk
  have hd : IsClosed (of A '' K) := by
    rw [← Subtype.range_coe (s := K), ← range_comp]
    exact WeakHausdorffSpace.isClosed_range (continuous_of.comp continuous_subtypeVal)
  have hc := hd.isOpen_compl.2 a ha (fun h ↦ hn ((of A).injective.mem_set_image.mp h))
  apply hc.mono
  intro x hx hh
  exact hh (mem_image_of_mem (of A) hx)

/-- Weak Hausdorffness at a nonempty marking forces countability of every
compact subset, including those through a mark. -/
theorem countable_compact_of_weak (ha : A.Nonempty)
    [WeakHausdorffSpace (MarkedCoarsening A)] (K : Set X) (hk : IsCompact K) : K.Countable := by
  obtain ⟨a, ha⟩ := ha
  obtain ⟨U, ho, hu⟩ := (isClosed_singleton (x := a)).isGδ.eq_iInter_nat
  have hc (n : ℕ) : (K ∩ (U n)ᶜ).Countable :=
    countable_of_weak ha (hk.inter_right (ho n).isClosed_compl)
      (fun h ↦ h.2 (mem_iInter.mp (hu ▸ mem_singleton _) n))
  refine ((countable_iUnion hc).insert a).mono fun x hx ↦ ?_
  by_cases h : x = a
  · exact Or.inl h
  right
  by_contra hn
  exact h (show x ∈ ({a} : Set X) from hu.symm ▸ mem_iInter.mpr fun n ↦
    by_contra fun hu ↦ hn (mem_iUnion.mpr ⟨n, hx, hu⟩))

/-- Countable compact subsets recover their original topology. -/
theorem kOneHausdorff_of_countable_compact
    (hc : ∀ K : Set X, IsCompact K → K.Countable) : KOneHausdorff (MarkedCoarsening A) := by
  constructor
  intro K hk
  have h := (isCompact_val_image K).mpr hk
  apply T2Space.of_injective_continuous ((of A).symm.injective.comp
    (Subtype.val_injective (p := (· ∈ K))))
  have ht := continuousOn_preimage_of_countable_closed_preimages
    (f := (val : MarkedCoarsening A → X)) (fun _ ↦ isClosed_val_preimage) (hc _ h) h.isClosed
  exact continuousOn_iff_continuous_domRestrict.mp (ht.mono (subset_preimage_image _ _))

/-- Weak Hausdorffness, KC and Hausdorffness on compact subspaces all have
the same exact criterion for nonempty markings of metrizable spaces. -/
theorem compact_separation_iff (ha : A.Nonempty) :
    (WeakHausdorffSpace (MarkedCoarsening A) ↔ ∀ K : Set X, IsCompact K → K.Countable) ∧
    (KCSpace (MarkedCoarsening A) ↔ ∀ K : Set X, IsCompact K → K.Countable) ∧
    (KOneHausdorff (MarkedCoarsening A) ↔ ∀ K : Set X, IsCompact K → K.Countable) := by
  have h₁ : WeakHausdorffSpace (MarkedCoarsening A) → ∀ K : Set X, IsCompact K → K.Countable :=
    fun _ ↦ countable_compact_of_weak ha
  have h₂ : KOneHausdorff (MarkedCoarsening A) → KCSpace (MarkedCoarsening A) := fun _ ↦ k1h_kc
  have h₃ : KCSpace (MarkedCoarsening A) → WeakHausdorffSpace (MarkedCoarsening A) :=
    fun _ ↦ weakHausdorff_of_kc
  exact ⟨⟨h₁, fun h ↦ h₃ (h₂ (kOneHausdorff_of_countable_compact h))⟩,
    ⟨h₁ ∘ h₃, fun h ↦ h₂ (kOneHausdorff_of_countable_compact h)⟩,
    ⟨h₁ ∘ h₃ ∘ h₂, kOneHausdorff_of_countable_compact⟩⟩

end TopologyByExample.MarkedCoarsening
