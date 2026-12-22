/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SparseTwin002
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Tightness of arbitrary products from their finite subproducts

We give a general finite-coordinate reduction, extending the countable power
argument for the real cofinite fan to arbitrary families of spaces. For products
of labelled factors, finite subproducts can then be read as multiplicity vectors.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Topology
open TopologyByExample.Cardinals

namespace TopologyByExample.MixedPowers

variable {J : Type} (X : J → Type) [∀ j, TopologicalSpace (X j)]

/-- It suffices to bound the number of coordinates and the tightness of each
finite subproduct. No separation assumptions are needed. -/
theorem product_le {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) (hj : #J ≤ κ)
    (ht : ∀ F : Finset J, tightness ((j : F) → X j) ≤ κ) : tightness ((j : J) → X j) ≤ κ := by
  classical
  have hf : #(Finset J) ≤ κ := by
    cases finite_or_infinite J
    · exact mk_le_aleph0.trans hk
    · exact (mk_finset_of_infinite _).trans_le hj
  let p (F : Finset J) (z : (j : J) → X j) (j : F) := z j
  have hp (F : Finset J) : Continuous (p F) := continuous_pi fun j ↦ continuous_apply j.val
  rw [tightness_le_iff hk]
  intro A x hx
  have he (F : Finset J) : ∃ B ⊆ A, #B ≤ κ ∧ p F x ∈ closure (p F '' B) := by
    have hcl := image_closure_subset_closure_image (hp F) (mem_image_of_mem (p F) hx)
    obtain ⟨D, hd, hb, hc⟩ := (tightness_le_iff hk).mp (ht F) _ _ hcl
    choose f hf hf' using fun d : D ↦ show ∃ u ∈ A, p F u = d.val from hd d.property
    refine ⟨range f, range_subset_iff.mpr hf, mk_range_le.trans hb, closure_mono ?_ hc⟩
    exact fun d h ↦ ⟨_, mem_range_self (⟨d, h⟩ : D), hf' ⟨d, h⟩⟩
  choose B hb hb' hc using he
  refine ⟨⋃ F, B F, iUnion_subset hb, (mk_iUnion_le _).trans
    ((mul_le_mul' hf (ciSup_le' hb')).trans_eq (mul_eq_self hk)), ?_⟩
  rw [mem_closure_iff]
  intro W hw hx'
  obtain ⟨F, U, hu, hs⟩ := isOpen_pi_iff.mp hw x hx'
  have ho := isOpen_set_pi (s := fun j : F ↦ U j) finite_univ (fun j _ ↦ (hu _ j.property).1)
  obtain ⟨_, hV, y, hy, rfl⟩ := mem_closure_iff.mp (hc F) _ ho (fun j _ ↦ (hu _ j.property).2)
  exact ⟨y, hs (fun j h ↦ hV ⟨j, h⟩ (mem_univ _)), mem_iUnion.mpr ⟨F, hy⟩⟩

/-- Insertion of basepoints embeds each finite subproduct. -/
theorem finite_product_le [∀ j, Nonempty (X j)] (F : Finset J) :
    tightness ((j : F) → X j) ≤ tightness ((j : J) → X j) := by
  classical
  let e (x : (j : F) → X j) (j : J) :=
    if h : j ∈ F then x ⟨j, h⟩ else Classical.arbitrary (X j)
  let p (x : (j : J) → X j) (j : F) := x j
  have hp : Continuous p := continuous_pi fun j ↦ continuous_apply j.val
  apply tightness_le_of_isEmbedding (f := e)
  apply IsEmbedding.of_leftInverse (f := p) (g := e)
    (fun x ↦ funext fun j ↦ dite_eq_left j.property) hp
  refine continuous_pi fun j ↦ ?_
  by_cases h : j ∈ F
  · simp only [e, dite_eq_left h]
    exact continuous_apply _
  · simp only [e, dite_eq_right h]
    exact continuous_const

/-- To approach the everywhere nondefault point by finite modifications of a
basepoint, the supports of the modifications must cover every coordinate. -/
theorem index_le [∀ j, Nontrivial (X j)] [∀ j, T1Space (X j)] :
    #J ≤ tightness ((j : J) → X j) := by
  classical
  choose a b hab using fun j ↦ exists_pair_ne (X j)
  let S (x : (j : J) → X j) := {j | x j ≠ a j}
  let D := {x | (S x).Finite}
  have hm : b ∈ closure D := by
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp ho b hu
    refine ⟨fun j ↦ if j ∈ F then b j else a j, hs ?_, F.finite_toSet.subset ?_⟩
    · intro j hj
      simp only [ite_eq_left (show j ∈ F from hj)]
      exact (hv j hj).2
    · intro j hj
      by_contra h
      exact hj (ite_eq_right (show j ∉ F from h))
  have hk := aleph0_le_tightness ((j : J) → X j)
  obtain ⟨B, hB, hb, hx⟩ := (tightness_le_iff hk).mp le_rfl _ _ hm
  have he : (⋃ x : B, S x.val) = Set.univ := by
    refine eq_univ_of_forall fun j ↦ ?_
    obtain ⟨x, h, hx⟩ := mem_closure_iff.mp hx _ (isClosed_singleton.isOpen_compl.preimage
      (continuous_apply j)) (hab j).symm
    exact mem_iUnion.mpr ⟨⟨x, hx⟩, h⟩
  have hs (x : B) : #(S x.val) ≤ tightness ((j : J) → X j) :=
    (le_aleph0_iff_set_countable.mpr (hB x.property).countable).trans hk
  exact mk_univ.symm.trans_le <| he ▸ ((mk_iUnion_le (fun x : B ↦ S x.val)).trans
    ((mul_le_mul' hb (ciSup_le' hs)).trans_eq (mul_eq_self hk)))

/-- Tightness of an arbitrary product of nontrivial T₁ spaces. -/
theorem product_eq [∀ j, Nontrivial (X j)] [∀ j, T1Space (X j)] :
    tightness ((j : J) → X j) =
      max (#J) (⨆ F : Finset J, tightness ((j : F) → X j)) := by
  have h (F : Finset J) :
      tightness ((j : F) → X j) ≤ ⨆ F : Finset J, tightness ((j : F) → X j) :=
    le_ciSup bddAbove_of_small F
  exact le_antisymm (product_le X (((aleph0_le_tightness _).trans (h ∅)).trans
    (le_max_right _ _)) (le_max_left _ _) (fun F ↦ (h F).trans (le_max_right _ _)))
    (max_le (index_le X) (ciSup_le' (finite_product_le X)))

variable {I : Type}

/-- The multiplicity of each label in a finite family. -/
def multiplicities (f : J → I) (i : I) : ℕ := Nat.card {j // f j = i}

/-- A finite nonempty family has a nonzero multiplicity vector. -/
theorem multiplicities_ne_zero [Finite J] [Nonempty J] (f : J → I) : multiplicities f ≠ 0 := by
  let j := Classical.arbitrary J
  have : Nonempty {k // f k = f j} := ⟨⟨j, rfl⟩⟩
  exact fun h ↦ (Nat.card_pos (α := {k // f k = f j})).ne' (congrFun h (f j))

/-- Grouping the factors by label and numbering each finite fibre. -/
def regroup [Finite J] (Y : I → Type) [∀ i, TopologicalSpace (Y i)] (f : J → I) :
    ((i : I) → Fin (multiplicities f i) → Y i) ≃ₜ ((j : J) → Y (f j)) :=
  let A (i : I) := {j // f j = i}
  let number : ((i : I) → Fin (multiplicities f i) → Y i) ≃ₜ ((i : I) → A i → Y i) :=
    Homeomorph.piCongrRight fun i ↦
      (Homeomorph.piCongrLeft (Y := fun _ ↦ Y i) (Finite.equivFin (A i))).symm
  let flat : ((i : I) → A i → Y i) ≃ₜ ((x : Σ i, A i) → Y x.1) :=
    { toFun := fun z x ↦ z x.1 x.2
      invFun := fun z i j ↦ z ⟨i, j⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := continuous_pi fun x ↦
        (continuous_apply x.2).comp (continuous_apply x.1)
      continuous_invFun := continuous_pi fun i ↦ continuous_pi fun j ↦
        continuous_apply (⟨i, j⟩ : Σ i, A i) }
  let cast : ((x : Σ i, A i) → Y x.1) ≃ₜ ((x : Σ i, A i) → Y (f x.2.val)) :=
    Homeomorph.piCongrRight fun x ↦ by rw [x.2.property]; exact Homeomorph.refl _
  number.trans (flat.trans (cast.trans (Homeomorph.piCongrLeft
    (Y := fun j ↦ Y (f j)) (Equiv.sigmaFiberEquiv f))))


/-- A labelled family contains a nonempty finite subfamily whose multiplicities
belong to the prescribed set. -/
def Hits (U : Set (I → ℕ)) (f : J → I) : Prop :=
  ∃ F : Finset J, Nonempty ↥F ∧ multiplicities (fun j : F ↦ f j) ∈ U

open Classical in
/-- Two prescribed values on nonempty finite products determine the tightness
of every nonempty product, with no bound on the number of coordinates. -/
theorem product_threshold [Nonempty J] (Y : I → Type) [∀ i, TopologicalSpace (Y i)]
    [∀ i, Nontrivial (Y i)] [∀ i, T1Space (Y i)] (U : Set (I → ℕ))
    {μ ν : Cardinal.{0}} (hm : ℵ₀ ≤ μ) (hn : μ ≤ ν)
    (ht : ∀ a : I → ℕ, a ≠ 0 →
      tightness ((i : I) → Fin (a i) → Y i) = if a ∈ U then ν else μ) (f : J → I) :
    tightness ((j : J) → Y (f j)) = max (#J) (if Hits U f then ν else μ) := by
  have lower (P : Prop) : μ ≤ (if P then ν else μ) := by
    split
    · exact hn
    · exact le_rfl
  let t (F : Finset J) := tightness ((j : F) → Y (f j))
  have he (F : Finset J) [Nonempty ↥F] :
      t F = if multiplicities (fun j : F ↦ f j) ∈ U then ν else μ :=
    (tightness_homeomorph (regroup Y (fun j : F ↦ f j))).symm.trans
      (ht _ (multiplicities_ne_zero _))
  rw [product_eq (fun j ↦ Y (f j))]
  congr 1
  change (⨆ F, t F) = _
  apply le_antisymm
  · refine ciSup_le' fun F ↦ ?_
    by_cases h : Nonempty ↥F
    · rw [he F]
      by_cases ha : multiplicities (fun j : F ↦ f j) ∈ U
      · rw [ite_eq_left ha, ite_eq_left (show Hits U f from ⟨F, h, ha⟩)]
      · rw [ite_eq_right ha]
        exact lower _
    · have : IsEmpty ↥F := not_nonempty_iff.mp h
      exact (tightness_le_card ((j : F) → Y (f j))).trans
        ((max_le hm (mk_le_aleph0.trans hm)).trans (lower _))
  · by_cases h : Hits U f
    · rw [ite_eq_left h]
      obtain ⟨F, hf, hu⟩ := h
      exact ((he F).trans (ite_eq_left hu)).symm.trans_le (le_ciSup bddAbove_of_small F)
    · rw [ite_eq_right h]
      let j := Classical.arbitrary J
      let F : Finset J := {j}
      have : Nonempty ↥F := ⟨⟨j, Finset.mem_singleton_self _⟩⟩
      exact ((lower _).trans_eq (he F).symm).trans (le_ciSup bddAbove_of_small F)

end TopologyByExample.MixedPowers
