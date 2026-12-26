/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ContinuaAndDimension
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.OpenProblems.Resolved.Helpers.DimensionGap
import TopologyByExample.Theorems.CoveringDimCountableSum
import TopologyByExample.OpenProblems.Resolved.Basic
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.ShrinkingLemma

/-!
# Large inductive dimension of finite unions of closed sets of dimension one

A normal space which is the union of `2 ^ j` closed subsets of large inductive dimension at most
one has large inductive dimension at most `j + 1`. In particular the union of four closed subsets
with `Ind ≤ 1` has `Ind ≤ 3`, so it is not of large inductive dimension four.

Large inductive dimension of a closed set `S` is described by coverings of `S` by two closed sets.
Given disjoint closed sets, the members of the family are cut at different levels of a Urysohn
function. Then near each point the cut is contained in the union of a zero-dimensional closed set
and one half of the family. A cover of order two, available because the covering dimension of the
space is at most one, glues the local estimates.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.ClosedUnions

open ContinuaAndDimension Solutions.TbeOp1242

variable {X : Type} [TopologicalSpace X]

/-- `Cut k S` says that the closed set `S` has large inductive dimension less than `k`: disjoint
closed sets are separated by a covering of `S` by two closed sets whose intersection is smaller. -/
@[expose] def Cut : ℕ → Set X → Prop
  | 0, S => S = ∅
  | k + 1, S => ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      ∃ P Q : Set X, IsClosed P ∧ IsClosed Q ∧ S ⊆ P ∪ Q ∧ Disjoint P B ∧ Disjoint Q A ∧
        Cut k (S ∩ (P ∩ Q))

theorem Cut.mono {k : ℕ} : ∀ {S T : Set X}, Cut k S → T ⊆ S → Cut k T := by
  induction k with
  | zero => exact fun h hT ↦ subset_empty_iff.1 (hT.trans (h : _ = ∅).subset)
  | succ k ih =>
    intro S T h hT A B hA hB hAB
    obtain ⟨P, Q, hP, hQ, hS, hPB, hQA, hk⟩ := h A B hA hB hAB
    exact ⟨P, Q, hP, hQ, hT.trans hS, hPB, hQA, ih hk (inter_subset_inter_left _ hT)⟩

/-- The two descriptions of an inductive step agree. -/
theorem step_iff [NormalSpace X] {S : Set X} (hS : IsClosed S) (R : Set X → Prop)
    (hR : ∀ T T' : Set X, R T → T' ⊆ T → R T') :
    (∀ F U : Set S, IsClosed F → IsOpen U → F ⊆ U →
      ∃ V : Set S, IsOpen V ∧ F ⊆ V ∧ V ⊆ U ∧ R ((↑) '' frontier V)) ↔
    ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      ∃ P Q : Set X, IsClosed P ∧ IsClosed Q ∧ S ⊆ P ∪ Q ∧ Disjoint P B ∧ Disjoint Q A ∧
        R (S ∩ (P ∩ Q)) := by
  have he := hS.isClosedEmbedding_subtypeVal
  constructor
  · intro h A B hA hB hAB
    obtain ⟨O, hO, hAO, hOB⟩ := normal_exists_closure_subset hA hB.isOpen_compl
      (subset_compl_iff_disjoint_right.2 hAB)
    obtain ⟨V, hV, hAV, hVO, hR'⟩ := h ((↑) ⁻¹' A) ((↑) ⁻¹' O)
      (hA.preimage continuous_subtypeVal) (hO.preimage continuous_subtypeVal) (preimage_mono hAO)
    refine ⟨(↑) '' closure V, (↑) '' Vᶜ, he.isClosedMap _ isClosed_closure,
      he.isClosedMap _ hV.isClosed_compl, fun x hx ↦ ?_, disjoint_left.2 ?_, disjoint_left.2 ?_,
      hR _ _ hR' ?_⟩
    · by_cases h : (⟨x, hx⟩ : S) ∈ V
      · exact Or.inl ⟨_, subset_closure h, rfl⟩
      · exact Or.inr ⟨_, h, rfl⟩
    · rintro _ ⟨y, hy, rfl⟩ hyB
      have : (y : X) ∈ closure O :=
        closure_minimal (hVO.trans (preimage_mono subset_closure))
          (isClosed_closure.preimage continuous_subtypeVal) hy
      exact hOB this hyB
    · rintro _ ⟨y, hy, rfl⟩ hyA
      exact hy (hAV hyA)
    · rintro x ⟨-, ⟨y, hy, rfl⟩, ⟨z, hz, hzy⟩⟩
      obtain rfl := Subtype.val_injective hzy
      exact ⟨z, ⟨hy, by rwa [hV.interior_eq]⟩, rfl⟩
  · intro h F U hF hU hFU
    obtain ⟨P, Q, hP, hQ, hPQ, hPU, hQF, hR'⟩ := h ((↑) '' F) ((↑) '' Uᶜ) (he.isClosedMap _ hF)
      (he.isClosedMap _ hU.isClosed_compl)
      (disjoint_image_of_injective Subtype.val_injective (disjoint_compl_right.mono_left hFU))
    have hVP : ((↑) ⁻¹' Q : Set S)ᶜ ⊆ (↑) ⁻¹' P := fun x hx ↦ (hPQ x.property).resolve_right hx
    refine ⟨((↑) ⁻¹' Q)ᶜ, (hQ.preimage continuous_subtypeVal).isOpen_compl, ?_, ?_,
      hR _ _ hR' ?_⟩
    · exact fun x hx hxQ ↦ disjoint_left.1 hQF hxQ ⟨x, hx, rfl⟩
    · exact fun x hx ↦ by_contra fun hxU ↦ disjoint_left.1 hPU (hVP hx) ⟨x, hxU, rfl⟩
    · rintro _ ⟨x, hx, rfl⟩
      rw [frontier_compl] at hx
      have h1 := (hQ.preimage continuous_subtypeVal).frontier_subset hx
      rw [← frontier_compl] at hx
      exact ⟨x.property, closure_minimal hVP (hP.preimage continuous_subtypeVal) hx.1, h1⟩

theorem cut_succ_iff [NormalSpace X] {k : ℕ} : ∀ {S : Set X}, IsClosed S →
    (Cut (k + 1) S ↔ LargeInductiveDimLe k S) := by
  induction k with
  | zero =>
    intro S hS
    refine (step_iff hS (Cut 0) fun _ _ h h' ↦ h.mono h').symm.trans ?_
    simp only [Cut, image_eq_empty, LargeInductiveDimLe]
  | succ k ih =>
    intro S hS
    refine (step_iff hS (Cut (k + 1)) fun _ _ h h' ↦ h.mono h').symm.trans ?_
    have h (V : Set S) : Cut (k + 1) ((↑) '' frontier V : Set X) ↔
        LargeInductiveDimLe k (frontier V) :=
      (ih (hS.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_frontier)).trans
        (largeInductiveDimLe_subspace_iff S _).symm
    simp only [h, LargeInductiveDimLe]

/-- Disjoint closed unions. -/
theorem Cut.disjoint_union {k : ℕ} : ∀ {S T : Set X}, Cut k S → Cut k T → IsClosed S →
    IsClosed T → Disjoint S T → Cut k (S ∪ T) := by
  induction k with
  | zero => exact fun h h' _ _ _ ↦ union_empty_iff.2 ⟨h, h'⟩
  | succ k ih =>
    intro S T h h' hS hT hST A B hA hB hAB
    obtain ⟨P, Q, hP, hQ, hPQ, hPB, hQA, hk⟩ := h A B hA hB hAB
    obtain ⟨P', Q', hP', hQ', hPQ', hPB', hQA', hk'⟩ := h' A B hA hB hAB
    refine ⟨S ∩ P ∪ T ∩ P', S ∩ Q ∪ T ∩ Q', (hS.inter hP).union (hT.inter hP'),
      (hS.inter hQ).union (hT.inter hQ'), ?_, ?_, ?_,
      (ih hk hk' (hS.inter (hP.inter hQ)) (hT.inter (hP'.inter hQ'))
        (hST.mono inter_subset_left inter_subset_left)).mono ?_⟩
    · rintro x (hx | hx)
      · exact (hPQ hx).imp (fun h ↦ Or.inl ⟨hx, h⟩) fun h ↦ Or.inl ⟨hx, h⟩
      · exact (hPQ' hx).imp (fun h ↦ Or.inr ⟨hx, h⟩) fun h ↦ Or.inr ⟨hx, h⟩
    · exact disjoint_union_left.2 ⟨hPB.mono_left inter_subset_right,
        hPB'.mono_left inter_subset_right⟩
    · exact disjoint_union_left.2 ⟨hQA.mono_left inter_subset_right,
        hQA'.mono_left inter_subset_right⟩
    · rintro x ⟨-, ⟨hx, hx'⟩ | ⟨hx, hx'⟩, ⟨hy, hy'⟩ | ⟨hy, hy'⟩⟩
      · exact Or.inl ⟨hx, hx', hy'⟩
      · exact (disjoint_left.1 hST hx hy).elim
      · exact (disjoint_left.1 hST hy hx).elim
      · exact Or.inr ⟨hx, hx', hy'⟩

/-- A union of two closed zero-dimensional sets is zero-dimensional. -/
theorem Cut.union_one {S T : Set X} (h : Cut 1 S) (h' : Cut 1 T) (hS : IsClosed S)
    (hT : IsClosed T) : Cut 1 (S ∪ T) := by
  intro A B hA hB hAB
  obtain ⟨P, Q, hP, hQ, hPQ, hPB, hQA, hk⟩ := h A B hA hB hAB
  have hSPQ : S ∩ (P ∩ Q) = ∅ := hk
  obtain ⟨P', Q', hP', hQ', hPQ', hPB', hQA', hk'⟩ := h' (A ∪ S ∩ P) (B ∪ S ∩ Q)
    (hA.union (hS.inter hP)) (hB.union (hS.inter hQ)) (by
      rw [disjoint_union_left, disjoint_union_right, disjoint_union_right]
      refine ⟨⟨hAB, hQA.symm.mono_right inter_subset_right⟩, hPB.mono_left inter_subset_right, ?_⟩
      exact disjoint_left.2 fun x hx hy ↦ hSPQ.subset ⟨hx.1, hx.2, hy.2⟩)
  have hTPQ : T ∩ (P' ∩ Q') = ∅ := hk'
  rw [disjoint_union_right] at hPB' hQA'
  refine ⟨S ∩ P ∪ T ∩ P', S ∩ Q ∪ T ∩ Q', (hS.inter hP).union (hT.inter hP'),
    (hS.inter hQ).union (hT.inter hQ'), ?_, ?_, ?_, eq_empty_of_forall_notMem ?_⟩
  · rintro x (hx | hx)
    · exact (hPQ hx).imp (fun h ↦ Or.inl ⟨hx, h⟩) fun h ↦ Or.inl ⟨hx, h⟩
    · exact (hPQ' hx).imp (fun h ↦ Or.inr ⟨hx, h⟩) fun h ↦ Or.inr ⟨hx, h⟩
  · exact disjoint_union_left.2 ⟨hPB.mono_left inter_subset_right,
      hPB'.1.mono_left inter_subset_right⟩
  · exact disjoint_union_left.2 ⟨hQA.mono_left inter_subset_right,
      hQA'.1.mono_left inter_subset_right⟩
  · rintro x ⟨-, hx | hx, hy | hy⟩
    · exact hSPQ.subset ⟨hx.1, hx.2, hy.2⟩
    · exact disjoint_left.1 hQA'.2 hy.2 hx
    · exact disjoint_left.1 hPB'.2 hx.2 hy
    · exact hTPQ.subset ⟨hx.1, hx.2, hy.2⟩

/-- In a normal space of covering dimension at most one, a bound that holds on two open sets
covering `S` holds for `S`. -/
theorem cut_of_local [NormalSpace X] (hd : OpenProblems.CoveringDimLe 1 X) {k : ℕ} {S U V : Set X}
    (hS : IsClosed S) (hU : IsOpen U) (hV : IsOpen V) (hSUV : S ⊆ U ∪ V)
    (hkU : Cut (k + 1) (S ∩ closure U)) (hkV : Cut (k + 1) (S ∩ closure V)) :
    Cut (k + 1) S := by
  intro A B hA hB hAB
  have hAS := hA.inter hS
  obtain ⟨W, hW, hWU, hWc, hW3⟩ := (Resolved.DimBasic.coveringDimLe_iff.1 hd) 3
    ![U \ B, V \ B, (A ∩ S)ᶜ]
    (by
      intro i
      fin_cases i
      exacts [hU.sdiff hB, hV.sdiff hB, hAS.isOpen_compl])
    (by
      refine eq_univ_of_forall fun x ↦ mem_iUnion.2 ?_
      by_cases hx : x ∈ A ∩ S
      · have hxB : x ∉ B := disjoint_left.1 hAB hx.1
        rcases hSUV hx.2 with h | h
        · exact ⟨0, h, hxB⟩
        · exact ⟨1, h, hxB⟩
      · exact ⟨2, hx⟩)
  obtain ⟨E, hEc, hE, hEW⟩ := exists_iUnion_eq_closed_subset hW (fun _ ↦ toFinite _) hWc
  have h0 : E 0 ⊆ U \ B := (hEW 0).trans (hWU 0)
  have h1 : E 1 ⊆ V \ B := (hEW 1).trans (hWU 1)
  have h2 : E 2 ⊆ (A ∩ S)ᶜ := (hEW 2).trans (hWU 2)
  have h3 : ∀ x, x ∈ E 0 → x ∈ E 1 → x ∉ E 2 := by
    intro x hx0 hx1 hx2
    have h : {i | x ∈ W i} = univ := by
      refine eq_univ_of_forall fun i ↦ ?_
      fin_cases i
      exacts [hEW 0 hx0, hEW 1 hx1, hEW 2 hx2]
    have := hW3 x
    rw [h, ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin] at this
    omega
  -- neighbourhoods of the two parts of the intersection
  obtain ⟨O₁, O₂, hO₁, hO₂, hKO₁, hKO₂, hO⟩ := normal_separation (hS.inter ((hE 0).inter (hE 2)))
    (hS.inter ((hE 1).inter (hE 2)))
    (disjoint_left.2 fun x (hx : x ∈ S ∩ (E 0 ∩ E 2)) (hy : x ∈ S ∩ (E 1 ∩ E 2)) ↦
      h3 x hx.2.1 hy.2.1 hx.2.2)
  obtain ⟨V₁, hV₁, hKV₁, hV₁O⟩ := normal_exists_closure_subset
    (hS.inter ((hE 0).inter (hE 2))) ((hO₁.inter (hU.sdiff hB)).sdiff hAS)
    (fun x (hx : x ∈ S ∩ (E 0 ∩ E 2)) ↦ ⟨⟨hKO₁ hx, h0 hx.2.1⟩, h2 hx.2.2⟩)
  obtain ⟨V₂, hV₂, hKV₂, hV₂O⟩ := normal_exists_closure_subset
    (hS.inter ((hE 1).inter (hE 2))) ((hO₂.inter (hV.sdiff hB)).sdiff hAS)
    (fun x (hx : x ∈ S ∩ (E 1 ∩ E 2)) ↦ ⟨⟨hKO₂ hx, h1 hx.2.1⟩, h2 hx.2.2⟩)
  have hC : Cut (k + 1) (S ∩ closure V₁ ∪ S ∩ closure V₂) :=
    (hkU.mono (inter_subset_inter_right _ fun x hx ↦
      subset_closure (hV₁O hx).1.2.1)).disjoint_union
      (hkV.mono (inter_subset_inter_right _ fun x hx ↦ subset_closure (hV₂O hx).1.2.1))
      (hS.inter isClosed_closure) (hS.inter isClosed_closure)
      ((hO.mono (fun x hx ↦ (hV₁O hx).1.1) fun x hx ↦ (hV₂O hx).1.1).mono
        inter_subset_right inter_subset_right)
  rw [← inter_union_distrib_left] at hC
  have hG : IsClosed (closure V₁ ∪ closure V₂) := isClosed_closure.union isClosed_closure
  have hG' : IsOpen (V₁ ∪ V₂) := hV₁.union hV₂
  have hGG : V₁ ∪ V₂ ⊆ closure V₁ ∪ closure V₂ := union_subset_union subset_closure subset_closure
  set G := closure V₁ ∪ closure V₂
  have hGA : Disjoint G (A ∩ S) := disjoint_left.2 fun x hx hxA ↦
    hx.elim (fun h ↦ (hV₁O h).2 hxA) fun h ↦ (hV₂O h).2 hxA
  have hGB : Disjoint G B := disjoint_left.2 fun x hx hxB ↦
    hx.elim (fun h ↦ (hV₁O h).1.2.2 hxB) fun h ↦ (hV₂O h).1.2.2 hxB
  have hEE : ∀ x ∈ S, x ∈ E 0 ∪ E 1 → x ∈ E 2 → x ∈ V₁ ∪ V₂ := fun x hx h h2 ↦
    h.imp (fun h ↦ hKV₁ ⟨hx, h, h2⟩) fun h ↦ hKV₂ ⟨hx, h, h2⟩
  have hE01 : IsClosed (E 0 ∪ E 1) := (hE 0).union (hE 1)
  have hFr : IsClosed (S ∩ (G \ (V₁ ∪ V₂))) := hS.inter (hG.sdiff hG')
  obtain ⟨P, Q, hP, hQ, hPQ, hPB, hQA, hk⟩ := hC (S ∩ (G \ (V₁ ∪ V₂)) ∩ (E 0 ∪ E 1))
    (S ∩ (G \ (V₁ ∪ V₂)) ∩ E 2) (hFr.inter hE01) (hFr.inter (hE 2))
    (disjoint_left.2 fun x hx hy ↦ hx.1.2.2 (hEE x hx.1.1 hx.2 hy.2))
  refine ⟨S ∩ ((E 0 ∪ E 1) \ (V₁ ∪ V₂)) ∪ S ∩ G ∩ P, S ∩ (E 2 \ (V₁ ∪ V₂)) ∪ S ∩ G ∩ Q,
    (hS.inter (hE01.sdiff hG')).union ((hS.inter hG).inter hP),
    (hS.inter ((hE 2).sdiff hG')).union ((hS.inter hG).inter hQ), ?_, ?_, ?_, hk.mono ?_⟩
  · intro x hx
    by_cases hxG : x ∈ V₁ ∪ V₂
    · have hxS : x ∈ S ∩ G := ⟨hx, hGG hxG⟩
      exact (hPQ hxS).imp (fun h ↦ Or.inr ⟨hxS, h⟩) fun h ↦ Or.inr ⟨hxS, h⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hEc ▸ mem_univ x)
      fin_cases i
      · exact Or.inl (Or.inl ⟨hx, Or.inl hi, hxG⟩)
      · exact Or.inl (Or.inl ⟨hx, Or.inr hi, hxG⟩)
      · exact Or.inr (Or.inl ⟨hx, hi, hxG⟩)
  · refine disjoint_left.2 ?_
    rintro x (hx | hx) hxB
    · exact hx.2.1.elim (fun h ↦ (h0 h).2 hxB) fun h ↦ (h1 h).2 hxB
    · exact disjoint_left.1 hGB hx.1.2 hxB
  · refine disjoint_left.2 ?_
    rintro x (hx | hx) hxA
    · exact h2 hx.2.1 ⟨hxA, hx.1⟩
    · exact disjoint_left.1 hGA hx.1.2 ⟨hxA, hx.1.1⟩
  · rintro x ⟨hxS, hx | hx, hy | hy⟩
    · exact (hx.2.2 (hEE x hxS hx.2.1 hy.2.1)).elim
    · exact (disjoint_left.1 hQA hy.2 ⟨⟨hxS, hy.1.2, hx.2.2⟩, hx.2.1⟩).elim
    · exact (disjoint_left.1 hPB hx.2 ⟨⟨hxS, hx.1.2, hy.2.2⟩, hy.2.1⟩).elim
    · exact ⟨hx.1, hx.2, hy.2⟩

theorem cut_one_biUnion (n : ℕ) (Z : ℕ → Set X) (hZ : ∀ i, IsClosed (Z i))
    (h : ∀ i, Cut 1 (Z i)) : Cut 1 (⋃ i ∈ Finset.range n, Z i) := by
  induction n with
  | zero =>
    intro A B _ _ _
    exact ⟨∅, ∅, isClosed_empty, isClosed_empty, by simp, by simp, by simp, by simp [Cut]⟩
  | succ n ih =>
    rw [Finset.range_add_one, Finset.set_biUnion_insert]
    exact (h n).union_one ih (hZ n) (isClosed_biUnion_finset fun i _ ↦ hZ i)

/-- Cutting the members of a family at different levels. -/
theorem exists_cut_levels [NormalSpace X] (N : ℕ) {S Z : Set X} (F : ℕ → Set X) (hZ : IsClosed Z)
    (hF : ∀ i, IsClosed (F i)) (hZ1 : Cut 1 Z) (hF1 : ∀ i, Cut 2 (F i))
    (hS : S ⊆ Z ∪ ⋃ i ∈ Finset.range N, F i) {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
    (hAB : Disjoint A B) :
    ∃ (g : X → ℝ) (P Q Z' : Set X), Continuous g ∧ IsClosed P ∧ IsClosed Q ∧ S ⊆ P ∪ Q ∧
      Disjoint P B ∧ Disjoint Q A ∧ IsClosed Z' ∧ Cut 1 Z' ∧
      ∀ x ∈ P ∩ Q, x ∉ Z' → ∃ a < N, ∃ b < a, x ∈ F a ∧ x ∈ F b ∧ 2 * b + 1 < g x ∧
        g x < 2 * a + 2 := by
  obtain ⟨f, hfA, hfB, -⟩ := exists_continuous_zero_one_of_isClosed hA hB hAB
  let g : X → ℝ := fun x ↦ (2 * N + 1) * f x
  have hg : Continuous g := by fun_prop
  have hgA : ∀ x ∈ A, g x = 0 := fun x hx ↦ by simp [g, hfA hx]
  have hgB : ∀ x ∈ B, g x = 2 * N + 1 := fun x hx ↦ by simp [g, hfB hx]
  choose P Q hP hQ hPQ hPB hQA hPQ1 using fun i : ℕ ↦ hF1 i {x | g x ≤ 2 * i + 1}
    {x | 2 * i + 2 ≤ g x} (isClosed_le hg continuous_const) (isClosed_le continuous_const hg)
    (disjoint_left.2 fun x (hx : g x ≤ _) (hy : _ ≤ g x) ↦ by linarith)
  obtain ⟨P₀, Q₀, hP₀, hQ₀, hPQ₀, hPB₀, hQA₀, -⟩ := hZ1 A B hA hB hAB
  have hr (R : ℕ → Set X) (hR : ∀ i, IsClosed (R i)) :
      IsClosed (⋃ i ∈ Finset.range N, F i ∩ R i) :=
    isClosed_biUnion_finset fun i _ ↦ (hF i).inter (hR i)
  refine ⟨g, Z ∩ P₀ ∪ ⋃ i ∈ Finset.range N, F i ∩ P i, Z ∩ Q₀ ∪ ⋃ i ∈ Finset.range N, F i ∩ Q i,
    Z ∪ ⋃ i ∈ Finset.range N, F i ∩ (P i ∩ Q i), hg, (hZ.inter hP₀).union (hr P hP),
    (hZ.inter hQ₀).union (hr Q hQ), fun x hx ↦ ?_, disjoint_left.2 ?_, disjoint_left.2 ?_,
    hZ.union (hr _ fun i ↦ (hP i).inter (hQ i)), hZ1.union_one (cut_one_biUnion N _
      (fun i ↦ (hF i).inter ((hP i).inter (hQ i))) hPQ1) hZ (hr _ fun i ↦ (hP i).inter (hQ i)), ?_⟩
  · rcases hS hx with h | h
    · exact (hPQ₀ h).imp (fun h' ↦ Or.inl ⟨h, h'⟩) fun h' ↦ Or.inl ⟨h, h'⟩
    · obtain ⟨i, hi, h⟩ := mem_iUnion₂.1 h
      exact (hPQ i h).imp (fun h' ↦ Or.inr (mem_biUnion hi ⟨h, h'⟩))
        fun h' ↦ Or.inr (mem_biUnion hi ⟨h, h'⟩)
  · rintro x (h | h) hxB
    · exact disjoint_left.1 hPB₀ h.2 hxB
    · obtain ⟨i, hi, h⟩ := mem_iUnion₂.1 h
      refine disjoint_left.1 (hPB i) h.2 ?_
      have : (i : ℝ) + 1 ≤ N := by exact_mod_cast Finset.mem_range.1 hi
      change 2 * (i : ℝ) + 2 ≤ g x
      rw [hgB x hxB]
      linarith
  · rintro x (h | h) hxA
    · exact disjoint_left.1 hQA₀ h.2 hxA
    · obtain ⟨i, hi, h⟩ := mem_iUnion₂.1 h
      refine disjoint_left.1 (hQA i) h.2 ?_
      change g x ≤ 2 * (i : ℝ) + 1
      rw [hgA x hxA]
      positivity
  · rintro x ⟨h | h, h' | h'⟩ hx
    · exact (hx (Or.inl h.1)).elim
    · exact (hx (Or.inl h.1)).elim
    · exact (hx (Or.inl h'.1)).elim
    obtain ⟨a, ha, haF, haP⟩ := mem_iUnion₂.1 h
    obtain ⟨b, hb, hbF, hbQ⟩ := mem_iUnion₂.1 h'
    have h1 : g x < 2 * a + 2 := not_le.1 fun h ↦ disjoint_left.1 (hPB a) haP h
    have h2 : 2 * b + 1 < g x := not_le.1 fun h ↦ disjoint_left.1 (hQA b) hbQ h
    have hba : b ≤ a := by
      have : (b : ℝ) < a + 1 := by linarith
      exact Nat.lt_succ_iff.1 (by exact_mod_cast this)
    have hne : b ≠ a := by
      rintro rfl
      exact hx (Or.inr (mem_biUnion hb ⟨hbF, haP, hbQ⟩))
    exact ⟨a, Finset.mem_range.1 ha, b, lt_of_le_of_ne hba hne, haF, hbF, h2, h1⟩

/-- A closed set covered by a zero-dimensional closed set and `2 ^ j` closed sets of dimension at
most one. -/
theorem cut_of_cover [NormalSpace X] (hd : OpenProblems.CoveringDimLe 1 X) (j : ℕ) :
    ∀ {S Z : Set X} (F : ℕ → Set X), IsClosed S → IsClosed Z → (∀ i, IsClosed (F i)) → Cut 1 Z →
      (∀ i, Cut 2 (F i)) → S ⊆ Z ∪ ⋃ i ∈ Finset.range (2 ^ j), F i → Cut (j + 2) S := by
  induction j with
  | zero =>
    intro S Z F hS hZ hF hZ1 hF1 hSF A B hA hB hAB
    obtain ⟨g, P, Q, Z', hg, hP, hQ, hPQ, hPB, hQA, hZ', hZ'1, h⟩ :=
      exists_cut_levels _ F hZ hF hZ1 hF1 hSF hA hB hAB
    refine ⟨P, Q, hP, hQ, hPQ, hPB, hQA, hZ'1.mono fun x hx ↦ by_contra fun hxZ ↦ ?_⟩
    obtain ⟨a, ha, b, hb, -⟩ := h x hx.2 hxZ
    rw [pow_zero] at ha
    omega
  | succ j ih =>
    intro S Z F hS hZ hF hZ1 hF1 hSF A B hA hB hAB
    obtain ⟨g, P, Q, Z', hg, hP, hQ, hPQ, hPB, hQA, hZ', hZ'1, h⟩ :=
      exists_cut_levels _ F hZ hF hZ1 hF1 hSF hA hB hAB
    refine ⟨P, Q, hP, hQ, hPQ, hPB, hQA, ?_⟩
    have hL := hS.inter (hP.inter hQ)
    refine cut_of_local hd (U := {x | g x < 2 * (2 ^ j : ℕ) + 1})
      (V := {x | 2 * (2 ^ j : ℕ) < g x}) hL (isOpen_lt hg continuous_const)
      (isOpen_lt continuous_const hg) (fun x _ ↦ ?_) ?_ ?_
    · by_cases hx : g x < 2 * (2 ^ j : ℕ) + 1
      · exact Or.inl hx
      · exact Or.inr (show _ < g x by linarith)
    · refine ih F (hL.inter isClosed_closure) hZ' hF hZ'1 hF1 fun x hx ↦ ?_
      by_cases hxZ : x ∈ Z'
      · exact Or.inl hxZ
      obtain ⟨a, -, b, -, -, hb, hgb, -⟩ := h x hx.1.2 hxZ
      have hgx : g x ≤ 2 * (2 ^ j : ℕ) + 1 :=
        closure_minimal (fun _ h ↦ le_of_lt h) (isClosed_le hg continuous_const) hx.2
      have : (b : ℝ) < (2 ^ j : ℕ) := by linarith
      exact Or.inr (mem_biUnion (Finset.mem_range.2 (by exact_mod_cast this)) hb)
    · refine ih (fun i ↦ F (2 ^ j + i)) (hL.inter isClosed_closure) hZ' (fun _ ↦ hF _) hZ'1
        (fun _ ↦ hF1 _) fun x hx ↦ ?_
      by_cases hxZ : x ∈ Z'
      · exact Or.inl hxZ
      obtain ⟨a, ha, b, -, haF, -, -, hga⟩ := h x hx.1.2 hxZ
      have hgx : 2 * (2 ^ j : ℕ) ≤ g x :=
        closure_minimal (fun _ h ↦ le_of_lt h) (isClosed_le continuous_const hg) hx.2
      have : ((2 ^ j : ℕ) : ℝ) < a + 1 := by linarith
      have h1 : 2 ^ j ≤ a := Nat.lt_succ_iff.1 (by exact_mod_cast this)
      rw [pow_succ] at ha
      refine Or.inr (mem_biUnion (Finset.mem_range.2 (by omega : a - 2 ^ j < 2 ^ j)) ?_)
      rwa [Nat.add_sub_cancel' h1]

/-- A normal space which is the union of `2 ^ j` closed subsets of large inductive dimension at
most one has large inductive dimension at most `j + 1`. -/
theorem largeInductiveDimLe_of_closed_union [NormalSpace X] (j : ℕ) (Y : Fin (2 ^ j) → Set X)
    (hY : ⋃ i, Y i = univ) (hc : ∀ i, IsClosed (Y i)) (h1 : ∀ i, LargeInductiveDimLe 1 (Y i)) :
    LargeInductiveDimLe (j + 1) X := by
  let F : ℕ → Set X := fun i ↦ if h : i < 2 ^ j then Y ⟨i, h⟩ else ∅
  have hF : ∀ i, IsClosed (F i) := fun i ↦ by
    by_cases h : i < 2 ^ j <;> simp [F, h, hc]
  have hF1 : ∀ i, LargeInductiveDimLe 1 (F i) := fun i ↦ by
    by_cases h : i < 2 ^ j
    · have : F i = Y ⟨i, h⟩ := by simp [F, h]
      rw [this]
      exact h1 _
    · exact largeInductiveDimLe_of_eq_empty (by simp [F, h]) 1
  have hFY : ∀ i : Fin (2 ^ j), F i = Y i := fun i ↦ by simp [F]
  have hd : OpenProblems.CoveringDimLe 1 X := by
    refine Resolved.DimBasic.coveringDimLe_iff.2
      (PolishSpaces.coveringDimLe_of_iUnion_isClosed F hF ?_ fun i ↦ ?_)
    · refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hY ▸ mem_univ x)
      exact mem_iUnion.2 ⟨i, by rwa [hFY]⟩
    · have := (hF i).isClosedEmbedding_subtypeVal.normalSpace
      exact Resolved.DimBasic.coveringDimLe_iff.1
        (DimensionGap.coveringDimLe_of_largeInductiveDimLe (hF1 i))
  have h0 : Cut 1 (∅ : Set X) := by
    simpa using cut_one_biUnion 0 (fun _ ↦ (∅ : Set X)) (fun _ ↦ isClosed_empty) fun _ A B _ _ _ ↦
      ⟨∅, ∅, isClosed_empty, isClosed_empty, by simp, by simp, by simp, by simp [Cut]⟩
  have h := cut_of_cover hd j (S := univ) (Z := ∅) F isClosed_univ isClosed_empty hF h0
    (fun i ↦ (cut_succ_iff (hF i)).2 (hF1 i)) fun x _ ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hY ▸ mem_univ x)
      exact Or.inr (mem_biUnion (Finset.mem_range.2 i.isLt) (by rwa [hFY]))
  exact (largeInductiveDimLe_congr (Homeomorph.Set.univ X)).1 ((cut_succ_iff isClosed_univ).1 h)

/-- A compact Hausdorff space covered by four closed subsets of large inductive dimension one has
large inductive dimension at most three. -/
theorem op2457 : ¬ CompactUnionOfClosedLargeIndOneSpaces := by
  intro h
  obtain ⟨X, _, _, _, -, hn, Y, hY, hY1⟩ := h 4 le_rfl
  exact hn (largeInductiveDimLe_of_closed_union 2 Y hY (fun i ↦ (hY1 i).1) fun i ↦ (hY1 i).2.1)

end TopologyByExample.OpenProblems.Resolved.ClosedUnions
