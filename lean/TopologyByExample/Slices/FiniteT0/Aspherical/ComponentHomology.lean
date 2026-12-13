/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.AsphericalAbelian

/-!
# Homology splits over finitely many clopen components

The binary disjoint-cover comparison iterates to arbitrary finite partitions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set

namespace TopologyByExample.FiniteT0

private def preimageSubtypeHomeomorph {X : Type*} [TopologicalSpace X] {U V : Set X}
    (h : U ⊆ V) : ((↑) ⁻¹' U : Set V) ≃ₜ U where
  toFun x := ⟨x.val.val, x.property⟩
  invFun x := ⟨⟨x.val, h x.property⟩, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

private theorem homology_induction_iUnion {ι X : Type*} [TopologicalSpace X]
    (R : Type) [CommRing R] (n : ℕ) (part : ι → Set X) (ho : ∀ i, IsOpen (part i))
    (hd : Pairwise (fun i j ↦ Disjoint (part i) (part j))) (t : Finset ι)
    (P : Set X → Prop)
    (hzero : P ∅)
    (hstep : ∀ {A B W : Set X}, P A → P B →
      Nonempty ((SingularHomology R A n × SingularHomology R B n) ≃ₗ[R]
        SingularHomology R W n) → P W)
    (hpart : ∀ i ∈ t, P (part i)) : P (⋃ i ∈ t, part i) := by
  classical
  induction t using Finset.induction_on with
  | empty => simpa using hzero
  | @insert i t hi ih =>
    let A : Set X := part i
    let B : Set X := ⋃ j ∈ t, part j
    let W : Set X := ⋃ j ∈ insert i t, part j
    have heq : W = A ∪ B := by simp [W, A, B, Finset.set_biUnion_insert]
    have ha : A ⊆ W := heq.symm ▸ subset_union_left
    have hb : B ⊆ W := heq.symm ▸ subset_union_right
    have hAB : Disjoint A B := Set.disjoint_left.mpr fun x hx hy ↦ by
      obtain ⟨j, hmem⟩ := mem_iUnion.mp hy
      obtain ⟨hj, hxj⟩ := mem_iUnion.mp hmem
      exact Set.disjoint_left.mp (hd (by rintro rfl; exact hi hj)) hx hxj
    let A' : Set W := (↑) ⁻¹' A
    let B' : Set W := (↑) ⁻¹' B
    have hA' : IsOpen A' := (ho i).preimage continuous_subtypeVal
    have hB' : IsOpen B' := (isOpen_biUnion fun j _ ↦ ho j).preimage continuous_subtypeVal
    have hW : A' ∪ B' = univ := eq_univ_of_forall fun x ↦ by
      change (x : X) ∈ A ∪ B
      rw [← heq]
      exact x.property
    let eA := Homeomorph.singularHomologyEquiv R (preimageSubtypeHomeomorph ha) n
    let eB := Homeomorph.singularHomologyEquiv R (preimageSubtypeHomeomorph hb) n
    exact hstep (hpart i (Finset.mem_insert_self i t))
      (ih fun j hj ↦ hpart j (Finset.mem_insert_of_mem hj))
      ⟨(eA.symm.prodCongr eB.symm).trans
        (singularHomologyOpenSplit R hA' hB' hW (hAB.preimage _) n)⟩

private theorem pathComponentFiber_partition {X : Type*} [TopologicalSpace X]
    [LocallyPathConnectedSpace X] [Fintype (ZerothHomotopy X)] :
    (∀ c : ZerothHomotopy X, IsOpen (pathComponentFiber c)) ∧
    Pairwise (fun i j : ZerothHomotopy X ↦ Disjoint (pathComponentFiber i) (pathComponentFiber j)) ∧
    (⋃ c ∈ (Finset.univ : Finset (ZerothHomotopy X)), pathComponentFiber c) = univ := by
  have ho (c : ZerothHomotopy X) : IsOpen (pathComponentFiber c) := by
    obtain ⟨x, rfl⟩ := ZerothHomotopy.mk_surjective c
    rw [pathComponentFiber_mk]
    exact (IsClopen.pathComponent x).isOpen
  have hd : Pairwise (fun i j : ZerothHomotopy X ↦
      Disjoint (pathComponentFiber i) (pathComponentFiber j)) := by
    intro i j hij
    exact (Set.disjoint_singleton.mpr hij).preimage _
  have hcover : (⋃ c ∈ (Finset.univ : Finset (ZerothHomotopy X)), pathComponentFiber c) =
      univ := eq_univ_of_forall fun x ↦ by
    exact mem_iUnion.mpr ⟨ZerothHomotopy.mk x, by simp [pathComponentFiber]⟩
  exact ⟨ho, hd, hcover⟩

/-- Positive-degree homology vanishes when it vanishes on each of finitely
many open path components. -/
theorem singularHomology_subsingleton_of_pathComponent {X : Type*}
    [TopologicalSpace X] [LocallyPathConnectedSpace X] [Finite X]
    (R : Type) [CommRing R] (n : ℕ)
    (h : ∀ x : X, Subsingleton (SingularHomology R (pathComponent x) n)) :
    Subsingleton (SingularHomology R X n) := by
  classical
  let : Finite (ZerothHomotopy X) := Finite.of_surjective _ ZerothHomotopy.mk_surjective
  let : Fintype (ZerothHomotopy X) := Fintype.ofFinite _
  obtain ⟨ho, hd, hcover⟩ := pathComponentFiber_partition (X := X)
  have huv := homology_induction_iUnion R n pathComponentFiber ho hd Finset.univ
    (fun S ↦ Subsingleton (SingularHomology R S n))
    (isEmpty_singularHomology_subsingleton R n)
    (fun hA hB ⟨e⟩ ↦ e.surjective.subsingleton)
    (fun c _ ↦ by
      obtain ⟨x, rfl⟩ := ZerothHomotopy.mk_surjective c
      rw [pathComponentFiber_mk]
      exact h x)
  rw [hcover] at huv
  exact (Homeomorph.singularHomologyEquiv R (Homeomorph.Set.univ X) n).surjective.subsingleton

/-- Homology is free when it is free on all of finitely many open path components. -/
theorem singularHomology_free_of_pathComponent {X : Type*}
    [TopologicalSpace X] [LocallyPathConnectedSpace X] [Finite X]
    (R : Type) [CommRing R] (n : ℕ)
    (h : ∀ x : X, Module.Free R (SingularHomology R (pathComponent x) n)) :
    Module.Free R (SingularHomology R X n) := by
  classical
  let : Finite (ZerothHomotopy X) := Finite.of_surjective _ ZerothHomotopy.mk_surjective
  let : Fintype (ZerothHomotopy X) := Fintype.ofFinite _
  obtain ⟨ho, hd, hcover⟩ := pathComponentFiber_partition (X := X)
  have hz : Module.Free R (SingularHomology R (∅ : Set X) n) := by
    have := isEmpty_singularHomology_subsingleton R (X := (∅ : Set X)) n
    exact Module.Free.of_subsingleton _ _
  have huv := homology_induction_iUnion R n pathComponentFiber ho hd Finset.univ
    (fun S ↦ Module.Free R (SingularHomology R S n)) hz
    (fun hA hB ⟨e⟩ ↦ Module.Free.of_equiv e)
    (fun c _ ↦ by
      obtain ⟨x, rfl⟩ := ZerothHomotopy.mk_surjective c
      rw [pathComponentFiber_mk]
      exact h x)
  rw [hcover] at huv
  exact Module.Free.of_equiv (Homeomorph.singularHomologyEquiv R (Homeomorph.Set.univ X) n)

end TopologyByExample.FiniteT0
