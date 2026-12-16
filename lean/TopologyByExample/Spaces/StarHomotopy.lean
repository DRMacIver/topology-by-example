/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidStarTree
public import TopologyByExample.Theorems.RigidCountableHomotopy
public import TopologyByExample.Theorems.CompactHausdorffProperties
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Homotopy and homology of the uniquely homogeneous extension

The return map preserves continuity on connected first-countable sources,
including paths, cubes and simplices. This supplies left inverses on the
fundamental group, all higher homotopy groups and singular homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.RigidStarTree

variable {X : Type} [TopologicalSpace X] [Nonempty X] [T1Space X]

/-- The inclusion as a continuous map. -/
def inclusion (X : Type) [TopologicalSpace X] [Nonempty X] : C(X, Extension X) :=
  ⟨includeX X, include_embedding.continuous⟩

private def back {x : X} (p : Path (includeX X x) (includeX X x)) : Path x x where
  toFun := returnX X ∘ p
  continuous_toFun := return_cont _ p.continuous
  source' := by simp [return_include]
  target' := by simp [return_include]

private theorem back_hom {x : X} {p q : Path (includeX X x) (includeX X x)}
    (h : p.Homotopic q) : (back p).Homotopic (back q) := by
  obtain ⟨H⟩ := h
  exact ⟨{
    toContinuousMap := ⟨_, return_cont _ H.continuous⟩
    map_zero_left := fun t ↦ congrArg (returnX X) (H.apply_zero t)
    map_one_left := fun t ↦ congrArg (returnX X) (H.apply_one t)
    prop' := fun s t ht ↦ congrArg (returnX X) (H.prop' s t ht)
  }⟩

private theorem back_trans {x : X} (p q : Path (includeX X x) (includeX X x)) :
    back (p.trans q) = (back p).trans (back q) := by
  ext t
  rw [Path.trans_apply]
  change returnX X (p.trans q t) = _
  rw [Path.trans_apply]
  split_ifs <;> rfl

private def pull (x : X) : FundamentalGroup (Extension X) (includeX X x) →*
    FundamentalGroup X x where
  toFun a := .fromPath (Quotient.map back (fun _ _ h ↦ back_hom h) a.toPath)
  map_one' := by
    apply congrArg CategoryTheory.End.of
    apply Quotient.sound
    exact ⟨(Path.Homotopy.refl (Path.refl x)).cast
      (by ext; exact (return_include x).symm) rfl⟩
  map_mul' := by
    rintro ⟨p⟩ ⟨q⟩
    refine Quotient.inductionOn₂ p q fun u v ↦ ?_
    apply congrArg CategoryTheory.End.of
    apply Quotient.sound
    exact ⟨(Path.Homotopy.refl _).cast (back_trans v u).symm rfl⟩

/-- The injection on fundamental groups admits a homomorphic left inverse. -/
theorem fundamental_split (x : X) :
    ∃ r : FundamentalGroup (Extension X) (includeX X x) →* FundamentalGroup X x,
      LeftInverse r (FundamentalGroup.map (inclusion X) x) := by
  refine ⟨pull x, ?_⟩
  rintro ⟨p⟩
  refine Quotient.inductionOn p fun γ ↦ ?_
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl γ).cast (by ext t; exact (return_include (γ t)).symm) rfl⟩

/-- Semilocal simple connectivity is reflected by the extension. -/
theorem semiSimple (h : LocalHomotopy.SemiSimple (Extension X)) :
    LocalHomotopy.SemiSimple X := by
  intro x
  obtain ⟨s, hs, hc⟩ := h (includeX X x)
  have hi := (include_embedding (X := X)).continuous
  refine ⟨_, hi.continuousAt.preimage_mem_nhds hs, fun p hp ↦ ?_⟩
  obtain ⟨H⟩ := back_hom (hc (p.map hi) hp)
  exact ⟨H.cast (by ext t; exact return_include (p t)) (by ext t; exact return_include x)⟩

/-- Higher homotopy groups vanish downstairs if they vanish in the extension. -/
theorem aspherical (h : AsphericalSpace (Extension X)) : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  let i := inclusion X
  let mapI : HomotopyGroup.Pi n X x → HomotopyGroup.Pi n (Extension X) (i x) :=
    Quotient.map'
      (fun f ↦ ⟨i.comp f.val, fun t ht ↦ by simp [f.property t ht]⟩)
      (fun f g ⟨H⟩ ↦ ⟨{
        toContinuousMap := i.comp H.toContinuousMap
        map_zero_left := fun t ↦ by simp
        map_one_left := fun t ↦ by simp
        prop' := fun s t ht ↦ congrArg i (H.prop' s t ht)
      }⟩)
  have hi : Injective mapI := by
    intro a b
    refine Quotient.inductionOn₂ a b fun f g he ↦ ?_
    obtain ⟨H⟩ := Quotient.exact he
    apply Quotient.sound
    exact ⟨{
      toContinuousMap := ⟨_, return_cont _ H.continuous⟩
      map_zero_left := fun t ↦ (congrArg (returnX X) (H.apply_zero t)).trans (return_include _)
      map_one_left := fun t ↦ (congrArg (returnX X) (H.apply_one t)).trans (return_include _)
      prop' := fun s t ht ↦ (congrArg (returnX X) (H.prop' s t ht)).trans (return_include _)
    }⟩
  have := h.out (i x) n hn
  exact hi.subsingleton

section Homology

open CategoryTheory AlgebraicTopology Convexity

local instance (n : ℕ) : FirstCountableTopology (StdSimplex ℝ (Fin n)) :=
  (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin n)).firstCountableTopology

private def singularReturn :
    TopCat.toSSet.obj (TopCat.of (Extension X)) ⟶ TopCat.toSSet.obj (TopCat.of X) where
  app n := TypeCat.ofHom fun p ↦
    ((TopCat.of X).toSSetObjEquiv n).symm
      ⟨_, return_cont _ (((TopCat.of (Extension X)).toSSetObjEquiv n) p).continuous⟩
  naturality _ _ _ := rfl

private theorem singular_split :
    TopCat.toSSet.map (TopCat.ofHom (inclusion X)) ≫ singularReturn = 𝟙 _ := by
  ext n p
  apply ((TopCat.of X).toSSetObjEquiv n).injective
  ext t
  exact return_include _

/-- The inclusion induces a split injection on singular homology. -/
theorem homology_split (R : Type) [CommRing R] (n : ℕ) :
    ∃ r : SingularHomology R (Extension X) n ⟶ SingularHomology R X n,
      singularHomologyMap R (inclusion X) n ≫ r = 𝟙 _ := by
  let F := (SSet.chainComplexFunctor (ModuleCat.{0} R)).obj (ModuleCat.of R (ULift.{0} R))
  refine ⟨HomologicalComplex.homologyMap (F.map singularReturn) n, ?_⟩
  change HomologicalComplex.homologyMap
    (F.map (TopCat.toSSet.map (TopCat.ofHom (inclusion X)))) n ≫ _ = _
  erw [← HomologicalComplex.homologyMap_comp, ← F.map_comp, singular_split, F.map_id,
    HomologicalComplex.homologyMap_id]
  rfl

private theorem inject_homology (n : ℕ) :
    Injective (singularHomologyMap ℤ (inclusion X) n).hom := by
  obtain ⟨r, hr⟩ := homology_split (X := X) ℤ n
  exact LeftInverse.injective (g := r.hom) fun x ↦ by
    change (singularHomologyMap ℤ (inclusion X) n ≫ r) x = x
    rw [hr]
    rfl

private theorem torsion_free (h : TorsionFreeHomologySpace (Extension X)) :
    TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  apply inject_homology
  rw [map_zero]
  exact h.out n _ k hk (by rw [← map_nsmul, hx, map_zero])

private theorem trivial_first (h : TrivialFirstHomologySpace (Extension X)) :
    TrivialFirstHomologySpace X :=
  have := h.out
  ⟨(inject_homology 1).subsingleton⟩

end Homology

private theorem abelian (h : AbelianFundamentalGroupSpace (Extension X)) :
    AbelianFundamentalGroupSpace X := by
  constructor
  intro x a b
  obtain ⟨_, hi⟩ := fundamental_split x
  apply hi.injective
  rw [map_mul, map_mul, h.out]

private theorem fg (h : FinitelyGeneratedFundamentalGroupSpace (Extension X)) :
    FinitelyGeneratedFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨r, hr⟩ := fundamental_split x
  have := h.out (includeX X x)
  exact Group.fg_of_surjective hr.surjective

private theorem tf (h : TorsionFreeFundamentalGroupSpace (Extension X)) :
    TorsionFreeFundamentalGroupSpace X := by
  constructor
  intro x a n hn ha
  obtain ⟨_, hi⟩ := fundamental_split x
  apply hi.injective
  rw [map_one]
  exact h.out _ _ n hn (by rw [← map_pow, ha, map_one])

namespace Example

open CWComplexes

/-- The four summands supplying the desired subspace and homotopy obstructions. -/
abbrev Base := Ultrafilter ℕ ⊕ HawaiianEarring ⊕ IntegerPuncturedPlane.Space ⊕ RealProjectivePlane

private theorem t1 : T1Space Base := by
  have := RealProjectivePlane.t2Space
  unfold Base
  infer_instance

attribute [local instance] t1

/-- A uniquely homogeneous extension of four spaces. -/
abbrev Space := Extension Base

/-- The tree admits a unique homeomorphism between any two specified points. -/
theorem unique : UniquelyHomogeneousSpace Space := homogeneous

/-- The first summand embeds as a subspace. -/
theorem beta : ContainsBetaNat Space :=
  ⟨_, include_embedding.comp IsEmbedding.inl⟩

/-- The Hawaiian earring supplies arbitrarily small essential loops. -/
theorem not_semiSimple : ¬ LocalHomotopy.SemiSimple Space := by
  intro h
  have hs := semiSimple h
  exact HomotopyMore.earring (LocalHomotopy.sum_semiSimple_iff.mp
    (LocalHomotopy.sum_semiSimple_iff.mp hs).2).1

/-- The integer-punctured plane supplies a nonabelian fundamental group. -/
theorem not_abelian : ¬ AbelianFundamentalGroupSpace Space := by
  intro h
  have hs := abelian h
  exact IntegerPuncturedPlane.not_abelian (sum_abelianFundamentalGroup_iff.mp
    (sum_abelianFundamentalGroup_iff.mp (sum_abelianFundamentalGroup_iff.mp hs).2).2).1

/-- A fundamental group surjects onto the infinitely generated one of the punctured plane. -/
theorem not_fg : ¬ FinitelyGeneratedFundamentalGroupSpace Space := by
  intro h
  have hs := fg h
  exact IntegerPuncturedPlane.not_fg (sum_finitelyGeneratedFundamentalGroup_iff.mp
    (sum_finitelyGeneratedFundamentalGroup_iff.mp
      (sum_finitelyGeneratedFundamentalGroup_iff.mp hs).2).2).1

/-- The real projective plane supplies torsion in a fundamental group. -/
theorem not_tf : ¬ TorsionFreeFundamentalGroupSpace Space := by
  intro h
  have hs := tf h
  exact CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup
    (sum_torsionFreeFundamentalGroup_iff.mp (sum_torsionFreeFundamentalGroup_iff.mp
      (sum_torsionFreeFundamentalGroup_iff.mp hs).2).2).2

/-- Higher homotopy survives from the projective plane. -/
theorem not_aspherical : ¬ AsphericalSpace Space := by
  intro h
  have hs := aspherical h
  exact CWManifolds.realProjectivePlane_not_aspherical (sum_aspherical_iff.mp
    (sum_aspherical_iff.mp (sum_aspherical_iff.mp hs).2).2).2

/-- Integral homology contains torsion from the real projective plane. -/
theorem not_torsionFreeHomology : ¬ TorsionFreeHomologySpace Space := by
  intro h
  have hs := torsion_free h
  exact CWManifolds.realProjectivePlane_not_torsionFreeHomology (sum_torsionFreeHomology_iff.mp
    (sum_torsionFreeHomology_iff.mp (sum_torsionFreeHomology_iff.mp hs).2).2).2

/-- Nonzero first homology survives from the real projective plane. -/
theorem not_trivialFirstHomology : ¬ TrivialFirstHomologySpace Space := by
  intro h
  have hs := trivial_first h
  exact CWManifolds.realProjectivePlane_not_trivialFirstHomology (sum_trivialFirstHomology_iff.mp
    (sum_trivialFirstHomology_iff.mp (sum_trivialFirstHomology_iff.mp hs).2).2).2

end Example

end TopologyByExample.RigidStarTree
