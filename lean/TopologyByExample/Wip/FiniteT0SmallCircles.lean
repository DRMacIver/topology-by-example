/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0SmallOrders
public import TopologyByExample.Wip.FiniteT0FastCylinderGlue
public import TopologyByExample.Wip.FiniteT0FastPerm
public import TopologyByExample.Wip.FiniteT0FullPi1CertCircle
import TopologyByExample.Wip.FiniteT0FullHigmanAsphericalBlock
import TopologyByExample.Wip.FiniteT0FullAsphericalTorsionMain
import TopologyByExample.Wip.AsphericalUnionCircle
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Marked circles of the small orders

The bundle circle is split by an explicit order map, so its fundamental group
injects. On the other side we check the order embedding and a fixed-point-free
symmetry of the ambient order. Injectivity on fundamental groups there still
requires a separate argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.SmallOrders

open CategoryTheory Pi1Cert.Examples DoubleCylinder

theorem sphere_size : sphere.n = 80 := by decide +kernel
theorem bundle_size : bundle.n = 70 := by decide +kernel

theorem sphere_free : ¬ OrderAutomorphismFixedPointProperty sphere.Space :=
  Code.not_orderAutomorphismFixedPointProperty_of_columns (g := turn)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- The marked loop on the Seifert side. -/
def sphereCircle : circle4Code.Space →o sphere.Space :=
  let p (i : circle4Code.Space) : sphere.Space :=
    ⟨loop.getD i.val 0, (show ∀ j : circle4Code.Space, loop.getD j.val 0 < sphere.n by
      decide +kernel) i⟩
  ⟨p, by unfold Monotone; decide +kernel⟩

theorem sphereCircle_le : ∀ i j, sphereCircle i ≤ sphereCircle j ↔ i ≤ j := by decide +kernel

/-- The marked loop on the bundle side. -/
def bundleCircle : circle4Code.Space →o bundle.Space :=
  let p (i : circle4Code.Space) : bundle.Space :=
    ⟨mark.getD i.val 0, (show ∀ j : circle4Code.Space, mark.getD j.val 0 < bundle.n by
      decide +kernel) i⟩
  ⟨p, by unfold Monotone; decide +kernel⟩

/-- Retraction onto the bundle circle. -/
def projectCircle : bundle.Space →o circle4Code.Space :=
  let p (i : bundle.Space) : circle4Code.Space :=
    ⟨projection.getD i.val 0, (show ∀ j : bundle.Space, projection.getD j.val 0 < circle4Code.n by
      decide +kernel) i⟩
  ⟨p, by unfold Monotone; decide +kernel⟩

theorem split : ∀ i, projectCircle (bundleCircle i) = i := by decide +kernel

theorem injective_of_split {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (i : C(X, Y)) (p : C(Y, X)) (hi : p.comp i = ContinuousMap.id _) (x : X) :
    Function.Injective (FundamentalGroup.map i x) := by
  have hc : FundamentalGroupoid.map i ⋙ FundamentalGroupoid.map p =
      𝟭 (FundamentalGroupoid X) := by
    rw [← FundamentalGroupoid.map_comp, hi, FundamentalGroupoid.map_id]
  have hf : (FundamentalGroupoid.map i ⋙ FundamentalGroupoid.map p).Faithful :=
    hc.symm ▸ inferInstanceAs (𝟭 (FundamentalGroupoid X)).Faithful
  intro u v huv
  have he := congrArg (FundamentalGroup.map p (i x)) huv
  exact CategoryTheory.End.ext (hf.map_injective (congrArg CategoryTheory.End.asHom he))

theorem bundleCircle_injective (x : circle4Code.Space) :
    Function.Injective (FundamentalGroup.map (continuousMap bundleCircle) x) :=
  injective_of_split (continuousMap bundleCircle) (continuousMap projectCircle)
    (ContinuousMap.ext split) x

/-- A split map on the right lets the cylinder retract onto the left target. -/
def retractLeft {A X Y : Type} [PartialOrder A] [PartialOrder X] [PartialOrder Y]
    (f : A →o X) (g : A →o Y) (p : Y →o A) (h : Function.LeftInverse p g) :
    DoubleCylinder f g →o X where
  toFun
    | left x => x
    | right y => f (p y)
    | mid a => f a
  monotone' := by
    rintro (x | y | a) (x' | y' | a') hle <;> try exact False.elim hle
    · exact hle
    · exact hle
    · exact f.monotone (p.monotone hle)
    · exact f.monotone ((p.monotone (show y ≤ g a' from hle)).trans_eq (h a'))
    · exact f.monotone hle

/-- The uncontracted gluing, retaining all four points of the seam. -/
abbrev Joined := DoubleCylinder sphereCircle bundleCircle

theorem joined_size : Nat.card Joined = 154 := by
  let e : Joined ≃ sphere.Space ⊕ bundle.Space ⊕ circle4Code.Space :=
    { toFun := fun
        | left x => .inl x
        | right y => .inr (.inl y)
        | mid a => .inr (.inr a)
      invFun := Sum.elim left (Sum.elim right mid)
      left_inv := by rintro (x | y | a) <;> rfl
      right_inv := by rintro (x | y | a) <;> rfl }
  rw [Nat.card_congr e, Nat.card_sum, Nat.card_sum, Code.natCard_space, Code.natCard_space,
    Code.natCard_space, sphere_size, bundle_size]
  decide +kernel

theorem joined_not_fpp : ¬ OrderFixedPointProperty Joined := by
  let r := retractLeft sphereCircle bundleCircle projectCircle split
  intro h
  apply sphere_free
  intro e he
  obtain ⟨z, hz⟩ := h (fun z ↦ left (e (r z)))
    (fun _ _ hab ↦ (he _ _).mpr (r.monotone hab))
  exact ⟨r z, congrArg r hz⟩

/-- For a finite aspherical target, a finite quotient detecting a loop suffices
to prove injectivity from the circle. -/
theorem circle_injective {X : Type} [TopologicalSpace X] [Finite X] [T0Space X]
    [AsphericalSpace X] (f : C(circle4Code.Space, X)) (x : circle4Code.Space)
    (u : FundamentalGroup circle4Code.Space x) (hu : FundamentalGroup.map f x u ≠ 1) :
    Function.Injective (FundamentalGroup.map f x) := by
  have := HigmanAspherical.isCyclic_circle4 x
  apply AsphericalUnion.injective_of_isCyclic _ u
  intro h
  obtain ⟨n, hn, he⟩ := isOfFinOrder_iff_pow_eq_one.mp h
  exact hu (torsionFreeFundamentalGroupSpace_of_aspherical.out _ _ n hn.ne' he)

/-- Reduction of asphericity of this gluing to the two cores and a single
nontrivial loop image. -/
theorem joined_aspherical
    (hs : AsphericalSpace sphere.Space) (hb : AsphericalSpace bundle.Space)
    (x : circle4Code.Space) (u : FundamentalGroup circle4Code.Space x)
    (hu : FundamentalGroup.map (continuousMap sphereCircle) x u ≠ 1) :
    AsphericalSpace Joined := by
  have := circle4_pathConnectedSpace
  have : AsphericalSpace circle4Code.Space := asphericalSpace_of_heightAtMostOne (by decide +kernel)
  exact DoubleCylinder.aspherical _ _ x (circle_injective _ x u hu) (bundleCircle_injective x)

assert_standard_axioms joined_aspherical
assert_standard_axioms joined_not_fpp
assert_standard_axioms joined_size

end TopologyByExample.FinitePoset.SmallOrders
