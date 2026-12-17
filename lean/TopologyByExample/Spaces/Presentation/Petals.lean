/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.BouquetCore
public import TopologyByExample.Theorems.SingularHomologyHurewicz
import TopologyByExample.Spaces.CWManifoldBase
import TopologyByExample.Spaces.CWWedgeBase
import Mathlib.Tactic.TypeStar

/-!
# Homology of a bouquet map given by relator loops

Lift each petal to a single Cayley edge to identify its fundamental group class.
Thus two homomorphisms out of the fundamental group agree if they agree on the
petals. Naturality of the concrete cycle description of the Hurewicz map then
gives an integral homology test for maps out of a bouquet.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open scoped unitInterval

namespace TopologyByExample.Presentation

open Bouquet CWComplexes

variable {ι : Type}

/-- The based loop going once along a petal. -/
def petalLoop (i : ι) : Path (center (ι := ι)) center :=
  ⟨⟨petal i, continuous_petal i⟩, petal_zero i, petal_one i⟩

/-- Evaluation of the petal loop. -/
@[simp] theorem petalLoop_apply (i : ι) (t : I) : petalLoop i t = petal i t := rfl

section Gluing

variable {X : Type*} [TopologicalSpace X] {x : X} (w : ι → Path x x)

/-- Evaluation by cases on the center and the open petals. -/
def glueFun : Bouquet ι → X
  | center => x
  | pt i r => w i ⟨r.val, r.property.1.le, r.property.2.le⟩

/-- Evaluation along the entire closed petal interval. -/
theorem glueFun_petal (i : ι) (t : I) : glueFun w (petal i t) = w i t := by
  rcases t.property.1.eq_or_lt with h | h
  · have ht : t = 0 := Subtype.ext h.symm
    rw [ht, petal_zero, Path.source]
    rfl
  rcases t.property.2.eq_or_lt with h' | h'
  · have ht : t = 1 := Subtype.ext h'
    rw [ht, petal_one, Path.target]
    rfl
  · rw [petal_of_mem_Ioo i h h']
    rfl

/-- The map from a bouquet specified by one based loop on each petal. -/
def glueLoops : C(Bouquet ι, X) :=
  ⟨glueFun w, (Bouquet.continuous_iff _).mpr fun i ↦
    (w i).continuous.congr fun t ↦ (glueFun_petal w i t).symm⟩

/-- The meeting point of a family of loops. -/
@[simp] theorem glueLoops_center : glueLoops w center = x := rfl

/-- Restriction of the glued map to a petal. -/
@[simp] theorem glueLoops_petal (i : ι) (t : I) : glueLoops w (petal i t) = w i t :=
  glueFun_petal w i t

end Gluing

variable (w : ι → Path (center (ι := ι)) center)

/-- The based self-map of a bouquet specified by relator loops. -/
def relatorMap : C(Bouquet ι, Bouquet ι) := glueLoops w

/-- The relator map is pointed. -/
@[simp] theorem relatorMap_center : relatorMap w center = center := rfl

/-- The relator map reads its prescribed loop on each petal. -/
@[simp] theorem relatorMap_petal (i : ι) (t : I) : relatorMap w (petal i t) = w i t :=
  glueLoops_petal w i t

/-- The Cayley tree identifies each petal with the inverse of a free generator,
because the group operation on based loops uses reverse concatenation. -/
theorem petalLoop_generator (i : ι) :
    fundamentalGroupMulEquiv (FundamentalGroup.fromPath (.mk (petalLoop i))) =
      (FreeGroup.of i)⁻¹ := by
  let e : CayleyTree.proj ⁻¹' {center (ι := ι)} := ⟨CayleyTree.vertex 1, rfl⟩
  have h := CayleyTree.isQuotientCoveringMap_proj.fundamentalGroupToMulOpposite_apply_mk_eq
    (e := e) (γ := petalLoop i) (g := FreeGroup.of i)
    (Γ := ⟨CayleyTree.edge 1 i, CayleyTree.continuous_edge 1 i⟩)
    (funext (CayleyTree.proj_edge 1 i)) (CayleyTree.edge_zero 1 i)
    (by change CayleyTree.edge 1 i 1 = FreeGroup.of i • CayleyTree.vertex 1
        simp [CayleyTree.edge_one, CayleyTree.smul_vertex])
  exact congrArg (mulOppositeInvEquiv (FreeGroup ι)) h

/-- A homomorphism from the fundamental group of a bouquet is determined by the petals. -/
theorem ext_petals {G : Type*} [Group G]
    (f g : FundamentalGroup (Bouquet ι) center →* G)
    (h : ∀ i : ι, f (FundamentalGroup.fromPath (.mk (petalLoop i))) =
      g (FundamentalGroup.fromPath (.mk (petalLoop i)))) : f = g := by
  let e := fundamentalGroupMulEquiv (ι := ι)
  have he : f.comp e.symm.toMonoidHom = g.comp e.symm.toMonoidHom := by
    apply FreeGroup.ext_hom
    intro i
    have hi : e.symm (FreeGroup.of i) =
        (FundamentalGroup.fromPath (.mk (petalLoop i)))⁻¹ := by
      apply e.injective
      rw [MulEquiv.apply_symm_apply, map_inv, show e _ = _ from petalLoop_generator i, inv_inv]
    change f (e.symm (FreeGroup.of i)) = g (e.symm (FreeGroup.of i))
    rw [hi, map_inv, map_inv, h i]
  ext a
  have ha := DFunLike.congr_fun he (e a)
  simpa using ha

section Naturality

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {x : X}

/-- The image of a loop class in singular homology is natural in the space. -/
theorem hurewicz_loop_map (f : C(X, Y)) (γ : Path x x) :
    singularHomologyMap ℤ f 1
        (hurewiczHom x (FundamentalGroup.fromPath (.mk γ))).toAdd =
      (hurewiczHom (f x) (FundamentalGroup.fromPath (.mk (γ.map f.continuous)))).toAdd := by
  let a : concreteZSucc ℤ X 0 := ⟨pathChain γ, pathChain_mem_concreteZ1 γ⟩
  let b : concreteZSucc ℤ Y 0 := ⟨pathChain (γ.map f.continuous), pathChain_mem_concreteZ1 _⟩
  change singularHomologyMap ℤ f 1
      ((singularHomologySuccEquivConcrete ℤ X 0).symm (Submodule.Quotient.mk a)) =
    (singularHomologySuccEquivConcrete ℤ Y 0).symm (Submodule.Quotient.mk b)
  apply (singularHomologySuccEquivConcrete ℤ Y 0).injective
  rw [CWManifolds.singularHomologySuccEquivConcrete_map, LinearEquiv.apply_symm_apply]
  apply congrArg Submodule.Quotient.mk
  apply Subtype.ext
  change concreteMapChain ℤ f 1 (pathChain γ) = pathChain (γ.map f.continuous)
  rw [pathChain, concreteMapChain_single]
  rfl

/-- Every element of first integral homology is represented by a based loop. -/
theorem hurewicz_surjective [PathConnectedSpace X] (x : X) :
    Function.Surjective (hurewiczHom x) := by
  intro c
  obtain ⟨a, rfl⟩ := (hurewiczH1 x).surjective c
  obtain ⟨b, rfl⟩ := Group.Abelianization.surjective_of _ a
  exact ⟨b, rfl⟩

end Naturality

/-- The first homology class of a petal loop. -/
def petalClass (i : ι) : SingularHomology ℤ (Bouquet ι) 1 :=
  (hurewiczHom center (FundamentalGroup.fromPath (.mk (petalLoop i)))).toAdd

/-- The class of a loop in the abelianization of the bouquet group. -/
def loopAb (γ : Path (center (ι := ι)) center) :
    Group.Abelianization (FundamentalGroup (Bouquet ι) center) :=
  Group.Abelianization.of (FundamentalGroup.fromPath (.mk γ))

/-- Homology endomorphisms are determined by the images of the petal classes. -/
theorem ext_petalClasses (f g : SingularHomology ℤ (Bouquet ι) 1 →ₗ[ℤ]
    SingularHomology ℤ (Bouquet ι) 1) (h : ∀ i, f (petalClass i) = g (petalClass i)) :
    f = g := by
  have hfg := ext_petals
    ((AddMonoidHom.toMultiplicative f.toAddMonoidHom).comp (hurewiczHom center))
    ((AddMonoidHom.toMultiplicative g.toAddMonoidHom).comp (hurewiczHom center))
    (fun i ↦ congrArg Multiplicative.ofAdd (h i))
  exact LinearMap.ext fun a ↦ by
    obtain ⟨u, hu⟩ := hurewicz_surjective center (Multiplicative.ofAdd a)
    have ht : (hurewiczHom center u).toAdd = a := congrArg Multiplicative.toAdd hu
    rw [← ht]
    exact congrArg Multiplicative.toAdd (DFunLike.congr_fun hfg u)

/-- The homology image of a petal under the relator map reads the abelianized word. -/
theorem relatorMap_class (i : ι) :
    (singularHomologyMap ℤ (relatorMap w) 1).hom (petalClass i) =
      (hurewiczH1 center (loopAb (w i))).toAdd := by
  have he : (petalLoop i).map (relatorMap w).continuous = w i := by
    ext t
    exact relatorMap_petal w i t
  change singularHomologyMap ℤ (relatorMap w) 1
    (hurewiczHom center (FundamentalGroup.fromPath (.mk (petalLoop i)))).toAdd = _
  rw [hurewicz_loop_map, he]
  rfl

private theorem relatorMap_bijective_of_one
    (h : Function.Bijective (singularHomologyMap ℤ (relatorMap w) 1))
    (n : ℕ) (hn : 1 ≤ n) : Function.Bijective (singularHomologyMap ℤ (relatorMap w) n) := by
  by_cases he : n = 1
  · exact he.symm ▸ h
  have := singularHomology_ge_two_subsingleton (ι := ι) ℤ (n := n) (by omega)
  exact Function.bijective_of_subsingleton _

/-- The relator map induces an isomorphism on positive-degree homology if every
relator abelianizes to its corresponding generator. -/
theorem relatorMap_bijective (h : ∀ i, loopAb (w i) = loopAb (petalLoop i))
    (n : ℕ) (hn : 1 ≤ n) : Function.Bijective (singularHomologyMap ℤ (relatorMap w) n) := by
  apply relatorMap_bijective_of_one w _ n hn
  have he : (singularHomologyMap ℤ (relatorMap w) 1).hom = LinearMap.id := by
    apply ext_petalClasses
    intro i
    rw [relatorMap_class, h]
    rfl
  change Function.Bijective (singularHomologyMap ℤ (relatorMap w) 1).hom
  rw [he]
  exact Function.bijective_id

private theorem exists_assignment (v : ι → SingularHomology ℤ (Bouquet ι) 1) :
    ∃ g : SingularHomology ℤ (Bouquet ι) 1 →ₗ[ℤ] SingularHomology ℤ (Bouquet ι) 1,
      ∀ i, g (petalClass i) = v i := by
  have repr (i : ι) : ∃ γ : Path (center (ι := ι)) center,
      (hurewiczH1 center (loopAb γ)).toAdd = v i := by
    obtain ⟨a, ha⟩ := (hurewiczH1 center).surjective (Multiplicative.ofAdd (v i))
    obtain ⟨b, rfl⟩ := Group.Abelianization.surjective_of _ a
    rcases b with ⟨p⟩
    induction p using Path.Homotopic.Quotient.ind with
    | mk γ => exact ⟨γ, congrArg Multiplicative.toAdd ha⟩
  choose u hu using repr
  exact ⟨(singularHomologyMap ℤ (relatorMap u) 1).hom, fun i ↦
    (relatorMap_class u i).trans (hu i)⟩

/-- A pair of relators with exponent columns `(2, -3)` and `(-3, 5)` acts
invertibly on integral homology. The inverse matrix has columns `(5, 3)`
and `(3, 2)`. -/
theorem relatorMap_bijective_pair (u : Bool → Path (center (ι := Bool)) center)
    (h0 : loopAb (u false) = loopAb (petalLoop false) ^ 2 * (loopAb (petalLoop true) ^ 3)⁻¹)
    (h1 : loopAb (u true) = (loopAb (petalLoop false) ^ 3)⁻¹ * loopAb (petalLoop true) ^ 5)
    (n : ℕ) (hn : 1 ≤ n) : Function.Bijective (singularHomologyMap ℤ (relatorMap u) n) := by
  apply relatorMap_bijective_of_one u _ n hn
  let f := (singularHomologyMap ℤ (relatorMap u) 1).hom
  let a := petalClass false
  let b := petalClass true
  have ha : f a = 2 • a - 3 • b := by
    unfold f a
    rw [relatorMap_class, h0, map_mul, map_inv, map_pow, map_pow, toAdd_mul, toAdd_pow,
      toAdd_inv, toAdd_pow, sub_eq_add_neg]
    rfl
  have hb : f b = -(3 • a) + 5 • b := by
    unfold f b
    rw [relatorMap_class, h1, map_mul, map_inv, map_pow, map_pow, toAdd_mul, toAdd_inv,
      toAdd_pow, toAdd_pow]
    rfl
  obtain ⟨g, hg⟩ := exists_assignment (fun i : Bool ↦ if i then 3 • a + 2 • b else 5 • a + 3 • b)
  have ga : g a = 5 • a + 3 • b := hg false
  have gb : g b = 3 • a + 2 • b := hg true
  have hl : g.comp f = LinearMap.id := by
    apply ext_petalClasses
    rintro (_ | _)
    · change g (f a) = a
      rw [ha, map_sub, map_nsmul, map_nsmul, ga, gb]
      abel
    · change g (f b) = b
      rw [hb, map_add, map_neg, map_nsmul, map_nsmul, ga, gb]
      abel
  have hr : f.comp g = LinearMap.id := by
    apply ext_petalClasses
    rintro (_ | _)
    · change f (g a) = a
      rw [ga, map_add, map_nsmul, map_nsmul, ha, hb]
      abel
    · change f (g b) = b
      rw [gb, map_add, map_nsmul, map_nsmul, ha, hb]
      abel
  exact Function.bijective_iff_has_inverse.mpr ⟨g, LinearMap.congr_fun hl, LinearMap.congr_fun hr⟩

end TopologyByExample.Presentation
