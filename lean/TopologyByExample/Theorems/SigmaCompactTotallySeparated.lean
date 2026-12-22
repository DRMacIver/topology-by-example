/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
import Mathlib.Topology.InductiveDimension.Classes

/-!
# Totally disconnected σ-compact spaces

A σ-compact, totally disconnected space in which points are separated by continuous real
functions is totally separated.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- In a normal space covered by countably many images of compact zero-dimensional Hausdorff
spaces, disjoint closed sets are separated by a clopen set. -/
private theorem exists_isClopen {R : Type*} [TopologicalSpace R] [T2Space R] [NormalSpace R]
    {K : ℕ → Type*} [∀ n, TopologicalSpace (K n)] [∀ n, CompactSpace (K n)] [∀ n, T2Space (K n)]
    [∀ n, TotallyDisconnectedSpace (K n)] (g : ∀ n, K n → R) (hg : ∀ n, Continuous (g n))
    (hgi : ∀ n, Function.Injective (g n)) (hcov : ∀ y, ∃ n, y ∈ range (g n)) {A B : Set R}
    (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    ∃ C : Set R, IsClopen C ∧ A ⊆ C ∧ Disjoint C B := by
  let S := {p : Set R × Set R // IsClosed p.1 ∧ IsClosed p.2 ∧ Disjoint p.1 p.2}
  have step : ∀ (n : ℕ) (p : S), ∃ q : S, p.val.1 ⊆ interior q.val.1 ∧
      p.val.2 ⊆ interior q.val.2 ∧ range (g n) ⊆ interior q.val.1 ∪ interior q.val.2 := by
    rintro n ⟨⟨F, G⟩, hF, hG, hFG⟩
    obtain ⟨C, hC, hFC, hCG⟩ := exists_clopen_of_closed_subset_open
      (hF.preimage (hg n)) (hG.preimage (hg n)).isOpen_compl
      (disjoint_left.1 (hFG.preimage (g n)))
    have hF' : IsClosed (F ∪ g n '' C) :=
      hF.union (hC.isClosed.isCompact.image (hg n)).isClosed
    have hG' : IsClosed (G ∪ g n '' Cᶜ) :=
      hG.union (hC.compl.isClosed.isCompact.image (hg n)).isClosed
    have hd : Disjoint (F ∪ g n '' C) (G ∪ g n '' Cᶜ) := by
      refine disjoint_union_left.2 ⟨disjoint_union_right.2 ⟨hFG, ?_⟩,
        disjoint_union_right.2 ⟨?_, (disjoint_image_iff (hgi n)).2 disjoint_compl_right⟩⟩
      · exact disjoint_left.2 fun y hy ⟨x, hx, hxy⟩ ↦ hx (hFC (hxy ▸ hy : g n x ∈ F))
      · exact disjoint_left.2 fun y ⟨x, hx, hxy⟩ hy ↦ hCG hx (hxy ▸ hy : g n x ∈ G)
    obtain ⟨U, V, hU, hV, hFU, hGV, hUV⟩ := normal_separation hF' hG' hd
    obtain ⟨U', hU', hFU', hU'U⟩ := normal_exists_closure_subset hF' hU hFU
    obtain ⟨V', hV', hGV', hV'V⟩ := normal_exists_closure_subset hG' hV hGV
    refine ⟨⟨(closure U', closure V'), isClosed_closure, isClosed_closure,
      hUV.mono hU'U hV'V⟩, ?_, ?_, ?_⟩
    · exact subset_union_left.trans (hFU'.trans (interior_maximal subset_closure hU'))
    · exact subset_union_left.trans (hGV'.trans (interior_maximal subset_closure hV'))
    · rintro _ ⟨x, rfl⟩
      by_cases hx : x ∈ C
      · exact .inl (interior_maximal subset_closure hU' (hFU' (.inr ⟨x, hx, rfl⟩)))
      · exact .inr (interior_maximal subset_closure hV' (hGV' (.inr ⟨x, hx, rfl⟩)))
  choose next h₁ h₂ h₃ using step
  let q : ℕ → S := fun n ↦ Nat.rec ⟨(A, B), hA, hB, hAB⟩ next n
  have hq : ∀ n, q (n + 1) = next n (q n) := fun _ ↦ rfl
  have hm₁ : Monotone fun n ↦ (q n).val.1 :=
    monotone_nat_of_le_succ fun n ↦ (h₁ n (q n)).trans interior_subset
  have hm₂ : Monotone fun n ↦ (q n).val.2 :=
    monotone_nat_of_le_succ fun n ↦ (h₂ n (q n)).trans interior_subset
  have hd : ∀ m n, Disjoint (q m).val.1 (q n).val.2 := fun m n ↦
    (q (max m n)).property.2.2.mono (hm₁ (le_max_left m n)) (hm₂ (le_max_right m n))
  let W := ⋃ n, interior (q n).val.1
  let W' := ⋃ n, interior (q n).val.2
  have hWd : Disjoint W W' := disjoint_iUnion_left.2 fun m ↦ disjoint_iUnion_right.2 fun n ↦
    (hd m n).mono interior_subset interior_subset
  have hWc : Wᶜ = W' := by
    refine Subset.antisymm (fun y hy ↦ ?_) fun y hy hy' ↦ disjoint_left.1 hWd hy' hy
    obtain ⟨n, hn⟩ := hcov y
    rcases h₃ n (q n) hn with h | h
    · exact (hy (mem_iUnion.2 ⟨n + 1, h⟩)).elim
    · exact mem_iUnion.2 ⟨n + 1, h⟩
  refine ⟨W, ⟨isOpen_compl_iff.1 (hWc ▸ isOpen_iUnion fun _ ↦ isOpen_interior),
    isOpen_iUnion fun _ ↦ isOpen_interior⟩, fun y hy ↦ mem_iUnion.2 ⟨1, h₁ 0 (q 0) hy⟩, ?_⟩
  exact hWd.mono_right fun y hy ↦ mem_iUnion.2 ⟨1, h₂ 0 (q 0) hy⟩

variable {X : Type*} [TopologicalSpace X]

/-- A σ-compact, functionally Hausdorff, totally disconnected space is totally separated. -/
theorem totallySeparatedSpace_of_sigmaCompactSpace_of_functionallyHausdorffSpace
    [SigmaCompactSpace X] [FunctionallyHausdorffSpace X] [TotallyDisconnectedSpace X] :
    TotallySeparatedSpace X := by
  let e : X → C(X, ℝ) → ℝ := fun x f ↦ f x
  have he : Continuous e := continuous_pi fun f ↦ f.continuous
  have hi : Function.Injective e := fun x y hxy ↦ by
    by_contra hne
    obtain ⟨f, hf⟩ := FunctionallyHausdorffSpace.exists_continuousMap x y hne
    let f' : C(X, ℝ) := ⟨fun z ↦ f z, continuous_subtypeVal.comp f.continuous⟩
    have : ((f x : unitInterval) : ℝ) = f y := congrFun hxy f'
    simp [hf.1, hf.2] at this
  let e' : X → range e := rangeFactorization e
  have he' : Continuous e' := he.rangeFactorization
  have hi' : Function.Injective e' := fun x y h ↦ hi (congrArg Subtype.val h)
  have hs : Function.Surjective e' := rangeFactorization_surjective
  have : SigmaCompactSpace (range e) :=
    isSigmaCompact_univ_iff.1 (hs.range_eq ▸ isSigmaCompact_range he')
  have : T2Space X := .of_injective_continuous hi he
  have (n : ℕ) : CompactSpace (compactCovering X n) :=
    isCompact_iff_compactSpace.1 (isCompact_compactCovering X n)
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  obtain ⟨C, hC, hxC, hCy⟩ := exists_isClopen (K := fun n ↦ compactCovering X n)
    (fun n x ↦ e' x) (fun n ↦ he'.comp continuous_subtypeVal)
    (fun n ↦ hi'.comp Subtype.val_injective) (fun z ↦ by
      obtain ⟨w, rfl⟩ := hs z
      obtain ⟨n, hn⟩ := exists_mem_compactCovering w
      exact ⟨n, ⟨w, hn⟩, rfl⟩)
    (isClosed_singleton (x := e' x)) (isClosed_singleton (x := e' y))
    (disjoint_singleton.2 (hi'.ne hxy))
  exact ⟨e' ⁻¹' C, hC.preimage he', hxC rfl, fun h ↦ disjoint_left.1 hCy h rfl⟩

end TopologyByExample
