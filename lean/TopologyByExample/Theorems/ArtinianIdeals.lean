/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Order.Preorder.Finite
import Mathlib.Tactic.TypeStar

/-!
# Decomposing Artinian spaces into ultraconnected open sets

Use induction on opens to obtain a finite cover by ultraconnected pieces.
An irredundant such cover admits no proper open shrinking. Its multiplicity
therefore detects covering dimension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Parallel paths in one simply connected subspace are homotopic in the ambient space. -/
theorem FreeCharts.parallel {X : Type*} [TopologicalSpace X]
    {S : Set X} [SimplyConnectedSpace S] {a b : X} (p q : Path a b)
    (hp : ∀ t, p t ∈ S) (hq : ∀ t, q t ∈ S) : p.Homotopic q := by
  have ha : a ∈ S := p.source ▸ hp 0
  have hb : b ∈ S := p.target ▸ hp 1
  let lift (r : Path a b) (hr : ∀ t, r t ∈ S) : Path (⟨a, ha⟩ : S) ⟨b, hb⟩ :=
    ⟨⟨fun t ↦ ⟨r t, hr t⟩, r.continuous.subtype_mk _⟩, Subtype.ext r.source,
      Subtype.ext r.target⟩
  exact (SimplyConnectedSpace.paths_homotopic (lift p hp) (lift q hq)).map
    ⟨Subtype.val, continuous_subtypeVal⟩

namespace ArtinianSpace

variable {X : Type*} [TopologicalSpace X]

/-- Every open set in an Artinian space is a finite union of nonempty
ultraconnected open sets. -/
theorem finite_union_ultraconnected [h : ArtinianSpace X] (A : Opens X) :
    ∃ F : Set (Set X), F.Finite ∧
      (∀ s ∈ F, IsOpen s ∧ s.Nonempty ∧ UltraconnectedSpace s) ∧ ⋃₀ F = A := by
  induction A using h.induction with
  | ind A ih =>
    rcases (A : Set X).eq_empty_or_nonempty with he | hn
    · exact ⟨∅, finite_empty, fun _ h ↦ h.elim, sUnion_empty.trans he.symm⟩
    by_cases hu : UltraconnectedSpace A
    · refine ⟨{(A : Set X)}, finite_singleton _, ?_, sUnion_singleton _⟩
      rintro s rfl
      exact ⟨A.isOpen, hn, hu⟩
    rw [ultraconnectedSpace_iff_exists_specializes] at hu
    push Not at hu
    obtain ⟨x, y, hxy⟩ := hu
    let B (x : A) : Opens X :=
      ⟨(A : Set X) ∩ (closure {x.val})ᶜ, A.isOpen.inter isClosed_closure.isOpen_compl⟩
    have hlt (x : A) : B x < A :=
      lt_of_le_not_ge (fun _ h ↦ h.1) fun H ↦ (H x.property).2 (subset_closure rfl)
    obtain ⟨F, hf, hf', he⟩ := ih _ (hlt x)
    obtain ⟨G, hg, hg', he'⟩ := ih _ (hlt y)
    refine ⟨F ∪ G, hf.union hg, fun s hs ↦ hs.elim (hf' s) (hg' s), ?_⟩
    rw [sUnion_union, he, he']
    refine Subset.antisymm (union_subset (hlt x).le (hlt y).le) ?_
    intro z hz
    by_cases h : z ∈ closure {x.val}
    · refine Or.inr ⟨hz, fun h' ↦ ?_⟩
      exact hxy ⟨z, hz⟩ ((subtype_specializes_iff _ _).mpr (specializes_iff_mem_closure.mpr h))
        ((subtype_specializes_iff _ _).mpr (specializes_iff_mem_closure.mpr h'))
    exact Or.inl ⟨hz, h⟩

/-- A nonempty ultraconnected subspace lies in one member of any finite open cover. -/
theorem subset_of_finite_cover {ι : Type*} [Finite ι] {A : Set X} (hne : A.Nonempty)
    [UltraconnectedSpace A] {U : ι → Set X} (ho : ∀ i, IsOpen (U i))
    (hc : ∀ x ∈ A, ∃ i, x ∈ U i) : ∃ i, A ⊆ U i := by
  classical
  by_contra! hn
  choose f hf hf' using fun i ↦ not_subset.mp (hn i)
  let g (i : ι) : A := ⟨f i, hf i⟩
  have aux (s : Set ι) (hs : s.Finite) : ∃ z : A, ∀ i ∈ s, g i ⤳ z := by
    induction s, hs using Set.Finite.induction_on with
    | empty => exact ⟨hne.to_subtype.some, fun _ h ↦ h.elim⟩
    | @insert a s _ _ ih =>
      obtain ⟨y, hy⟩ := ih
      obtain ⟨z, ha, hz⟩ := UltraconnectedSpace.exists_specializes (g a) y
      refine ⟨z, fun i hi ↦ ?_⟩
      rcases hi with rfl | h
      · exact ha
      exact (hy i h).trans hz
  obtain ⟨z, hz⟩ := aux univ finite_univ
  obtain ⟨i, hi⟩ := hc z z.property
  exact hf' i (((subtype_specializes_iff _ _).mp (hz i (mem_univ _))).mem_open (ho i) hi)

/-- A finite cover by incomparable ultraconnected open sets has no proper open shrinking. -/
theorem no_shrinking {ι : Type*} [Finite ι] {U V : ι → Set X}
    (hn : ∀ i, (U i).Nonempty) (hu : ∀ i, UltraconnectedSpace (U i))
    (ha : ∀ i j, U i ⊆ U j → i = j) (ho : ∀ i, IsOpen (V i))
    (hs : ∀ i, V i ⊆ U i) (hc : ⋃ i, V i = univ) : V = U := by
  funext i
  have := hu i
  obtain ⟨j, hj⟩ := subset_of_finite_cover (hn i) ho fun x _ ↦
    mem_iUnion.mp (hc.symm ▸ mem_univ x)
  obtain rfl := ha i j (hj.trans (hs j))
  exact (hs i).antisymm hj

/-- An Artinian space admits a finite cover by pairwise incomparable nonempty
ultraconnected open sets. -/
theorem irredundant_cover [ArtinianSpace X] :
    ∃ (m : ℕ) (U : Fin m → Set X), (∀ i, IsOpen (U i)) ∧ (∀ x, ∃ i, x ∈ U i) ∧
      (∀ i, (U i).Nonempty) ∧ (∀ i, UltraconnectedSpace (U i)) ∧
        ∀ i j, U i ⊆ U j → i = j := by
  classical
  obtain ⟨F, hf, hu, he⟩ := finite_union_ultraconnected (⊤ : Opens X)
  let M := {s : Set X | Maximal (· ∈ F) s}
  have : Finite M := (hf.subset (show M ⊆ F from fun _ hs ↦ hs.1)).to_subtype
  obtain ⟨m, ⟨e⟩⟩ := Finite.exists_equiv_fin M
  let U (i : Fin m) := (e.symm i).val
  have hm (i : Fin m) : Maximal (· ∈ F) (U i) := (e.symm i).property
  refine ⟨m, U, fun i ↦ (hu _ (hm i).1).1, ?_, fun i ↦ (hu _ (hm i).1).2.1,
    fun i ↦ (hu _ (hm i).1).2.2, ?_⟩
  · intro x
    obtain ⟨s, hs, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ F from he.symm ▸ mem_univ x)
    obtain ⟨t, hst, ht⟩ := hf.exists_le_maximal hs
    refine ⟨e ⟨t, ht⟩, ?_⟩
    simpa only [U, e.symm_apply_apply] using (hst hx : x ∈ t)
  · intro i j hij
    exact e.symm.injective (Subtype.ext (Subset.antisymm hij ((hm i).2 (hm j).1 hij)))

/-- In dimension at most one the ultraconnected cover has no triple intersection. -/
theorem ultraconnected_cover [ArtinianSpace X] [DimAtMostOneSpace X] :
    ∃ (m : ℕ) (U : Fin m → Set X), (∀ i, IsOpen (U i)) ∧ (∀ x, ∃ i, x ∈ U i) ∧
      (∀ i, (U i).Nonempty) ∧ (∀ i, UltraconnectedSpace (U i)) ∧
        ∀ x i j k, x ∈ U i → x ∈ U j → x ∈ U k → i = j ∨ i = k ∨ j = k := by
  obtain ⟨m, U, ho, hc, hn, hu, ha⟩ := irredundant_cover (X := X)
  obtain ⟨V, hv, hs, he, hd⟩ := DimAtMostOneSpace.out m U ho
    (eq_univ_of_forall fun x ↦ mem_iUnion.mpr (hc x))
  rw [no_shrinking hn hu ha hv hs he] at hd
  refine ⟨m, U, ho, hc, hn, hu, fun x i j k hi hj hk ↦ ?_⟩
  by_contra! h
  exact (hd x).not_gt ((two_lt_ncard_iff (toFinite _)).mpr ⟨i, j, k, hi, hj, hk, h⟩)

end ArtinianSpace

end TopologyByExample
