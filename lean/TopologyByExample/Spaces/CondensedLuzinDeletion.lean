/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CondensedLuzin
public import TopologyByExample.Spaces.LeafBundle022
import TopologyByExample.Operators.CocountableExtensionGames
import all TopologyByExample.Spaces.LeafBundle022
import all TopologyByExample.Theorems.CoverGames

/-!
# Condensed Luzin sets with countable deletions

Refine the topology of the generic Luzin set by deleting countable sets from open sets. The identity
is continuous onto the original set, so the refinement is Hausdorff and does not have groupable
ω-subcovers. On the condensed part, a nonempty open set of the refinement differs from a nonempty
open subset of the line by a countable set. As nonempty open subsets of the condensed part are
uncountable while meagre subsets are countable, the refinement is a Baire space without isolated
points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

open CoverGames SelectionPrinciples

namespace LuzinDeletion

/-- Forgetting the deletions. -/
def forget (x : Space) : GenericLuzinSpace := x

/-- Forgetting the deletions is continuous. -/
theorem continuous_forget : Continuous forget :=
  continuous_def.mpr fun V hV _ hx ↦ ⟨V, hV, hx,
    countable_empty.mono fun _ hy ↦ (hy.2 hy.1).elim⟩

/-- The refinement is Hausdorff. -/
theorem t2Space : T2Space Space :=
  .of_injective_continuous (f := forget) (fun _ _ h ↦ h) continuous_forget

/-- The refinement does not have groupable ω-subcovers. -/
theorem not_omegaChooseGroupable (hCH : continuum.{0} = aleph 1) : ¬OmegaChooseGroupable Space :=
  fun h ↦ GenericLuzinSpace.not_omegaChooseGroupable hCH
    (h.image continuous_forget fun x ↦ ⟨x, rfl⟩)

end LuzinDeletion

/-- The condensed generic Luzin set with the topology allowing countable deletions. -/
abbrev CondensedLuzinDeletion : Type :=
  {x : LuzinDeletion.Space // (LuzinDeletion.forget x).val ∈ condensedPart genericLuzinSet}

namespace CondensedLuzinDeletion

/-- Forgetting the deletions. -/
def forget (x : CondensedLuzinDeletion) : CondensedGenericLuzin :=
  ⟨(LuzinDeletion.forget x.val).val, x.property⟩

/-- Forgetting the deletions is continuous. -/
theorem continuous_forget : Continuous forget :=
  (continuous_subtypeVal.comp
    (LuzinDeletion.continuous_forget.comp continuous_subtypeVal)).subtype_mk _

/-- Forgetting the deletions is injective. -/
theorem injective_forget : Function.Injective forget := fun _ _ h ↦
  Subtype.ext (show LuzinDeletion.forget _ = LuzinDeletion.forget _ from
    Subtype.ext (congrArg (fun z : CondensedGenericLuzin ↦ z.val) h))

/-- Forgetting the deletions is surjective. -/
theorem surjective_forget : Function.Surjective forget := fun x ↦
  ⟨⟨(⟨x.val, x.property.1⟩ : GenericLuzinSpace), x.property⟩, rfl⟩

/-- An open set contains, up to countably many points, a neighbourhood of each of its points in the
topology of the line. -/
theorem exists_open {U : Set CondensedLuzinDeletion} (hU : IsOpen U) {x : CondensedLuzinDeletion}
    (hx : x ∈ U) : ∃ V : Set CondensedGenericLuzin, IsOpen V ∧ forget x ∈ V ∧
      (forget ⁻¹' V \ U).Countable := by
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨W, hW, hxW, hc⟩ := hO x.val hx
  obtain ⟨T, hT, rfl⟩ := isOpen_induced_iff.mp hW
  refine ⟨Subtype.val ⁻¹' T, hT.preimage continuous_subtypeVal, hxW,
    (hc.preimage Subtype.val_injective).mono ?_⟩
  rintro y ⟨h1, h2⟩
  exact ⟨h1, h2⟩

/-- The space is Hausdorff. -/
theorem t2Space : T2Space CondensedLuzinDeletion :=
  .of_injective_continuous injective_forget continuous_forget

/-- Countable sets are closed. -/
theorem countableSetsClosed : CountableSetsClosed CondensedLuzinDeletion :=
  ⟨fun A hA ↦ by
    have := (LuzinDeletion.closed.out _ (hA.image Subtype.val)).preimage
      (continuous_subtypeVal (p := fun x : LuzinDeletion.Space ↦
        (LuzinDeletion.forget x).val ∈ condensedPart genericLuzinSet))
    rwa [preimage_image_eq _ Subtype.val_injective] at this⟩

variable (hCH : continuum.{0} = aleph 1)
include hCH

/-- The space is nontrivial. -/
theorem nontrivial : Nontrivial CondensedLuzinDeletion :=
  have := CondensedGenericLuzin.nontrivial hCH
  surjective_forget.nontrivial

/-- The space is nonempty. -/
theorem nonempty : Nonempty CondensedLuzinDeletion :=
  have := nontrivial hCH
  inferInstance

/-- The space has cardinality continuum. -/
theorem cardinalityContinuum : CardinalityContinuum CondensedLuzinDeletion :=
  (Cardinal.mk_congr (Equiv.ofBijective forget ⟨injective_forget, surjective_forget⟩)).trans
    (CondensedGenericLuzin.cardinalityContinuum hCH)

/-- The space is ω-Rothberger. -/
theorem omegaRothberger : Wins .omega .one .sequence CondensedLuzinDeletion := by
  suffices h : IsClosed {x : LuzinDeletion.Space |
      (LuzinDeletion.forget x).val ∈ condensedPart genericLuzinSet} from
    (LuzinDeletion.omega hCH).of_isClosedEmbedding h.isClosedEmbedding_subtypeVal
  have := isClosedEmbedding_condensedPart (L := genericLuzinSet) |>.isClosed_range
  rw [range_inclusion] at this
  exact this.preimage LuzinDeletion.continuous_forget

/-- The space does not have groupable ω-subcovers. -/
theorem not_omegaChooseGroupable : ¬OmegaChooseGroupable CondensedLuzinDeletion := fun h ↦
  CondensedGenericLuzin.not_omegaChooseGroupable hCH (h.image continuous_forget surjective_forget)

omit hCH in
/-- Nonempty open subsets of the condensed set are uncountable. -/
private theorem not_countable_of_isOpen {V : Set CondensedGenericLuzin} (hV : IsOpen V)
    {x : CondensedGenericLuzin} (hx : x ∈ V) : ¬V.Countable := fun hc ↦ by
  obtain ⟨T, hT, rfl⟩ := isOpen_induced_iff.mp hV
  refine x.property.2 T (hT.mem_nhds hx)
    (((hc.image Subtype.val).union (countable_diff_condensedPart genericLuzinSet)).mono
      fun y hy ↦ ?_)
  by_cases h : y ∈ condensedPart genericLuzinSet
  · exact Or.inl ⟨⟨y, h⟩, hy.2, rfl⟩
  · exact Or.inr ⟨hy.1, h⟩

omit hCH in
/-- The space has no isolated points. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint CondensedLuzinDeletion := by
  rintro ⟨x, hx⟩
  obtain ⟨V, hV, hxV, hc⟩ := exists_open hx (mem_singleton x)
  refine not_countable_of_isOpen hV hxV
    (((hc.union (countable_singleton x)).image forget).mono fun y hy ↦ ?_)
  obtain ⟨z, rfl⟩ := surjective_forget y
  exact ⟨z, or_iff_not_imp_right.mpr fun h ↦ ⟨hy, h⟩, rfl⟩

/-- The space is a Baire space. -/
theorem baireSpace : BaireSpace CondensedLuzinDeletion := by
  refine ⟨fun f ho hd ↦ dense_iff_inter_open.mpr fun O hO ⟨x, hx⟩ ↦ ?_⟩
  obtain ⟨V, hV, hxV, hVc⟩ := exists_open hO hx
  -- the largest set open in the line which differs from `f n` by a countable set
  let S (n : ℕ) := {W : Set CondensedGenericLuzin | IsOpen W ∧ (forget ⁻¹' W \ f n).Countable}
  let G (n : ℕ) := ⋃₀ S n
  have hfG (n : ℕ) : f n ⊆ forget ⁻¹' G n := fun y hy ↦ by
    obtain ⟨W, hW, hyW, hc⟩ := exists_open (ho n) hy
    exact ⟨W, ⟨hW, hc⟩, hyW⟩
  have hGo (n : ℕ) : IsOpen (G n) := isOpen_sUnion fun W hW ↦ hW.1
  have hGc (n : ℕ) : (forget ⁻¹' G n \ f n).Countable := by
    obtain ⟨T, hT, hTS, hTG⟩ := isOpen_sUnion_countable (S n) fun W hW ↦ hW.1
    refine (hT.biUnion fun W hW ↦ (hTS hW).2).mono fun y hy ↦ ?_
    obtain ⟨W, hW, hyW⟩ := (hTG ▸ hy.1 : forget y ∈ ⋃₀ T)
    exact mem_iUnion₂.mpr ⟨W, hW, hyW, hy.2⟩
  have hGd (n : ℕ) : Dense (G n) := dense_iff_inter_open.mpr fun W hW ⟨y, hy⟩ ↦ by
    obtain ⟨z, rfl⟩ := surjective_forget y
    obtain ⟨t, ht, htf⟩ := (hd n).inter_open_nonempty _ (hW.preimage continuous_forget) ⟨z, hy⟩
    exact ⟨forget t, ht, hfG n htf⟩
  have hm : (⋃ n, (G n)ᶜ).Countable :=
    (CondensedGenericLuzin.isLuzinSet hCH).countable_of_isMeagre (isMeagre_iUnion fun n ↦
      (isClosed_compl_and_isNowhereDense_compl.mpr ⟨hGo n, hGd n⟩).2.isMeagre)
  by_contra hne
  refine not_countable_of_isOpen hV hxV
    (((hVc.union (countable_iUnion hGc)).image forget).union hm |>.mono fun y hy ↦ ?_)
  obtain ⟨z, rfl⟩ := surjective_forget y
  by_contra hz
  simp only [mem_union, not_or, mem_iUnion, mem_compl_iff, not_exists, not_not] at hz
  refine hne ⟨z, ?_, mem_iInter.mpr fun n ↦ ?_⟩
  · by_contra h
    exact hz.1 ⟨z, Or.inl ⟨hy, h⟩, rfl⟩
  · by_contra h
    exact hz.1 ⟨z, Or.inr (mem_iUnion.mpr ⟨n, hz.2 n, h⟩), rfl⟩

end CondensedLuzinDeletion
end TopologyByExample
