/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin062
import TopologyByExample.Theorems.DowkerTransfers

/-!
# Closed discrete kernels on successive layers

A countable union of D-spaces is a D-space if every finite initial
union is closed. The next layer need not be closed on its own. At
each stage the uncovered part of this layer is closed in the ambient
space. The neighbourhoods used in that stage exclude every later
choice of centre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.VanDouwenDSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Choose a closed discrete kernel for the part of the assignment over a closed set. -/
private theorem cover_closed (N : X → Set X) (hn : ∀ x, x ∈ N x ∧ IsOpen (N x))
    {A : Set X} (ha : IsClosed A) (hd : VanDouwenDSpace A) :
    ∃ D ⊆ A, IsClosed D ∧ IsDiscrete D ∧ A ⊆ ⋃ x ∈ D, N x := by
  obtain ⟨S, hs, hi, he⟩ := hd (fun x ↦ Subtype.val ⁻¹' N x.val)
    (fun x ↦ ⟨(hn _).1, (hn _).2.preimage continuous_subtypeVal⟩)
  refine ⟨Subtype.val '' S, image_subset_iff.mpr (fun x _ ↦ x.property),
    ha.isClosedEmbedding_subtypeVal.isClosedMap S hs, hi.image .subtypeVal, ?_⟩
  intro x hx
  obtain ⟨y, hy, hy'⟩ := mem_iUnion₂.mp
    (show (⟨x, hx⟩ : A) ∈ ⋃ y ∈ S, Subtype.val ⁻¹' N y.val from he.symm.subset trivial)
  exact mem_iUnion₂.mpr ⟨y.val, mem_image_of_mem _ hy, hy'⟩

/-- A countable cover by D-spaces with closed finite initial unions suffices. -/
theorem of_layers (D : ℕ → Set X) (hd : ∀ n, VanDouwenDSpace (D n))
    (hc : ∀ n, IsClosed (⋃ i < n, D i)) (he : ⋃ n, D n = univ) : VanDouwenDSpace X := by
  intro N hn
  let F (n : ℕ) := ⋃ i < n, D i
  let U (A : Set X) := ⋃ x ∈ A, N x
  have hopen (A) : IsOpen (U A) := isOpen_biUnion fun x _ ↦ (hn x).2
  have hmono : Monotone U := fun _ _ h ↦ biUnion_mono h fun _ _ ↦ Subset.rfl
  have pick (n : ℕ) (A : Set X) :
      ∃ B, F n ⊆ U A → B ⊆ F (n + 1) \ U A ∧ IsClosed B ∧ IsDiscrete B ∧
        F (n + 1) \ U A ⊆ U B := by
    by_cases h : F n ⊆ U A
    · have hs : F (n + 1) \ U A ⊆ D n := by
        intro x hx
        have hi : x ∈ F n ∪ D n := by rw [← biUnion_lt_succ]; exact hx.1
        exact hi.resolve_left fun e ↦ hx.2 (h e)
      have hcl := (hc (n + 1)).sdiff (hopen A)
      obtain ⟨B, hb⟩ := cover_closed N hn hcl
        ((hd n).of_closedEmbedding (.inclusion hs (hcl.preimage continuous_subtypeVal)))
      exact ⟨B, fun _ ↦ hb⟩
    exact ⟨∅, fun e ↦ (h e).elim⟩
  choose B hb using pick
  let S : ℕ → Set X := Nat.rec ∅ fun n A ↦ A ∪ B n A
  have step (n) : S (n + 1) = S n ∪ B n (S n) := rfl
  have hm : Monotone S := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have hcov (n) : F n ⊆ U (S n) := by
    induction n with
    | zero => exact iUnion₂_subset fun _ h ↦ (Nat.not_lt_zero _ h).elim
    | succ n ih =>
      intro x hx
      by_cases h : x ∈ U (S n)
      · exact hmono (hm (Nat.le_succ n)) h
      rw [step]
      exact hmono subset_union_right ((hb n _ ih).2.2.2 ⟨hx, h⟩)
  have hcd (n) : IsClosed (S n) ∧ IsDiscrete (S n) := by
    induction n with
    | zero => exact ⟨isClosed_empty, subsingleton_empty.isDiscrete⟩
    | succ n ih =>
      obtain ⟨-, hcl, hd', -⟩ := hb n _ (hcov n)
      rw [step]
      exact ⟨ih.1.union hcl, ih.2.union hd' ih.1 hcl⟩
  let K := ⋃ n, S n
  have hall (x : X) : ∃ n, x ∈ U (S n) := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset (mem_univ x))
    exact ⟨n + 1, hcov (n + 1) (mem_iUnion₂.mpr ⟨n, Nat.lt_succ_self _, hn⟩)⟩
  have hlocal (n) : U (S n) ∩ K ⊆ S n := by
    rintro x ⟨hx, hx'⟩
    obtain ⟨m, hm'⟩ := mem_iUnion.mp hx'
    induction m with
    | zero => exact False.elim hm'
    | succ m ih =>
      by_cases h : m < n
      · exact hm h hm'
      rw [step] at hm'
      apply ih
      exact hm'.resolve_right fun e ↦
        ((hb m _ (hcov m)).1 e).2 (hmono (hm (le_of_not_gt h)) hx)
  have hker : IsClosed K ∧ IsDiscrete K := by
    refine isClosed_and_discrete_iff.mpr fun x ↦ ?_
    obtain ⟨n, hn⟩ := hall x
    have hne := isClosed_and_discrete_iff.mp (hcd n) x
    rw [Filter.disjoint_principal_right] at hne ⊢
    exact Filter.mem_of_superset
      (Filter.inter_mem (mem_nhdsWithin_of_mem_nhds ((hopen _).mem_nhds hn)) hne)
      fun _ h hk ↦ h.2 (hlocal n ⟨h.1, hk⟩)
  refine ⟨K, hker.1, hker.2, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := hall x
  exact hmono (subset_iUnion S n) hn

/-- Countably many closed D-subspaces covering a space suffice. -/
theorem of_closed_cover (D : ℕ → Set X) (hd : ∀ n, VanDouwenDSpace (D n))
    (hc : ∀ n, IsClosed (D n)) (he : ⋃ n, D n = univ) : VanDouwenDSpace X :=
  of_layers D hd (fun n ↦ (finite_Iio n).isClosed_biUnion (f := D) (fun i _ ↦ hc i)) he

/-- The product of a D-space and a countable T₁ space is a D-space. -/
theorem prod_countable (h : VanDouwenDSpace X) [Countable Y] [T1Space Y] :
    VanDouwenDSpace (X × Y) := by
  rcases isEmpty_or_nonempty Y with he | hy
  · intro N _
    exact ⟨∅, isClosed_empty, subsingleton_empty.isDiscrete,
      eq_univ_of_forall fun x ↦ isEmptyElim x.2⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat Y
  let D (n : ℕ) := {p : X × Y | p.2 = f n}
  refine of_closed_cover D (fun n ↦ ?_)
    (fun n ↦ (isClosed_singleton (x := f n)).preimage continuous_snd) (eq_univ_of_forall ?_)
  · let e : D n ≃ₜ X :=
      { toFun := fun p ↦ p.val.1
        invFun := fun x ↦ ⟨(x, f n), rfl⟩
        left_inv := fun p ↦ Subtype.ext (Prod.ext rfl p.property.symm)
        right_inv := fun _ ↦ rfl
        continuous_toFun := continuous_fst.comp continuous_subtypeVal
        continuous_invFun := (continuous_id.prodMk continuous_const).subtype_mk _ }
    exact h.of_closedEmbedding e.isClosedEmbedding
  intro x
  obtain ⟨n, hn⟩ := hf x.2
  exact mem_iUnion.mpr ⟨n, hn.symm⟩

end TopologyByExample.VanDouwenDSpace
