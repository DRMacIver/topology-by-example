/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1

/-!
# Neighbourhood extensions and finite inessential subsequences

Two lemmas about the weak infinite-dimensionality predicates of
`TopologyByExample.OpenProblems.QagtPartQ1`, used for TBE-OP-4735.

* `exists_open_extension_of_isLWid`: if `X` is `L`-wid, then every continuous map from a closed
  subset `F ⊆ X` into `L` extends continuously over an open neighbourhood of `F`. This is the
  `L`-wid condition applied to the constant sequence; when the subsequence it returns is empty, `X`
  itself is empty.
* `isInessentialPCSeq_of_isSmirnovWid`: in a Smirnov weakly infinite-dimensional space, a
  sequence of partial maps `f n : F n → M n` with nonempty targets, each of which extends over an
  open neighbourhood `W n` of `F n`, has a finite inessential subsequence. One applies the
  Smirnov condition to the pairs `(F n, (W n)ᶜ)` and pastes the extension on the first partition
  set with a constant map on the second.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Solutions.FedorchukDim

open TopologyByExample.OpenProblems.QagtPartQ1

/-- In an `L`-wid space, every continuous map from a closed subset into `L` extends continuously
over an open neighbourhood of that subset. -/
theorem exists_open_extension_of_isLWid {L : Type} [TopologicalSpace L] {X : Type}
    [TopologicalSpace X] (h : IsLWid L X) {F : Set X} (hF : IsClosed F) {f : ↥F → L}
    (hf : Continuous f) :
    ∃ W : Set X, IsOpen W ∧ F ⊆ W ∧ ∃ g : ↥W → L, Continuous g ∧
      ∀ (x : X) (hx : x ∈ F) (hw : x ∈ W), g ⟨x, hw⟩ = f ⟨x, hx⟩ := by
  obtain ⟨k, idx, -, U, hU, hcov, hext⟩ := h.2.2 (fun _ => F) (fun _ => f) (fun _ => ⟨hF, hf⟩)
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · have hX : IsEmpty X := ⟨fun x => by
      have hx : x ∈ ⋃ i, U i := hcov ▸ mem_univ x
      simp at hx⟩
    refine ⟨univ, isOpen_univ, subset_univ _, fun x => isEmptyElim x.val, ?_,
      fun x => isEmptyElim x⟩
    exact continuous_def.2 fun s _ => by
      rw [Set.eq_empty_of_isEmpty (_ ⁻¹' s)]
      exact isOpen_empty
  · obtain ⟨g, hg, hgf⟩ := hext ⟨0, hk⟩
    exact ⟨U ⟨0, hk⟩, (hU _).1, (hU _).2, g, hg, hgf⟩

/-- In a Smirnov weakly infinite-dimensional space, a sequence of partial continuous maps
`f n : F n → M n` on closed sets, with nonempty targets, each of which extends continuously over
an open neighbourhood of `F n`, has a finite inessential subsequence. -/
theorem isInessentialPCSeq_of_isSmirnovWid {X : Type} [TopologicalSpace X]
    (hS : IsSmirnovWid X) {M : ℕ → Type} [tM : ∀ n, TopologicalSpace (M n)]
    (hne : ∀ n, Nonempty (M n)) (F : ℕ → Set X) (f : ∀ n, ↥(F n) → M n)
    (hF : ∀ n, IsClosed (F n))
    (hext : ∀ n, ∃ W : Set X, IsOpen W ∧ F n ⊆ W ∧ ∃ g : ↥W → M n, Continuous g ∧
      ∀ (x : X) (hx : x ∈ F n) (hw : x ∈ W), g ⟨x, hw⟩ = f n ⟨x, hx⟩) :
    ∃ (k : ℕ) (idx : Fin k → ℕ), Injective idx ∧
      IsInessentialPCSeq (fun j => M (idx j)) (fun j => tM (idx j))
        (fun j => F (idx j)) (fun j => f (idx j)) := by
  choose W hWo hFW h hhc hhf using hext
  obtain ⟨k, idx, hinj, U, V, hUV, hempty⟩ := hS.2.2 F (fun n => (W n)ᶜ)
    (fun n => ⟨hF n, (hWo n).isClosed_compl, Set.disjoint_compl_right_iff_subset.2 (hFW n)⟩)
  refine ⟨k, idx, hinj, fun j => U j ∪ V j,
    fun j => ⟨(hUV j).1.union (hUV j).2.1, (hUV j).2.2.2.1.trans subset_union_left⟩, ?_,
    fun j => ?_⟩
  · refine eq_univ_of_forall fun x => ?_
    by_contra hx
    simp only [mem_iUnion, not_exists] at hx
    have hx' : x ∈ ⋂ j, (U j ∪ V j)ᶜ := mem_iInter.2 hx
    rw [hempty] at hx'
    exact hx'
  · obtain ⟨hUo, hVo, hdisj, -, hVW⟩ := hUV j
    set n := idx j
    have hUW : U j ⊆ W n := fun x hx => by
      by_contra hxW
      exact hdisj.notMem_of_mem_left hx (hVW hxW)
    let p : M n := (hne n).some
    classical
    let H : X → M n := fun y => if hy : y ∈ W n then h n ⟨y, hy⟩ else p
    have hH : ContinuousOn H (W n) := by
      rw [continuousOn_iff_continuous_domRestrict]
      refine (hhc n).congr fun y => ?_
      change h n y = (if hy : y.val ∈ W n then h n ⟨y.val, hy⟩ else p)
      rw [dite_eq_left y.property]
    refine ⟨fun x => if x.val ∈ U j then H x.val else p, ?_, fun x hx hu => ?_⟩
    · refine continuous_iff_continuousAt.2 fun x => ?_
      by_cases hxU : x.val ∈ U j
      · have hnhds : {y : ↥(U j ∪ V j) | y.val ∈ U j} ∈ 𝓝 x :=
          (hUo.preimage continuous_subtypeVal).mem_nhds hxU
        refine ContinuousAt.congr (f := fun y : ↥(U j ∪ V j) => H y.val) ?_
          (Filter.eventuallyEq_of_mem hnhds fun y hy => ?_)
        · exact (hH.continuousAt ((hWo n).mem_nhds (hUW hxU))).comp
            continuous_subtypeVal.continuousAt
        · exact (ite_eq_left hy).symm
      · have hxV : x.val ∈ V j := x.property.resolve_left hxU
        have hnhds : {y : ↥(U j ∪ V j) | y.val ∈ V j} ∈ 𝓝 x :=
          (hVo.preimage continuous_subtypeVal).mem_nhds hxV
        refine ContinuousAt.congr (continuousAt_const (y := p))
          (Filter.eventuallyEq_of_mem hnhds fun y hy => ?_)
        exact (ite_eq_right (hdisj.notMem_of_mem_right hy)).symm
    · have hxU : x ∈ U j := (hUV j).2.2.2.1 hx
      change (if x ∈ U j then H x else p) = f n ⟨x, hx⟩
      rw [ite_eq_left hxU]
      change (if hy : x ∈ W n then h n ⟨x, hy⟩ else p) = f n ⟨x, hx⟩
      rw [dite_eq_left (hUW hxU)]
      exact hhf n x hx _

end TopologyByExample.OpenProblems.Solutions.FedorchukDim
