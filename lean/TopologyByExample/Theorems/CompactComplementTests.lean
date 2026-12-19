/-
Copyright (c) 2026 Evgenii Pavlov and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Spaces.CoCompact
public import TopologyByExample.Spaces.UpperVietorisFinite

/-!
# Two failures of well-filteredness from compact complements

Well-filteredness of the compact-complement copy forces compactness of
the original Hausdorff space. On an ω-bounded source every sequence and
its proposed limits lie in a single compact set, which suffices to test
uniqueness of sequential limits.

For a second example, start with the weak P-point deletion. After changing
to compact complements, pass to the upper Vietoris space of finite subsets.
This forces ultraconnectedness while retaining the absence of injective
convergent sequences and the failure of well-filteredness.

The proof that convergence lifts to the original space adapts David R.
MacIver’s proof of `CompactComplementCopy.sequentiallyDiscreteSpace`.

Written with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.CompactComplementCopy

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- If every countable set has compact closure in the original topology,
passing to compact complements preserves uniqueness of sequential limits. -/
public theorem uniqueSequentialLimits
    (h : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    UniqueSequentialLimitsSpace (CompactComplementCopy X) := by
  have lift (u : ℕ → CompactComplementCopy X) (x : CompactComplementCopy X)
      (hu : Tendsto u atTop (𝓝 x)) : Tendsto (of.symm ∘ u) atTop (𝓝 (of.symm x)) := by
    let A := insert (of.symm x) (range (of.symm ∘ u))
    have hk := h A ((countable_range _).insert _)
    have hx : x ∈ of '' closure A :=
      ⟨_, subset_closure (mem_insert _ _), of.apply_symm_apply x⟩
    have hu' : Tendsto u atTop (𝓝[of '' closure A] x) :=
      tendsto_nhdsWithin_iff.mpr ⟨hu, Eventually.of_forall fun n ↦
        ⟨_, subset_closure (mem_insert_of_mem _ (mem_range_self n)), of.apply_symm_apply (u n)⟩⟩
    exact ((continuousOn_symm hk x hx).tendsto.comp hu')
  exact ⟨fun ha hb ↦ of.symm.injective (tendsto_nhds_unique (lift _ _ ha) (lift _ _ hb))⟩

/-- For countable compact subsets in the original topology, each nonempty
open set in the compact-complement topology misses only countably many points. -/
public theorem hereditarilyLindelof
    (h : ∀ K : Set X, IsCompact K → K.Countable) :
    HereditarilyLindelofSpace (CompactComplementCopy X) := by
  refine ⟨fun A _ ↦ isLindelof_iff_countable_subcover.mpr ?_⟩
  intro ι U ho hc
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact ⟨∅, countable_empty, empty_subset _⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  have hk : IsCompact (of ⁻¹' (U i)ᶜ) :=
    (show U i = ∅ ∨ _ from ho i).resolve_left (ne_empty_iff_nonempty.mpr ⟨x, hi⟩)
  have hsmall : ((U i)ᶜ).Countable := by
    simpa only [image_preimage_eq _ of.surjective] using (h _ hk).image of
  obtain ⟨t, ht, ht'⟩ := (hsmall.mono (show A \ U i ⊆ (U i)ᶜ from fun _ h ↦ h.2)).isLindelof
    |>.elim_countable_subcover U ho (sdiff_subset.trans hc)
  refine ⟨insert i t, ht.insert i, fun y hy ↦ ?_⟩
  by_cases e : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, mem_insert _ _, e⟩
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (ht' ⟨hy, e⟩)
  exact mem_iUnion₂.mpr ⟨j, mem_insert_of_mem _ hj, hyj⟩

/-- Well-filteredness after the change of topology implies compactness
before it. Use the images of all finite intersections of closed sets. -/
public theorem compactSpace_of_wellFiltered
    (hw : WellFilteredSpace (CompactComplementCopy X)) : CompactSpace X := by
  classical
  let _ : T1Space (CompactComplementCopy X) :=
    ⟨fun x ↦ by
      obtain ⟨x, rfl⟩ := of.surjective x
      simpa using closed_image (isCompact_singleton (x := x))⟩
  refine ⟨isCompact_of_finite_subfamily_closed ?_⟩
  intro ι t ht hem
  let F (s : Finset ι) := of '' (⋂ i ∈ s, t i)
  have hd : DirectedOn (· ⊇ ·) (range F) := by
    rintro _ ⟨s, rfl⟩ _ ⟨r, rfl⟩
    refine ⟨_, mem_range_self (s ∪ r), image_mono ?_, image_mono ?_⟩
    · exact fun _ h ↦ mem_iInter₂.mpr fun i hi ↦ mem_iInter₂.mp h i (Finset.mem_union_left _ hi)
    · exact fun _ h ↦ mem_iInter₂.mpr fun i hi ↦ mem_iInter₂.mp h i (Finset.mem_union_right _ hi)
  have hk : ∀ K ∈ range F, IsCompact K ∧ IsSaturated K := by
    rintro _ ⟨s, rfl⟩
    refine ⟨compact_image (isClosed_biInter fun i _ ↦ ht i), isSaturated_iff_forall_specLE.mpr ?_⟩
    intro x hx y hxy
    have e : x = y := by simpa [SpecLE] using hxy
    exact e ▸ hx
  have hnone : ⋂₀ range F ⊆ ∅ := by
    intro x hx
    obtain ⟨x, rfl⟩ := of.surjective x
    exfalso
    apply disjoint_left.mp hem (mem_univ x)
    refine mem_iInter.mpr fun i ↦ ?_
    have hi : of x ∈ of '' (⋂ j ∈ ({i} : Finset ι), t j) :=
      mem_sInter.mp hx _ (mem_range_self {i})
    exact mem_iInter₂.mp (of.injective.mem_set_image.mp hi) i (Finset.mem_singleton_self i)
  obtain ⟨_, ⟨s, rfl⟩, e⟩ := hw.exists_subset_of_sInter_subset _ (range_nonempty F) hd hk
    _ isOpen_empty hnone
  exact ⟨s, disjoint_left.mpr fun x _ hx ↦ e ⟨x, hx, rfl⟩⟩

end TopologyByExample.CompactComplementCopy

namespace TopologyByExample.UpperVietorisFinite

variable {Y : Type} [TopologicalSpace Y]

/-- The upper Vietoris construction reflects well-filteredness, without
separation hypotheses. Saturate the singletons of each compact set and
test the resulting family against a box. -/
public theorem wellFiltered_of_uv (hw : WellFilteredSpace (UV Y)) :
    WellFilteredSpace Y := by
  let s (y : Y) : UV Y := ⟨{y}⟩
  let T (K : Set Y) := saturation (s '' K)
  have mono : Monotone T := by
    intro K L h x hx
    exact fun O ho ↦ hx O ⟨ho.1, (image_mono h).trans ho.2⟩
  refine ⟨fun 𝒦 hne hd hk U ho hsub ↦ ?_⟩
  have hd' : DirectedOn (· ⊇ ·) (T '' 𝒦) := by
    rintro _ ⟨A, ha, rfl⟩ _ ⟨B, hb, rfl⟩
    obtain ⟨C, hc, hca, hcb⟩ := hd A ha B hb
    exact ⟨T C, mem_image_of_mem T hc, mono hca, mono hcb⟩
  have hk' : ∀ P ∈ T '' 𝒦, IsCompact P ∧ IsSaturated P := by
    rintro _ ⟨K, hK, rfl⟩
    exact ⟨IsCompact.saturation ((hk K hK).1.image continuous_singleton), isSaturated_saturation _⟩
  have hbox : ⋂₀ (T '' 𝒦) ⊆ box U := by
    intro F hF x hx
    apply hsub
    intro K hK
    rw [← (hk K hK).2]
    intro W hW
    have hS : s '' K ⊆ box W := by
      rintro _ ⟨y, hy, rfl⟩
      simpa [box, s] using hW.2 hy
    have hm : F ∈ T K := hF (T K) (mem_image_of_mem T hK)
    have hb : F ∈ box W := hm (box W) ⟨isOpen_box hW.1, hS⟩
    exact hb hx
  obtain ⟨_, ⟨K, hK, rfl⟩, hmem⟩ := hw.exists_subset_of_sInter_subset _ (hne.image T)
    hd' hk' _ (isOpen_box ho) hbox
  refine ⟨K, hK, fun y hy ↦ ?_⟩
  have h : s y ∈ box U := hmem (subset_saturation _ (mem_image_of_mem s hy))
  simpa [s, box] using h

open CompactComplementCopy

/-- In an ω-bounded Hausdorff space the compact-complement topology
preserves the absence of injective convergent sequences even in the
upper Vietoris space. All terms together use at most countably many points. -/
public theorem no_sequence_copy [T2Space Y]
    (h : ∀ A : Set Y, A.Countable → IsCompact (closure A))
    (hn : ¬ HasNontrivialConvergentSequence Y) :
    ¬ HasNontrivialConvergentSequence (UV (CompactComplementCopy Y)) := by
  rintro ⟨⟨F, G, hi, ht⟩⟩
  let f (B : UV (CompactComplementCopy Y)) : UV Y :=
    ⟨B.fs.map of.symm.toEmbedding⟩
  have hf : Function.Injective f := by
    rintro ⟨A⟩ ⟨B⟩ e
    have : A = B := Finset.map_injective _ (congrArg UV.fs e)
    exact congrArg UV.mk this
  refine not_hasNontrivialConvergentSequence hn
    ⟨⟨f ∘ F, f G, hf.comp hi, ?_⟩⟩
  let A := ⋃ n, ((f (F n)).fs : Set Y)
  have hc : IsCompact (closure A) :=
    h A (countable_iUnion fun n ↦ (f (F n)).fs.finite_toSet.countable)
  apply TopologicalSpace.tendsto_nhds_generateFrom_iff.mpr
  rintro _ ⟨U, hu, rfl⟩ hG
  let V := (of '' (closure A ∩ Uᶜ))ᶜ
  have hv : IsOpen V := (closed_image (hc.inter_right hu.isClosed_compl)).isOpen_compl
  have hg : G ∈ box V := by
    rintro _ hy ⟨x, ⟨_, hx⟩, rfl⟩
    exact hx (hG (Finset.mem_map.mpr ⟨of x, hy, of.symm_apply_apply x⟩))
  filter_upwards [ht.eventually ((isOpen_box hv).mem_nhds hg)] with n hn'
  intro x hx
  obtain ⟨y, hy, rfl⟩ := Finset.mem_map.mp hx
  by_contra e
  exact hn' hy ⟨_, ⟨subset_closure (mem_iUnion.mpr ⟨n, hx⟩), e⟩, of.apply_symm_apply y⟩

end TopologyByExample.UpperVietorisFinite
