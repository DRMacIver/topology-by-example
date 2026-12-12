/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastKleinLoops
public import TopologyByExample.Wip.FiniteT0FastPerfectModel
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.Product
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An aspherical perfect group with torsion in higher homology

Take the product of the Klein bottle and a circle. Its three coordinate
loops detect all abelian representations. Killing them by attachments
to acyclic spaces preserves the shifted homology of the Klein bottle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.DoubleCylinder

open AsphericalUnion CategoryTheory Pi1Cert.Examples FiniteT0

variable {A X : Type} [PartialOrder A] [PartialOrder X] [TopologicalSpace A]
    [Topology.IsUpperSet A] [TopologicalSpace X] [Topology.IsUpperSet X]

private def horizontal (x : X) : A →o A × X := ⟨fun a ↦ (a, x), fun _ _ h ↦ ⟨h, le_rfl⟩⟩
private def vertical (a : A) : X →o A × X := ⟨fun x ↦ (a, x), fun _ _ h ↦ ⟨le_rfl, h⟩⟩

private def pushLeft (a : A) (x : X) : FundamentalGroup A a →* FundamentalGroup (A × X) (a, x) :=
  FundamentalGroup.map (continuousMap (horizontal x)) a

private def pushRight (a : A) (x : X) : FundamentalGroup X x →* FundamentalGroup (A × X) (a, x) :=
  FundamentalGroup.map (continuousMap (vertical a)) x

open Path.Homotopic in
private theorem split (a : A) (x : X) (p : FundamentalGroup (A × X) (a, x)) :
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

private theorem Detects.product [PathConnectedSpace A] [PathConnectedSpace X]
    {fs : List (A →o X)} (h : Detects fs) (a : A) (x : X) :
    Detects (horizontal x :: fs.map (fun f ↦ (vertical a).comp f)) := by
  intro M _ F hs
  have hh := hs (horizontal x) List.mem_cons_self
  have hv : TrivialOnLoops (FundamentalGroupoid.map (continuousMap (vertical a)) ⋙ F) := by
    apply h M
    intro f hf
    rw [← Functor.assoc, ← FundamentalGroupoid.map_comp]
    exact hs _ (List.mem_cons_of_mem _ (List.mem_map.mpr ⟨f, hf, rfl⟩))
  apply TrivialOnLoops.of_point (a, x)
  intro p
  obtain ⟨u, v, rfl⟩ := split a x p
  rw [map_mul]
  exact (congrArg₂ (· * ·) (hv x v) (hh a u)).trans (one_mul _)

theorem klein_perfect : HasPerfectModel := by
  have := circle4_pathConnectedSpace
  have := kleinQuotient_pathConnectedSpace
  have h := CircleProduct.values FastKlein.kleinQuotientData.agrees
  have := h.aspherical.mpr rfl
  have d := axes_detect.product (Classical.arbitrary circle4Code.Space)
    (Classical.arbitrary kleinQuotientCode.Space)
  exact Detects.perfectModel _ d HigherHomology.klein CircleProduct.euler.ge
    (fun ht ↦ (Bool.false_ne_true (h.trivialFirstHomology.mp ht)).elim)

assert_standard_axioms klein_perfect

end TopologyByExample.FinitePoset.DoubleCylinder
