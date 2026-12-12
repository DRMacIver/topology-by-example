/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# A dimension obstruction from a continuous image of a cube

We give a covering-dimension argument for the cube obstruction used by Banakh and
Zdomskyy in *Closed locally path-connected subspaces of finite-dimensional groups are
locally compact*, Dimension Lemma 2.1. If the images of opposite faces are disjoint,
a particular open cover of the target has no refinement of multiplicity smaller than
the number of its members. We construct the separating partitions one at a time and
apply Alexandroff’s essentiality theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0692

open Set

private abbrev Cube (d : ℕ) := Fin d → unitInterval

/-- Given the face restrictions, we can choose the first k partitions so that their
intersection lies in all the first k open sets and in at least one remaining open set. -/
private theorem partitions {d : ℕ} (A : Fin (d + 1) → Set (Cube d))
    (ho : ∀ i, IsOpen (A i)) (hv : ∀ x, ∃ i, x ∈ A i)
    (h₀ : ∀ (i : Fin d) (x : Cube d), x i = 0 → x ∉ A i.castSucc)
    (h₁ : ∀ (i : Fin d) (x : Cube d), x i = 1 → ∀ j, i.val < j.val → x ∉ A j)
    (k : ℕ) (hk : k ≤ d) :
    ∃ L : Fin d → Set (Cube d),
      (∀ i, i.val < k → IsPartitionBetween (L i) {x | x i = 0} {x | x i = 1}) ∧
      ∀ x, (∀ i, i.val < k → x ∈ L i) →
        (∀ j, j.val < k → x ∈ A j) ∧ ∃ j, k ≤ j.val ∧ x ∈ A j := by
  induction k with
  | zero =>
    refine ⟨fun _ ↦ ∅, fun _ h ↦ False.elim (Nat.not_lt_zero _ h), fun x _ ↦ ?_⟩
    obtain ⟨j, hj⟩ := hv x
    exact ⟨fun _ h ↦ False.elim (Nat.not_lt_zero _ h), j, Nat.zero_le _, hj⟩
  | succ k ih =>
    obtain ⟨L, hL, hs⟩ := ih (by omega)
    let i : Fin d := ⟨k, hk⟩
    let E := ⋂ j : {j : Fin d // j.val < k}, L j.val
    have he : IsClosed E := isClosed_iInter fun j ↦ (hL j.val j.property).1
    let B := ⋃ j : {j : Fin (d + 1) // k < j.val}, A j.val
    have hb : IsOpen B := isOpen_iUnion fun j ↦ ho j.val
    let D := {x : Cube d | x i = 0}
    let T := {x : Cube d | x i = 1}
    have hd : IsClosed D := isClosed_eq (continuous_apply _) continuous_const
    have ht : IsClosed T := isClosed_eq (continuous_apply _) continuous_const
    have hmem (x) (hx : x ∈ E) : x ∈ A i.castSucc ∨ x ∈ B := by
      obtain ⟨j, hj, hxj⟩ := (hs x fun j hj ↦ mem_iInter.mp hx ⟨j, hj⟩).2
      rcases hj.eq_or_lt with h | h
      · left
        have heq : j = i.castSucc := Fin.ext h.symm
        exact heq ▸ hxj
      · exact .inr (mem_iUnion.mpr ⟨⟨j, h⟩, hxj⟩)
    have hdis : Disjoint (D ∪ (E ∩ (A i.castSucc)ᶜ)) (T ∪ (E ∩ Bᶜ)) := by
      refine disjoint_left.mpr fun x hx hy ↦ ?_
      rcases hx with (hx | ⟨hxe, hxa⟩) <;> rcases hy with (hy | ⟨hye, hyb⟩)
      · exact zero_ne_one ((show x i = 0 from hx).symm.trans hy)
      · exact hyb ((hmem x hye).resolve_left (h₀ i x hx))
      · obtain ⟨j, hj⟩ := mem_iUnion.mp ((hmem x hxe).resolve_left hxa)
        exact h₁ i x hy j.val j.property hj
      · exact hyb ((hmem x hxe).resolve_left hxa)
    obtain ⟨U, V, hU, hV, hDU, hTV, hUV⟩ :=
      normal_separation (hd.union (he.inter (ho _).isClosed_compl))
        (ht.union (he.inter hb.isClosed_compl)) hdis
    let L' (j : Fin d) := if j.val = k then (U ∪ V)ᶜ else L j
    refine ⟨L', ?_, ?_⟩
    · intro j hj
      by_cases hjk : j.val = k
      · have hji : j = i := Fin.ext hjk
        subst j
        rw [show L' i = (U ∪ V)ᶜ by simp [L', i]]
        exact ⟨(hU.union hV).isClosed_compl, U, V, hU, hV, hUV, fun _ hx ↦ hDU (.inl hx),
          fun _ hx ↦ hTV (.inl hx), (compl_compl (U ∪ V)).symm⟩
      · simpa only [L', ite_eq_right hjk] using hL j (by omega)
    · intro x hx
      have hold (j : Fin d) (hj : j.val < k) : x ∈ L j := by
        simpa only [L', ite_eq_right hj.ne] using hx j (by omega)
      have hxe : x ∈ E := mem_iInter.mpr fun j ↦ hold j.val j.property
      have hm : x ∉ U ∪ V := by simpa [L', i] using hx i (Nat.lt_succ_self k)
      constructor
      · intro j hj
        by_cases hjk : j.val = k
        · have heq : j = i.castSucc := Fin.ext hjk
          rw [heq]
          by_contra hn
          exact hm (.inl (hDU (.inr ⟨hxe, hn⟩)))
        · exact (hs x hold).1 j (by omega)
      · have hxb : x ∈ B := by
          by_contra hn
          exact hm (.inr (hTV (.inr ⟨hxe, hn⟩)))
        obtain ⟨j, hj⟩ := mem_iUnion.mp hxb
        exact ⟨j.val, j.property, hj⟩

/-- A cover with these restrictions on the faces must have a common point. -/
private theorem meet {d : ℕ} (A : Fin (d + 1) → Set (Cube d))
    (ho : ∀ i, IsOpen (A i)) (hv : ∀ x, ∃ i, x ∈ A i)
    (h₀ : ∀ (i : Fin d) (x : Cube d), x i = 0 → x ∉ A i.castSucc)
    (h₁ : ∀ (i : Fin d) (x : Cube d), x i = 1 → ∀ j, i.val < j.val → x ∉ A j) :
    ∃ x, ∀ i, x ∈ A i := by
  obtain ⟨L, hL, hs⟩ := partitions A ho hv h₀ h₁ d le_rfl
  obtain ⟨x, hx⟩ :=
    PolishSpaces.cube_partition_nonempty_iInter d L (fun i ↦ hL i i.isLt)
  obtain ⟨hall, j, hj, hxj⟩ := hs x fun i _ ↦ mem_iInter.mp hx i
  refine ⟨x, fun i ↦ ?_⟩
  by_cases h : i.val < d
  · exact hall i h
  · rwa [show i = j by omega]

private theorem small_cover {G : Type} [TopologicalSpace G] {n : ℕ} (hG : CoveringDimLe n G)
    (U : Fin (n + 2) → Set G) (ho : ∀ i, IsOpen (U i)) (hcov : ⋃ i, U i = univ) :
    ∃ V : Fin (n + 2) → Set G, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧
      (∀ x, ∃ i, x ∈ V i) ∧ ∀ x, ¬∀ i, x ∈ V i := by
  classical
  obtain ⟨m, W, hw, hc, hord⟩ := hG (n + 2) U ho hcov
  choose k hk using fun j ↦ (hw j).2
  let V i := ⋃ j, ⋃ (_ : k j = i), W j
  refine ⟨V, fun _ ↦ isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ (hw j).1, ?_, ?_, ?_⟩
  · intro i x hx
    obtain ⟨j, h⟩ := mem_iUnion.mp hx
    obtain ⟨rfl, hj⟩ := mem_iUnion.mp h
    exact hk j hj
  · intro x
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ j, W j)
    exact ⟨k j, mem_iUnion.mpr ⟨j, mem_iUnion.mpr ⟨rfl, hj⟩⟩⟩
  · intro x h
    have he : (univ : Set (Fin (n + 2))) ⊆ k '' {j | x ∈ W j} := by
      intro i _
      obtain ⟨j, hj⟩ := mem_iUnion.mp (h i)
      obtain ⟨hi, hy⟩ := mem_iUnion.mp hj
      exact ⟨j, hy, hi⟩
    have hle := (ncard_le_ncard he).trans ((ncard_image_le).trans (hord x))
    simp at hle

/-- The image of a cube in a space of strictly lower covering dimension identifies
two points on opposite faces. -/
theorem no_cube {n : ℕ} {G : Type} [TopologicalSpace G] [T2Space G]
    (hG : CoveringDimLe n G) (F : (Fin (n + 1) → unitInterval) → G) (hf : Continuous F)
    (hsep : ∀ (i : Fin (n + 1)) (x y : Fin (n + 1) → unitInterval),
      x i = 0 → y i = 1 → F x ≠ F y) : False := by
  classical
  let d := n + 1
  let face (i : Fin d) (t : unitInterval) := F '' {x | x i = t}
  have hface (i t) : IsClosed (face i t) :=
    ((isClosed_eq (continuous_apply i) continuous_const).isCompact.image hf).isClosed
  have hdis (i) : Disjoint (face i 0) (face i 1) := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    exact hsep i x y hx hy he.symm
  let U (j : Fin (d + 1)) :=
    (⋂ i : {i : Fin d // i.val = j.val}, (face i.val 0)ᶜ) ∩
    (⋂ i : {i : Fin d // i.val < j.val}, (face i.val 1)ᶜ)
  have ho (j : Fin (d + 1)) : IsOpen (U j) :=
    (isOpen_iInter_of_finite fun i : {i : Fin d // i.val = j.val} ↦
      (hface i.val 0).isOpen_compl).inter
      (isOpen_iInter_of_finite fun i : {i : Fin d // i.val < j.val} ↦
        (hface i.val 1).isOpen_compl)
  have hcov : (⋃ j, U j) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    let S := Finset.univ.filter fun i : Fin d ↦ x ∈ face i 1
    by_cases hs : S.Nonempty
    · let j := S.min' hs
      have hx : x ∈ face j 1 := (Finset.mem_filter.mp (S.min'_mem hs)).2
      refine ⟨j.castSucc, mem_iInter.mpr fun i ↦ ?_, mem_iInter.mpr fun i ↦ ?_⟩
      · rw [show i.val = j from Fin.ext i.property]
        exact fun h ↦ disjoint_left.mp (hdis j) h hx
      · intro hi
        exact (not_le.mpr (show i.val < j from i.property))
          (S.min'_le i.val (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi⟩))
    · refine ⟨Fin.last d, mem_iInter.mpr fun i ↦ ?_, mem_iInter.mpr fun i ↦ ?_⟩
      · exact False.elim (i.val.isLt.ne i.property)
      · exact fun h ↦ hs ⟨i.val, Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩⟩
  obtain ⟨V, hVo, hVU, hVc, hV⟩ := small_cover hG U ho hcov
  have h₀ (i : Fin d) (x : Cube d) (hx : x i = 0) (h : F x ∈ V i.castSucc) : False :=
    mem_iInter.mp (hVU _ h).1 ⟨i, rfl⟩ ⟨x, hx, rfl⟩
  have h₁ (i : Fin d) (x : Cube d) (hx : x i = 1) (j : Fin (d + 1)) (hj : i.val < j.val)
      (h : F x ∈ V j) : False :=
    mem_iInter.mp (hVU _ h).2 ⟨i, hj⟩ ⟨x, hx, rfl⟩
  obtain ⟨x, hx⟩ := meet (fun j ↦ F ⁻¹' V j) (fun j ↦ (hVo j).preimage hf)
    (fun x ↦ hVc (F x)) h₀ h₁
  exact hV (F x) hx

end TopologyByExample.OpenProblems.Solutions.TbeOp0692
