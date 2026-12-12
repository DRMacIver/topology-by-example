/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastGlueFunctor
public import TopologyByExample.Wip.FiniteT0ReductionAsphericalGluing
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Aspherical unions from injections on the overlap

Use the two factor embeddings into an amalgamated product to detect loops.
Choosing the same routes on the overlap makes the functors agree strictly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory Function Set Topology

namespace TopologyByExample.AsphericalUnion

open FinitePoset FinitePoset.EdgePath Wedge Wedge.IsOpenWedge

private def factor (G K : Type) : Bool → Type := Bool.rec G K

private instance {G K : Type} [Group G] [Group K] (t : Bool) : Group (factor G K t) :=
  Bool.rec (motive := fun t ↦ Group (factor G K t))
    (inferInstanceAs (Group G)) (inferInstanceAs (Group K)) t

private theorem two_injections {H G K : Type} [Group H] [Group G] [Group K]
    (a : H →* G) (b : H →* K) (ha : Injective a) (hb : Injective b) :
    ∃ (M : Type) (_ : Group M) (i : G →* M) (j : K →* M),
      Injective i ∧ Injective j ∧ i.comp a = j.comp b := by
  let φ : ∀ t, H →* factor G K t := by
    rintro (_ | _)
    · exact a
    · exact b
  have hinj : ∀ t, Injective (φ t) := by
    rintro (_ | _)
    · exact ha
    · exact hb
  exact ⟨Monoid.PushoutI φ, inferInstance, Monoid.PushoutI.of (φ := φ) false,
    Monoid.PushoutI.of (φ := φ) true, Monoid.PushoutI.of_injective hinj false,
    Monoid.PushoutI.of_injective hinj true, (Monoid.PushoutI.of_comp_eq_base (φ := φ) false).trans
      (Monoid.PushoutI.of_comp_eq_base (φ := φ) true).symm⟩

variable {X G : Type} [TopologicalSpace X] [Group G]

private def routes [PathConnectedSpace X] (r x : X) :
    FundamentalGroupoid.mk r ⟶ FundamentalGroupoid.mk x :=
  FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (PathConnectedSpace.somePath r x))

private def rep {r : X} (ρ : ∀ x, FundamentalGroupoid.mk r ⟶ FundamentalGroupoid.mk x)
    (f : FundamentalGroup X r →* G) : FundamentalGroupoid X ⥤ SingleObj G :=
  routeConjFunctor ρ ⋙ SingleObj.mapHom _ _ f

private theorem faithful_rep {r : X}
    (ρ : ∀ x, FundamentalGroupoid.mk r ⟶ FundamentalGroupoid.mk x)
    (f : FundamentalGroup X r →* G) (hf : Injective f) : (rep ρ f).Faithful where
  map_injective {x y} p q eq := by
    change f (End.of (ρ x.as ≫ p ≫ inv (ρ y.as))) =
      f (End.of (ρ x.as ≫ q ≫ inv (ρ y.as))) at eq
    have h := congrArg (fun g : FundamentalGroup X r ↦ inv (ρ x.as) ≫ g.asHom ≫ ρ y.as) (hf eq)
    simpa using h

variable {A B : Set X} [PathConnectedSpace A] [PathConnectedSpace B]

private def extend (h : A ⊆ B) (r : A) (x : B) :
    FundamentalGroupoid.mk (submap h r) ⟶ FundamentalGroupoid.mk x := by
  classical
  exact if hx : x.val ∈ A then
    (FundamentalGroupoid.map (submap h)).map
      (Y := FundamentalGroupoid.mk (⟨x.val, hx⟩ : A)) (routes r (⟨x.val, hx⟩ : A))
  else routes (submap h r) x

private theorem extend_sub (h : A ⊆ B) (r a : A) :
    extend h r (submap h a) = (FundamentalGroupoid.map (submap h)).map (routes r a) := by
  unfold extend
  erw [dite_eq_left (show (submap h a).val ∈ A from a.property)]
  rfl

private theorem restrict_rep (h : A ⊆ B) (r : A) (f : FundamentalGroup B (submap h r) →* G) :
    FundamentalGroupoid.map (submap h) ⋙ rep (extend h r) f =
      rep (routes r) (f.comp (FundamentalGroup.map (submap h) r)) := by
  apply Functor.hext (fun _ ↦ Subsingleton.elim _ _)
  intro a b γ
  apply heq_of_eq
  let F := FundamentalGroupoid.map (submap h)
  let ib := inv (extend h r (submap h b.as))
  change f (End.of (extend h r (submap h a.as) ≫ F.map γ ≫ ib)) =
    f (End.of (F.map (routes r a.as ≫ γ ≫ inv (routes r b.as))))
  unfold ib
  rw [extend_sub, extend_sub, Functor.map_comp, Functor.map_comp, Functor.map_inv]
  rfl

variable [PartialOrder X] [Topology.IsUpperSet X] {U V : Set X}
    [PathConnectedSpace U] [PathConnectedSpace V] [PathConnectedSpace (U ∩ V : Set X)]

/-- Injectivity into both pieces suffices to detect loops in their union. -/
theorem injections_of_overlap (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    (r : ↥(U ∩ V))
    (ha : Injective (FundamentalGroup.map (submap inter_subset_left) r))
    (hb : Injective (FundamentalGroup.map (submap inter_subset_right) r)) :
    PiOneInjective U ∧ PiOneInjective V ∧ PiOneInjective (U ∩ V) := by
  obtain ⟨M, _, i, j, hi, hj, eq⟩ := two_injections _ _ ha hb
  obtain ⟨L, hL, hU, hV⟩ := glue_functors hu hv hc
    (rep (extend inter_subset_left r) i) (rep (extend inter_subset_right r) j)
    (by rw [restrict_rep, restrict_rep, eq])
  have hI : holonomy (isCocycle_restrictLabel hL (U ∩ V)) =
      rep (routes r) (i.comp (FundamentalGroup.map (submap inter_subset_left) r)) := by
    rw [← restrict_rep, ← hU, holonomy_restrict_eq hL, holonomy_restrict_eq hL,
      ← Functor.assoc, ← FundamentalGroupoid.map_comp]
    rfl
  have fu : (holonomy (isCocycle_restrictLabel hL U)).Faithful := by
    rw [hU]
    exact faithful_rep _ _ hi
  have fv : (holonomy (isCocycle_restrictLabel hL V)).Faithful := by
    rw [hV]
    exact faithful_rep _ _ hj
  have fi : (holonomy (isCocycle_restrictLabel hL (U ∩ V))).Faithful := by
    rw [hI]
    exact faithful_rep _ _ (hi.comp ha)
  exact ⟨piOneInjective_of_faithful hL _, piOneInjective_of_faithful hL _,
    piOneInjective_of_faithful hL _⟩

/-- Asphericity of a finite open union with π₁-injective overlap inclusions. -/
theorem aspherical_of_overlap [Finite X] [T0Space X] [PathConnectedSpace X]
    [AsphericalSpace U] [AsphericalSpace V] [AsphericalSpace (U ∩ V : Set X)]
    (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ) (r : ↥(U ∩ V))
    (ha : Injective (FundamentalGroup.map (submap inter_subset_left) r))
    (hb : Injective (FundamentalGroup.map (submap inter_subset_right) r)) :
    AsphericalSpace X := by
  obtain ⟨a, b, c⟩ := injections_of_overlap hu hv hc r ha hb
  exact asphericalSpace_finite hu hv hc a b c

assert_standard_axioms aspherical_of_overlap

end TopologyByExample.AsphericalUnion
