/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyBase
import Mathlib.Topology.Homotopy.Path
import Mathlib.RingTheory.FiniteType

/-!
# When a space dominates its product with another space

Suppose that the product of X and Y is a homotopy retract of X.
In any positive degree where the homology of X is finitely generated,
that of Y vanishes. The coefficients may be any commutative ring.
The analogous statement in degree zero uses the path components.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.ProductDomination

open CategoryTheory Function

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  (i : C(X × Y, X)) (r : C(X, X × Y)) (h : (r.comp i).Homotopic (.id _))

private def left (y : Y) : C(X, X) :=
  i.comp ((ContinuousMap.id X).prodMk (ContinuousMap.const X y))

private def right (x : X) : C(Y, X) :=
  i.comp ((ContinuousMap.const Y x).prodMk (ContinuousMap.id Y))

include h

private theorem first_left (y : Y) :
    ((ContinuousMap.fst.comp r).comp (left i y)).Homotopic (.id X) :=
  ((ContinuousMap.Homotopic.refl ContinuousMap.fst).comp h).comp
    (.refl ((ContinuousMap.id X).prodMk (ContinuousMap.const X y)))

private theorem first_right (x : X) :
    ((ContinuousMap.fst.comp r).comp (right i x)).Homotopic (.const Y x) :=
  ((ContinuousMap.Homotopic.refl ContinuousMap.fst).comp h).comp
    (.refl ((ContinuousMap.const Y x).prodMk (ContinuousMap.id Y)))

private theorem second_right (x : X) :
    ((ContinuousMap.snd.comp r).comp (right i x)).Homotopic (.id Y) :=
  ((ContinuousMap.Homotopic.refl ContinuousMap.snd).comp h).comp
    (.refl ((ContinuousMap.const Y x).prodMk (ContinuousMap.id Y)))


omit h in
private theorem homology_leftInverse {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]
    (R : Type) [CommRing R] (n : ℕ) {f : C(A, B)} {g : C(B, A)}
    (hg : (g.comp f).Homotopic (.id A)) :
    LeftInverse (singularHomologyMap R g n).hom (singularHomologyMap R f n).hom := by
  intro a
  change (singularHomologyMap R f n ≫ singularHomologyMap R g n) a = a
  rw [← singularHomologyMap_comp, singularHomologyMap_congr_homotopic R hg,
    singularHomologyMap_id]
  rfl

/-- A homotopy retract of the form $X\times Y$ in $X$ forces $H_n(Y;R)=0$
in positive degrees where $H_n(X;R)$ is a finite module. -/
theorem positive [Nonempty X] [Nonempty Y] (R : Type) [CommRing R]
    {n : ℕ} (hn : 1 ≤ n) (hf : Module.Finite R (SingularHomology R X n)) :
    Subsingleton (SingularHomology R Y n) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  have hi := OrzechProperty.injective_of_surjective_endomorphism _
    (homology_leftInverse R n (first_left i r h y)).surjective
  have hj := (homology_leftInverse R n (second_right i r h x)).injective
  let f := ContinuousMap.const Y (PUnit.unit : PUnit.{u + 1})
  let g := ContinuousMap.const PUnit.{u + 1} x
  have hz : Subsingleton (SingularHomology R PUnit.{u + 1} n) :=
    totallyDisconnected_singularHomology_subsingleton R hn
  refine ⟨fun a b ↦ hj (hi ?_)⟩
  let p := ContinuousMap.fst.comp r
  change (singularHomologyMap R (right i x) n ≫ singularHomologyMap R p n) a =
    (singularHomologyMap R (right i x) n ≫ singularHomologyMap R p n) b
  rw [← singularHomologyMap_comp, singularHomologyMap_congr_homotopic R (first_right i r h x),
    show ContinuousMap.const Y x = g.comp f from rfl, singularHomologyMap_comp]
  exact congrArg (singularHomologyMap R g n).hom (hz.elim _ _)

omit h in
private def componentMap {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    (p : C(A, B)) : ZerothHomotopy A → ZerothHomotopy B :=
  ZerothHomotopy.lift (fun a ↦ .mk (p a)) fun _ _ γ ↦
    ZerothHomotopy.sound (γ.map p.continuous)

/-- If a space with finitely many path components dominates its product
with a space Y and both are nonempty, Y is path connected. -/
theorem pathConnected [Nonempty X] [Nonempty Y] [Finite (ZerothHomotopy X)] :
    PathConnectedSpace Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  let y := Classical.arbitrary Y
  let p := ContinuousMap.fst.comp r
  have hs : Surjective (componentMap p) := by
    intro a
    obtain ⟨z, rfl⟩ := ZerothHomotopy.mk_surjective a
    obtain ⟨H⟩ := first_left i r h y
    exact ⟨.mk (left i y z), ZerothHomotopy.sound (H.evalAt z)⟩
  have hi := Finite.injective_iff_surjective.mpr hs
  obtain ⟨F⟩ := first_right i r h x
  obtain ⟨G⟩ := second_right i r h x
  refine ⟨inferInstance, fun a b ↦ ?_⟩
  have he : ZerothHomotopy.mk (right i x a) = ZerothHomotopy.mk (right i x b) :=
    hi ((ZerothHomotopy.sound (F.evalAt a)).trans (ZerothHomotopy.sound (F.evalAt b)).symm)
  have hj : Joined (right i x a) (right i x b) := Quotient.exact he
  exact (Joined.symm ⟨G.evalAt a⟩).trans ((hj.map (ContinuousMap.snd.comp r).continuous).trans
    ⟨G.evalAt b⟩)

end TopologyByExample.ProductDomination
