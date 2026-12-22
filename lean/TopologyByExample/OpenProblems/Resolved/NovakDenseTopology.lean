/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NovakSquare
public import TopologyByExample.Spaces.MADPsiSpace
import TopologyByExample.Theorems.TinyBundle033
import TopologyByExample.Theorems.UniformConeCovering
import Mathlib.Analysis.Real.Cardinality

/-!
# A hyperconnected, countably compact, sequentially discrete space that is not Baire

Let `E` be the countably compact Hausdorff space of ultrafilters with levels in which every infinite
set of naturals belongs to marks of every level. Keep only the empty set and the dense open sets.

* The new topology is coarser, so the space is countably compact, and it is hyperconnected. The
  sets of points with level of length at least `n` are still dense open sets with empty
  intersection.
* A countable subset of `E` is nowhere dense, because an infinite set of naturals has uncountably
  many almost disjoint infinite subsets, and a free ultrafilter contains at most one of them.
* Given a point and infinitely many other terms of a sequence, some set in the ultrafilter of the
  point is not in infinitely many of the terms. The complement of the closure of these terms is
  then a dense open neighbourhood of the point. So convergent sequences are eventually constant.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.NovakDenseTopology

open NovakSquare NovakSquare.Marks NovakAccumulation

/-- The points of the space of ultrafilters with levels, with a coarser topology. -/
structure Coarse where
  /-- The point of the original space. -/
  pt : NovakSquare.Space

instance : TopologicalSpace Coarse where
  IsOpen U := U = ∅ ∨ IsOpen (Coarse.mk ⁻¹' U) ∧ Dense (Coarse.mk ⁻¹' U)
  isOpen_univ := Or.inr ⟨isOpen_univ, dense_univ⟩
  isOpen_inter := by
    rintro U V (rfl | hU) (rfl | hV)
    · exact Or.inl (by simp)
    · exact Or.inl (by simp)
    · exact Or.inl (by simp)
    · exact Or.inr ⟨hU.1.inter hV.1, hU.2.inter_of_isOpen_left hV.2 hU.1⟩
  isOpen_sUnion := by
    intro S hS
    by_cases h : ⋃₀ S = ∅
    · exact Or.inl h
    obtain ⟨x, U, hU, hx⟩ := ne_empty_iff_nonempty.mp h
    refine Or.inr ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      refine isOpen_biUnion fun V hV ↦ ?_
      rcases hS V hV with rfl | h
      · exact isOpen_empty
      · exact h.1
    · refine ((hS U hU).resolve_left (Set.Nonempty.ne_empty ⟨_, hx⟩)).2.mono ?_
      exact preimage_mono (subset_sUnion_of_mem hU)

theorem isOpen_iff {U : Set Coarse} :
    IsOpen U ↔ U = ∅ ∨ IsOpen (Coarse.mk ⁻¹' U) ∧ Dense (Coarse.mk ⁻¹' U) := Iff.rfl

theorem continuous_mk : Continuous Coarse.mk := continuous_def.mpr fun U hU ↦ by
  rcases isOpen_iff.mp hU with rfl | h
  · exact isOpen_empty
  · exact h.1

/-- A dense open set of the original space is open. -/
theorem isOpen_image {U : Set NovakSquare.Space} (hU : IsOpen U) (hd : Dense U) :
    IsOpen (Coarse.pt ⁻¹' U) := isOpen_iff.mpr (Or.inr ⟨hU, hd⟩)

instance : CountablyCompactSpace NovakSquare.Space :=
  have : Nonempty NovakSquare.Space := ⟨ofMark (Classical.arbitrary allMarks.ι)⟩
  countablyCompactSpace_of_prod_left (Y := NovakSquare.Space)

instance : CountablyCompactSpace Coarse := by
  refine isCountablyCompact_univ_iff.mp ?_
  have h : Function.Surjective Coarse.mk := fun x ↦ ⟨x.pt, rfl⟩
  rw [← h.range_eq, ← image_univ]
  exact (isCountablyCompact_univ_iff.mpr inferInstance).image continuous_mk

instance : PreirreducibleSpace Coarse := by
  refine ⟨fun U V hU hV ⟨x, _, hx⟩ ⟨y, _, hy⟩ ↦ ?_⟩
  have hU := (isOpen_iff.mp hU).resolve_left (Set.Nonempty.ne_empty ⟨_, hx⟩)
  have hV := (isOpen_iff.mp hV).resolve_left (Set.Nonempty.ne_empty ⟨_, hy⟩)
  obtain ⟨z, hz⟩ := hV.2.inter_open_nonempty _ hU.1 ⟨x.pt, hx⟩
  exact ⟨⟨z⟩, mem_univ _, hz⟩

instance : T1Space Coarse := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  have hx : ({x}ᶜ : Set Coarse) = Coarse.pt ⁻¹' {x.pt}ᶜ := by
    ext y
    exact not_congr ⟨fun h ↦ congrArg Coarse.pt h, fun h ↦ congrArg Coarse.mk h⟩
  rw [hx]
  refine isOpen_image isOpen_compl_singleton (dense_iff_inter_open.mpr ?_)
  rintro U hU ⟨y, hy⟩
  obtain ⟨z, hz, hl⟩ := exists_mem_level hU hy (List.suffix_refl _)
  obtain ⟨w, hw, hl'⟩ := exists_mem_level hU hy (List.suffix_cons 0 (allMarks.level (point y)))
  by_cases h : z = x.pt
  · refine ⟨w, hw, fun h' ↦ ?_⟩
    have h' : w = x.pt := h'
    rw [h', ← h, hl] at hl'
    simpa using congrArg List.length hl'
  · exact ⟨z, hz, h⟩

theorem not_baireSpace : ¬ BaireSpace Coarse := by
  intro _
  have hd (n : ℕ) : Dense (Coarse.pt ⁻¹' tail (M := allMarks) n) := by
    refine dense_iff_inter_open.mpr fun U hU ⟨x, hx⟩ ↦ ?_
    have hU := (isOpen_iff.mp hU).resolve_left (Set.Nonempty.ne_empty ⟨_, hx⟩)
    obtain ⟨z, hz⟩ := (dense_tail n).inter_open_nonempty _ hU.1 ⟨x.pt, hx⟩
    exact ⟨⟨z⟩, hz⟩
  have : Nonempty Coarse := ⟨⟨ofMark (Classical.arbitrary allMarks.ι)⟩⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen_nat
    (fun n ↦ isOpen_image (isOpen_tail n) (dense_tail n)) hd).nonempty
  exact (allMarks.level (point x.pt)).length.not_succ_le_self (mem_iInter.mp hx _)

/-- Every point is a free ultrafilter. -/
theorem infinite_of_mem {x : NovakSquare.Space} {S : Set ℕ} (hS : S ∈ point x) : S.Infinite := by
  intro hf
  obtain ⟨n, -, hn⟩ := Ultrafilter.eq_pure_of_finite_mem hf hS
  obtain ⟨t, ht⟩ := x.property
  exact allMarks.eval_notMem_principals t ⟨n, hn.symm.trans ht.symm⟩

/-- An infinite set of naturals has an infinite subset outside countably many given points. -/
theorem exists_subset_notMem {S : Set ℕ} (hS : S.Infinite) {B : Set NovakSquare.Space}
    (hB : B.Countable) : ∃ T ⊆ S, T.Infinite ∧ ∀ b ∈ B, T ∉ point b := by
  let e := hS.natEmbedding
  let f (n : ℕ) : ℕ := (e n).val
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  let T (x : ℕ → Bool) : Set ℕ := f '' (Ellentuck.branch x).val
  have hd {x y : ℕ → Bool} (h : x ≠ y) : (T x ∩ T y).Finite := by
    rw [← image_inter hf]
    exact (almostDisjoint_binaryBranchFamily.finite_inter (mem_range_self x) (mem_range_self y)
      (injective_binaryBranch.ne h)).image f
  have hc : {x | ∃ b ∈ B, T x ∈ point b}.Countable := by
    have he : {x | ∃ b ∈ B, T x ∈ point b} = ⋃ b ∈ B, {x | T x ∈ point b} := by
      ext x
      simp
    rw [he]
    refine hB.biUnion fun b _ ↦ Subsingleton.countable fun x hx y hy ↦ ?_
    by_contra h
    exact infinite_of_mem (inter_mem hx hy) (hd h)
  obtain ⟨x, hx⟩ : ∃ x, x ∉ {x | ∃ b ∈ B, T x ∈ point b} := by
    by_contra! h
    have : Uncountable (ℕ → Bool) := by
      rw [← Cardinal.aleph0_lt_mk_iff]
      simpa using Cardinal.aleph0_lt_continuum
    exact not_countable_univ (α := ℕ → Bool) (hc.mono fun x _ ↦ h x)
  refine ⟨T x, ?_, (Ellentuck.branch x).property.image hf.injOn, fun b hb h ↦ hx ⟨b, hb, h⟩⟩
  rintro _ ⟨n, -, rfl⟩
  exact (e n).property

/-- Countable sets are nowhere dense in the original space. -/
theorem dense_compl_closure {B : Set NovakSquare.Space} (hB : B.Countable) :
    Dense (closure B)ᶜ := by
  refine dense_iff_inter_open.mpr fun U hU ⟨x, hx⟩ ↦ ?_
  obtain ⟨V, hV, hxV, h⟩ := NovakSquare.Marks.isOpen_iff.mp hU x hx
  obtain ⟨_, ⟨A, rfl⟩, hA, hAV⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hxV hV
  obtain ⟨T, hTA, hT, hTB⟩ := exists_subset_notMem (infinite_of_mem hA) hB
  obtain ⟨i, hi⟩ := codeOf_surjective (⟨T, hT⟩, allMarks.level (point x))
  have hTi : T ∈ mark i := by
    have := (mem_mark i).1
    rwa [hi] at this
  let z : NovakSquare.Space := ofMark (M := allMarks) i
  have hl : allMarks.level (point z) = allMarks.level (point x) :=
    (allMarks.level_mark i).trans (congrArg Prod.snd hi)
  refine ⟨z, h z (hAV (mem_of_superset hTi hTA)) (hl ▸ List.suffix_refl _), fun hz ↦ ?_⟩
  obtain ⟨b, hb, hbB⟩ := mem_closure_iff.mp hz _ (isOpen_basic T []) ⟨hTi, List.nil_suffix⟩
  exact hTB b hbB hb.1

/-- If infinitely many terms of a sequence are different from a point, then some set in the
ultrafilter of the point is not in infinitely many of the terms. -/
theorem exists_frequently_notMem {u : ℕ → NovakSquare.Space} {x : NovakSquare.Space}
    (h : ∃ᶠ n in atTop, u n ≠ x) : ∃ S ∈ point x, ∃ᶠ n in atTop, S ∉ point (u n) := by
  let A : Set (Ultrafilter ℕ) := (fun n ↦ point (u n)) '' {n | u n ≠ x}
  by_cases hA : A.Finite
  · have hs : ∀ y ∈ A, ∃ S ∈ point x, S ∉ y := by
      rintro _ ⟨n, hn, rfl⟩
      by_contra! hS
      exact hn (point_injective (Ultrafilter.coe_le_coe.mp fun S hSx ↦ hS S hSx))
    choose! S hS hS' using hs
    refine ⟨⋂ y ∈ A, S y, (biInter_mem hA).mpr hS, h.mono fun n hn hm ↦ ?_⟩
    exact hS' _ ⟨n, hn, rfl⟩ (mem_of_superset hm (biInter_subset_of_mem ⟨n, hn, rfl⟩))
  · obtain ⟨p, B, hp, hB, hd⟩ := NovakDisjointSupports.exists_disjoint_supports hA
    choose k hk hkp using hp
    have hinj : Function.Injective k := by
      intro i j hij
      by_contra hne
      have hpp : p i = p j :=
        (hkp i).symm.trans ((congrArg (fun n ↦ point (u n)) hij).trans (hkp j))
      exact (Ultrafilter.nonempty_of_mem (inter_mem (hB i) (hpp ▸ hB j))).ne_empty (hd hne).inter_eq
    have hfreq {T : Set ℕ} {g : ℕ → ℕ} (hg : Function.Injective g) (hT : ∀ i, T ∉ p (g i)) :
        ∃ᶠ n in atTop, T ∉ point (u n) := by
      refine Nat.frequently_atTop_iff_infinite.mpr
        ((infinite_range_of_injective (hinj.comp hg)).mono ?_)
      rintro _ ⟨i, rfl⟩ hm
      exact hT i (hkp (g i) ▸ hm)
    let T : Set ℕ := ⋃ i, B (2 * i)
    by_cases hT : T ∈ point x
    · refine ⟨T, hT, hfreq (g := fun i ↦ 2 * i + 1) (fun i j h ↦ by simpa using h) fun i hi ↦ ?_⟩
      obtain ⟨n, hn, hn'⟩ := Ultrafilter.nonempty_of_mem (inter_mem hi (hB (2 * i + 1)))
      obtain ⟨j, hj⟩ := mem_iUnion.mp hn
      exact disjoint_left.mp (hd (show 2 * j ≠ 2 * i + 1 by omega)) hj hn'
    · refine ⟨Tᶜ, Ultrafilter.compl_mem_iff_notMem.mpr hT,
        hfreq (g := fun i ↦ 2 * i) (fun i j h ↦ by simpa using h) fun i hi ↦ ?_⟩
      exact Ultrafilter.compl_mem_iff_notMem.mp hi
        (mem_of_superset (hB (2 * i)) (subset_iUnion (fun i ↦ B (2 * i)) i))

instance : SequentiallyDiscreteSpace Coarse := by
  refine ⟨fun u x hu ↦ ?_⟩
  by_contra hne
  have hne : ∃ᶠ n in atTop, (u n).pt ≠ x.pt :=
    (not_eventually.mp hne).mono fun n hn h ↦ hn (congrArg Coarse.mk h)
  obtain ⟨S, hS, hf⟩ := exists_frequently_notMem hne
  let B : Set NovakSquare.Space := (fun n ↦ (u n).pt) '' {n | S ∉ point (u n).pt}
  have hx : x.pt ∉ closure B := by
    intro h
    obtain ⟨_, hb, n, hn, rfl⟩ := mem_closure_iff.mp h _ (isOpen_basic S [])
      ⟨hS, List.nil_suffix⟩
    exact hn hb.1
  have hW : IsOpen (Coarse.pt ⁻¹' (closure B)ᶜ) :=
    isOpen_image isClosed_closure.isOpen_compl (dense_compl_closure ((to_countable _).image _))
  obtain ⟨n, hn, hn'⟩ := (hf.and_eventually (hu.eventually (hW.mem_nhds hx))).exists
  exact hn' (subset_closure ⟨n, hn, rfl⟩)

/-- A hyperconnected, countably compact, sequentially discrete `T₁` space need not be a Baire
space. -/
theorem exists_hyperconnected_countablyCompact_sequentiallyDiscrete_not_baire :
    ∃ (X : Type) (_ : TopologicalSpace X), PreirreducibleSpace X ∧ StronglyConnectedSpace X ∧
      CountablyCompactSpace X ∧ CountablyParacompactSpace X ∧ SequentiallyDiscreteSpace X ∧
      T1Space X ∧ ¬ BaireSpace X :=
  ⟨Coarse, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, inferInstance, not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.NovakDenseTopology
