/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StoneCechDimension
public import TopologyByExample.Theorems.TinyBundle045
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.LeafBundle003

/-!
# Countable dimension of Stone–Čech compactifications of Euclidean subspaces

For a finite cover of a normal space by Lindelöf zero-dimensional
subspaces, lift each piece to the points of the compactification at which
any two closed sets accumulating there have a common point in the piece.
The lifted pieces still form a cover and clopen cuts on each original
piece give a clopen basis on its lift.

For a Euclidean subspace one can use the finitely many choices of
rational or irrational in each coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace StoneCechPieces

/-- Points where any two accumulating closed sets have a common point in `A`. -/
def liftPiece (A : Set X) : Set (StoneCech X) :=
  {p | ∀ F G : Set X, IsClosed F → IsClosed G →
    p ∈ closure (stoneCechUnit '' F) → p ∈ closure (stoneCechUnit '' G) →
    ∃ x ∈ A, x ∈ F ∧ x ∈ G}

/-- A finite cover lifts to a cover, by preservation of empty finite intersections. -/
theorem cover [NormalSpace X] {ι : Type*} [Finite ι] (A : ι → Set X)
    (h : (⋃ i, A i) = univ) : (⋃ i, liftPiece (A i)) = univ := by
  classical
  let := Fintype.ofFinite ι
  refine eq_univ_of_forall fun p ↦ ?_
  by_contra hn
  have bad (i : ι) : p ∉ liftPiece (A i) := fun hi ↦ hn (mem_iUnion.mpr ⟨i, hi⟩)
  unfold liftPiece at bad
  simp only [mem_ofPred_eq] at bad
  push Not at bad
  choose F G hf hg hpf hpg hd using bad
  let K (a : ι × Bool) := if a.2 then F a.1 else G a.1
  have hc (a) (_ : a ∈ Finset.univ) : IsClosed (K a) := by
    unfold K
    split
    · exact hf _
    exact hg _
  have he : (⋂ a ∈ Finset.univ, K a) = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, A i from h.symm ▸ mem_univ x)
    exact hd i x hi (mem_iInter₂.mp hx (i, true) (Finset.mem_univ _))
      (mem_iInter₂.mp hx (i, false) (Finset.mem_univ _))
  have hp : p ∈ ⋂ a ∈ Finset.univ, closure (stoneCechUnit '' K a) := by
    refine mem_iInter₂.mpr fun a _ ↦ ?_
    unfold K
    split
    · exact hpf _
    exact hpg _
  rw [biInter_closure_stoneCechUnit_eq_empty _ K hc he] at hp
  exact hp

/-- A point of the lift is in the closure of the original piece. -/
theorem subset_closure_image (A : Set X) :
    liftPiece A ⊆ closure (stoneCechUnit '' A) := by
  intro p hp
  by_contra hn
  obtain ⟨V, ho, hv, hs⟩ := normal_exists_closure_subset (isClosed_singleton (x := p))
    isClosed_closure.isOpen_compl (singleton_subset_iff.mpr hn)
  let F := stoneCechUnit ⁻¹' closure V
  have hf : IsClosed F := isClosed_closure.preimage continuous_stoneCechUnit
  have hpf : p ∈ closure (stoneCechUnit '' F) := by
    refine mem_closure_iff.mpr fun W hw hpw ↦ ?_
    obtain ⟨_, ⟨hy, hy'⟩, x, rfl⟩ := denseRange_stoneCechUnit.inter_open_nonempty _
      (hw.inter ho) ⟨p, hpw, hv rfl⟩
    exact ⟨_, hy, x, subset_closure hy', rfl⟩
  obtain ⟨x, hx, hxF, -⟩ := hp F F hf hf hpf hpf
  exact hs hxF (subset_closure (mem_image_of_mem _ hx))

private theorem disjoint_on_piece {A : Set X} {P Q : Set A}
    (hp : IsClosed P) (hq : IsClosed Q) (hd : Disjoint P Q) (p : liftPiece A)
    (h : p.val ∈ closure ((stoneCechUnit ∘ Subtype.val) '' P)) :
    p.val ∉ closure ((stoneCechUnit ∘ Subtype.val) '' Q) := by
  obtain ⟨F, hf, rfl⟩ := isClosed_induced_iff.mp hp
  obtain ⟨G, hg, rfl⟩ := isClosed_induced_iff.mp hq
  have sub (S : Set X) :
      (stoneCechUnit ∘ Subtype.val) '' ((Subtype.val : A → X) ⁻¹' S) ⊆
        stoneCechUnit '' S := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨x.val, hx, rfl⟩
  intro h'
  obtain ⟨x, hx, hF, hG⟩ := p.property F G hf hg
    (closure_mono (sub F) h) (closure_mono (sub G) h')
  exact disjoint_left.mp hd (show (⟨x, hx⟩ : A) ∈ Subtype.val ⁻¹' F from hF) hG

/-- A clopen partition of the original piece induces one on its lift. -/
private theorem split_on_piece {A : Set X} {P Q : Set A} (hp : IsOpen P) (hq : IsOpen Q)
    (hd : Disjoint P Q) (hc : P ∪ Q = univ) (p : liftPiece A) :
    p.val ∈ closure ((stoneCechUnit ∘ Subtype.val) '' P) ↔
    p.val ∉ closure ((stoneCechUnit ∘ Subtype.val) '' Q) := by
  have hm : IsCompl P Q := ⟨hd, codisjoint_iff.mpr hc⟩
  have hpc : IsClosed P := isOpen_compl_iff.mp (by rwa [hm.compl_eq])
  have hqc : IsClosed Q := isOpen_compl_iff.mp (by rwa [hm.symm.compl_eq])
  refine ⟨disjoint_on_piece hpc hqc hd p, fun hn ↦ ?_⟩
  have h : p.val ∈ closure ((stoneCechUnit ∘ Subtype.val) '' P) ∪
      closure ((stoneCechUnit ∘ Subtype.val) '' Q) := by
    rw [← closure_union, ← image_union, hc, image_univ, range_comp, Subtype.range_coe]
    exact subset_closure_image A p.property
  exact h.resolve_right hn

/-- Lift clopen cuts between traces of closed neighbourhoods. -/
theorem zeroDimensional (A : Set X) [LindelofSpace A] [ZeroDimensionalSpace A] :
    ZeroDimensionalSpace (liftPiece A) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun p U hp hu ↦ ?_
  obtain ⟨U, hu', rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨W, hw, hpw, hwu⟩ := normal_exists_closure_subset (isClosed_singleton (x := p.val))
    hu' (singleton_subset_iff.mpr hp)
  obtain ⟨V, hv, hpv, hvw⟩ := normal_exists_closure_subset (isClosed_singleton (x := p.val))
    hw hpw
  let j : A → StoneCech X := stoneCechUnit ∘ Subtype.val
  have hj : Continuous j := continuous_stoneCechUnit.comp continuous_subtypeVal
  obtain ⟨P, Q, hP, hQ, hd, ha, hb, hc⟩ :=
    PolishSpaces.exists_clopen_sep_of_zeroDimensional_lindelof
      (isClosed_closure.preimage hj) (hw.isClosed_compl.preimage hj)
      (disjoint_left.mpr fun _ h h' ↦ h' (hvw h))
  have sub : closure (j '' P) ⊆ closure W := by
    refine closure_mono (image_subset_iff.mpr fun x hx ↦ ?_)
    exact of_not_not fun hn ↦ disjoint_left.mp hd hx (hb hn)
  have miss : p.val ∉ closure (j '' Q) := by
    have hs : j '' Q ⊆ Vᶜ :=
      image_subset_iff.mpr fun x hx hy ↦ disjoint_left.mp hd (ha (subset_closure hy)) hx
    exact fun h ↦ closure_minimal hs hv.isClosed_compl h (hpv rfl)
  refine ⟨Subtype.val ⁻¹' closure (j '' P), ⟨isClosed_closure.preimage continuous_subtypeVal,
    ?_⟩, (split_on_piece hP hQ hd hc p).mpr miss, fun _ h ↦ hwu (sub h)⟩
  have eq : (Subtype.val : liftPiece A → StoneCech X) ⁻¹' closure (j '' P) =
      Subtype.val ⁻¹' (closure (j '' Q))ᶜ := Set.ext (split_on_piece hP hQ hd hc)
  rw [eq]
  exact isClosed_closure.isOpen_compl.preimage continuous_subtypeVal

/-- A finite cover by Lindelöf zero-dimensional subspaces gives countable dimension
of the compactification of a normal space. -/
theorem countableDimensional [NormalSpace X] {ι : Type*} [Finite ι] (A : ι → Set X)
    (h : (⋃ i, A i) = univ) (hl : ∀ i, LindelofSpace (A i))
    (hz : ∀ i, ZeroDimensionalSpace (A i)) : CountableDimensionalSpace (StoneCech X) := by
  have hc := cover A h
  cases isEmpty_or_nonempty ι with
  | inl hi =>
    have : IsEmpty (StoneCech X) := univ_eq_empty_iff.mp (by simpa using hc.symm)
    exact PolishSpaces.countableDimensional_of_isEmpty
  | inr hi =>
    obtain ⟨e, he⟩ := exists_surjective_nat ι
    refine ⟨fun n ↦ liftPiece (A (e n)), ?_, fun n ↦ zeroDimensional (A (e n))⟩
    exact (he.iUnion_comp (fun i ↦ liftPiece (A i))).trans hc

end StoneCechPieces

namespace EuclideanEmbeddable

/-- A Euclidean subspace has a countable-dimensional Stone–Čech compactification. -/
theorem stoneCech_countableDimensional [h : EuclideanEmbeddable X] :
    CountableDimensionalSpace (StoneCech X) := by
  have : SecondCountableTopology X := second_countable
  have : MetrizableSpace X := metrizable
  obtain ⟨ι, hi, f, hf⟩ := h.out
  obtain ⟨A, ha, hz⟩ := patterns hf
  exact StoneCechPieces.countableDimensional A ha (fun _ ↦ inferInstance) hz

end EuclideanEmbeddable

end TopologyByExample
