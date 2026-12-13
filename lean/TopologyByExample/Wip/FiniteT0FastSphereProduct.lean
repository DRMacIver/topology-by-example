/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Beat
public import TopologyByExample.Wip.FiniteT0FastCircleProduct
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Wip.FiniteT0FullPi1CertSphere

/-!
# Products with the six-point sphere

The equator is a four-point circle. Two applications of Mayer–Vietoris
give a splitting over any coefficient ring and any path-connected factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set

namespace TopologyByExample.FinitePoset.SphereProduct

open Pi1Cert.Examples

private def a : sphereCode.Space := ⟨0, by decide⟩
private def b : sphereCode.Space := ⟨1, by decide⟩
private abbrev E := (Ici a ∩ Ici b : Set sphereCode.Space)
private def c : E := ⟨⟨2, by decide⟩, by decide⟩
private def d : E := ⟨⟨3, by decide⟩, by decide⟩

private def overlap : (Ici c ∩ Ici d : Set E) ≃ₜ Bool where
  toFun x := decide (x.val.val.val = 5)
  invFun t := if t then ⟨⟨⟨5, by decide⟩, by decide⟩, by decide⟩
    else ⟨⟨⟨4, by decide⟩, by decide⟩, by decide⟩
  left_inv := by
    intro x
    apply Subtype.ext
    apply Subtype.ext
    apply Code.Space.ext
    have hx : x.val.val.val = 4 ∨ x.val.val.val = 5 :=
      (show ∀ i : sphereCode.Space, c.val ≤ i → d.val ≤ i → i.val = 4 ∨ i.val = 5 by
        decide +kernel) x.val.val x.property.1 x.property.2
    rcases hx with h | h <;> simp [h]
  right_inv := by intro t; cases t <;> rfl
  continuous_toFun := by
    refine continuous_def.mpr fun s _ ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr ?_
    intro x y hxy hx
    have he : x = y := Subtype.ext <| Subtype.ext <| Code.Space.ext <|
      (show ∀ i j : sphereCode.Space, c.val ≤ i → d.val ≤ i → i ≤ j → i.val = j.val by
        decide +kernel) x.val.val y.val.val x.property.1 x.property.2 hxy
    exact he ▸ hx
  continuous_invFun := continuous_of_discreteTopology

private theorem cover : Ici a ∪ Ici b = univ :=
  eq_univ_of_forall (show ∀ i : sphereCode.Space, a ≤ i ∨ b ≤ i by decide +kernel)

private theorem arcs : Ici c ∪ Ici d = univ :=
  eq_univ_of_forall fun i ↦
    (show ∀ x : sphereCode.Space, a ≤ x → b ≤ x → c.val ≤ x ∨ d.val ≤ x by
      decide +kernel) i.val i.property.1 i.property.2

private theorem arcOpen {X : Type} [PartialOrder X] [TopologicalSpace X]
    [Topology.IsUpperSet X] (x : X) : IsOpen (Ici x) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

private instance : ContractibleSpace (Ici a) := contractibleSpace_Ici a
private instance : ContractibleSpace (Ici b) := contractibleSpace_Ici b
private instance : ContractibleSpace (Ici c) := contractibleSpace_Ici c
private instance : ContractibleSpace (Ici d) := contractibleSpace_Ici d

private instance : PathConnectedSpace E := by
  have hc : IsPathConnected (Ici c) := isPathConnected_iff_pathConnectedSpace.mpr inferInstance
  have hd : IsPathConnected (Ici d) := isPathConnected_iff_pathConnectedSpace.mpr inferInstance
  apply pathConnectedSpace_iff_univ.mpr
  rw [← arcs]
  exact hc.union hd ⟨(overlap.symm true).val, (overlap.symm true).property⟩

variable (R : Type) [CommRing R] (Y : Type) [TopologicalSpace Y] [PathConnectedSpace Y]

private def shift : ℕ → ModuleCat.{0} R
  | 0 => ModuleCat.of R (Fin 0 → R)
  | n + 1 => SingularHomology R Y n

private def equatorSplit (n : ℕ) : ProductSplit R E Y n (shift R Y n) := by
  cases n with
  | succ m =>
    exact coverProdSplit R (arcOpen c) (arcOpen d) arcs overlap.toHomotopyEquiv Y
      (M := SingularHomology R Y) (boolSplit R Y) m
  | zero =>
    let e := (pathConnectedSingularHomologyZeroEquiv R (X := Y)).trans
      (pathConnectedSingularHomologyZeroEquiv R (X := E × Y)).symm
    have : Subsingleton (shift R Y 0) := inferInstanceAs (Subsingleton (Fin 0 → R))
    let f : (SingularHomology R Y 0 × shift R Y 0) ≃ₗ[R] SingularHomology R (E × Y) 0 :=
      { toFun := fun p ↦ e p.1
        invFun := fun z ↦ (e.symm z, 0)
        map_add' := fun p q ↦ e.map_add p.1 q.1
        map_smul' := fun r p ↦ e.map_smul r p.1
        left_inv := fun p ↦ Prod.ext (e.symm_apply_apply _) (Subsingleton.elim _ _)
        right_inv := fun z ↦ e.apply_symm_apply z }
    refine ⟨f, fun x y ↦ ?_⟩
    apply (pathConnectedSingularHomologyZeroEquiv R).injective
    rw [pathConnectedSingularHomologyZeroEquiv_apply, singularHomologyZeroAug_naturality]
    exact (pathConnectedSingularHomologyZeroEquiv R).apply_symm_apply _

private def sphereSplit (n : ℕ) : ProductSplit R sphereCode.Space Y (n + 1) (shift R Y n) :=
  coverProdSplit R (arcOpen a) (arcOpen b) cover (Homeomorph.refl E).toHomotopyEquiv Y
    (M := shift R Y) (equatorSplit R Y) n

/-- Multiplying by the sphere leaves first homology unchanged. -/
def one : SingularHomology R (sphereCode.Space × Y) 1 ≃ₗ[R] SingularHomology R Y 1 := by
  have : Subsingleton (shift R Y 0) := inferInstanceAs (Subsingleton (Fin 0 → R))
  let g : (SingularHomology R Y 1 × shift R Y 0) ≃ₗ[R] SingularHomology R Y 1 :=
        { toFun := Prod.fst
          invFun := fun z ↦ (z, 0)
          map_add' := fun _ _ ↦ rfl
          map_smul' := fun _ _ ↦ rfl
          left_inv := fun p ↦ Prod.ext rfl (Subsingleton.elim _ _)
          right_inv := fun _ ↦ rfl }
  exact (sphereSplit R Y 0).val.symm.trans g

/-- The extra summand has degree shifted by two. -/
def higher (n : ℕ) : SingularHomology R (sphereCode.Space × Y) (n + 2) ≃ₗ[R]
    SingularHomology R Y (n + 2) × SingularHomology R Y n :=
  (sphereSplit R Y (n + 1)).val.symm

assert_standard_axioms one
assert_standard_axioms higher

end TopologyByExample.FinitePoset.SphereProduct
