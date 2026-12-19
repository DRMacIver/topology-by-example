/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoarseningGlobal
public import TopologyByExample.Theorems.CompactTests
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Testing maps on compact Hausdorff domains

If a map passes the countable closed set test, its compact images are closed and
countably compact. When these sets are compact in the target, closed neighbourhoods
of any domain point can be tested by a finite subcover in the image. The two
coarsenings therefore preserve maps from compactly generated domains in a wide
class of spaces, and in particular preserve the compact test for the diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample

open CompactTests

universe u

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every countably compact subset of a metrizable space is compact. -/
theorem isCompact_of_countablyCompact_metrizable [MetrizableSpace X] {K : Set X}
    (hk : IsCountablyCompact K) : IsCompact K := by
  let _ := metrizableSpaceMetric X
  exact hk.isSeqCompact.isCompact

section Compact

variable [SequentialSpace X] [UniqueSequentialLimitsSpace X]

/-- A map whose inverse images of countable closed sets are closed has countably compact
images of compact sets. -/
theorem isCountablyCompact_image_of_countable_closed_preimages {f : Y → X}
    (h : ∀ D : Set X, D.Countable → IsClosed D → IsClosed (f ⁻¹' D))
    {K : Set Y} (hk : IsCompact K) : IsCountablyCompact (f '' K) := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  refine isCountablyCompact_iff_infinite_subset_has_accPt.mpr fun B hb hi ↦ ?_
  let u : ℕ → X := fun n ↦ (hi.natEmbedding B n).val
  have hinj : Injective u := fun _ _ e ↦ hi.natEmbedding.injective (Subtype.ext e)
  have hu : range u ⊆ B := range_subset_iff.mpr fun n ↦ (hi.natEmbedding B n).property
  have hs := hu.trans hb
  by_contra! hn
  have hd : IsClosed (range u) := by
    refine isClosed_iff_accPt.mpr fun x hx ↦ ?_
    have hm := isClosed_iff_accPt.mp (isClosed_image_of_countable_closed_preimages h hk) x
      (hx.mono (principal_mono.mpr hs))
    exact (hn x hm (hx.mono (principal_mono.mpr hu))).elim
  have hc := countable_range u
  have hp := (hk.inter_right (h _ hc hd)).image_of_continuousOn
    ((continuousOn_preimage_of_countable_closed_preimages h hc hd).mono inter_subset_right)
  have hr : range u ⊆ f '' (K ∩ f ⁻¹' range u) := by
    intro x hx
    obtain ⟨y, hy, rfl⟩ := hs hx
    exact ⟨y, ⟨hy, hx⟩, rfl⟩
  obtain ⟨x, hx, ha⟩ :=
    hp.isCountablyCompact.exists_accPt_of_infinite hr (infinite_range_of_injective hinj)
  exact hn x (image_mono inter_subset_left hx) (ha.mono (principal_mono.mpr hu))

/-- Compact sets have compact images under a map passing the countable closed set test
when the target is Lindelöf. -/
theorem isCompact_image_of_countable_closed_preimages_of_lindelof [LindelofSpace X]
    {f : Y → X} (h : ∀ D : Set X, D.Countable → IsClosed D → IsClosed (f ⁻¹' D))
    {K : Set Y} (hk : IsCompact K) : IsCompact (f '' K) :=
  (isClosed_image_of_countable_closed_preimages h hk).isLindelof.isCompact
    (isCountablyCompact_image_of_countable_closed_preimages h hk)

/-- A compact regular domain suffices to recover continuity by compactness of the image. -/
theorem continuous_of_compact_of_countable_closed_preimages [CompactSpace Y] [RegularSpace Y]
    {f : Y → X} (h : ∀ D : Set X, D.Countable → IsClosed D → IsClosed (f ⁻¹' D))
    (hc : IsCompact (range f)) : Continuous f := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  refine continuous_iff_continuousAt.mpr fun y ↦ tendsto_nhds.mpr fun U ho hy ↦ ?_
  let F := range f \ U
  have hex (z : F) : ∃ S ∈ 𝓝 y, IsClosed S ∧ S ⊆ (f ⁻¹' {z.val})ᶜ := by
    refine exists_mem_nhds_isClosed_subset
      ((h _ (countable_singleton z.val) isClosed_singleton).isOpen_compl.mem_nhds ?_)
    exact fun hz ↦ z.property.2 ((show f y = z.val from hz) ▸ hy)
  choose S hS hcl hsub using hex
  have hdis : Disjoint F (⋂ z : F, f '' S z) := by
    refine disjoint_left.mpr fun z hz hmem ↦ ?_
    obtain ⟨a, ha, he⟩ := mem_iInter.mp hmem ⟨z, hz⟩
    exact hsub _ ha he
  obtain ⟨u, hu⟩ := (hc.diff ho).elim_finite_subfamily_closed (fun z ↦ f '' S z)
    (fun z ↦ isClosed_image_of_countable_closed_preimages h (hcl z).isCompact) hdis
  filter_upwards [(biInter_finset_mem (s := S) u).mpr fun z _ ↦ hS z] with a ha
  by_contra hf
  exact disjoint_left.mp hu ⟨mem_range_self _, hf⟩
    (mem_iInter₂.mpr fun z hz ↦ ⟨a, mem_iInter₂.mp ha z hz, rfl⟩)

/-- Countable closed sets test continuity on any compactly generated domain when the
target turns closed countably compact subsets into compact ones. -/
theorem continuous_of_compactlyGenerated_of_countable_closed_preimages
    [CompactlyGeneratedSpace Y] {f : Y → X}
    (h : ∀ D : Set X, D.Countable → IsClosed D → IsClosed (f ⁻¹' D))
    (hc : ∀ A : Set X, IsClosed A → IsCountablyCompact A → IsCompact A) : Continuous f := by
  refine continuous_from_compactlyGeneratedSpace f fun K _ _ _ g hg ↦ ?_
  have h' (D : Set X) (hd : D.Countable) (hd' : IsClosed D) :
      IsClosed ((f ∘ g) ⁻¹' D) := (h D hd hd').preimage hg
  apply continuous_of_compact_of_countable_closed_preimages h'
  rw [← image_univ]
  exact hc _ (isClosed_image_of_countable_closed_preimages h' isCompact_univ)
    (isCountablyCompact_image_of_countable_closed_preimages h' isCompact_univ)

end Compact

section Diagonal

variable {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]
  [SequentialSpace A] [KTwoHausdorff A]

/-- Pull the compact Hausdorff diagonal test back along a suitable injection. -/
theorem kTwoHausdorff_of_countable_closed_preimages {f : B → A} (hi : Injective f)
    (h : ∀ D : Set A, D.Countable → IsClosed D → IsClosed (f ⁻¹' D))
    (hc : ∀ D : Set A, IsClosed D → IsCountablyCompact D → IsCompact D) :
    KTwoHausdorff B := by
  have := k2h_us (X := A)
  constructor
  intro K _ _ _ g k hg hk
  have hu (u : K → B) (hu : Continuous u) : Continuous (f ∘ u) :=
    continuous_of_compactlyGenerated_of_countable_closed_preimages
      (fun _ hs hd ↦ (h _ hs hd).preimage hu) hc
  have he : {x | g x = k x} = {x | (f ∘ g) x = (f ∘ k) x} := by
    ext x
    exact hi.eq_iff.symm
  rw [he]
  exact KTwoHausdorff.out _ _ _ (hu g hg) (hu k hk)

/-- A sequential Lindelöf space retains the compact Hausdorff diagonal test on
coarsening at a point. -/
theorem CocountableAt.kTwoHausdorff_of_lindelof [LindelofSpace A] {p : Nonempty A → A} :
    KTwoHausdorff (CocountableAt A p) :=
  kTwoHausdorff_of_countable_closed_preimages (f := val) (fun _ _ e ↦ congrArg mk e)
    (fun _ ↦ isClosed_val_preimage) (fun _ hd hs ↦ hd.isLindelof.isCompact hs)

/-- Global coarsening also preserves the compact Hausdorff diagonal test. -/
theorem CocountableOpens.kTwoHausdorff_of_lindelof [LindelofSpace A] :
    KTwoHausdorff (CocountableOpens A) :=
  kTwoHausdorff_of_countable_closed_preimages (f := val) (fun _ _ e ↦ congrArg mk e)
    (fun _ ↦ isClosed_val_preimage) (fun _ hd hs ↦ hd.isLindelof.isCompact hs)

end Diagonal

end TopologyByExample
