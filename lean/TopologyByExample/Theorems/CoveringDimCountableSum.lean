/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PolishSpacesDimDecomp
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import Mathlib.Topology.ShrinkingLemma

/-!
# The countable closed sum theorem for covering dimension

We prove the countable sum theorem for covering dimension in normal spaces
(`TopologyByExample.PolishSpaces.coveringDimLe_of_iUnion_isClosed`): if a normal space is the
union of countably many closed subspaces of covering dimension at most `n`, it has covering
dimension at most `n`. The proof follows the classical route:

* a finite family of closed sets in a normal space can be *swollen* to open sets with the same
  empty intersections (`exists_open_swelling`);
* given a finite open cover and a closed subspace `F` of dimension at most `n`, there is an open
  cover whose closures shrink the given one and whose order at the points of `F` is at most
  `n + 1` (`exists_shrink_step`);
* iterating the step over the closed pieces gives a decreasing sequence of open covers, whose
  intersections form a closed shrinking of order at most `n + 1`; swelling it gives the required
  open shrinking.

We also record that covering dimension passes to the range of an embedding, and that
zero-dimensionality passes to images of subspaces under an embedding.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

namespace PolishSpaces

variable {X : Type*} [TopologicalSpace X]

/-- One step of the swelling lemma: the `j`-th closed set can be replaced by the closure of an
open neighbourhood of it without creating new nonempty finite intersections. -/
theorem exists_swell_one [NormalSpace X] {m : ℕ} (L : Fin m → Set X) (hL : ∀ i, IsClosed (L i))
    (j : Fin m) :
    ∃ W : Set X, IsOpen W ∧ L j ⊆ W ∧
      ∀ S : Finset (Fin m), (⋂ i ∈ S, L i) = ∅ → (⋂ i ∈ S, update L j (closure W) i) = ∅ := by
  classical
  let 𝒮 : Finset (Finset (Fin m)) := Finset.univ.filter fun S ↦ L j ∩ ⋂ i ∈ S, L i = ∅
  let C : Set X := ⋃ S ∈ 𝒮, ⋂ i ∈ S, L i
  have hC : IsClosed C :=
    isClosed_biUnion_finset fun S _ ↦ isClosed_biInter fun i _ ↦ hL i
  have hLC : L j ⊆ Cᶜ := by
    intro x hx hxC
    obtain ⟨S, hS, hxS⟩ := mem_iUnion₂.1 hxC
    have hS' := (Finset.mem_filter.1 hS).2
    exact (hS' ▸ (mem_inter hx hxS) : x ∈ (∅ : Set X))
  obtain ⟨W, hWo, hLW, hWC⟩ := normal_exists_closure_subset (hL j) hC.isOpen_compl hLC
  refine ⟨W, hWo, hLW, fun S hS ↦ eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  have hx' : ∀ i ∈ S, i ≠ j → x ∈ L i := fun i hi hij ↦ by
    have := mem_iInter₂.1 hx i hi
    rwa [update_of_ne hij] at this
  by_cases hjS : j ∈ S
  · have hxW : x ∈ closure W := by
      have := mem_iInter₂.1 hx j hjS
      rwa [update_self] at this
    have hmem : S.erase j ∈ 𝒮 := by
      refine Finset.mem_filter.2 ⟨Finset.mem_univ _, eq_empty_of_forall_notMem fun y hy ↦ ?_⟩
      have hyS : y ∈ ⋂ i ∈ S, L i := mem_iInter₂.2 fun i hi ↦ by
        by_cases hij : i = j
        · exact hij ▸ hy.1
        · exact mem_iInter₂.1 hy.2 i (Finset.mem_erase.2 ⟨hij, hi⟩)
      rw [hS] at hyS
      exact hyS
    have hxC : x ∈ C := mem_iUnion₂.2 ⟨S.erase j, hmem, mem_iInter₂.2 fun i hi ↦
      hx' i (Finset.mem_of_mem_erase hi) (Finset.ne_of_mem_erase hi)⟩
    exact hWC hxW hxC
  · have hxS : x ∈ ⋂ i ∈ S, L i := mem_iInter₂.2 fun i hi ↦
      hx' i hi fun h ↦ hjS (h ▸ hi)
    rw [hS] at hxS
    exact hxS

/-- **Swelling lemma.** A finite family of closed sets in a normal space can be enlarged to open
sets with the same empty finite intersections. -/
theorem exists_open_swelling [NormalSpace X] {m : ℕ} (K : Fin m → Set X)
    (hK : ∀ i, IsClosed (K i)) :
    ∃ W : Fin m → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, K i ⊆ W i) ∧
      ∀ S : Finset (Fin m), (⋂ i ∈ S, K i) = ∅ → (⋂ i ∈ S, W i) = ∅ := by
  classical
  have key : ∀ j : ℕ, ∃ L : Fin m → Set X, (∀ i, IsClosed (L i)) ∧ (∀ i, K i ⊆ L i) ∧
      (∀ S : Finset (Fin m), (⋂ i ∈ S, K i) = ∅ → (⋂ i ∈ S, L i) = ∅) ∧
      ∀ i : Fin m, (i : ℕ) < j → ∃ W, IsOpen W ∧ K i ⊆ W ∧ W ⊆ L i := by
    intro j
    induction j with
    | zero =>
      exact ⟨K, hK, fun _ ↦ subset_rfl, fun _ h ↦ h, fun i hi ↦ absurd hi (Nat.not_lt_zero _)⟩
    | succ j ih =>
      obtain ⟨L, hLc, hKL, hnerve, hW⟩ := ih
      by_cases hj : j < m
      · obtain ⟨W, hWo, hLW, hsw⟩ := exists_swell_one L hLc ⟨j, hj⟩
        refine ⟨update L ⟨j, hj⟩ (closure W), fun i ↦ ?_, fun i ↦ ?_,
          fun S hS ↦ hsw S (hnerve S hS), fun i hi ↦ ?_⟩
        · rcases eq_or_ne i ⟨j, hj⟩ with rfl | h
          · rw [update_self]; exact isClosed_closure
          · rw [update_of_ne h]; exact hLc i
        · rcases eq_or_ne i ⟨j, hj⟩ with rfl | h
          · rw [update_self]; exact (hKL _).trans (hLW.trans subset_closure)
          · rw [update_of_ne h]; exact hKL i
        · rcases eq_or_ne i ⟨j, hj⟩ with rfl | h
          · exact ⟨W, hWo, (hKL _).trans hLW, by rw [update_self]; exact subset_closure⟩
          · rw [update_of_ne h]
            exact hW i (lt_of_le_of_ne (Nat.lt_succ_iff.1 hi) fun h' ↦ h (Fin.ext h'))
      · exact ⟨L, hLc, hKL, hnerve, fun i _ ↦ hW i (lt_of_lt_of_le i.isLt (not_lt.1 hj))⟩
  obtain ⟨L, -, -, hnerve, hW⟩ := key m
  choose W hWo hKW hWL using fun i : Fin m ↦ hW i i.isLt
  exact ⟨W, hWo, hKW, fun S hS ↦
    eq_empty_of_subset_empty ((iInter₂_mono fun i _ ↦ hWL i).trans (hnerve S hS).subset)⟩

omit [TopologicalSpace X] in
/-- A swelling has the order of the swollen family. -/
theorem ncard_le_of_swelling {m n : ℕ} {K W : Fin m → Set X}
    (hnerve : ∀ S : Finset (Fin m), (⋂ i ∈ S, K i) = ∅ → (⋂ i ∈ S, W i) = ∅)
    (hord : ∀ y, {i | y ∈ K i}.ncard ≤ n + 1) (x : X) : {i | x ∈ W i}.ncard ≤ n + 1 := by
  classical
  let S : Finset (Fin m) := Finset.univ.filter fun i ↦ x ∈ W i
  have hne : (⋂ i ∈ S, K i).Nonempty := by
    by_contra h
    have hx : x ∈ ⋂ i ∈ S, W i := mem_iInter₂.2 fun i hi ↦ (Finset.mem_filter.1 hi).2
    rw [hnerve S (not_nonempty_iff_eq_empty.1 h)] at hx
    exact hx
  obtain ⟨y, hy⟩ := hne
  refine le_trans (ncard_le_ncard (fun i hi ↦ ?_) (toFinite _)) (hord y)
  exact mem_iInter₂.1 hy i (Finset.mem_filter.2 ⟨Finset.mem_univ _, hi⟩)

/-- One step of the countable sum theorem: a finite open cover has an open cover whose closures
shrink it and whose order at the points of a closed subspace of dimension at most `n` is at most
`n + 1`. -/
theorem exists_shrink_step [NormalSpace X] {m n : ℕ} {F : Set X} (hF : IsClosed F)
    (hdim : CoveringDimLe F n) (U : Fin m → Set X) (hUo : ∀ i, IsOpen (U i))
    (hU : ⋃ i, U i = univ) :
    ∃ V : Fin m → Set X, (∀ i, IsOpen (V i)) ∧ (⋃ i, V i = univ) ∧
      (∀ i, closure (V i) ⊆ U i) ∧ ∀ x ∈ F, {i | x ∈ V i}.ncard ≤ n + 1 := by
  obtain ⟨U', hU'cov, hU'o, hU'cl⟩ := exists_iUnion_eq_closure_subset hUo (fun _ ↦ toFinite _) hU
  obtain ⟨G, hGo, hGsub, hGcov, hGord⟩ := hdim m (fun i ↦ Subtype.val ⁻¹' U' i)
    (fun i ↦ (hU'o i).preimage continuous_subtypeVal)
    (eq_univ_of_forall fun x ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.1 (by rw [hU'cov]; trivial : (x : X) ∈ ⋃ i, U' i)
      exact mem_iUnion.2 ⟨i, hi⟩)
  choose O hOo hOG using fun i ↦ isOpen_induced_iff.1 (hGo i)
  refine ⟨fun i ↦ (O i ∩ U' i) ∪ (U' i ∩ Fᶜ),
    fun i ↦ ((hOo i).inter (hU'o i)).union ((hU'o i).inter hF.isOpen_compl), ?_, fun i ↦ ?_,
    fun x hx ↦ ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ F
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hGcov ▸ mem_univ (⟨x, hx⟩ : F))
      refine mem_iUnion.2 ⟨i, Or.inl ⟨?_, hGsub i hi⟩⟩
      rw [← hOG i] at hi
      exact hi
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hU'cov ▸ mem_univ x)
      exact mem_iUnion.2 ⟨i, Or.inr ⟨hi, hx⟩⟩
  · exact (closure_mono (union_subset inter_subset_right inter_subset_left)).trans (hU'cl i)
  · refine le_trans (ncard_le_ncard ?_ (toFinite _)) (hGord ⟨x, hx⟩)
    rintro i (⟨hO, -⟩ | ⟨-, hxF⟩)
    · change (⟨x, hx⟩ : F) ∈ G i
      rw [← hOG i]
      exact hO
    · exact absurd hx hxF

/-- **Countable sum theorem for covering dimension.** A normal space that is the union of
countably many closed subspaces of covering dimension at most `n` has covering dimension at
most `n`. -/
theorem coveringDimLe_of_iUnion_isClosed [NormalSpace X] {n : ℕ} (F : ℕ → Set X)
    (hFc : ∀ k, IsClosed (F k)) (hcov : ⋃ k, F k = univ) (hdim : ∀ k, CoveringDimLe (F k) n) :
    CoveringDimLe X n := by
  intro m U hUo hU
  choose next hno hncov hncl hnord using fun k (V : {V : Fin m → Set X //
      (∀ i, IsOpen (V i)) ∧ ⋃ i, V i = univ}) ↦
    exists_shrink_step (hFc k) (hdim k) V.val V.property.1 V.property.2
  let seq : ℕ → {V : Fin m → Set X // (∀ i, IsOpen (V i)) ∧ ⋃ i, V i = univ} :=
    fun k ↦ Nat.rec ⟨U, hUo, hU⟩ (fun k V ↦ ⟨next k V, hno k V, hncov k V⟩) k
  have hseq_succ : ∀ k, (seq (k + 1)).val = next k (seq k) := fun k ↦ rfl
  have hanti : ∀ i, Antitone fun k ↦ (seq k).val i := fun i ↦ antitone_nat_of_succ_le fun k ↦ by
    rw [hseq_succ]
    exact subset_closure.trans (hncl k (seq k) i)
  let Kc : Fin m → Set X := fun i ↦ ⋂ k, (seq k).val i
  have hKc_closed : ∀ i, IsClosed (Kc i) := by
    intro i
    have : Kc i = ⋂ k, closure ((seq (k + 1)).val i) := by
      apply Subset.antisymm
      · exact subset_iInter fun k ↦ (iInter_subset _ (k + 1)).trans subset_closure
      · exact subset_iInter fun k ↦ (iInter_subset _ k).trans (hncl k (seq k) i)
    rw [this]
    exact isClosed_iInter fun _ ↦ isClosed_closure
  have hKcov : ∀ x, ∃ i, x ∈ Kc i := by
    intro x
    choose f hf using fun k ↦ mem_iUnion.1 ((seq k).property.2 ▸ mem_univ x)
    obtain ⟨i, hi⟩ := Finite.exists_infinite_fiber f
    refine ⟨i, mem_iInter.2 fun k ↦ ?_⟩
    obtain ⟨k', hk'f, hkk'⟩ := (Set.infinite_coe_iff.1 hi).exists_gt k
    have h := hf k'
    rw [show f k' = i from hk'f] at h
    exact hanti i hkk'.le h
  have hKord : ∀ x, {i | x ∈ Kc i}.ncard ≤ n + 1 := by
    intro x
    obtain ⟨k, hk⟩ := mem_iUnion.1 (hcov ▸ mem_univ x)
    exact le_trans (ncard_le_ncard (fun i hi ↦ mem_iInter.1 hi (k + 1)) (toFinite _))
      (hnord k (seq k) x hk)
  obtain ⟨W, hWo, hKW, hnerve⟩ := exists_open_swelling Kc hKc_closed
  refine ⟨fun i ↦ W i ∩ U i, fun i ↦ (hWo i).inter (hUo i), fun i ↦ inter_subset_right, ?_,
    fun x ↦ ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi⟩ := hKcov x
    exact mem_iUnion.2 ⟨i, hKW i hi, mem_iInter.1 hi 0⟩
  · exact le_trans (ncard_le_ncard (fun i hi ↦ hi.1) (toFinite _))
      (ncard_le_of_swelling hnerve hKord x)

/-- Covering dimension passes from a space to the range of any embedding of it. -/
theorem coveringDimLe_range {Y : Type*} [TopologicalSpace Y] {f : Y → X} (hf : IsEmbedding f)
    {n : ℕ} (h : CoveringDimLe Y n) : CoveringDimLe (range f) n :=
  coveringDimLe_of_isClosedEmbedding (hf.toHomeomorph.symm.isClosedEmbedding) h

/-- Zero-dimensionality passes to images under embeddings. -/
theorem zeroDimensionalSpace_image_of_isEmbedding {Y : Type*} [TopologicalSpace Y] {f : Y → X}
    (hf : IsEmbedding f) {Z : Set Y} [ZeroDimensionalSpace Z] : ZeroDimensionalSpace (f '' Z) := by
  have e : Z ≃ₜ f '' Z :=
    ((hf.comp IsEmbedding.subtypeVal).toHomeomorph).trans
      (Homeomorph.setCongr (Set.image_eq_range f Z).symm)
  exact (Homeomorph.zeroDimensionalSpace_iff e).1 inferInstance

end PolishSpaces

end TopologyByExample
