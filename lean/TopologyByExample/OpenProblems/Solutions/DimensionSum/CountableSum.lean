/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.ShrinkingLemma

/-!
# The countable closed sum theorem for covering dimension

Given a finite open cover, successively shrink it while bounding its multiplicity on each
closed member of the countable cover. Intersect the nested closures at each index. This gives
a closed cover of the desired multiplicity, which normality expands to an open refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology
namespace TopologyByExample.OpenProblems.Solutions.DimensionSum

variable {X : Type} [TopologicalSpace X] [NormalSpace X]

private theorem shrinkAlong {k n : ℕ} (U : Fin k → Set X)
    (uo : ∀ i, IsOpen (U i)) (uc : ⋃ i, U i = univ)
    (K : Set X) (hK : IsClosed K) (dim : CoveringDimLe n K) :
    ∃ V : Fin k → Set X, (∀ i, IsOpen (V i)) ∧ (⋃ i, V i = univ) ∧
      (∀ i, closure (V i) ⊆ U i) ∧
      ∀ x ∈ K, {i | x ∈ closure (V i)}.ncard ≤ n + 1 := by
  classical
  obtain ⟨m, P, hp, pc, po⟩ := dim k (fun i ↦ Subtype.val ⁻¹' U i)
    (fun i ↦ (uo i).preimage continuous_subtypeVal)
    (by rw [← preimage_iUnion, uc, preimage_univ])
  choose a ha using fun j ↦ (hp j).2
  choose W wo hw using fun j ↦ isOpen_induced_iff.mp (hp j).1
  let B (i : Fin k) := U i ∩ (Kᶜ ∪ ⋃ (j : Fin m) (_ : a j = i), W j)
  have bo (i : Fin k) : IsOpen (B i) :=
    (uo i).inter (hK.isOpen_compl.union (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ wo j))
  have bc : ⋃ i, B i = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ K
    · obtain ⟨j, hj⟩ := mem_iUnion.mp (pc ▸ mem_univ (⟨x, hx⟩ : K))
      refine mem_iUnion.mpr ⟨a j, ha j hj, Or.inr (mem_iUnion₂.mpr ⟨j, rfl, ?_⟩)⟩
      exact (hw j ▸ hj : (⟨x, hx⟩ : K) ∈ Subtype.val ⁻¹' W j)
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (uc ▸ mem_univ x)
      exact mem_iUnion.mpr ⟨i, hi, Or.inl hx⟩
  obtain ⟨V, vc, vo, hV⟩ := exists_iUnion_eq_closure_subset bo (fun _ ↦ toFinite _) bc
  refine ⟨V, vo, vc, fun i ↦ (hV i).trans inter_subset_left, fun x hx ↦ ?_⟩
  refine (ncard_le_ncard (t := a '' {j | (⟨x, hx⟩ : K) ∈ P j}) ?_).trans
    ((ncard_image_le (f := a) (s := {j | (⟨x, hx⟩ : K) ∈ P j}) (toFinite _)).trans (po _))
  intro i hi
  obtain ho | h := (hV i hi).2
  · exact (ho hx).elim
  obtain ⟨j, hji, hj⟩ := mem_iUnion₂.mp h
  refine ⟨j, ?_, hji⟩
  change (⟨x, hx⟩ : K) ∈ P j
  rw [← hw j]
  exact hj

private theorem expand {k n : ℕ} (C U : Fin k → Set X)
    (cl : ∀ i, IsClosed (C i)) (sub : ∀ i, C i ⊆ U i) (uo : ∀ i, IsOpen (U i))
    (bound : ∀ x : X, {i | x ∈ C i}.ncard ≤ n + 1) :
    ∃ V : Fin k → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, C i ⊆ V i) ∧
      (∀ i, V i ⊆ U i) ∧ ∀ x : X, {i | x ∈ V i}.ncard ≤ n + 1 := by
  classical
  let Bad := {s : Finset (Fin k) // n + 1 < s.card}
  have covers (s : Bad) : ⋃ (i : s.val), (C i.val)ᶜ = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_contra hx
    have incl : (s.val : Set (Fin k)) ⊆ {i | x ∈ C i} := by
      intro i hi
      by_contra hn
      exact hx (mem_iUnion.mpr ⟨⟨i, hi⟩, hn⟩)
    have := (ncard_le_ncard incl).trans (bound x)
    exact s.prop.not_ge (by simpa using this)
  choose W wc wo ws using fun s : Bad ↦ exists_iUnion_eq_closure_subset
    (fun i : s.val ↦ (cl i.val).isOpen_compl) (fun _ ↦ toFinite _) (covers s)
  let V (i : Fin k) := U i ∩ ⋂ (s : Bad) (h : i ∈ s.val), (closure (W s ⟨i, h⟩))ᶜ
  refine ⟨V, fun i ↦ (uo i).inter (isOpen_iInter_of_finite fun s ↦
    isOpen_iInter_of_finite fun _ ↦ isClosed_closure.isOpen_compl), ?_,
    fun _ ↦ inter_subset_left, ?_⟩
  · exact fun i x hx ↦ ⟨sub i hx, mem_iInter₂.mpr fun s h hw ↦ ws s ⟨i, h⟩ hw hx⟩
  intro x
  by_contra! h
  let F : Set (Fin k) := {i | x ∈ V i}
  let s : Bad := ⟨F.toFinset, by simpa only [← ncard_eq_toFinset_card'] using h⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (wc s ▸ mem_univ x)
  have hF : x ∈ V i.val := F.mem_toFinset.mp i.prop
  exact mem_iInter₂.mp hF.2 s i.prop (subset_closure hi)

/-- A normal space covered by countably many closed sets of covering dimension at most
`n` has covering dimension at most `n`. -/
theorem coveringDimLe_of_closed_cover {n : ℕ} (K : ℕ → Set X)
    (closedK : ∀ i, IsClosed (K i)) (allK : ⋃ i, K i = univ)
    (dimK : ∀ i, CoveringDimLe n (K i)) : CoveringDimLe n X := by
  classical
  intro k U uo uc
  let Cover := {V : Fin k → Set X // (∀ i, IsOpen (V i)) ∧ ⋃ i, V i = univ}
  have step (j : ℕ) (V : Cover) : ∃ W : Cover, (∀ i, closure (W.val i) ⊆ V.val i) ∧
      ∀ x ∈ K j, {i | x ∈ closure (W.val i)}.ncard ≤ n + 1 := by
    obtain ⟨W, wo, wc, inc, ord⟩ := shrinkAlong V.val V.prop.1 V.prop.2 (K j) (closedK j) (dimK j)
    exact ⟨⟨W, wo, wc⟩, inc, ord⟩
  let seq : ℕ → Cover := Nat.rec ⟨U, uo, uc⟩ (fun j V ↦ (step j V).choose)
  have decr (j i) : closure ((seq (j + 1)).val i) ⊆ (seq j).val i :=
    (step j (seq j)).choose_spec.1 i
  have ord (j x) (hx : x ∈ K j) : {i | x ∈ closure ((seq (j + 1)).val i)}.ncard ≤ n + 1 :=
    (step j (seq j)).choose_spec.2 x hx
  let C (i : Fin k) := ⋂ j : ℕ, closure ((seq (j + 1)).val i)
  have incl (i) : C i ⊆ U i := (iInter_subset _ 0).trans (decr 0 i)
  have cc : ⋃ i, C i = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_contra miss
    have fail (i : Fin k) : ∃ j : ℕ, x ∉ closure ((seq (j + 1)).val i) := by
      by_contra! h
      exact miss (mem_iUnion.mpr ⟨i, mem_iInter.mpr h⟩)
    choose j hj using fail
    let N := Finset.univ.sup j
    obtain ⟨i, hi⟩ := mem_iUnion.mp ((seq (N + 1)).prop.2 ▸ mem_univ x)
    have mono : Antitone (fun l ↦ (seq l).val i) :=
      antitone_nat_of_succ_le fun l ↦ subset_closure.trans (decr l i)
    exact hj i (subset_closure (mono (Nat.succ_le_succ (Finset.le_sup (Finset.mem_univ i))) hi))
  have bound (x : X) : {i | x ∈ C i}.ncard ≤ n + 1 := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (allK ▸ mem_univ x)
    exact (ncard_le_ncard (s := {i | x ∈ C i})
      (t := {i | x ∈ closure ((seq (j + 1)).val i)})
      (fun i hi ↦ mem_iInter.mp hi j)).trans (ord j x hj)
  obtain ⟨V, vo, cv, vu, vb⟩ := expand C U (fun _ ↦ isClosed_iInter fun _ ↦ isClosed_closure)
    incl uo bound
  exact ⟨k, V, fun i ↦ ⟨vo i, i, vu i⟩, eq_univ_of_univ_subset (cc ▸ iUnion_mono cv), vb⟩

end TopologyByExample.OpenProblems.Solutions.DimensionSum
