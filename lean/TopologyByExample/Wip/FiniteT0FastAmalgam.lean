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
    FundamentalGroupoid.mk r ⟶ FundamentalGroupoid.mk x := by
  classical
  exact if e : r = x then e ▸ 𝟙 (FundamentalGroupoid.mk r)
    else FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (PathConnectedSpace.somePath r x))

private theorem routes_self [PathConnectedSpace X] (r : X) :
    routes r r = 𝟙 (FundamentalGroupoid.mk r) := by
  simp [routes]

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

omit [PartialOrder X] [Topology.IsUpperSet X] in
private theorem on_piece {A : Set X} [PathConnectedSpace A] (h : A ⊆ U)
    (r : A) (f : FundamentalGroup U (submap h r) →* G)
    (F : FundamentalGroupoid X ⥤ SingleObj G)
    (he : FundamentalGroupoid.map (incl U) ⋙ F = rep (extend h r) f) :
    (loopHom F r.val).comp (FundamentalGroup.map (incl U) (submap h r)) = f := by
  change loopHom (FundamentalGroupoid.map (incl U) ⋙ F) (submap h r) = _
  rw [he]
  apply MonoidHom.ext
  intro p
  change f (End.of (extend h r (submap h r) ≫ p.asHom ≫ inv (extend h r (submap h r)))) = f p
  have heq : extend h r (submap h r) = 𝟙 (FundamentalGroupoid.mk (submap h r)) := by
    rw [extend_sub, routes_self]
    exact (FundamentalGroupoid.map (submap h)).map_id _
  simp [heq]

/-- Compatible homomorphisms on the two pieces extend across the union. -/
theorem extend_loops (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    (r : ↥(U ∩ V)) (i : FundamentalGroup U (submap inter_subset_left r) →* G)
    (j : FundamentalGroup V (submap inter_subset_right r) →* G)
    (eq : i.comp (FundamentalGroup.map (submap inter_subset_left) r) =
      j.comp (FundamentalGroup.map (submap inter_subset_right) r)) :
    ∃ k : FundamentalGroup X r.val →* G,
      k.comp (FundamentalGroup.map (incl U) (submap inter_subset_left r)) = i ∧
      k.comp (FundamentalGroup.map (incl V) (submap inter_subset_right r)) = j := by
  obtain ⟨L, hL, hU, hV⟩ := glue_functors hu hv hc
    (rep (extend inter_subset_left r) i) (rep (extend inter_subset_right r) j)
    (by rw [restrict_rep, restrict_rep, eq])
  rw [holonomy_restrict_eq hL] at hU hV
  exact ⟨loopHom (holonomy hL) r.val, on_piece _ _ _ _ hU, on_piece _ _ _ _ hV⟩

omit [PartialOrder X] [Topology.IsUpperSet X] in
theorem unique_loops (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    (r : ↥(U ∩ V)) (f g : FundamentalGroup X r.val →* G)
    (a : f.comp (FundamentalGroup.map (incl U) (submap inter_subset_left r)) =
      g.comp (FundamentalGroup.map (incl U) (submap inter_subset_left r)))
    (b : f.comp (FundamentalGroup.map (incl V) (submap inter_subset_right r)) =
      g.comp (FundamentalGroup.map (incl V) (submap inter_subset_right r))) : f = g := by
  have path {S : Set X} [PathConnectedSpace S] (hr : r.val ∈ S) {x : X} (hx : x ∈ S) :
      ∃ γ : Path r.val x, range γ ⊆ S := by
    let p := PathConnectedSpace.somePath (⟨r.val, hr⟩ : S) ⟨x, hx⟩
    exact ⟨p.map continuous_subtypeVal, by rintro _ ⟨t, rfl⟩; exact (p t).property⟩
  have route (x : X) : ∃ γ : Path r.val x, (x ∈ U → range γ ⊆ U) ∧
      (x ∈ V → range γ ⊆ V) := by
    by_cases h : x ∈ U ∩ V
    · obtain ⟨γ, hγ⟩ := path r.property h
      exact ⟨γ, fun _ ↦ hγ.trans inter_subset_left, fun _ ↦ hγ.trans inter_subset_right⟩
    have hx : x ∈ U ∪ V := hc.symm ▸ mem_univ x
    rcases hx with hx | hx
    · obtain ⟨γ, hγ⟩ := path r.property.1 hx
      exact ⟨γ, fun _ ↦ hγ, fun k ↦ (h ⟨hx, k⟩).elim⟩
    obtain ⟨γ, hγ⟩ := path r.property.2 hx
    exact ⟨γ, fun k ↦ (h ⟨k, hx⟩).elim, fun _ ↦ hγ⟩
  have inside {S : Set X} (hr : r.val ∈ S)
      (h : f.comp (FundamentalGroup.map (incl S) ⟨r.val, hr⟩) =
        g.comp (FundamentalGroup.map (incl S) ⟨r.val, hr⟩))
      (γ : Path r.val r.val) (hγ : range γ ⊆ S) :
      f (.of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ))) =
      g (.of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ))) := by
    let p : Path (⟨r.val, hr⟩ : S) ⟨r.val, hr⟩ := {
      toFun t := ⟨γ t, hγ ⟨t, rfl⟩⟩
      continuous_toFun := by fun_prop
      source' := Subtype.ext γ.source
      target' := Subtype.ext γ.target }
    exact DFunLike.congr_fun h (.of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk p)))
  exact fundamentalGroup_hom_ext_of_cover hu hv hc route f g
    (inside r.property.1 a) (inside r.property.2 b)

assert_standard_axioms unique_loops
assert_standard_axioms extend_loops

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
