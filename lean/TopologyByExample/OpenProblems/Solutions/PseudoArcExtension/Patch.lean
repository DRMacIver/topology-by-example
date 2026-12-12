/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PseudoArcExtension.Boundary
public import TopologyByExample.OpenProblems.Solutions.PseudoArcExtension.Trace

/-!
# Patching a finite chain along a subcontinuum

A prescribed trace can replace an ambient chain near a subcontinuum when the
two first links share a point there. A neighbourhood with frontier in the
intersection of the first links controls intersections between the two chains.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

open Set

/-- Patch open links prescribed on a subcontinuum into an ambient chain. The new links retain
their assigned ambient bounds, and any link containing the marked exterior point belonged to
the corresponding link of the original chain there. -/
theorem patch_trace {X : Type*} [MetricSpace X] [CompactSpace X]
    (hNest : HasNestedSubcontinua X) {K : Set X} (hk : IsCompact K) (hc : IsPreconnected K)
    {n : ℕ} (hpos : 0 < n) (S : Fin n → Set K) (D V : Fin n → Set X)
    (hop : ∀ i, IsOpen (S i)) (hd : ∀ i, IsOpen (D i))
    (hsub : ∀ i, ∀ x ∈ closure (S i), (x : X) ∈ D i)
    (ht : ∀ i j, (closure (S i) ∩ closure (S j)).Nonempty →
      i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1)
    (hs : ∀ x, ∃ i, x ∈ S i) (hvo : ∀ i, IsOpen (V i)) (hvs : ∀ i, closure (V i) ⊆ D i)
    (hvt : ∀ i j, (closure (V i) ∩ closure (V j)).Nonempty →
      i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1)
    (hv : ∀ x, ∃ i, x ∈ V i) (p : K) (q : X) (hq : q ∉ K)
    (hsp : p ∈ S ⟨0, hpos⟩) (hvp : (p : X) ∈ V ⟨0, hpos⟩) :
    ∃ U : Fin n → Set X, (∀ i, IsOpen (U i)) ∧
      (∀ i, ∀ x : K, (x : X) ∈ U i ↔ x ∈ S i) ∧
      (∀ i, closure (U i) ⊆ D i) ∧
      (∀ i j, (closure (U i) ∩ closure (U j)).Nonempty →
        i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1) ∧
      (∀ x, ∃ i, x ∈ U i) ∧ ∀ i, q ∈ U i → q ∈ V i := by
  obtain ⟨A, hao, hatrace, has, hat⟩ := extend_trace hk S D hop hd hsub ht
  let first : Fin n := ⟨0, hpos⟩
  let B := A first ∩ V first
  let O := (⋃ i, A i) \ {q}
  have hBo : IsOpen B := (hao first).inter (hvo first)
  have hOo : IsOpen O := (isOpen_iUnion hao).sdiff isClosed_singleton
  have hKO : K ⊆ O := by
    intro x hx
    obtain ⟨i, hix⟩ := hs ⟨x, hx⟩
    exact ⟨mem_iUnion.mpr ⟨i, (hatrace i ⟨x, hx⟩).mpr hix⟩,
      fun h ↦ hq (mem_singleton_iff.mp h ▸ hx)⟩
  obtain ⟨W, hWo, hKW, hWO, hWB⟩ := relative_boundary hNest hk hc hOo hKO hBo
    ⟨p.val, p.property, (hatrace first p).mpr hsp, hvp⟩
  have hinside : K ∪ (closure W \ B) ⊆ W := by
    refine union_subset hKW ?_
    intro x hx
    by_contra hxW
    exact hx.2 (hWB (hWo.frontier_eq.symm ▸ ⟨hx.1, hxW⟩))
  obtain ⟨Y, hYo, hYcovers, hYW⟩ := normal_exists_closure_subset
    (hk.isClosed.union (isClosed_closure.sdiff hBo)) hWo hinside
  have hKY : K ⊆ Y := subset_union_left.trans hYcovers
  have hWrest : closure W \ Y ⊆ B := by
    intro x hx
    by_contra hxB
    exact hx.2 (hYcovers (Or.inr ⟨hx.1, hxB⟩))
  let U (i : Fin n) := (A i ∩ W) ∪ (V i \ closure Y)
  have hUl (i : Fin n) : closure (A i ∩ W) ⊆ closure (A i) ∩ closure W :=
    subset_inter (closure_mono inter_subset_left) (closure_mono inter_subset_right)
  have hUr (i : Fin n) : closure (V i \ closure Y) ⊆ closure (V i) ∩ Yᶜ :=
    subset_inter (closure_mono sdiff_subset)
      (closure_minimal (fun _ hx hy ↦ hx.2 (subset_closure hy)) hYo.isClosed_compl)
  have hmixed (i j : Fin n) {x : X} (hxi : x ∈ closure (A i ∩ W))
      (hxj : x ∈ closure (V j \ closure Y)) : i.val ≤ 1 ∧ j.val ≤ 1 := by
    have hxB := hWrest ⟨(hUl i hxi).2, (hUr j hxj).2⟩
    exact ⟨(hat i first ⟨x, (hUl i hxi).1, subset_closure hxB.1⟩).1,
      (hvt j first ⟨x, (hUr j hxj).1, subset_closure hxB.2⟩).1⟩
  refine ⟨U, fun i ↦ ((hao i).inter hWo).union ((hvo i).sdiff isClosed_closure),
    ?_, ?_, ?_, ?_, ?_⟩
  · intro i x
    refine ⟨fun hx ↦ (hatrace i x).mp ?_,
      fun hx ↦ Or.inl ⟨(hatrace i x).mpr hx, hKW x.property⟩⟩
    exact hx.elim And.left fun h ↦ (h.2 (subset_closure (hKY x.property))).elim
  · intro i
    change closure ((A i ∩ W) ∪ (V i \ closure Y)) ⊆ D i
    rw [closure_union]
    exact union_subset (fun _ hx ↦ has i (hUl i hx).1) fun _ hx ↦ hvs i (hUr i hx).1
  · rintro i j ⟨x, hxi, hxj⟩
    change x ∈ closure ((A i ∩ W) ∪ (V i \ closure Y)) at hxi
    change x ∈ closure ((A j ∩ W) ∪ (V j \ closure Y)) at hxj
    rw [closure_union] at hxi hxj
    rcases hxi with hxi | hxi <;> rcases hxj with hxj | hxj
    · exact hat i j ⟨x, (hUl i hxi).1, (hUl j hxj).1⟩
    · obtain ⟨hi, hj⟩ := hmixed i j hxi hxj
      omega
    · obtain ⟨hj, hi⟩ := hmixed j i hxj hxi
      omega
    · exact hvt i j ⟨x, (hUr i hxi).1, (hUr j hxj).1⟩
  · intro x
    by_cases hx : x ∈ W
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hWO (subset_closure hx)).1
      exact ⟨i, Or.inl ⟨hi, hx⟩⟩
    · obtain ⟨i, hi⟩ := hv x
      exact ⟨i, Or.inr ⟨hi, fun h ↦ hx (hYW h)⟩⟩
  · intro i hqi
    exact hqi.elim (fun h ↦ ((hWO (subset_closure h.2)).2 (mem_singleton q)).elim) And.left

end TopologyByExample.OpenProblems.Solutions.PseudoArcExtension
