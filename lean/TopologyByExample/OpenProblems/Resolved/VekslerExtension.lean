/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
import TopologyByExample.Theorems.TinyBundle033
import TopologyByExample.Theorems.TinyBundle047

/-!
# Extending nowhere dense subsets of the remainder under CH

Enumerate the basic open sets meeting the given set in order type at
most ω₁. Inside each choose an open set avoiding both the given set
and all earlier choices. Nonempty Gδ sets have interior, so the
countably many earlier choices never obstruct the next step.
Selecting one point in each open set gives a discrete set whose
closure contains the original one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.VekslerExtension

open ClopenPatterns Solutions.TbeOp2653

variable {X : Type} [TopologicalSpace X] [T3Space X]

private theorem disjoint_opens (hg : NonemptyGdeltaInterior X)
    {C : Set X} (hc : IsNowhereDense C) {I : Type} (hi : #I ≤ ℵ₁)
    (B : I → Set X) (hb : ∀ i, IsOpen (B i) ∧ (B i ∩ C).Nonempty) :
    ∃ V : I → Set X, (∀ i, IsOpen (V i) ∧ (V i).Nonempty ∧ V i ⊆ B i ∧ Disjoint (V i) C) ∧
      Pairwise (fun i j ↦ Disjoint (V i) (V j)) := by
  classical
  obtain ⟨lo, wf, hl⟩ := exists_ord_eq_type_lt I
  let K := {U : Set X // IsOpen U ∧ U.Nonempty ∧ Disjoint (closure U) C}
  have step (i : I) (p : ∀ j < i, K) :
      ∃ U : K, U.val ⊆ B i ∧ ∀ j (h : j < i), Disjoint U.val (p j h).val := by
    have : Countable (Iio i) :=
      mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp ((mk_Iio_lt i hl).trans_le hi))
    let F (j : Iio i) := (closure (p j.val j.property).val)ᶜ
    let S := B i ∩ ⋂ j, F j
    have hs : IsGδ S :=
      (hb i).1.isGδ.inter (IsGδ.iInter_of_isOpen fun _ ↦ isClosed_closure.isOpen_compl)
    obtain ⟨x, hx, hxc⟩ := (hb i).2
    have hxS : x ∈ S := ⟨hx, mem_iInter.mpr fun j ↦
      (p j j.property).property.2.2.notMem_of_mem_right hxc⟩
    have hd : Dense (closure C)ᶜ := interior_eq_empty_iff_dense_compl.mp hc
    obtain ⟨y, hy, hy'⟩ := hd.inter_open_nonempty _ isOpen_interior (hg S hs ⟨x, hxS⟩)
    obtain ⟨W, hw, hwc, hsub⟩ := exists_mem_nhds_isClosed_subset
      ((isOpen_interior.inter isClosed_closure.isOpen_compl).mem_nhds ⟨hy, hy'⟩)
    have hle : closure (interior W) ⊆ W := closure_minimal interior_subset hwc
    have hdis : Disjoint (closure (interior W)) C :=
      disjoint_left.mpr fun _ h h' ↦ (hsub (hle h)).2 (subset_closure h')
    refine ⟨⟨interior W, isOpen_interior, ⟨y, mem_interior_iff_mem_nhds.mpr hw⟩, hdis⟩, ?_, ?_⟩
    · exact fun _ h ↦ (show _ ∈ S from interior_subset (hsub (interior_subset h)).1).1
    intro j hj
    refine disjoint_left.mpr fun z hz hz' ↦ ?_
    have h : z ∈ S := interior_subset (hsub (interior_subset hz)).1
    exact mem_iInter.mp h.2 ⟨j, hj⟩ (subset_closure hz')
  choose g h using step
  let v : I → K := WellFoundedLT.fix g
  have hv (i : I) : (v i).val ⊆ B i ∧ ∀ j < i, Disjoint (v i).val (v j).val := by
    have he : v i = g i (fun j _ ↦ v j) := by
      conv_lhs => unfold v; rw [WellFoundedLT.fix_eq]
    rw [he]
    exact h i _
  refine ⟨fun i ↦ (v i).val, fun i ↦ ⟨(v i).property.1, (v i).property.2.1, (hv i).1,
    (v i).property.2.2.mono_left subset_closure⟩, ?_⟩
  intro i j hij
  rcases lt_or_gt_of_ne hij with h | h
  · exact ((hv j).2 i h).symm
  exact (hv i).2 j h

/-- A nowhere dense set in a crowded regular space of weight at most ℵ₁ in which
nonempty Gδ sets have interior lies in a nowhere dense subspace where it is still
nowhere dense. -/
public theorem extend (hg : NonemptyGdeltaInterior X) (hw : WeightAtMost X ℵ₁)
    (hp : ∀ x : X, ¬ IsOpen ({x} : Set X)) {C : Set X} (hc : IsNowhereDense C) :
    ∃ D : Set X, IsNowhereDense D ∧ C ⊆ D ∧
      IsNowhereDense ((Subtype.val : D → X) ⁻¹' C) := by
  obtain ⟨B, hb, hcard⟩ := hw
  let I := {U ∈ B | (U ∩ C).Nonempty}
  have hi : #I ≤ ℵ₁ := (mk_le_mk_of_subset (sep_subset _ _)).trans hcard
  obtain ⟨V, hv, hd⟩ := disjoint_opens hg hc hi (fun i : I ↦ i.val)
    (fun i ↦ ⟨hb.isOpen i.property.1, i.property.2⟩)
  choose a ha using fun i ↦ (hv i).2.1
  have hdis (i : I) : a i ∉ closure C := by
    intro h
    obtain ⟨_, h₁, h₂⟩ := mem_closure_iff.mp h _ (hv i).1 (ha i)
    exact disjoint_left.mp (hv i).2.2.2 h₁ h₂
  have hs : IsNowhereDense (range a) := by
    refine isNowhereDense_iff_disjoint.mpr (disjoint_left.mpr ?_)
    rintro _ ⟨i, rfl⟩ hx
    have he : V i ∩ interior (closure (range a)) = {a i} := by
      refine Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨ha i, hx⟩)
      rintro y ⟨hy, hy'⟩
      by_contra h
      obtain ⟨_, ⟨h₁, h₂⟩, j, rfl⟩ := mem_closure_iff.mp (interior_subset hy')
        (V i \ {a i}) ((hv i).1.sdiff isClosed_singleton) ⟨hy, h⟩
      exact disjoint_left.mp (hd (fun h ↦ h₂ (congrArg a h.symm))) h₁ (ha j)
    exact hp _ (he ▸ ((hv i).1.inter isOpen_interior))
  have hsub : C ⊆ closure (range a) := by
    intro x hx
    refine mem_closure_iff.mpr fun U hu hxu ↦ ?_
    obtain ⟨W, hw, hxw, hw'⟩ := hb.exists_subset_of_mem_open hxu hu
    let i : I := ⟨W, hw, x, hxw, hx⟩
    exact ⟨a i, hw' ((hv i).2.2.1 (ha i)), mem_range_self i⟩
  let D := C ∪ range a
  refine ⟨D, hc.union hs, subset_union_left, isNowhereDense_iff_disjoint.mpr ?_⟩
  refine disjoint_left.mpr fun x hx hi ↦ ?_
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp
    (show IsOpen (interior (closure ((Subtype.val : D → X) ⁻¹' C))) from isOpen_interior)
  rw [← he] at hi
  obtain ⟨_, hy, i, rfl⟩ := mem_closure_iff.mp (hsub hx) U hu hi
  let y : D := ⟨a i, Or.inr (mem_range_self i)⟩
  have hmem : y ∈ Subtype.val ⁻¹' U := hy
  rw [he] at hmem
  exact hdis i (closure_mono (image_preimage_subset _ _) (closure_subtype.mp
    (interior_subset hmem)))

/-- TBE-OP-2151. CH bounds the weight of the remainder by ℵ₁. -/
public theorem of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    Opit2Ch18To37.VekslerNowhereDenseOrderNoMaximalBetaNatRemainder := by
  have hg := NonemptyGdeltaInterior.of_homeomorph remainderHomeomorph
    StoneCechRemainder.nonemptyGdeltaInterior
  have hw := WeightAtMost.of_homeomorph remainderHomeomorph
    StoneCechRemainder.weightAtMost_continuum
  rw [hch] at hw
  have hp (x : BetaNatRemainder) : ¬ IsOpen ({x} : Set BetaNatRemainder) := by
    intro h
    have ho := remainderHomeomorph.isOpenMap _ h
    rw [image_singleton] at ho
    have hi := StoneCechRemainder.infiniteGdeltaInterior _ ho.isGδ (singleton_nonempty _)
    exact hi ((finite_singleton _).subset interior_subset)
  exact fun _ hc ↦ extend hg hw hp hc

end TopologyByExample.OpenProblems.Resolved.VekslerExtension
