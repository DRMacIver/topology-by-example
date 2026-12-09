/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Separation

/-!
# A criterion for covering dimension at most one

Let `X` be a completely normal Lindelöf space and `Z ⊆ X` a Lindelöf zero-dimensional subspace
such that every closed set of `X` disjoint from `Z` is zero-dimensional. Then `dim X ≤ 1`
(`coveringDimLe_one_of_closed_disjoint`).

In the formalization of M. G. Charalambous, *Resolving a question of Arkhangel'skiĭ's*,
Fund. Math. 192 (2006) 67–76, this criterion replaces the appeal (in the paper's Lemma 6) to the
Urysohn inequality and the countable sum theorem for `dim`. The proof written here is our own
reconstruction of a standard argument: shrink a finite open cover `U` to closed sets, enlarge
them to open sets `W i` with `closure (W i) ⊆ U i` whose frontiers miss `Z` (the separation lemma of
`DimTools.Separation`); the union `F` of the frontiers is closed and misses `Z`, hence is
zero-dimensional and Lindelöf, so it has a disjoint clopen refinement `K` of `U`; enlarge the
`K i` to pairwise disjoint open sets `O i ⊆ U i`. The sets `W i \ ⋃_{j < i} closure (W j)` are
pairwise disjoint and cover `X \ F`, and together with the `O i` they form an open refinement of
order at most two.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

universe u w

variable {X : Type u} [TopologicalSpace X]

/-- Finite shrinking lemma in normal spaces: every finite open cover `(U i)` shrinks to an open
cover `(W i)` with `closure (W i) ⊆ U i`. (Restated from the private lemma of the same content
in `TopologyByExample.Theorems.PolishSpacesDimDecomp`.) -/
theorem normal_finite_shrinking' [NormalSpace X] {m : ℕ} (U : Fin m → Set X)
    (hUo : ∀ i, IsOpen (U i)) (hUcov : (⋃ i, U i) = univ) :
    ∃ W : Fin m → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, closure (W i) ⊆ U i) ∧
      (⋃ i, W i) = univ := by
  have hstep : ∀ k ≤ m, ∃ W : Fin m → Set X,
      (∀ i, IsOpen (W i)) ∧ (⋃ i, W i) = univ ∧
      (∀ i : Fin m, i.val < k → closure (W i) ⊆ U i) ∧
      (∀ i : Fin m, k ≤ i.val → W i = U i) := by
    intro k
    induction k with
    | zero =>
      intro _
      exact ⟨U, hUo, hUcov, fun _ h ↦ (Nat.not_lt_zero _ h).elim, fun _ _ ↦ rfl⟩
    | succ k ih =>
      intro hkm
      have hklt : k < m := Nat.lt_of_succ_le hkm
      obtain ⟨W, hWo, hWcov, hWlt, hWge⟩ := ih (Nat.le_of_succ_le hkm)
      let i₀ : Fin m := ⟨k, hklt⟩
      let F : Set X := (⋃ (j : Fin m) (_ : j ≠ i₀), W j)ᶜ
      have hFc : IsClosed F :=
        (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ hWo j).isClosed_compl
      have hFW : F ⊆ W i₀ := by
        intro x hxF
        have hx : x ∈ ⋃ j, W j := hWcov ▸ trivial
        obtain ⟨j, hj⟩ := mem_iUnion.1 hx
        by_cases hji : j = i₀
        · exact hji ▸ hj
        · exact (hxF (mem_iUnion₂.2 ⟨j, hji, hj⟩)).elim
      obtain ⟨V₀, hV₀o, hFV₀, hclV₀⟩ := normal_exists_closure_subset hFc (hWo i₀) hFW
      classical
      let W' : Fin m → Set X := fun j ↦ if j = i₀ then V₀ else W j
      refine ⟨W', fun j ↦ ?_, ?_, ?_, ?_⟩
      · by_cases hji : j = i₀ <;> simp [W', hji, hV₀o, hWo j]
      · refine eq_univ_of_forall fun x ↦ ?_
        by_cases hxF : x ∈ F
        · exact mem_iUnion.2 ⟨i₀, by simp [W', hFV₀ hxF]⟩
        · simp only [F, mem_compl_iff, not_not] at hxF
          obtain ⟨j, hji, hj⟩ := mem_iUnion₂.1 hxF
          exact mem_iUnion.2 ⟨j, by simp [W', hji, hj]⟩
      · intro j hjlt
        by_cases hji : j = i₀
        · subst hji
          simpa [W', hWge i₀ le_rfl] using hclV₀
        · have hjlt' : j.val < k := by
            have hne : j.val ≠ k := fun h ↦ hji (Fin.ext h)
            omega
          simpa [W', hji] using hWlt j hjlt'
      · intro j hjge
        have hji : j ≠ i₀ := fun h ↦ by
          have : j.val = k := congrArg Fin.val h
          omega
        simp [W', hji, hWge j (Nat.le_of_succ_le hjge)]
  obtain ⟨W, hWo, hWcov, hWlt, _⟩ := hstep m le_rfl
  exact ⟨W, hWo, fun i ↦ hWlt i i.isLt, hWcov⟩

/-- In a normal space, finitely many pairwise disjoint closed sets have pairwise disjoint open
neighbourhoods. -/
theorem exists_pairwise_disjoint_open_nhds [NormalSpace X] {ι : Type w} [Finite ι]
    (K : ι → Set X) (hK : ∀ i, IsClosed (K i)) (hdisj : Pairwise (Disjoint on K)) :
    ∃ O : ι → Set X, (∀ i, IsOpen (O i)) ∧ (∀ i, K i ⊆ O i) ∧ Pairwise (Disjoint on O) := by
  choose P Q hP hQ hKP hKQ hPQ using
    fun (i j : ι) (hij : i ≠ j) ↦ normal_separation (hK i) (hK j) (hdisj hij)
  refine ⟨fun i ↦ ⋂ (j : ι) (hij : i ≠ j), P i j hij ∩ Q j i hij.symm,
    fun i ↦ isOpen_iInter_of_finite fun j ↦ isOpen_iInter_of_finite fun hij ↦
      (hP i j hij).inter (hQ j i hij.symm),
    fun i ↦ subset_iInter₂ fun j hij ↦ subset_inter (hKP i j hij) (hKQ j i hij.symm),
    fun i j hij ↦ ?_⟩
  refine ((hPQ i j hij).mono ?_ ?_)
  · exact (iInter₂_subset j hij).trans inter_subset_left
  · exact (iInter₂_subset i hij.symm).trans inter_subset_right

omit [TopologicalSpace X] in
/-- A pairwise disjoint family has subsingleton point-fibres. -/
theorem ncard_le_one_of_pairwise_disjoint {ι : Type w} [Finite ι] {V : ι → Set X}
    (h : Pairwise (Disjoint on V)) (x : X) : {i | x ∈ V i}.ncard ≤ 1 := by
  rw [Set.ncard_le_one_iff]
  intro a b ha hb
  by_contra hab
  exact disjoint_left.1 (h hab) ha hb

/-- **A criterion for `dim ≤ 1`.** Let `X` be completely normal and Lindelöf, and `Z ⊆ X` a
Lindelöf zero-dimensional subspace such that every closed subset of `X` disjoint from `Z` is
zero-dimensional. Then `dim X ≤ 1`. -/
theorem coveringDimLe_one_of_closed_disjoint [CompletelyNormalSpace X] [LindelofSpace X]
    (Z : Set X) [ZeroDimensionalSpace Z] [LindelofSpace Z]
    (h : ∀ F : Set X, IsClosed F → Disjoint F Z → ZeroDimensionalSpace F) :
    OpenProblems.CoveringDimLe 1 X := by
  classical
  refine coveringDimLe_of_finite_refinement fun k U hU hc ↦ ?_
  obtain ⟨S, -, hSU, hSc⟩ := normal_finite_shrinking' U hU hc
  choose W hWo hSW hWB hWZ using fun i ↦ exists_open_frontier_disjoint (Z := Z)
    (isClosed_closure (s := S i)) (hU i).isClosed_compl
    (subset_compl_iff_disjoint_right.1 (by rw [compl_compl]; exact hSU i))
  have hWU : ∀ i, closure (W i) ⊆ U i := fun i x hx ↦ by
    by_contra hxU
    exact disjoint_left.1 (hWB i) hx hxU
  -- the union of the frontiers
  set F : Set X := ⋃ i, frontier (W i) with hFdef
  have hFc : IsClosed F := isClosed_iUnion_of_finite fun i ↦ isClosed_frontier
  have hFZ : Disjoint F Z := disjoint_iUnion_left.2 hWZ
  have := h F hFc hFZ
  have : LindelofSpace F := isLindelof_iff_lindelofSpace.1 hFc.isLindelof
  obtain ⟨C, hCo, hCU, hCc, hCord⟩ :=
    PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := F) k
      (fun i ↦ Subtype.val ⁻¹' U i) (fun i ↦ (hU i).preimage continuous_subtypeVal)
      (by rw [← preimage_iUnion, hc, preimage_univ])
  have hCdisj : Pairwise (Disjoint on C) := fun i j hij ↦
    disjoint_of_ncard_le_one (fun x ↦ hCord x) hij
  have hCcl : ∀ i, IsClosed (C i) := by
    intro i
    have : C i = (⋃ (j : Fin k) (_ : j ≠ i), C j)ᶜ := by
      ext x
      simp only [mem_compl_iff, mem_iUnion, not_exists]
      refine ⟨fun hx j hji hxj ↦ disjoint_left.1 (hCdisj hji) hxj hx, fun hx ↦ ?_⟩
      have : x ∈ ⋃ j, C j := hCc ▸ mem_univ x
      obtain ⟨j, hj⟩ := mem_iUnion.1 this
      by_cases hji : j = i
      · exact hji ▸ hj
      · exact absurd hj (hx j hji)
    rw [this]
    exact (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ hCo j).isClosed_compl
  set K : Fin k → Set X := fun i ↦ Subtype.val '' C i with hK
  have hKc : ∀ i, IsClosed (K i) := fun i ↦
    hFc.isClosedEmbedding_subtypeVal.isClosedMap _ (hCcl i)
  have hKdisj : Pairwise (Disjoint on K) := fun i j hij ↦
    disjoint_image_of_injective Subtype.val_injective (hCdisj hij)
  have hKU : ∀ i, K i ⊆ U i := by
    rintro i _ ⟨y, hy, rfl⟩
    exact hCU i hy
  have hFK : F ⊆ ⋃ i, K i := by
    intro x hx
    have : (⟨x, hx⟩ : F) ∈ ⋃ i, C i := hCc ▸ mem_univ _
    obtain ⟨i, hi⟩ := mem_iUnion.1 this
    exact mem_iUnion.2 ⟨i, ⟨_, hi, rfl⟩⟩
  obtain ⟨O, hOo, hKO, hOdisj⟩ := exists_pairwise_disjoint_open_nhds K hKc hKdisj
  -- the open pieces covering the complement of `F`
  let H : Fin k → Set X := fun i ↦ W i \ ⋃ (j : Fin k) (_ : j < i), closure (W j)
  have hHo : ∀ i, IsOpen (H i) := fun i ↦ (hWo i).sdiff
    (isClosed_iUnion_of_finite fun j ↦ isClosed_iUnion_of_finite fun _ ↦ isClosed_closure)
  have hHU : ∀ i, H i ⊆ U i := fun i x hx ↦ hWU i (subset_closure hx.1)
  have hHdisj : Pairwise (Disjoint on H) := by
    have key : ∀ i j : Fin k, i < j → Disjoint (H i) (H j) := by
      intro i j hij
      refine disjoint_left.2 fun x hxi hxj ↦ hxj.2 ?_
      exact mem_iUnion₂.2 ⟨i, hij, subset_closure hxi.1⟩
    intro i j hij
    rcases lt_or_gt_of_ne hij with h | h
    · exact key i j h
    · exact (key j i h).symm
  have hHcov : ∀ x, x ∉ F → ∃ i, x ∈ H i := by
    intro x hxF
    have hx : x ∈ ⋃ i, S i := hSc ▸ mem_univ x
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 hx
    set T := Finset.univ.filter fun i ↦ x ∈ closure (W i)
    have hT : T.Nonempty := ⟨i₀, by
      simp [T, subset_closure (hSW i₀ (subset_closure hi₀))]⟩
    obtain ⟨i, hiT, hmin⟩ := T.exists_min_image id hT
    have hxi : x ∈ closure (W i) := by simpa [T] using hiT
    refine ⟨i, ?_, ?_⟩
    · by_contra hxW
      exact hxF (mem_iUnion.2 ⟨i, by rw [(hWo i).frontier_eq]; exact ⟨hxi, hxW⟩⟩)
    · simp only [mem_iUnion, not_exists]
      intro j hji hxj
      have := hmin j (by simp [T, hxj])
      exact absurd hji (not_lt.2 this)
  refine ⟨Fin k ⊕ Fin k, inferInstance, Sum.elim H fun i ↦ O i ∩ U i, ?_, ?_, ?_⟩
  · rintro (i | i)
    · exact ⟨hHo i, i, hHU i⟩
    · exact ⟨(hOo i).inter (hU i), i, inter_subset_right⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hxF : x ∈ F
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hFK hxF)
      exact mem_iUnion.2 ⟨Sum.inr i, hKO i hi, hKU i hi⟩
    · obtain ⟨i, hi⟩ := hHcov x hxF
      exact mem_iUnion.2 ⟨Sum.inl i, hi⟩
  · intro x
    have hsplit : {a : Fin k ⊕ Fin k | x ∈ Sum.elim H (fun i ↦ O i ∩ U i) a} =
        Sum.inl '' {i | x ∈ H i} ∪ Sum.inr '' {i | x ∈ O i ∩ U i} := by
      ext (a | a) <;> simp
    rw [hsplit]
    have h1 : (Sum.inl '' {i | x ∈ H i} : Set (Fin k ⊕ Fin k)).ncard ≤ 1 := by
      rw [ncard_image_of_injective _ Sum.inl_injective]
      exact ncard_le_one_of_pairwise_disjoint hHdisj x
    have h2 : (Sum.inr '' {i | x ∈ O i ∩ U i} : Set (Fin k ⊕ Fin k)).ncard ≤ 1 := by
      rw [ncard_image_of_injective _ Sum.inr_injective]
      exact ncard_le_one_of_pairwise_disjoint
        (fun i j hij ↦ (hOdisj hij).mono inter_subset_left inter_subset_left) x
    exact (ncard_union_le _ _).trans (by omega)

end TopologyByExample.OpenProblems.Solutions.TbeOp1242
