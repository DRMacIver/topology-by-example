/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinitePointDimension
import Mathlib.Tactic.FinCases

/-!
# Two criteria for the cofinite-point extension

For a T₁ base, covering dimension at most one of the extension detects
Hausdorffness of the base. For Hausdorff bases the compact Hausdorff
subspace test holds precisely when compact subspaces detect closedness
in the base. The latter proof uses inheritance of the compact Hausdorff
test by open subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace CompactTests

/-- The compact Hausdorff subspace test is hereditary to open subspaces. -/
theorem KThree.of_isOpen [h : KThree X] {U : Set X} (ho : IsOpen U) : KThree U := by
  constructor
  intro A ha
  have htest {Z : Type u} [TopologicalSpace Z] [T2Space Z] [CompactlyCoherentSpace Z]
      {f : Z → U} (hf : IsEmbedding f) : IsOpen (f ⁻¹' Aᶜ) := by
    rw [preimage_compl, isOpen_compl_iff, CompactlyCoherentSpace.isClosed_iff]
    intro K hk
    exact (ha _ (hk.image hf.continuous) (hf.homeomorphImage K).t2Space).preimage
      (hf.homeomorphImage K).continuous
  have ht : IsClosed (Subtype.val '' Aᶜ : Set X)ᶜ := by
    apply h.out
    intro K hk hK
    rw [preimage_compl, isClosed_compl_iff]
    let R := (Subtype.val : K → X) ⁻¹' U
    have hr : IsOpen R := ho.preimage continuous_subtypeVal
    have : CompactSpace K := isCompact_iff_compactSpace.mp hk
    have : LocallyCompactSpace R := hr.isOpenEmbedding_subtypeVal.locallyCompactSpace
    let g (z : R) : U := ⟨z.val.val, z.property⟩
    have hg : IsEmbedding g := (IsEmbedding.of_comp_iff IsEmbedding.subtypeVal).mp
      ((IsEmbedding.subtypeVal (p := fun x ↦ x ∈ K)).comp hr.isOpenEmbedding_subtypeVal.isEmbedding)
    have he : (Subtype.val : K → X) ⁻¹' (Subtype.val '' Aᶜ) = Subtype.val '' (g ⁻¹' Aᶜ) := by
      ext z
      constructor
      · rintro ⟨a, ha, haz⟩
        have hz : z ∈ R := show z.val ∈ U from haz ▸ a.property
        exact ⟨⟨z, hz⟩, show g ⟨z, hz⟩ ∈ Aᶜ from (Subtype.ext haz : a = g ⟨z, hz⟩) ▸ ha, rfl⟩
      rintro ⟨a, ha, rfl⟩
      exact ⟨g a, ha, rfl⟩
    rw [he]
    exact hr.isOpenEmbedding_subtypeVal.isOpenMap _ (htest hg)
  simpa only [preimage_compl, preimage_image_eq _ Subtype.val_injective, compl_compl] using
    ht.preimage (continuous_subtypeVal (p := fun x ↦ x ∈ U))

/-- Open embeddings reflect the compact Hausdorff subspace test. -/
theorem KThree.of_isOpenEmbedding [KThree Y] {f : X → Y} (hf : IsOpenEmbedding f) :
    KThree X :=
  (three_iff hf.isEmbedding.toHomeomorph).mpr (KThree.of_isOpen hf.isOpen_range)

end CompactTests

namespace CofinitePoint

/-- If the cofinite-point extension of a T₁ space has covering dimension
at most one, the original space is Hausdorff. -/
theorem t2_of_dimAtMostOne [T1Space X] [h : DimAtMostOneSpace (CofinitePoint X)] :
    T2Space X := by
  classical
  have : T1Space (CofinitePoint X) := t1Space_iff.mpr inferInstance
  constructor
  intro x y hxy
  let a : Fin 3 → CofinitePoint X := ![point, base x, base y]
  have hi : Function.Injective a := by
    intro i j
    fin_cases i <;> fin_cases j <;> simp [a, hxy, hxy.symm]
  let U (i : Fin 3) := (a '' {i}ᶜ)ᶜ
  have ho (i) : IsOpen (U i) := ((toFinite _).image a).isClosed.isOpen_compl
  have hc : ⋃ i, U i = univ := by
    apply eq_univ_of_forall
    intro z
    by_cases hz : z ∈ range a
    · obtain ⟨i, rfl⟩ := hz
      exact mem_iUnion.mpr ⟨i, fun ⟨j, hj, he⟩ ↦ hj (hi he)⟩
    exact mem_iUnion.mpr ⟨0, fun ⟨j, _, he⟩ ↦ hz ⟨j, he⟩⟩
  obtain ⟨V, hv, hs, he, hd⟩ := h.out 3 U ho hc
  have unique (i j) (hij : a i ∈ V j) : i = j :=
    not_ne_iff.mp fun hn ↦ hs j hij ⟨i, hn, rfl⟩
  have ha (i) : a i ∈ V i := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (show a i ∈ ⋃ k, V k by rw [he]; trivial)
    exact (unique i j hj).symm ▸ hj
  have hf : (V 1 ∩ V 2).Finite := by
    refine ((hv 0).2 (ha 0)).subset ?_
    rintro z ⟨h₁, h₂⟩ h₀
    have hz : {i | z ∈ V i} = univ := eq_univ_of_forall fun i ↦ by
      fin_cases i
      exacts [h₀, h₁, h₂]
    have := hd z
    simp [hz] at this
  refine ⟨base ⁻¹' (V 1 \ (V 1 ∩ V 2)), base ⁻¹' V 2,
    ((hv 1).sdiff hf.isClosed).preimage openEmbedding.continuous,
    (hv 2).preimage openEmbedding.continuous, ⟨ha 1, ?_⟩, ha 2, ?_⟩
  · exact fun h ↦ (by decide : (1 : Fin 3) ≠ 2) (unique 1 2 h.2)
  exact disjoint_left.mpr fun _ h₁ h₂ ↦ h₁.2 ⟨h₁.1, h₂⟩

/-- For a T₁ base, dimension at most one of the cofinite-point extension
is equivalent to Hausdorffness of the base. -/
theorem dimAtMostOne_iff [T1Space X] :
    DimAtMostOneSpace (CofinitePoint X) ↔ T2Space X :=
  ⟨fun _ ↦ t2_of_dimAtMostOne, fun _ ↦ dimAtMostOne⟩

/-- A Hausdorff space passes the compact subspace test precisely when
its cofinite-point extension passes the compact Hausdorff subspace test. -/
theorem kThree_iff [T2Space X] :
    CompactTests.KThree (CofinitePoint X) ↔ CompactlyCoherentSpace X := by
  refine ⟨fun _ ↦ ?_, fun _ ↦ kThree⟩
  have : CompactTests.KThree X := CompactTests.KThree.of_isOpenEmbedding openEmbedding
  have : CompactlyGeneratedSpace X := CompactTests.three_two
  infer_instance

end CofinitePoint

end TopologyByExample
