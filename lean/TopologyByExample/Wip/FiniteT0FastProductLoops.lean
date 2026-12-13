/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastCylinderGlue
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.Product
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Loops in a product

Loops along the two axes generate the fundamental group. A product
of maps injective on fundamental groups is again injective there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.DoubleCylinder

open CategoryTheory Function

variable {A X : Type} [PartialOrder A] [PartialOrder X] [TopologicalSpace A]
    [Topology.IsUpperSet A] [TopologicalSpace X] [Topology.IsUpperSet X]

/-- Include the first factor at a fixed point of the second. -/
@[expose] def horizontal (x : X) : A →o A × X := ⟨fun a ↦ (a, x), fun _ _ h ↦ ⟨h, le_rfl⟩⟩
/-- Include the second factor at a fixed point of the first. -/
@[expose] def vertical (a : A) : X →o A × X := ⟨fun x ↦ (a, x), fun _ _ h ↦ ⟨le_rfl, h⟩⟩

/-- Include loops in the first factor as horizontal loops. -/
@[expose] def pushLeft (a : A) (x : X) : FundamentalGroup A a →* FundamentalGroup (A × X) (a, x) :=
  FundamentalGroup.map (continuousMap (horizontal x)) a

/-- Include loops in the second factor as vertical loops. -/
@[expose] def pushRight (a : A) (x : X) : FundamentalGroup X x →* FundamentalGroup (A × X) (a, x) :=
  FundamentalGroup.map (continuousMap (vertical a)) x

open Path.Homotopic in
theorem splitLoops (a : A) (x : X) (p : FundamentalGroup (A × X) (a, x)) :
    ∃ (u : FundamentalGroup A a) (v : FundamentalGroup X x),
      p = pushRight a x v * pushLeft a x u := by
  let q : Path.Homotopic.Quotient (a, x) (a, x) := p.asHom
  let u := projLeft q
  let v := projRight q
  have hu : (pushLeft a x
      (FundamentalGroup.fromPath u)).asHom = prod u (Quotient.refl x) := by
    unfold u
    generalize projLeft q = w
    induction w using Path.Homotopic.Quotient.ind
    rfl
  have hv : (pushRight a x
      (FundamentalGroup.fromPath v)).asHom = prod (Quotient.refl a) v := by
    unfold v
    generalize projRight q = w
    induction w using Path.Homotopic.Quotient.ind
    rfl
  refine ⟨FundamentalGroup.fromPath u, FundamentalGroup.fromPath v, End.ext ?_⟩
  rw [End.mul_asHom, hu, hv]
  change q = Path.Homotopic.Quotient.trans _ _
  rw [comp_prod_eq_prod_comp, Quotient.trans_refl, Quotient.refl_trans]
  exact (prod_projLeft_projRight q).symm

variable {B Y : Type} [PartialOrder B] [PartialOrder Y] [TopologicalSpace B]
    [Topology.IsUpperSet B] [TopologicalSpace Y] [Topology.IsUpperSet Y]

/-- The product of two order maps. -/
@[expose] def product (f : A →o B) (g : X →o Y) : A × X →o B × Y :=
  ⟨fun p ↦ (f p.1, g p.2), fun _ _ h ↦ ⟨f.monotone h.1, g.monotone h.2⟩⟩

open Path.Homotopic in
theorem product_injective (f : A →o B) (g : X →o Y) (a : A) (x : X)
    (hf : Injective (FundamentalGroup.map (continuousMap f) a))
    (hg : Injective (FundamentalGroup.map (continuousMap g) x)) :
    Injective (FundamentalGroup.map (continuousMap (product f g)) (a, x)) := by
  let m := FundamentalGroup.map (continuousMap (product f g)) (a, x)
  have fst (u : FundamentalGroup (A × X) (a, x)) :
      FundamentalGroup.map ContinuousMap.fst (f a, g x) (m u) =
        FundamentalGroup.map (continuousMap f) a (.of (projLeft u.asHom)) := by
    obtain ⟨q⟩ := u
    refine Quotient.inductionOn q fun γ ↦ ?_
    rfl
  have snd (u : FundamentalGroup (A × X) (a, x)) :
      FundamentalGroup.map ContinuousMap.snd (f a, g x) (m u) =
        FundamentalGroup.map (continuousMap g) x (.of (projRight u.asHom)) := by
    obtain ⟨q⟩ := u
    refine Quotient.inductionOn q fun γ ↦ ?_
    rfl
  intro u v huv
  have h₁ := hf ((fst u).symm.trans ((congrArg _ huv).trans (fst v)))
  have h₂ := hg ((snd u).symm.trans ((congrArg _ huv).trans (snd v)))
  apply End.ext
  exact (prod_projLeft_projRight u.asHom).symm.trans
    ((congrArg₂ prod (congrArg End.asHom h₁) (congrArg End.asHom h₂)).trans
      (prod_projLeft_projRight v.asHom))

assert_standard_axioms product_injective

end TopologyByExample.FinitePoset.DoubleCylinder
