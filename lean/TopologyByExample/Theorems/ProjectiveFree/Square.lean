/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveFree.OffDiagonal
public import TopologyByExample.Theorems.ProjectiveTree.Products

/-!
# The square when there is just one colour

For a single colour, finite bit tests alone give a basis. Covering
the diagonal of a subspace countably leaves only pairs distinguished
by a countable family of bits. Reflection then lets us finish the
cover of its square.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveFree

open SuslinLine

open ProjectiveTree

variable {Y : Type} {D : Data Y} [TopologicalSpace Y] [SecondCountableTopology Y]

/-- In the one-colour case the square of every subspace is Lindelöf. -/
theorem subspace_square (ht : ReflectsPairs D.tree) [Subsingleton Y] (S : Set D.Space) :
    IsLindelof (S ×ˢ S) := by
  refine isLindelof_iff_countable_subcover.mpr fun {ι} U ho hcov ↦ ?_
  let C (x : D.Space) (F : Finset OmegaOne) :=
    ⋂ i ∈ F, (fun y ↦ D.code y i) ⁻¹' {D.code x i}
  have hC (x F) : IsOpen (C x F) := isOpen_biInter_finset fun i _ ↦
    (isOpen_discrete _).preimage ((continuous_apply i).comp D.continuous_code)
  have hc (x : S) : ∃ (j : ι) (F : Finset OmegaOne), C x F ×ˢ C x F ⊆ U j := by
    obtain ⟨j,hj⟩ := mem_iUnion.mp
      (hcov (show (x.val,x.val) ∈ S ×ˢ S from ⟨x.property,x.property⟩))
    obtain ⟨V,W,hv,hw,hx,hy,hs⟩ := isOpen_prod_iff.mp (ho j) x x hj
    obtain ⟨F,A,-,hm,h⟩ := D.rectangle (hv.inter hw) ⟨hx,hy⟩
    have he {z} (hz : z ∈ C x F) : z ∈ V ∩ W :=
      h z (mem_iInter₂.mp hz) (Subsingleton.elim (D.colour x) (D.colour z) ▸ hm)
    exact ⟨j,F,fun _ h' ↦ hs ⟨(he h'.1).1,(he h'.2).2⟩⟩
  choose j F hs using hc
  have := D.presentation.hereditarily_lindelof
  obtain ⟨J,hJ,h⟩ := (HereditarilyLindelofSpace.isLindelof S).elim_countable_subcover
    (fun x : S ↦ C x (F x)) (fun _ ↦ hC _ _) (fun y hy ↦
      mem_iUnion.mpr ⟨⟨y,hy⟩,mem_iInter₂.mpr fun _ _ ↦ rfl⟩)
  let I := ⋃ x ∈ J, (F x : Set OmegaOne)
  have hi : I.Countable := hJ.biUnion fun _ _ ↦ Finset.countable_toSet _
  let A := (S ×ˢ S) \ ⋃ x ∈ J, U (j x)
  have ha : IsLindelof A := by
    refine separated_at_countably_many ht hi ?_
    rintro x y ⟨⟨hx,-⟩,hn⟩
    obtain ⟨z,hz,hy⟩ := mem_iUnion₂.mp (h hx)
    by_contra! he
    apply hn
    refine mem_iUnion₂.mpr ⟨z,hz,hs z ⟨hy,mem_iInter₂.mpr fun i hi ↦ ?_⟩⟩
    exact (he i (mem_iUnion₂.mpr ⟨z,hz,hi⟩)).symm.trans (mem_iInter₂.mp hy i hi)
  obtain ⟨K,hK,hk⟩ := ha.elim_countable_subcover U ho (fun _ hm ↦ hcov hm.1)
  refine ⟨j '' J ∪ K,(hJ.image j).union hK,fun p hp ↦ ?_⟩
  by_cases he : p ∈ ⋃ x ∈ J, U (j x)
  · obtain ⟨x,hx,hp'⟩ := mem_iUnion₂.mp he
    exact mem_iUnion₂.mpr ⟨j x,Or.inl (mem_image_of_mem j hx),hp'⟩
  obtain ⟨k,hk,hp'⟩ := mem_iUnion₂.mp (hk ⟨hp,he⟩)
  exact mem_iUnion₂.mpr ⟨k,Or.inr hk,hp'⟩

/-- Among T₁ colour spaces the square is Lindelöf exactly in the
one-colour case. -/
theorem square_iff (ht : ReflectsPairs D.tree) [T1Space Y] :
    LindelofSquare D.Space ↔ Subsingleton Y := by
  refine ⟨fun h ↦ ?_,fun _ ↦ isLindelof_univ_iff.mp ?_⟩
  · by_contra hn
    have := not_subsingleton_iff_nontrivial.mp hn
    exact D.not_lindelof_square h
  simpa only [univ_prod_univ] using subspace_square ht univ

end TopologyByExample.ProjectiveFree
