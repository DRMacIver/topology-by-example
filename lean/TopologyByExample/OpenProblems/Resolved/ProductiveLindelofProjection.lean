/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import all TopologyByExample.OpenProblems.Resolved.FleissnerReflection
import TopologyByExample.OpenProblems.DefinitionBridges
import TopologyByExample.Theorems.UniversalSpaces
import TopologyByExample.Theorems.Consolidated.Dimension
import TopologyByExample.Theorems.TinyBundle006

/-!
# Closed projections from productively Lindelöf spaces under CH

Suppose that a closed set in X × K has a projection to a compact metrizable space K
which fails to be σ-compact. Under CH the projection contains an uncountable set S
meeting each of its compact subsets countably. Isolate S and adjoin the complement of
the projection. The resulting space is Lindelöf, but its product with X has a closed
subset projecting onto the uncountable discrete set S.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.OpenProblems.Resolved.ProductiveLindelofProjection

open QagtPartQ1 FleissnerReflection

variable {X K : Type} [TopologicalSpace X] [TopologicalSpace K]
  [CompactSpace K] [T2Space K] [SecondCountableTopology K]

private theorem thin_set (hch : (𝔠 : Cardinal.{0}) = ℵ₁) {L : Set K}
    (hn : ¬ IsSigmaCompact L) :
    ∃ S ⊆ L, ¬ S.Countable ∧ ∀ F : Set K, IsClosed F → F ⊆ L → (S ∩ F).Countable := by
  let I := (ℵ₁ : Cardinal.{0}).ord.ToType
  have hi : #I = ℵ₁ := by simp [I]
  have small (i : I) : (Iic i).Countable := by
    have h : (Iio i).Countable := by
      rw [← le_aleph0_iff_set_countable, ← lt_aleph_one_iff]
      simpa [I] using Cardinal.mk_Iio_lt i (by simp [I])
    rw [← Iio_union_right]
    exact h.union (countable_singleton _)
  let C := {F : Set K // IsClosed F}
  obtain ⟨e⟩ : Nonempty (C ↪ I) := by
    rw [← Cardinal.le_def, hi, ← hch]
    exact Dimension.Wage.mk_isClosed_le
  let D (i : I) := {F : C | e F ≤ i ∧ F.val ⊆ L}
  have hc (i : I) : (D i).Countable :=
    ((small i).preimage e.injective).mono fun _ h ↦ h.1
  have aux (i : I) : ∃ x ∈ L, ∀ F ∈ D i, x ∉ F.val := by
    by_contra! h
    have : Countable (D i) := (hc i).to_subtype
    apply hn
    have he : L = ⋃ F : D i, F.val.val := by
      refine Subset.antisymm (fun x hx ↦ ?_) (iUnion_subset fun F ↦ F.property.2)
      obtain ⟨F, hf, hx⟩ := h x hx
      exact mem_iUnion.mpr ⟨⟨F, hf⟩, hx⟩
    rw [he]
    exact isSigmaCompact_iUnion_of_isCompact _ fun F ↦ F.val.property.isCompact
  choose x hx avoid using aux
  have small_pre (F : C) (hl : F.val ⊆ L) : (x ⁻¹' F.val).Countable := by
    refine (small (e F)).mono fun i h ↦ ?_
    exact le_of_not_ge fun hle ↦ avoid i F ⟨hle, hl⟩ h
  refine ⟨range x, range_subset_iff.mpr hx, ?_, ?_⟩
  · intro h
    have hall : (Set.univ : Set I).Countable := by
      have hc' := h.biUnion fun y hy ↦
        small_pre ⟨{y}, isClosed_singleton⟩ (singleton_subset_iff.mpr (range_subset_iff.mpr hx hy))
      exact hc'.mono fun i _ ↦ mem_iUnion₂.mpr ⟨x i, mem_range_self i, rfl⟩
    have hh := le_aleph0_iff_set_countable.mpr hall
    rw [mk_univ, hi] at hh
    exact aleph0_lt_aleph_one.not_ge hh
  intro F hf hl
  refine ((small_pre ⟨F, hf⟩ hl).image x).mono ?_
  rintro _ ⟨⟨i, rfl⟩, hm⟩
  exact ⟨i, hm, rfl⟩

omit [SecondCountableTopology K] in
private theorem refined_regular (D : Set K) : @RegularSpace K (isolate D) := by
  apply @RegularSpace.of_exists_mem_nhds_isClosed_subset K (isolate D)
  intro x A ha
  by_cases hx : x ∈ D
  · rw [unchanged hx] at ha ⊢
    obtain ⟨V, hv, hc, hs⟩ := exists_mem_nhds_isClosed_subset ha
    exact ⟨V, hv, still_closed hc, hs⟩
  exact ⟨{x}, @IsOpen.mem_nhds K (isolate D) _ _ (isolated hx) rfl,
    still_closed isClosed_singleton, singleton_subset_iff.mpr
      (@mem_of_mem_nhds K (isolate D) _ _ ha)⟩

omit [T2Space K] [CompactSpace K] in
private theorem partner_lindelof {L S : Set K}
    (hs : ∀ F : Set K, IsClosed F → F ⊆ L → (S ∩ F).Countable) :
    @IsLindelof K (isolate Lᶜ) (Lᶜ ∪ S) := by
  apply (@isLindelof_iff_countable_subcover K (isolate Lᶜ) _).mpr
  intro ι U ho hcov
  have hcore : Lᶜ ⊆ ⋃ i, interior (U i) := by
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (Or.inl hx))
    exact mem_iUnion.mpr ⟨i, mem_interior_iff_mem_nhds.mpr (ho i x hx hi)⟩
  obtain ⟨J, hj, hsub⟩ := (HereditarilyLindelofSpace.isLindelof Lᶜ).elim_countable_subcover
    (fun i ↦ interior (U i)) (fun _ ↦ isOpen_interior) hcore
  let F := (⋃ i ∈ J, interior (U i))ᶜ
  have hf : IsClosed F := (isOpen_biUnion fun _ _ ↦ isOpen_interior).isClosed_compl
  have hfl : F ⊆ L := fun x hx ↦ by_contra fun h ↦ hx (hsub h)
  have hc := hs F hf hfl
  choose k hk using fun x : ↥(S ∩ F : Set K) ↦ mem_iUnion.mp (hcov (Or.inr x.property.1))
  have : Countable (S ∩ F : Set K) := hc.to_subtype
  refine ⟨J ∪ range k, hj.union (countable_range _), ?_⟩
  intro x hx
  by_cases hm : x ∈ F
  · have hxs : x ∈ S := hx.resolve_left fun h ↦ hm (hsub h)
    let y : ↥(S ∩ F : Set K) := ⟨x, hxs, hm⟩
    exact mem_iUnion₂.mpr ⟨_, Or.inr (mem_range_self y), hk y⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (not_not.mp hm)
  exact mem_iUnion₂.mpr ⟨i, Or.inl hi, interior_subset hxi⟩

private theorem partner {L S : Set K}
    (hs : ∀ F : Set K, IsClosed F → F ⊆ L → (S ∩ F).Countable) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), RegularSpace Y ∧ T1Space Y ∧ LindelofSpace Y ∧
      ∃ f : Y → K, Continuous f ∧ S ⊆ range f ∧
        ∀ y, f y ∈ L → IsOpen ({y} : Set Y) := by
  have hl := partner_lindelof hs
  have hr := refined_regular Lᶜ
  have ht : @T1Space K (isolate Lᶜ) :=
    @T1Space.mk K (isolate Lᶜ) fun _ ↦ still_closed isClosed_singleton
  have hsing (x : K) (h : x ∈ L) : IsOpen[isolate Lᶜ] ({x} : Set K) :=
    isolated (not_not.mpr h)
  let Y := ↥(Lᶜ ∪ S : Set K)
  let t : TopologicalSpace Y := TopologicalSpace.induced Subtype.val (isolate Lᶜ)
  refine ⟨Y, t, ?_, ?_, ?_, Subtype.val, ?_, fun x hx ↦ ⟨⟨x, Or.inr hx⟩, rfl⟩, ?_⟩
  · let := isolate Lᶜ
    exact inferInstanceAs (RegularSpace ↥(Lᶜ ∪ S : Set K))
  · let := isolate Lᶜ
    exact inferInstanceAs (T1Space ↥(Lᶜ ∪ S : Set K))
  · let := isolate Lᶜ
    exact isLindelof_iff_lindelofSpace.mp hl
  · refine ⟨fun U hu ↦ ?_⟩
    exact ⟨U, still_open hu, rfl⟩
  intro y hy
  refine ⟨{y.val}, hsing y.val hy, ?_⟩
  ext z
  exact Subtype.val_injective.eq_iff

/-- Under CH, a closed relation to a compact second-countable Hausdorff space
has σ-compact image. -/
public theorem projection (hch : (𝔠 : Cardinal.{0}) = ℵ₁) (hp : IsProductivelyLindelof X)
    {R : Set (X × K)} (hr : IsClosed R) : IsSigmaCompact (Prod.snd '' R) := by
  by_contra hn
  obtain ⟨S, hs, hnc, hf⟩ := thin_set hch hn
  obtain ⟨Y, t, hreg, ht, hl, f, hcont, hsf, his⟩ := partner hf
  have := hp.2.2 Y hreg ht hl
  let E := (fun p : X × Y ↦ (p.1, f p.2)) ⁻¹' R
  have he : IsClosed E := hr.preimage (continuous_fst.prodMk (hcont.comp continuous_snd))
  have hdisc : IsDiscrete (Prod.snd '' E) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨⟨x, y⟩, hxy, rfl⟩
    exact ⟨{y}, his y ⟨(x, f y), hxy, rfl⟩, by
      have h : y ∈ Prod.snd '' E := ⟨(x, y), hxy, rfl⟩
      exact inter_eq_left.mpr (singleton_subset_iff.mpr h)⟩
  have hc := (he.isLindelof.image continuous_snd).countable_of_isDiscrete hdisc
  refine hnc ((hc.image f).mono ?_)
  intro z hz
  obtain ⟨y, rfl⟩ := hsf hz
  obtain ⟨⟨x, z⟩, hx, heq⟩ := hs hz
  change z = f y at heq
  subst z
  exact ⟨y, ⟨(x, y), hx, rfl⟩, rfl⟩

/-- Testing the product with a singleton gives Lindelöfness. -/
public theorem lindelof (hp : IsProductivelyLindelof X) : LindelofSpace X := by
  have := hp.2.2 PUnit inferInstance inferInstance inferInstance
  refine ⟨?_⟩
  have h := (isLindelof_univ (X := X × PUnit)).image continuous_fst
  rwa [image_univ_of_surjective Prod.fst_surjective] at h

/-- TBE-OP-0266 under CH, using the graph of a Hilbert cube embedding. -/
public theorem op0266 (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    TallProductivelyLindelofMetrizableIsSigmaCompact := by
  intro X t hm hp
  have := lindelof hp
  let := metrizableSpaceMetric X
  obtain ⟨e, he⟩ := UniversalSpaces.exists_isEmbedding_hilbertCube (X := X)
  let R := {p : X × (ℕ → unitInterval) | e p.1 = p.2}
  have hr : IsClosed R := isClosed_eq (he.continuous.comp continuous_fst) continuous_snd
  have heq : Prod.snd '' R = range e := by
    ext y
    exact ⟨by rintro ⟨⟨x, y⟩, hx, rfl⟩; exact ⟨x, hx⟩,
      by rintro ⟨x, rfl⟩; exact ⟨(x, e x), rfl, rfl⟩⟩
  rw [← isSigmaCompact_univ_iff, he.isSigmaCompact_iff, image_univ, ← heq]
  exact projection hch hp hr

/-- TBE-OP-1716 under CH. The coanalytic hypothesis supplies metrizability. -/
public theorem op1716 (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    TallMichaelImpliesCoAnalyticProductivelyLindelofSigmaCompact := by
  rintro _ X t ⟨P, tp, A, f, hP, _, _, ⟨e⟩⟩ hp
  exact op0266 hch X e.isEmbedding.metrizableSpace hp

/-- TBE-OP-1717 under CH. Apply the Hurewicz property of σ-compact spaces. -/
public theorem op1717 (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    TallMichaelImpliesProductivelyLindelofHurewicz := by
  intro _ X t hm hp
  have := op0266 hch X hm hp
  exact isHurewiczSpace_iff_hurewicz.mpr SelectionPrinciples.hurewicz_of_sigmaCompact

end TopologyByExample.OpenProblems.Resolved.ProductiveLindelofProjection
