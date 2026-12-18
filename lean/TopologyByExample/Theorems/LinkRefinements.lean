/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.CofiniteChains
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Hereditary paracompactness from a locally finite cover by Noetherian opens

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- Restrict to the subspace and choose a finite subcover on each trace. -/
theorem hereditarilyParacompact_of_locallyFinite_noetherian_opens
    {X ι : Type*} [TopologicalSpace X] (N : ι → Set X) (ho : ∀ i, IsOpen (N i))
    (hc : ∀ x, ∃ i, x ∈ N i) (hf : LocallyFinite N)
    (hk : ∀ i, ∀ A ⊆ N i, IsCompact A) : HereditarilyParacompactSpace X := by
  classical
  refine ⟨fun S ↦ ⟨fun α U hu hcov ↦ ?_⟩⟩
  let T (i : ι) := (Subtype.val : S → X) ⁻¹' N i
  have ht (i) : IsCompact (T i) :=
    IsEmbedding.subtypeVal.isCompact_iff.mpr (hk i _ (image_preimage_subset _ _))
  choose F hF using fun i ↦ (ht i).elim_finite_subcover U hu
    (show T i ⊆ ⋃ j, U j by rw [hcov]; exact subset_univ _)
  let V (a : α) := ⋃ i, ⋃ (_ : a ∈ F i), U a ∩ T i
  refine ⟨α, V, fun a ↦ isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦
    (hu a).inter ((ho i).preimage continuous_subtypeVal), eq_univ_of_forall fun x ↦ ?_,
    fun x ↦ ?_, fun a ↦ ⟨a, fun x hx ↦ ?_⟩⟩
  · obtain ⟨i, hi⟩ := hc x.val
    obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.mp (hF i hi)
    exact mem_iUnion.mpr ⟨a, mem_iUnion₂.mpr ⟨i, ha, hxa, hi⟩⟩
  · have htf : LocallyFinite T := hf.preimage_continuous continuous_subtypeVal
    obtain ⟨W, hw, hwf⟩ := htf x
    refine ⟨W, hw, (hwf.biUnion (fun i _ ↦ (F i).finite_toSet)).subset ?_⟩
    rintro a ⟨y, hy, hyw⟩
    obtain ⟨i, ha, _, hyt⟩ := mem_iUnion₂.mp hy
    exact mem_iUnion₂.mpr ⟨i, ⟨y, hyt, hyw⟩, ha⟩
  · obtain ⟨i, _, h, _⟩ := mem_iUnion₂.mp hx
    exact h

namespace CofiniteChain
variable {α : Type*}

private theorem compact_part {n : ℤ} {A : Set (CofiniteChain α)}
    (h : A ⊆ linkInterior n) : IsCompact A := by
  classical
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  obtain ⟨a, rfl⟩ := h hx
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  have hf : (A \ U i).Finite := by
    refine (((ho i).2 n a hi).image (link n)).subset ?_
    rintro y ⟨hy, hnot⟩
    obtain ⟨b, rfl⟩ := h hy
    exact ⟨b, hnot, rfl⟩
  obtain ⟨F, hF⟩ := hf.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hc)
  refine ⟨insert i F, fun y hy ↦ ?_⟩
  by_cases hmem : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hmem⟩
  obtain ⟨j, hj, hju⟩ := mem_iUnion₂.mp (hF ⟨hy, hmem⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hju⟩

private theorem star_compact_part (n : ℤ) (A : Set (CofiniteChain α)) (h : A ⊆ glueStar n) :
    IsCompact A := by
  have he : A = (A ∩ {glue n}) ∪ (A ∩ linkInterior (n-1)) ∪ (A ∩ linkInterior n) := by
    refine Subset.antisymm (fun x hx ↦ ?_) (by grind)
    rcases h hx with h' | ⟨a, h' | h'⟩
    · exact Or.inl (Or.inl ⟨hx, h'⟩)
    · exact Or.inl (Or.inr ⟨hx, a, h'⟩)
    exact Or.inr ⟨hx, a, h'⟩
  rw [he]
  exact ((((finite_singleton _).subset inter_subset_right).isCompact).union
    (compact_part inter_subset_right)).union (compact_part inter_subset_right)

private theorem star_cover (x : CofiniteChain α) : ∃ n, x ∈ glueStar n := by
  cases x with
  | glue n => exact ⟨n, Or.inl rfl⟩
  | link n a => exact ⟨n, Or.inr ⟨a, Or.inr rfl⟩⟩

/-- A chain of cofinite links has a locally finite open cover by Noetherian stars. -/
theorem hereditarilyParacompact : HereditarilyParacompactSpace (CofiniteChain α) := by
  apply hereditarilyParacompact_of_locallyFinite_noetherian_opens glueStar isOpen_glueStar
    star_cover _ star_compact_part
  intro x
  obtain ⟨n, hx⟩ := star_cover x
  refine ⟨glueStar n, (isOpen_glueStar _).mem_nhds hx,
    (finite_Icc (n-1) (n+1)).subset ?_⟩
  rintro m ⟨y, hy, h'⟩
  simp only [glueStar, mem_ofPred_eq] at hy h'
  rcases hy with rfl | ⟨a, rfl | rfl⟩ <;>
    rcases h' with he | ⟨b, he | he⟩ <;> simp at he <;> constructor <;> omega

/-- Every regular open meeting a link interior contains it. -/
theorem not_semiHausdorff [Infinite α] : ¬ SemiHausdorffSpace (CofiniteChain α) := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne α
  obtain ⟨U, hu, ha, hb⟩ := h.out
    (show link 0 a ≠ link 0 b from fun e ↦ hab (link.inj e).2)
  have ho : IsOpen U := by rw [← isRegularOpen_iff.mp hu]; exact isOpen_interior
  have hsub : linkInterior 0 ⊆ closure U := by
    rintro x ⟨c, rfl⟩
    apply mem_closure_iff.mpr
    intro V hv hc
    obtain ⟨d, hd, hd'⟩ := inter_linkInterior_nonempty (hv.2 0 c hc) (ho.2 0 a ha)
    exact ⟨_, hd, hd'⟩
  apply hb
  rw [← isRegularOpen_iff.mp hu]
  exact interior_maximal hsub (isOpen_linkInterior _) ⟨_, rfl⟩

end CofiniteChain

theorem CofiniteNatChain.hereditarilyParacompact :
    HereditarilyParacompactSpace CofiniteNatChain :=
  CofiniteChain.hereditarilyParacompact

theorem CofiniteRealChain.hereditarilyParacompact :
    HereditarilyParacompactSpace CofiniteRealChain :=
  CofiniteChain.hereditarilyParacompact

theorem CofiniteNatChain.not_semiHausdorff : ¬ SemiHausdorffSpace CofiniteNatChain :=
  CofiniteChain.not_semiHausdorff

theorem CofiniteRealChain.not_semiHausdorff : ¬ SemiHausdorffSpace CofiniteRealChain :=
  CofiniteChain.not_semiHausdorff

end TopologyByExample
