/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.StoneCech
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Topology.UrysohnsLemma
import TopologyByExample.Theorems.CWComplexExclusions

/-!
# Covering dimension of the Stone–Čech compactification of a normal space

For a normal space `X` of covering dimension at most `n`, the Stone–Čech compactification of `X`
has covering dimension at most `n` (`TopologyByExample.coveringDimLe_stoneCech`).

Shrink a finite open cover of the compactification and trace it on `X`. The trace has a closed
shrinking of order at most `n + 1`. Taking closures in the compactification preserves empty finite
intersections of closed subsets of `X`, by Urysohn's lemma, and so preserves the order. The
swelling lemma turns the closures into an open cover.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, as part of the solution of TBE-OP-1972 and TBE-OP-2401. Claude (Anthropic's AI
model) moved it to the library, restated it for the library's covering dimension and shortened the
proof, under the same direction.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [NormalSpace X]

/-- Two disjoint closed subsets of a normal space have disjoint closures in `StoneCech X`. -/
private theorem disjoint_closure_image {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
    (hAB : Disjoint A B) :
    Disjoint (closure (stoneCechUnit '' A)) (closure (stoneCechUnit '' B)) := by
  obtain ⟨f, hfA, hfB, hf⟩ := exists_continuous_zero_one_of_isClosed hA hB hAB
  have hg : Continuous fun x ↦ (⟨f x, hf x⟩ : unitInterval) := f.continuous.subtype_mk hf
  have key {S : Set X} {c : unitInterval} (h : ∀ x ∈ S, f x = c) :
      closure (stoneCechUnit '' S) ⊆ stoneCechExtend hg ⁻¹' {c} := by
    refine (isClosed_singleton.preimage (continuous_stoneCechExtend hg)).closure_subset_iff.2 ?_
    rintro _ ⟨x, hx, rfl⟩
    exact (congrFun (stoneCechExtend_extends hg) x).trans (Subtype.ext (h x hx))
  exact ((disjoint_singleton.2 zero_ne_one).preimage _).mono (key (c := 0) fun _ hx ↦ hfA hx)
    (key (c := 1) fun _ hx ↦ hfB hx)

/-- Finitely many closed subsets of a normal space with empty intersection have closures with
empty intersection in the Stone–Čech compactification. -/
theorem biInter_closure_stoneCechUnit_eq_empty {ι : Type*} (I : Finset ι) (F : ι → Set X)
    (hF : ∀ i ∈ I, IsClosed (F i)) (h : ⋂ i ∈ I, F i = ∅) :
    ⋂ i ∈ I, closure (stoneCechUnit '' F i) = ∅ := by
  classical
  induction I using Finset.induction_on generalizing F with
  | empty =>
    have : IsEmpty X := univ_eq_empty_iff.1 (by simpa using h)
    have hr : (univ : Set (StoneCech X)) = ∅ := by
      rw [← denseRange_stoneCechUnit.closure_range, range_eq_empty, closure_empty]
    simpa using hr
  | @insert a s has ih =>
    rw [Finset.set_biInter_insert] at h ⊢
    have ha := hF a (Finset.mem_insert_self a s)
    have hs : ∀ i ∈ s, IsClosed (F i) := fun i hi ↦ hF i (Finset.mem_insert_of_mem hi)
    obtain rfl | ⟨i₀, hi₀⟩ := s.eq_empty_or_nonempty
    · have : F a = ∅ := by simpa using h
      simp [this]
    obtain ⟨V, hV, haV, hVs⟩ := normal_exists_closure_subset ha
      (isClosed_biInter hs).isOpen_compl (disjoint_iff_inter_eq_empty.2 h).subset_compl_right
    have hsmall := ih (fun i ↦ F i ∩ closure V) (fun i hi ↦ (hs i hi).inter isClosed_closure) <|
      eq_empty_of_forall_notMem fun x hx ↦ by
        rw [mem_iInter₂] at hx
        exact hVs (hx i₀ hi₀).2 (mem_iInter₂.2 fun i hi ↦ (hx i hi).1)
    refine eq_empty_of_forall_notMem fun y ⟨hya, hys⟩ ↦ ?_
    refine (hsmall ▸ mem_iInter₂.2 fun i hi ↦ ?_ : y ∈ (∅ : Set (StoneCech X)))
    have hsub : F i ⊆ (F i ∩ closure V) ∪ (F i \ V) := fun x hx ↦
      (em (x ∈ V)).imp (fun hv ↦ ⟨hx, subset_closure hv⟩) (fun hv ↦ ⟨hx, hv⟩)
    have hyi := closure_mono (image_mono hsub) (mem_iInter₂.1 hys i hi)
    rw [image_union, closure_union] at hyi
    refine hyi.resolve_right fun hy ↦ ?_
    exact disjoint_left.1 (disjoint_closure_image ha ((hs i hi).sdiff hV)
      (disjoint_left.2 fun x hx hx' ↦ hx'.2 (haV hx))) hya hy

/-- The Stone–Čech compactification of a normal space of covering dimension at most `n` has
covering dimension at most `n`. -/
theorem coveringDimLe_stoneCech {n : ℕ} (h : CoveringDimLe X n) :
    CoveringDimLe (StoneCech X) n := by
  intro m U hU hcov
  obtain ⟨W, hWcov, hW, hWU⟩ := exists_iUnion_eq_closure_subset hU (fun _ ↦ toFinite _) hcov
  obtain ⟨V, hV, hVW, hVcov, hord⟩ := h m (fun i ↦ stoneCechUnit ⁻¹' W i)
    (fun i ↦ (hW i).preimage continuous_stoneCechUnit) (by rw [← preimage_iUnion, hWcov]; rfl)
  obtain ⟨T, hTcov, -, hTV⟩ := exists_iUnion_eq_closure_subset hV (fun _ ↦ toFinite _) hVcov
  let K (i : Fin m) : Set (StoneCech X) := closure (stoneCechUnit '' closure (T i))
  have hTcov' : ⋃ i, closure (T i) = univ :=
    univ_subset_iff.1 (hTcov.symm.subset.trans (iUnion_mono fun _ ↦ subset_closure))
  have hKcov : ⋃ i, K i = univ := by
    rw [← closure_iUnion_of_finite, ← image_iUnion, hTcov', image_univ,
      denseRange_stoneCechUnit.closure_range]
  have hKord (y : StoneCech X) : {i | y ∈ K i}.ncard ≤ n + 1 := by
    classical
    let I : Finset (Fin m) := Finset.univ.filter fun i ↦ y ∈ K i
    have hne : (⋂ i ∈ I, closure (T i)).Nonempty := by
      by_contra he
      have hy : y ∈ ⋂ i ∈ I, K i := mem_iInter₂.2 fun i hi ↦ (Finset.mem_filter.1 hi).2
      rw [biInter_closure_stoneCechUnit_eq_empty I _ (fun _ _ ↦ isClosed_closure)
        (not_nonempty_iff_eq_empty.1 he)] at hy
      exact hy
    obtain ⟨x, hx⟩ := hne
    refine le_trans (ncard_le_ncard (fun i hi ↦ ?_) (toFinite _)) (hord x)
    exact hTV i (mem_iInter₂.1 hx i (Finset.mem_filter.2 ⟨Finset.mem_univ _, hi⟩))
  obtain ⟨O, hO, hKO, hOU, hOord⟩ := CWComplexes.normal_open_swelling K U
    (fun _ ↦ isClosed_closure) hU
    (fun i ↦ (closure_mono (image_subset_iff.2 ((hTV i).trans (hVW i)))).trans (hWU i)) hKord
  exact ⟨O, hO, hOU, univ_subset_iff.1 (hKcov.symm.subset.trans (iUnion_mono hKO)), hOord⟩

end TopologyByExample
