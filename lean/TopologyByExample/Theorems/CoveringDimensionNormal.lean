/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Covering-dimension tools in normal spaces

Auxiliary lemmas about finite covers of a normal space, used to bound the covering dimension
of a supremum of topologies.

* `coveringDimLe_shrink_of_refinement`: the refinement form of covering dimension implies the
  shrinking form (`TopologyByExample.CoveringDimLe`), by grouping the members of a refinement
  along a choice of containing member.
* `refinement_of_coveringDimLe_shrink`: the converse direction.
* `exists_open_swelling`: finitely many closed sets inside given open sets have open
  swellings whose closures still lie in the open sets and have the same nerve; in particular
  the order is preserved (`exists_open_swelling_order`).
* `exists_closed_shrink_rel`: for a closed set `R` of a normal space of dimension at most `n`,
  every finite open cover of `R` has a closed refinement inside `R` of order at most `n + 1`,
  with the same index set.
* `exists_closed_extension`: the extension lemma. Given closed `T ⊆ R` and closed sets `H i`
  of order at most `n + 1` covering `T`, with `H i ⊆ U i`, there are closed `F i ⊆ R ∩ U i`
  covering `R`, of order at most `n + 1`, such that at every point of `T` the family
  `H i ∪ F i` still has order at most `n + 1`.

These are standard facts of dimension theory; the proofs are our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.CoveringDimensionNormal

universe u

section Tools

variable {Y : Type u} [TopologicalSpace Y]

/-- The refinement form of covering dimension implies the shrinking form. -/
theorem coveringDimLe_shrink_of_refinement {n : ℕ}
    (h : ∀ (k : ℕ) (U : Fin k → Set Y), (∀ i, IsOpen (U i)) → (⋃ i, U i = univ) →
      ∃ (m : ℕ) (V : Fin m → Set Y),
        (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧ (⋃ j, V j = univ) ∧
        ∀ x : Y, {j : Fin m | x ∈ V j}.ncard ≤ n + 1) :
    TopologyByExample.CoveringDimLe Y n := by
  intro k U hUo hUcov
  obtain ⟨m, V, hV, hVcov, hord⟩ := h k U hUo hUcov
  choose hVo c hc using hV
  refine ⟨fun i ↦ ⋃ (j : Fin m) (_ : c j = i), V j, fun i ↦ ?_, fun i ↦ ?_, ?_, fun x ↦ ?_⟩
  · exact isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ hVo j
  · refine iUnion_subset fun j ↦ iUnion_subset fun hj ↦ ?_
    exact hj ▸ hc j
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hVcov ▸ mem_univ x)
    exact mem_iUnion.2 ⟨c j, mem_iUnion₂.2 ⟨j, rfl, hj⟩⟩
  · have hsub : {i : Fin k | x ∈ ⋃ (j : Fin m) (_ : c j = i), V j} ⊆
        c '' {j : Fin m | x ∈ V j} := by
      intro i hi
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 hi
      exact ⟨j, hxj, hj⟩
    exact (ncard_le_ncard hsub (toFinite _)).trans ((ncard_image_le (toFinite _)).trans (hord x))

/-- The shrinking form of covering dimension implies the refinement form. -/
theorem refinement_of_coveringDimLe_shrink {n : ℕ}
    (h : TopologyByExample.CoveringDimLe Y n) :
    ∀ (k : ℕ) (U : Fin k → Set Y), (∀ i, IsOpen (U i)) → (⋃ i, U i = univ) →
      ∃ (m : ℕ) (V : Fin m → Set Y),
        (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧ (⋃ j, V j = univ) ∧
        ∀ x : Y, {j : Fin m | x ∈ V j}.ncard ≤ n + 1 := by
  intro k U hUo hUcov
  obtain ⟨V, hVo, hVU, hVcov, hord⟩ := h k U hUo hUcov
  exact ⟨k, V, fun j ↦ ⟨hVo j, j, hVU j⟩, hVcov, hord⟩

omit [TopologicalSpace Y] in
/-- Order transfer: if every set of indices whose `A`-sets meet also has meeting `B`-sets
(equivalently, the nerve of `B` is contained in that of `A`), then the order of `B` is bounded
by that of `A`. -/
theorem order_le_of_nerve {k N : ℕ} {A B : Fin k → Set Y}
    (hAB : ∀ J : Finset (Fin k), (⋂ j ∈ J, A j) = ∅ → (⋂ j ∈ J, B j) = ∅)
    (hA : ∀ x, {i : Fin k | x ∈ A i}.ncard ≤ N) (x : Y) :
    {i : Fin k | x ∈ B i}.ncard ≤ N := by
  classical
  let J : Finset (Fin k) := Finset.univ.filter fun i ↦ x ∈ B i
  have hne : (⋂ j ∈ J, A j).Nonempty := by
    by_contra hempty
    have h0 := hAB J (not_nonempty_iff_eq_empty.1 hempty)
    have hx : x ∈ ⋂ j ∈ J, B j := mem_iInter₂.2 fun j hj ↦ (Finset.mem_filter.1 hj).2
    rw [h0] at hx
    exact hx
  obtain ⟨y, hy⟩ := hne
  have hsub : {i : Fin k | x ∈ B i} ⊆ {i : Fin k | y ∈ A i} := by
    intro i hi
    exact mem_iInter₂.1 hy i (Finset.mem_filter.2 ⟨Finset.mem_univ _, hi⟩)
  exact (ncard_le_ncard hsub (toFinite _)).trans (hA y)

/-- Nerve-preserving swelling, inductive form: the sets indexed by `D` can be enlarged to
closed neighbourhoods, inside the given open sets, without creating new intersections. -/
theorem exists_swelling_aux [NormalSpace Y] {k : ℕ} (H U : Fin k → Set Y)
    (hH : ∀ i, IsClosed (H i)) (hU : ∀ i, IsOpen (U i)) (hHU : ∀ i, H i ⊆ U i)
    (D : Finset (Fin k)) :
    ∃ E : Fin k → Set Y, (∀ i, IsClosed (E i)) ∧ (∀ i, H i ⊆ E i) ∧ (∀ i, E i ⊆ U i) ∧
      (∀ i ∈ D, H i ⊆ interior (E i)) ∧
      ∀ J : Finset (Fin k), (⋂ j ∈ J, H j) = ∅ → (⋂ j ∈ J, E j) = ∅ := by
  classical
  induction D using Finset.induction_on with
  | empty =>
    exact ⟨H, hH, fun _ ↦ Subset.rfl, hHU, fun _ h ↦ absurd h (Finset.notMem_empty _),
      fun _ h ↦ h⟩
  | insert a D haD ih =>
    obtain ⟨E, hEc, hHE, hEU, hEint, hEn⟩ := ih
    let A : Set Y := ⋃ (J : Finset (Fin k)) (_ : a ∈ J ∧ (⋂ j ∈ J, H j) = ∅),
      ⋂ j ∈ J.erase a, E j
    have hAc : IsClosed A :=
      isClosed_iUnion_of_finite fun J ↦ isClosed_iUnion_of_finite fun _ ↦
        isClosed_biInter fun j _ ↦ hEc j
    have hHA : H a ⊆ (U a ∩ Aᶜ) := by
      intro y hy
      refine ⟨hHU a hy, fun hyA ↦ ?_⟩
      obtain ⟨J, ⟨haJ, hJ⟩, hyJ⟩ := mem_iUnion₂.1 hyA
      have hyE : y ∈ ⋂ j ∈ J, E j := by
        refine mem_iInter₂.2 fun j hj ↦ ?_
        by_cases hja : j = a
        · exact hja ▸ hHE a hy
        · exact mem_iInter₂.1 hyJ j (Finset.mem_erase.2 ⟨hja, hj⟩)
      rw [hEn J hJ] at hyE
      exact hyE
    obtain ⟨G, hGo, hHG, hGcl⟩ :=
      normal_exists_closure_subset (hH a) ((hU a).inter hAc.isOpen_compl) hHA
    refine ⟨Function.update E a (closure G), fun i ↦ ?_, fun i ↦ ?_, fun i ↦ ?_, ?_, ?_⟩
    · by_cases hi : i = a
      · subst hi; simp
      · simp [hi, hEc i]
    · by_cases hi : i = a
      · subst hi; simpa using hHG.trans subset_closure
      · simp [hi, hHE i]
    · by_cases hi : i = a
      · subst hi; simpa using hGcl.trans inter_subset_left
      · simp [hi, hEU i]
    · intro i hi
      by_cases hia : i = a
      · subst hia
        simp only [Function.update_self]
        exact hHG.trans (hGo.subset_interior_iff.2 subset_closure)
      · simp only [Function.update_of_ne hia]
        exact hEint i ((Finset.mem_insert.1 hi).resolve_left hia)
    · intro J hJ
      by_cases haJ : a ∈ J
      · refine eq_empty_of_forall_notMem fun y hy ↦ ?_
        have hya : y ∈ closure G := by
          simpa using mem_iInter₂.1 hy a haJ
        have hyA : y ∈ A := by
          refine mem_iUnion₂.2 ⟨J, ⟨haJ, hJ⟩, mem_iInter₂.2 fun j hj ↦ ?_⟩
          have hja := (Finset.mem_erase.1 hj).1
          simpa [Function.update_of_ne hja] using mem_iInter₂.1 hy j (Finset.mem_erase.1 hj).2
        exact (hGcl hya).2 hyA
      · have heq : (⋂ j ∈ J, Function.update E a (closure G) j) = ⋂ j ∈ J, E j := by
          refine iInter₂_congr fun j hj ↦ ?_
          have hja : j ≠ a := fun h ↦ haJ (h ▸ hj)
          simp [Function.update_of_ne hja]
        rw [heq]
        exact hEn J hJ

/-- Nerve-preserving open swelling of finitely many closed sets in a normal space. -/
theorem exists_open_swelling [NormalSpace Y] {k : ℕ} (H U : Fin k → Set Y)
    (hH : ∀ i, IsClosed (H i)) (hU : ∀ i, IsOpen (U i)) (hHU : ∀ i, H i ⊆ U i) :
    ∃ G : Fin k → Set Y, (∀ i, IsOpen (G i)) ∧ (∀ i, H i ⊆ G i) ∧
      (∀ i, closure (G i) ⊆ U i) ∧
      ∀ J : Finset (Fin k), (⋂ j ∈ J, H j) = ∅ → (⋂ j ∈ J, closure (G j)) = ∅ := by
  obtain ⟨E, hEc, -, hEU, hEint, hEn⟩ := exists_swelling_aux H U hH hU hHU Finset.univ
  have hcl : ∀ i, closure (interior (E i)) ⊆ E i := fun i ↦
    (closure_mono interior_subset).trans (hEc i).closure_subset
  refine ⟨fun i ↦ interior (E i), fun _ ↦ isOpen_interior,
    fun i ↦ hEint i (Finset.mem_univ i), fun i ↦ (hcl i).trans (hEU i), fun J hJ ↦ ?_⟩
  exact eq_empty_of_subset (iInter₂_mono fun j _ ↦ hcl j) (hEn J hJ)

/-- Order-preserving open swelling of finitely many closed sets in a normal space. -/
theorem exists_open_swelling_order [NormalSpace Y] {k N : ℕ} (H U : Fin k → Set Y)
    (hH : ∀ i, IsClosed (H i)) (hU : ∀ i, IsOpen (U i)) (hHU : ∀ i, H i ⊆ U i)
    (hord : ∀ x, {i : Fin k | x ∈ H i}.ncard ≤ N) :
    ∃ G : Fin k → Set Y, (∀ i, IsOpen (G i)) ∧ (∀ i, H i ⊆ G i) ∧
      (∀ i, closure (G i) ⊆ U i) ∧ ∀ x, {i : Fin k | x ∈ closure (G i)}.ncard ≤ N := by
  obtain ⟨G, hGo, hHG, hGU, hn⟩ := exists_open_swelling H U hH hU hHU
  exact ⟨G, hGo, hHG, hGU, order_le_of_nerve hn hord⟩

/-- Relative closed shrinking: in a normal space of covering dimension at most `n`, a finite
open cover of a closed set `R` has a closed refinement inside `R`, with the same index set,
of order at most `n + 1`. -/
theorem exists_closed_shrink_rel [NormalSpace Y] {n : ℕ}
    (hdim : TopologyByExample.CoveringDimLe Y n)
    {R : Set Y} (hR : IsClosed R) {k : ℕ} (W : Fin k → Set Y) (hW : ∀ i, IsOpen (W i))
    (hRW : R ⊆ ⋃ i, W i) :
    ∃ S : Fin k → Set Y, (∀ i, IsClosed (S i)) ∧ (∀ i, S i ⊆ R ∩ W i) ∧ R ⊆ (⋃ i, S i) ∧
      ∀ x, {i : Fin k | x ∈ S i}.ncard ≤ n + 1 := by
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · refine ⟨fun _ ↦ ∅, fun _ ↦ isClosed_empty, fun _ ↦ empty_subset _, ?_, fun x ↦ by simp⟩
    intro x hx
    simpa using hRW hx
  · have hcov : (⋃ i, (W i ∪ Rᶜ)) = univ := by
      refine eq_univ_of_forall fun x ↦ ?_
      by_cases hx : x ∈ R
      · obtain ⟨i, hi⟩ := mem_iUnion.1 (hRW hx)
        exact mem_iUnion.2 ⟨i, Or.inl hi⟩
      · exact mem_iUnion.2 ⟨⟨0, hk⟩, Or.inr hx⟩
    obtain ⟨V, hVo, hVW, hVcov, hord⟩ :=
      hdim k (fun i ↦ W i ∪ Rᶜ) (fun i ↦ (hW i).union hR.isOpen_compl) hcov
    obtain ⟨v, hvcov, hvc, hvV⟩ :=
      exists_iUnion_eq_closed_subset hVo (fun x ↦ toFinite _) hVcov
    refine ⟨fun i ↦ v i ∩ R, fun i ↦ (hvc i).inter hR, fun i ↦ ?_, ?_, fun x ↦ ?_⟩
    · intro x hx
      refine ⟨hx.2, ?_⟩
      rcases hVW i (hvV i hx.1) with h | h
      · exact h
      · exact absurd hx.2 h
    · intro x hx
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hvcov ▸ mem_univ x)
      exact mem_iUnion.2 ⟨i, hi, hx⟩
    · refine (ncard_le_ncard ?_ (toFinite _)).trans (hord x)
      intro i hi
      exact hvV i hi.1

/-- The extension lemma. In a normal space of covering dimension at most `n`, let `T ⊆ R` be
closed, `U` a finite open cover of `R`, and `H i ⊆ T ∩ U i` closed sets of order at most
`n + 1` covering `T`. Then there are closed sets `F i ⊆ R ∩ U i` covering `R`, of order at
most `n + 1`, such that at each point of `T` the family `H i ∪ F i` has order at most
`n + 1`. -/
theorem exists_closed_extension [NormalSpace Y] {n : ℕ}
    (hdim : TopologyByExample.CoveringDimLe Y n)
    {R T : Set Y} (hR : IsClosed R) (hT : IsClosed T) (hTR : T ⊆ R) {k : ℕ}
    (U H : Fin k → Set Y) (hU : ∀ i, IsOpen (U i)) (hRU : R ⊆ ⋃ i, U i)
    (hH : ∀ i, IsClosed (H i)) (hHT : ∀ i, H i ⊆ T) (hHU : ∀ i, H i ⊆ U i)
    (hTH : T ⊆ ⋃ i, H i) (hHord : ∀ x, {i : Fin k | x ∈ H i}.ncard ≤ n + 1) :
    ∃ F : Fin k → Set Y, (∀ i, IsClosed (F i)) ∧ (∀ i, F i ⊆ R ∩ U i) ∧ R ⊆ (⋃ i, F i) ∧
      (∀ x, {i : Fin k | x ∈ F i}.ncard ≤ n + 1) ∧
      ∀ x ∈ T, {i : Fin k | x ∈ H i ∨ x ∈ F i}.ncard ≤ n + 1 := by
  obtain ⟨G, hGo, hHG, hGU, hGord⟩ := exists_open_swelling_order H U hH hU hHU hHord
  have hW : ∀ i, IsOpen ((U i ∩ Tᶜ) ∪ G i) := fun i ↦
    ((hU i).inter hT.isOpen_compl).union (hGo i)
  have hRW : R ⊆ ⋃ i, ((U i ∩ Tᶜ) ∪ G i) := by
    intro x hx
    by_cases hxT : x ∈ T
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hTH hxT)
      exact mem_iUnion.2 ⟨i, Or.inr (hHG i hi)⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hRU hx)
      exact mem_iUnion.2 ⟨i, Or.inl ⟨hi, hxT⟩⟩
  obtain ⟨S, hSc, hSRW, hScov, hSord⟩ := exists_closed_shrink_rel hdim hR _ hW hRW
  have hT_sub : ∀ x ∈ T, {i : Fin k | x ∈ H i ∨ x ∈ S i ∪ H i} ⊆
      {i : Fin k | x ∈ closure (G i)} := by
    intro x hxT i hi
    have hG : x ∈ G i := by
      rcases hi with h | h | h
      · exact hHG i h
      · rcases (hSRW i h).2 with h' | h'
        · exact absurd hxT h'.2
        · exact h'
      · exact hHG i h
    exact subset_closure hG
  refine ⟨fun i ↦ S i ∪ H i, fun i ↦ (hSc i).union (hH i), fun i ↦ ?_, ?_, fun x ↦ ?_,
    fun x hx ↦ (ncard_le_ncard (hT_sub x hx) (toFinite _)).trans (hGord x)⟩
  · refine union_subset (fun x hx ↦ ⟨(hSRW i hx).1, ?_⟩) fun x hx ↦ ⟨hTR (hHT i hx), hHU i hx⟩
    rcases (hSRW i hx).2 with h | h
    · exact h.1
    · exact hGU i (subset_closure h)
  · exact hScov.trans (iUnion_mono fun i ↦ subset_union_left)
  · by_cases hxT : x ∈ T
    · refine (ncard_le_ncard ?_ (toFinite _)).trans (hGord x)
      exact fun i hi ↦ hT_sub x hxT (Or.inr hi)
    · refine (ncard_le_ncard ?_ (toFinite _)).trans (hSord x)
      intro i hi
      rcases hi with h | h
      · exact h
      · exact absurd (hHT i h) hxT

end Tools

end TopologyByExample.CoveringDimensionNormal
