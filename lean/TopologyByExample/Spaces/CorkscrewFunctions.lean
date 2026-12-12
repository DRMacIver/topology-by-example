/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Analysis.Real.Cardinality

/-!
# Separation by functions on two corkscrews

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CorkscrewFunctions

open OpenProblemFrontierSpaces (SeqCompactTychonoffCorkscrew)

theorem seq_not_functionallyHausdorff :
    ¬ FunctionallyHausdorffSpace SeqCompactTychonoffCorkscrew := by
  intro h
  obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp h .neg .pos (by intro he; cases he)
  exact hf (OpenProblems.Solutions.RegularNotCompletelyRegular.SquareCorkscrew.ideal_values_eq
    f.continuous)


/-- Countable neighbourhoods in a regular Hausdorff space can be shrunk to clopen ones. -/
theorem exists_clopen_of_countable {X : Type*} [TopologicalSpace X] [RegularSpace X] [T1Space X]
    {x : X} {U : Set X} (hU : U ∈ 𝓝 x) (hc : U.Countable) :
    ∃ V, IsClopen V ∧ x ∈ V ∧ V ⊆ U := by
  obtain ⟨K, hxK, hK, hKU⟩ := exists_mem_nhds_isClosed_subset hU
  have := (hc.mono hKU).to_subtype
  let p : K := ⟨x, mem_of_mem_nhds hxK⟩
  let W : Set K := Subtype.val ⁻¹' interior K
  have hW : IsOpen W := isOpen_interior.preimage continuous_subtypeVal
  have hp : p ∈ W := mem_interior_iff_mem_nhds.mpr hxK
  obtain ⟨f, h0, h1, _⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := p)) hW.isClosed_compl (disjoint_singleton_left.mpr (not_not.mpr hp))
  obtain ⟨t, ht, ht'⟩ : ∃ t ∈ Ioo (0 : ℝ) 1, t ∉ range f := by
    apply not_subset.mp
    intro h
    have he := (countable_range f).mono h
    norm_num at he
  let A := f ⁻¹' Iio t
  have hA : IsOpen A := isOpen_Iio.preimage f.continuous
  have hAc : IsClosed A := by
    have he : A = f ⁻¹' Iic t := Set.ext fun y ↦
      ⟨fun hy ↦ (show f y < t from hy).le, fun hy ↦ lt_of_le_of_ne hy
        (fun he ↦ ht' ⟨y, he⟩)⟩
    rw [he]
    exact isClosed_Iic.preimage f.continuous
  have hAW : A ⊆ W := by
    intro y hy
    by_contra hn
    have hlt : f y < t := hy
    rw [show f y = 1 from h1 hn] at hlt
    exact ht.2.not_ge hlt.le
  refine ⟨Subtype.val '' A, ⟨hK.isClosedEmbedding_subtypeVal.isClosedMap _ hAc, ?_⟩,
    ⟨p, ?_, rfl⟩, image_subset_iff.mpr fun y _ ↦ hKU y.property⟩
  · obtain ⟨V, hV, hVA⟩ := isOpen_induced_iff.mp hA
    have he : Subtype.val '' A = V ∩ interior K := by
      refine Subset.antisymm (image_subset_iff.mpr fun y hy ↦
        ⟨(Set.ext_iff.mp hVA _).mpr hy, hAW hy⟩) ?_
      exact fun y hy ↦ ⟨⟨y, interior_subset hy.2⟩,
        (Set.ext_iff.mp hVA _).mp hy.1, rfl⟩
    rw [he]
    exact hV.inter isOpen_interior
  · change f p < t
    rw [show f p = 0 from h0 rfl]
    exact ht.1

open S2MillerRefinements S2MillerRefinements.RatNiemytzki

private theorem level_countable (p : RatNiemytzki) :
    ∃ U : Set RatNiemytzki, IsOpen U ∧ p ∈ U ∧ U.Countable := by
  let A := {x : ℝ | axisPt x ≠ p}
  refine ⟨(axisPt '' A)ᶜ, (isClosed_axisPt_image A).isOpen_compl,
    fun ⟨x, hx, he⟩ ↦ hx he, (countable_upperRat.insert p).mono ?_⟩
  intro q hq
  by_cases hn : q.val.toPlane.2 = 0
  · have he : q = axisPt q.val.toPlane.1 := Subtype.ext (Niemytzki.eq_axisPt hn)
    exact Or.inl (by_contra fun h ↦ hq ⟨_, he ▸ h, he.symm⟩)
  · exact Or.inr (lt_of_le_of_ne q.val.snd_nonneg (Ne.symm hn))

open DoubleJones.Data.DeletedSpace

private theorem ordinary_countable {x : DeletedRatNiemytzkiCorkscrew}
    (hx : x ≠ pos ratNiemytzkiGluing) : ∃ V ∈ 𝓝 x, Set.Countable V := by
  let d := ratNiemytzkiGluing
  obtain ⟨u, hu⟩ := d.surjective_quotient x.val
  cases u with
  | neg => exact (x.property hu.symm).elim
  | pos => exact (hx (Subtype.ext hu.symm)).elim
  | layer n p =>
    obtain ⟨U, hU, hp, hc⟩ := level_countable p
    let V := ⋃ j : ℤ, chart d j '' U
    have ho : IsOpen V := by
      apply DoubleJones.Data.DeletedSpace.isOpen_iff.mpr
      constructor
      · intro j
        have he : chart d j ⁻¹' V = U := by
          ext q
          refine ⟨fun h ↦ ?_, fun h ↦ mem_iUnion.mpr ⟨j, mem_image_of_mem _ h⟩⟩
          obtain ⟨k, y, hy, he⟩ := mem_iUnion.mp h
          exact (DoubleJones.Space.point.inj (congrArg Subtype.val he)).2 ▸ hy
        rwa [he]
      · intro h
        obtain ⟨j, y, _, he⟩ := mem_iUnion.mp h
        cases congrArg Subtype.val he
    exact ⟨V, ho.mem_nhds (mem_iUnion.mpr ⟨n, p, hp, Subtype.ext hu⟩),
      countable_iUnion fun _ ↦ hc.image _⟩

theorem deleted_totallySeparated : TotallySeparatedSpace DeletedRatNiemytzkiCorkscrew := by
  have sep (x y : DeletedRatNiemytzkiCorkscrew) (hx : x ≠ pos ratNiemytzkiGluing)
      (hne : x ≠ y) : ∃ V, IsClopen V ∧ x ∈ V ∧ y ∉ V := by
    obtain ⟨U, hU, hc⟩ := ordinary_countable hx
    obtain ⟨V, hV, hxV, hs⟩ := exists_clopen_of_countable
      (Filter.inter_mem hU (isClosed_singleton.isOpen_compl.mem_nhds hne))
      (hc.mono inter_subset_left)
    exact ⟨V, hV, hxV, fun h ↦ (hs h).2 rfl⟩
  refine totallySeparatedSpace_iff_exists_isClopen.mpr fun x y hxy ↦ ?_
  by_cases hx : x = pos ratNiemytzkiGluing
  · obtain ⟨V, hV, hy, hxV⟩ := sep y x (hx ▸ hxy.symm) hxy.symm
    exact ⟨Vᶜ, hV.compl, hxV, not_not.mpr hy⟩
  · exact sep x y hx hxy

end TopologyByExample.CorkscrewFunctions
