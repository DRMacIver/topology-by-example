/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp5064.Criteria
public import TopologyByExample.OpenProblems.Solutions.TbeOp5064.Limit
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# A strongly locally homogeneous saturation of the rational grid

The union of the rational-coordinate lines in the plane is saturated under countably many
supported homeomorphisms. Rational rectangle boundaries give compact frontiers and the grid
gives connected neighborhoods. The saturation is covered by countably many closed nowhere
dense sets and contains a copy of the real line.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5064

private abbrev Plane := ℝ × ℝ

private def line : ℚ ⊕ ℚ → Set Plane
  | .inl q => {(q : ℝ)} ×ˢ univ
  | .inr q => univ ×ˢ {(q : ℝ)}

private def grid : Set Plane := ⋃ i, line i

private theorem mem_grid {x : Plane} :
    x ∈ grid ↔ x.1 ∈ range (Rat.cast : ℚ → ℝ) ∨ x.2 ∈ range (Rat.cast : ℚ → ℝ) := by
  constructor
  · intro h
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    rcases i with q | q
    · exact Or.inl ⟨q, (show x.1 = (q : ℝ) from hi.1).symm⟩
    · exact Or.inr ⟨q, (show x.2 = (q : ℝ) from hi.2).symm⟩
  · rintro (⟨q, hq⟩ | ⟨q, hq⟩)
    · exact mem_iUnion.mpr ⟨Sum.inl q, hq.symm, mem_univ _⟩
    · exact mem_iUnion.mpr ⟨Sum.inr q, mem_univ _, hq.symm⟩

private theorem dense_grid : Dense grid := by
  have h : Dense (range (Rat.cast : ℚ → ℝ) ×ˢ (univ : Set ℝ)) :=
    Rat.denseRange_cast.prod dense_univ
  apply h.mono
  intro x hx
  exact mem_grid.mpr (Or.inl ((mem_prod.mp hx).1))

private theorem isClosed_line (i : ℚ ⊕ ℚ) : IsClosed (line i) := by
  cases i
  · exact isClosed_singleton.prod isClosed_univ
  · exact isClosed_univ.prod isClosed_singleton

private theorem interior_line (i : ℚ ⊕ ℚ) : interior (line i) = ∅ := by
  cases i <;> simp [line, interior_prod_eq, interior_singleton]

private theorem isNowhereDense_preimage {P F : Set Plane}
    (hP : Dense P) (hFc : IsClosed F) (hFn : IsNowhereDense F) :
    IsNowhereDense (Subtype.val ⁻¹' F : Set P) := by
  have hF := isClosed_isNowhereDense_iff_compl.mp ⟨hFc, hFn⟩
  suffices hd : Dense (Subtype.val ⁻¹' Fᶜ : Set P) by
    apply (isClosed_isNowhereDense_iff_compl.mpr ⟨hFc.isOpen_compl.preimage
      continuous_subtypeVal, hd⟩).2
  rw [IsInducing.subtypeVal.dense_iff, Subtype.image_preimage_coe, inter_comm]
  exact fun x ↦ (hF.2.inter_of_isOpen_left hP hF.1) x.val

private def word (T : Set (Plane ≃ₜ Plane)) : List T → Plane ≃ₜ Plane
  | [] => Homeomorph.refl _
  | h :: tail => (word T tail).trans h.val

private def saturation (T : Set (Plane ≃ₜ Plane)) : Set Plane :=
  ⋃ (w : List T) (i : ℚ ⊕ ℚ), word T w '' line i

private theorem grid_subset_saturation (T : Set (Plane ≃ₜ Plane)) : grid ⊆ saturation T := by
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  exact mem_iUnion₂.mpr ⟨[], i, x, hi, rfl⟩

private theorem mem_saturation_of_mem {T : Set (Plane ≃ₜ Plane)} {h : Plane ≃ₜ Plane}
    (hh : h ∈ T) {x : Plane} (hx : x ∈ saturation T) : h x ∈ saturation T := by
  obtain ⟨w, i, y, hy, rfl⟩ := mem_iUnion₂.mp hx
  exact mem_iUnion₂.mpr ⟨⟨h, hh⟩ :: w, i, y, hy, rfl⟩

private theorem saturation_invariant (S : Set (Plane ≃ₜ Plane)) {h : Plane ≃ₜ Plane} (hh : h ∈ S)
    (x : Plane) :
    x ∈ saturation (S ∪ Homeomorph.symm '' S) ↔ h x ∈ saturation (S ∪ Homeomorph.symm '' S) := by
  refine ⟨mem_saturation_of_mem (Or.inl hh), fun hx ↦ ?_⟩
  simpa only [Homeomorph.symm_apply_apply] using
    mem_saturation_of_mem (Or.inr (mem_image_of_mem Homeomorph.symm hh)) hx

private theorem exists_nowhereDense_cover (T : Set (Plane ≃ₜ Plane)) (hT : T.Countable) :
    ∃ F : ℕ → Set (saturation T), (∀ n, IsClosed (F n)) ∧
      (∀ n, IsNowhereDense (F n)) ∧ (⋃ n, F n) = univ := by
  let P := saturation T
  let : Countable T := hT.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (List T × (ℚ ⊕ ℚ))
  let E (n : ℕ) : Set Plane := word T (e n).1 '' line (e n).2
  have hEc (n : ℕ) : IsClosed (E n) := (word T (e n).1).isClosedMap _ (isClosed_line _)
  have hEn (n : ℕ) : IsNowhereDense (E n) := by
    rw [(hEc n).isNowhereDense_iff]
    change interior (word T (e n).1 '' line (e n).2) = ∅
    rw [← (word T (e n).1).image_interior, interior_line, image_empty]
  refine ⟨fun n ↦ Subtype.val ⁻¹' E n, fun n ↦ (hEc n).preimage continuous_subtypeVal,
    fun n ↦ isNowhereDense_preimage (dense_grid.mono (grid_subset_saturation T)) (hEc n) (hEn n),
    eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨w, i, hi⟩ := mem_iUnion₂.mp x.property
  obtain ⟨n, hn⟩ := he (w, i)
  exact mem_iUnion.mpr ⟨n, show (x : Plane) ∈ E n by simpa [E, hn] using hi⟩


private theorem preconnected_rect_grid {a b c d : ℚ} (hab : a < b) (hcd : c < d) :
    IsPreconnected ((Ioo (a : ℝ) b ×ˢ Ioo (c : ℝ) d) ∩ grid) := by
  let I := Ioo (a : ℝ) b
  let J := Ioo (c : ℝ) d
  obtain ⟨p, hap, hpb⟩ := exists_between hab
  obtain ⟨q, hcq, hqd⟩ := exists_between hcd
  have hp : (p : ℝ) ∈ I := ⟨by exact_mod_cast hap, by exact_mod_cast hpb⟩
  have hq : (q : ℝ) ∈ J := ⟨by exact_mod_cast hcq, by exact_mod_cast hqd⟩
  let C : Set Plane := I ×ˢ {(q : ℝ)} ∪ {(p : ℝ)} ×ˢ J
  have hC : IsPreconnected C :=
    IsPreconnected.union ((p : ℝ), (q : ℝ)) ⟨hp, rfl⟩ ⟨rfl, hq⟩
      (isPreconnected_Ioo.prod isPreconnected_singleton)
      (isPreconnected_singleton.prod isPreconnected_Ioo)
  have hCsub : C ⊆ (I ×ˢ J) ∩ grid := by
    rintro ⟨x, y⟩ (⟨hx, hy⟩ | ⟨hx, hy⟩)
    · have hyq : y = (q : ℝ) := hy
      exact ⟨⟨hx, hyq ▸ hq⟩, mem_grid.mpr (Or.inr ⟨q, hyq.symm⟩)⟩
    · have hxp : x = (p : ℝ) := hx
      exact ⟨⟨hxp ▸ hp, hy⟩, mem_grid.mpr (Or.inl ⟨p, hxp.symm⟩)⟩
  let W : ℚ ⊕ ℚ → Set Plane := fun i ↦ C ∪ (line i ∩ (I ×ˢ J))
  have hW (i : ℚ ⊕ ℚ) : IsPreconnected (W i) := by
    rcases i with r | r
    · by_cases hr : (r : ℝ) ∈ I
      · have he : line (.inl r) ∩ (I ×ˢ J) = {(r : ℝ)} ×ˢ J := by
          rw [line, prod_inter_prod, univ_inter, inter_eq_left.mpr (singleton_subset_iff.mpr hr)]
        change IsPreconnected (C ∪ (line (.inl r) ∩ (I ×ˢ J)))
        rw [he]
        exact hC.union ((r : ℝ), (q : ℝ)) (Or.inl ⟨hr, rfl⟩) ⟨rfl, hq⟩
          (isPreconnected_singleton.prod isPreconnected_Ioo)
      · have he : line (.inl r) ∩ (I ×ˢ J) = ∅ := by
          refine eq_empty_of_forall_notMem fun z hz ↦ hr ?_
          exact (show z.1 = (r : ℝ) from hz.1.1) ▸ hz.2.1
        simpa [W, he] using hC
    · by_cases hr : (r : ℝ) ∈ J
      · have he : line (.inr r) ∩ (I ×ˢ J) = I ×ˢ {(r : ℝ)} := by
          rw [line, prod_inter_prod, univ_inter, inter_eq_left.mpr (singleton_subset_iff.mpr hr)]
        change IsPreconnected (C ∪ (line (.inr r) ∩ (I ×ˢ J)))
        rw [he]
        exact hC.union ((p : ℝ), (r : ℝ)) (Or.inr ⟨rfl, hr⟩) ⟨hp, rfl⟩
          (isPreconnected_Ioo.prod isPreconnected_singleton)
      · have he : line (.inr r) ∩ (I ×ˢ J) = ∅ := by
          refine eq_empty_of_forall_notMem fun z hz ↦ hr ?_
          exact (show z.2 = (r : ℝ) from hz.1.2) ▸ hz.2.2
        simpa [W, he] using hC
  have hpc := IsPreconnected.iUnion_of_reflTransGen hW (fun i j ↦
    Relation.ReflTransGen.single (show (W i ∩ W j).Nonempty from
      ⟨((p : ℝ), (q : ℝ)), Or.inl (Or.inl ⟨hp, rfl⟩), Or.inl (Or.inl ⟨hp, rfl⟩)⟩))
  have heq : (⋃ i, W i) = (I ×ˢ J) ∩ grid := by
    ext x
    constructor
    · intro hx
      obtain ⟨i, hC | ⟨hi, hIJ⟩⟩ := mem_iUnion.mp hx
      · exact hCsub hC
      · exact ⟨hIJ, mem_iUnion.mpr ⟨i, hi⟩⟩
    · rintro ⟨hIJ, hg⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp hg
      exact mem_iUnion.mpr ⟨i, Or.inr ⟨hi, hIJ⟩⟩
  exact heq ▸ hpc

private def rect (a b c d : ℚ) : Set Plane := Ioo (a : ℝ) b ×ˢ Ioo (c : ℝ) d

private theorem isOpen_rect (a b c d : ℚ) : IsOpen (rect a b c d) :=
  isOpen_Ioo.prod isOpen_Ioo

private theorem exists_rect_subset {z : Plane} {U : Set Plane} (hU : IsOpen U) (hz : z ∈ U) :
    ∃ a b c d : ℚ, a < b ∧ c < d ∧ z ∈ rect a b c d ∧ rect a b c d ⊆ U := by
  obtain ⟨R, hR, hzR, hRU⟩ :=
    (Real.isTopologicalBasis_Ioo_rat.prod Real.isTopologicalBasis_Ioo_rat).exists_subset_of_mem_open
      hz hU
  obtain ⟨I, hI, J, hJ, rfl⟩ := hR
  simp only [mem_iUnion, mem_singleton_iff] at hI hJ
  obtain ⟨a, b, hab, rfl⟩ := hI
  obtain ⟨c, d, hcd, rfl⟩ := hJ
  exact ⟨a, b, c, d, hab, hcd, hzR, hRU⟩

private theorem locallyConnected_of_grid_subset {P : Set Plane} (hP : grid ⊆ P) :
    LocallyConnectedSpace P := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun x U hxU ↦ ?_
  obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.mp hxU
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hV
  obtain ⟨a, b, c, d, hab, hcd, hxR, hR⟩ := exists_rect_subset hW hxV
  let R := rect a b c d
  refine ⟨Subtype.val ⁻¹' R, (preimage_mono hR).trans hVU,
    (isOpen_rect a b c d).preimage continuous_subtypeVal, hxR, ⟨⟨x, hxR⟩, ?_⟩⟩
  rw [← IsInducing.subtypeVal.isPreconnected_image, Subtype.image_preimage_coe]
  exact (preconnected_rect_grid hab hcd).subset_closure
    (fun _ hz ↦ ⟨hP hz.2, hz.1⟩)
    (inter_subset_right.trans (dense_grid.open_subset_closure_inter (isOpen_rect a b c d)))

private theorem compact_frontier_rect (a b c d : ℚ) : IsCompact (frontier (rect a b c d)) :=
  ((isCompact_closure_Ioo.prod isCompact_closure_Ioo) : IsCompact
    (closure (Ioo (a : ℝ) b) ×ˢ closure (Ioo (c : ℝ) d))).of_isClosed_subset isClosed_frontier
      (by rw [← closure_prod_eq]; exact frontier_subset_closure)

private theorem frontier_rect_subset_grid {a b c d : ℚ} (hab : a < b) (hcd : c < d) :
    frontier (rect a b c d) ⊆ grid := by
  unfold rect
  rw [frontier_prod_eq, frontier_Ioo (by exact_mod_cast hab : (a : ℝ) < b),
    frontier_Ioo (by exact_mod_cast hcd : (c : ℝ) < d)]
  rintro ⟨x, y⟩ (⟨_, hy⟩ | ⟨hx, _⟩)
  · apply mem_grid.mpr
    right
    rcases (show y = (c : ℝ) ∨ y = (d : ℝ) from hy) with he | he
    · exact ⟨c, he.symm⟩
    · exact ⟨d, he.symm⟩
  · apply mem_grid.mpr
    left
    rcases (show x = (a : ℝ) ∨ x = (b : ℝ) from hx) with he | he
    · exact ⟨a, he.symm⟩
    · exact ⟨b, he.symm⟩

private theorem compactOpen_of_grid_subset {P : Set Plane} (hP : grid ⊆ P) :
    CompactOpenHomeoGroup P := by
  let : LocallyConnectedSpace P := locallyConnected_of_grid_subset hP
  refine compactOpenHomeoGroup_of_compact_frontier_basis fun x U hU hxU ↦ ?_
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨a, b, c, d, hab, hcd, hx, hsub⟩ := exists_rect_subset hW hxU
  let R := rect a b c d
  refine ⟨Subtype.val ⁻¹' R, (isOpen_rect a b c d).preimage continuous_subtypeVal,
    hx, preimage_mono hsub, ?_⟩
  have hK : IsCompact (Subtype.val ⁻¹' frontier R : Set P) := by
    rw [IsEmbedding.subtypeVal.isCompact_iff, Subtype.image_preimage_coe, inter_eq_right.mpr
      ((frontier_rect_subset_grid hab hcd).trans hP)]
    exact compact_frontier_rect a b c d
  exact hK.of_isClosed_subset isClosed_frontier (continuous_subtypeVal.frontier_preimage_subset _)

private theorem not_cdh_saturation (T : Set (Plane ≃ₜ Plane)) (hT : T.Countable) :
    ¬CountableDenseHomogeneousSpace (saturation T) := by
  obtain ⟨F, hFc, hFn, hcover⟩ := exists_nowhereDense_cover T hT
  let e : ℝ → saturation T := fun x ↦ ⟨(x, 0), grid_subset_saturation T
    (mem_grid.mpr (Or.inr ⟨0, by norm_num⟩))⟩
  have he : Continuous e := (continuous_id.prodMk continuous_const).subtype_mk _
  exact not_cdh_of_closed_nowhereDense_cover F hFc hFn hcover e he
    (fun _ _ h ↦ congrArg (fun x : saturation T ↦ x.val.1) h)

open FrontierMined

/-- The saturation of the rational grid under countably many supported plane motions resolves
TBE-OP-5064. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x051CompactOpenHomeoGroupAndStronglyLocallyHomoHC5FB9C := by
  let : StronglyLocallyHomogeneousSpace Plane := HomeoGroups.plane_slh
  obtain ⟨B, S, hB, hSc, hS⟩ := exists_countable_supported_motions (X := Plane)
  let T := S ∪ Homeomorph.symm '' S
  exact ⟨saturation T, inferInstance, compactOpen_of_grid_subset (grid_subset_saturation T),
    not_cdh_saturation T (hSc.union (hSc.image _)), inferInstance,
    stronglyLocallyHomogeneousSpace_of_invariant_motions hB hS
      (fun _ hf ↦ saturation_invariant S hf),
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5064
