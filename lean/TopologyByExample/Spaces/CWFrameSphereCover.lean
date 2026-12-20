/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameSphere
import TopologyByExample.Spaces.CWManifoldBase

/-!
# A cover by four consecutive spheres

Each pair of consecutive bottom points together with the upper four points
gives an open copy of the six-point sphere. Each new sphere meets the union
of its predecessors in a principal upper set. Van Kampen and Mayer–Vietoris
therefore give simple connectivity and generation of positive homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.CWFrame

open Set CategoryTheory FinitePoset FinitePoset.DoubleCylinder

/-- Read a bottom point as zero up to index i and one after that index. -/
@[expose] public def threshold (i : Fin 4) (x : Y) : S :=
  ⟨if x.val ≤ i.val then 0 else if x.val < 5 then 1 else x.val - 3, by
    have hx : x.val < 9 := x.lt
    change _ < 6
    split_ifs <;> omega⟩

/-- The projection which retains the change of colour at the indicated edge. -/
@[expose] public def cut (i : Fin 4) : Y →o S where
  toFun := threshold i
  monotone' x y := (show ∀ i : Fin 4, ∀ x y : Y, x ≤ y →
    threshold i x ≤ threshold i y by decide +kernel) i x y

/-- Cutting at the edge just inserted restores the sphere. -/
public theorem cut_edge (i : Fin 4) (x : S) : cut i (edge i.castSucc x) = x :=
  (show ∀ i : Fin 4, ∀ x : S, cut i (edge i.castSucc x) = x by decide +kernel) i x

private def part (i : Fin 4) : Set Y :=
  {x | x.val = i.val ∨ x.val = i.val + 1 ∨ 5 ≤ x.val}

private instance (i : Fin 4) : DecidablePred (· ∈ part i) :=
  fun x ↦ inferInstanceAs (Decidable (x.val = i.val ∨ x.val = i.val + 1 ∨ 5 ≤ x.val))

private def chart (i : Fin 4) : S ≃ₜ part i where
  toFun x := ⟨edge i.castSucc x, (show ∀ i : Fin 4, ∀ x : S, edge i.castSucc x ∈ part i by
    decide +kernel) i x⟩
  invFun y := cut i y.val
  left_inv := cut_edge i
  right_inv y := Subtype.ext <| (show ∀ i : Fin 4, ∀ y : Y, y ∈ part i →
    edge i.castSucc (cut i y) = y by decide +kernel) i y.val y.property
  continuous_toFun := (continuousMap (edge i.castSucc)).continuous.subtype_mk _
  continuous_invFun := (continuousMap (cut i)).continuous.comp continuous_subtypeVal

private structure Patch (U : Set Y) : Prop where
  opened : IsOpen U
  simple : SimplyConnectedSpace U
  generated (R : Type) [CommRing R] (n : ℕ) (hn : 1 ≤ n) (x : SingularHomology R U n) :
    ∃ c : Fin 4 → SingularHomology R S n,
      ∑ i, singularHomologyMap R (continuousMap (edge i.castSucc)) n (c i) =
        singularHomologyMap R (mvInclUToX U) n x

private theorem patch_part (i : Fin 4) : Patch (part i) := by
  refine ⟨Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr ?_,
    (chart i).toHomotopyEquiv.simplyConnectedSpace_iff.mp simpleS, ?_⟩
  · intro x y
    exact (show ∀ i : Fin 4, ∀ x y : Y, x ≤ y → x ∈ part i → y ∈ part i by decide +kernel) i x y
  intro R _ n _ x
  obtain ⟨z, rfl⟩ :=
    (homotopyEquivSingularHomologyEquiv R (chart i).toHomotopyEquiv n).surjective x
  refine ⟨Pi.single i z, ?_⟩
  rw [Finset.sum_eq_single i]
  · rw [Pi.single_eq_same]
    change singularHomologyMap R ((mvInclUToX (part i)).comp (chart i).toContinuousMap) n z = _
    rw [singularHomologyMap_comp]
    rfl
  · intro j _ hji
    rw [Pi.single_eq_of_ne hji, map_zero]
  · simp

private def nested {U W : Set Y} (h : U ⊆ W) :
    (Subtype.val ⁻¹' U : Set W) ≃ₜ U where
  toFun x := ⟨x.val.val, x.property⟩
  invFun x := ⟨⟨x.val, h x.property⟩, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

private theorem Patch.union {U V : Set Y} (hu : Patch U) (hv : Patch V)
    (hi : ContractibleSpace (U ∩ V : Set Y)) : Patch (U ∪ V) := by
  let W := U ∪ V
  let A : Set W := Subtype.val ⁻¹' U
  let B : Set W := Subtype.val ⁻¹' V
  have ha : IsOpen A := hu.opened.preimage continuous_subtypeVal
  have hb : IsOpen B := hv.opened.preimage continuous_subtypeVal
  have hc : A ∪ B = univ := eq_univ_of_forall fun x ↦ x.property
  let a : A ≃ₜ U := nested subset_union_left
  let b : B ≃ₜ V := nested subset_union_right
  have := a.toHomotopyEquiv.simplyConnectedSpace_iff.mpr hu.simple
  have := b.toHomotopyEquiv.simplyConnectedSpace_iff.mpr hv.simple
  have : ContractibleSpace (A ∩ B : Set W) :=
    (nested (show U ∩ V ⊆ W from inter_subset_left.trans subset_union_left)).contractibleSpace
  refine ⟨hu.opened.union hv.opened, CWManifolds.simplyConnected_of_open_simplyConnected_cover
    ha hb hc, ?_⟩
  intro R _ n hn x
  have sur : Function.Surjective (mayerVietorisOut R A B n) := by
    match n with
    | 0 => omega
    | 1 => exact CWManifolds.mayerVietorisOut_one_surjective_of_pathConnected_inter R ha hb hc
    | k + 2 =>
      have : Subsingleton (SingularHomology R (A ∩ B : Set W) (k + 1)) :=
        contractible_singularHomology_subsingleton R (Nat.succ_pos k)
      exact fun y ↦ (mayerVietoris_exact_right R ha hb hc (k + 1) y).mp (Subsingleton.elim _ _)
  obtain ⟨⟨u, v⟩, rfl⟩ := sur x
  obtain ⟨c, hc'⟩ := hu.generated R n hn (singularHomologyMap R a.toContinuousMap n u)
  obtain ⟨d, hd⟩ := hv.generated R n hn (singularHomologyMap R b.toContinuousMap n v)
  refine ⟨c + d, ?_⟩
  simp only [Pi.add_apply, map_add, Finset.sum_add_distrib, hc', hd, mayerVietorisOut_apply]
  rw [← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply,
    ← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply]
  simp only [← singularHomologyMap_comp]
  rfl

private theorem patch_all : Patch univ := by
  have step₁ : part 0 ∩ part 1 = Ici (⟨1, by decide⟩ : Y) := by
    exact Set.ext (by decide +kernel)
  have step₂ : (part 0 ∪ part 1) ∩ part 2 = Ici (⟨2, by decide⟩ : Y) := by
    exact Set.ext (by decide +kernel)
  have step₃ : (part 0 ∪ part 1 ∪ part 2) ∩ part 3 = Ici (⟨3, by decide⟩ : Y) := by
    exact Set.ext (by decide +kernel)
  have cover : part 0 ∪ part 1 ∪ part 2 ∪ part 3 = univ :=
    eq_univ_of_forall (by decide +kernel)
  rw [← cover]
  refine Patch.union (Patch.union ((patch_part 0).union (patch_part 1) ?_) (patch_part 2) ?_)
    (patch_part 3) ?_
  · rw [step₁]
    exact contractibleSpace_Ici _
  · rw [step₂]
    exact contractibleSpace_Ici _
  · rw [step₃]
    exact contractibleSpace_Ici _

/-- The nine-point order is simply connected. -/
public theorem simpleY : SimplyConnectedSpace Y :=
  (Homeomorph.Set.univ Y).toHomotopyEquiv.simplyConnectedSpace_iff.mp patch_all.simple

variable (R : Type) [CommRing R]

/-- The four consecutive inclusions generate every positive-dimensional homology group. -/
public theorem generatedY (n : ℕ) (hn : 1 ≤ n) (x : SingularHomology R Y n) :
    ∃ c : Fin 4 → SingularHomology R S n,
      ∑ i, singularHomologyMap R (continuousMap (edge i.castSucc)) n (c i) = x := by
  obtain ⟨y, rfl⟩ :=
    (homotopyEquivSingularHomologyEquiv R (Homeomorph.Set.univ Y).toHomotopyEquiv n).surjective x
  exact patch_all.generated R n hn y

/-- All positive homology outside degree two vanishes. -/
public theorem vanishY (n : ℕ) (hn : 1 ≤ n) (hne : n ≠ 2) :
    Subsingleton (SingularHomology R Y n) := by
  have := vanishS R n hn hne
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨u, rfl⟩ := generatedY R n hn x
  obtain ⟨v, rfl⟩ := generatedY R n hn y
  rw [Subsingleton.elim u v]

end TopologyByExample.CWFrame
