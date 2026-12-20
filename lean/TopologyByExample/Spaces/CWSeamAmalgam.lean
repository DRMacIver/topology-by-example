/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart12
public import TopologyByExample.Spaces.HigmanAmalgam

/-!
# Aspherical unions of finite orders

Given an open cover by two pieces with path-connected intersection,
assume the intersection maps injectively on fundamental groups to each
piece. Both groups then embed in their free product with amalgamation.
Choose paths to a common basepoint that agree over the intersection.
The resulting functors from the two fundamental groupoids agree there
and glue by labelling comparable pairs. Their restrictions detect
loops on both pieces and the intersection, giving the three injections
needed for Whitehead's union theorem.

These proofs are adapted from `FiniteT0FastGlueFunctor` and
`FiniteT0FastAmalgam`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open CategoryTheory Set Topology

namespace TopologyByExample.AsphericalUnion

open FinitePoset FinitePoset.EdgePath Wedge.IsOpenWedge

variable {X : Type} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
    {G : Type} [Group G]

private def label (F : FundamentalGroupoid X ⥤ SingleObj G) : Edge X → G :=
  fun e ↦ F.map (chartArrow e.val.1 (le_of_lt e.property) le_rfl)

private theorem triangle (F : FundamentalGroupoid X ⥤ SingleObj G) : IsCocycle (label F) := by
  intro a b c hab hbc
  unfold label
  rw [← SingleObj.comp_as_mul, ← F.map_comp, chartArrow_of_le hab.le hbc.le le_rfl,
    chartArrow_comp]

private theorem recover (F : FundamentalGroupoid X ⥤ SingleObj G) :
    holonomy (triangle F) = F := by
  have down (i z : X) (h : i ≤ z) : eps (label F) i z =
      (F.map (chartArrow i h le_rfl) : G) := by
    rcases h.eq_or_lt with rfl | h
    · rw [eps_self, chartArrow_self, F.map_id]
      rfl
    rw [eps_of_lt _ h]
    rfl
  apply fundamentalGroupoid_functor_ext_of_openCover (fun i : X ↦ Ici i)
    isOpen_Ici' EdgePath.iUnion_Ici
  intro i x y γ hγ
  have hx : i ≤ x := hγ ⟨0, γ.source⟩
  have hy : i ≤ y := hγ ⟨1, γ.target⟩
  rw [holonomy_map_fromPath _ γ i hγ, fromPath_eq_chartArrow i γ hγ, down i x hx, down i y hy,
    ← SingleObj.inv_as_inv, ← Functor.map_inv, ← SingleObj.comp_as_mul,
    ← F.map_comp, inv_chartArrow, chartArrow_comp]

/-- Inclusion of a smaller subspace into a larger one. -/
@[expose] def submap {A B : Set X} (h : A ⊆ B) : C(A, B) :=
  ⟨Set.inclusion h, continuous_subtypeVal.subtype_mk _⟩

private theorem sub_label {A B : Set X} (h : A ⊆ B)
    (F : FundamentalGroupoid B ⥤ SingleObj G) (x y : A) (hxy : x < y) :
    label (FundamentalGroupoid.map (submap h) ⋙ F) ⟨(x, y), hxy⟩ =
      label F ⟨(Set.inclusion h x, Set.inclusion h y), hxy⟩ := by
  let p := chartPath x hxy.le (le_refl x)
  have hp : range (p.map (submap h).continuous) ⊆ Ici (Set.inclusion h x) := by
    rintro _ ⟨t, rfl⟩
    exact range_chartPath_subset x hxy.le le_rfl ⟨t, rfl⟩
  exact congrArg (fun q ↦ (F.map q : G)) (fromPath_eq_chartArrow _ _ hp)

omit [TopologicalSpace X] [Topology.IsUpperSet X] in
private theorem restrict_apply (S : Set X) (L : Edge X → G) (x y : S) (h : x < y) :
    restrictLabel S L ⟨(x, y), h⟩ = L ⟨(x.val, y.val), h⟩ := by
  rw [← eps_of_lt (restrictLabel S L) h, eps_restrictLabel,
    eps_of_lt _ (show x.val < y.val from h)]

/-- Compatible group-valued functors on two open pieces arise from a common cocycle. -/
theorem glue_functors {U V : Set X} (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    (F : FundamentalGroupoid U ⥤ SingleObj G) (D : FundamentalGroupoid V ⥤ SingleObj G)
    (agree : FundamentalGroupoid.map (submap (inter_subset_left (s := U) (t := V))) ⋙ F =
      FundamentalGroupoid.map (submap inter_subset_right) ⋙ D) :
    ∃ (L : Edge X → G) (hL : IsCocycle L),
      holonomy (isCocycle_restrictLabel hL U) = F ∧
      holonomy (isCocycle_restrictLabel hL V) = D := by
  classical
  have up := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu
  have vp := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hv
  have cover (x : X) : x ∈ U ∨ x ∈ V := show x ∈ U ∪ V from hc.symm ▸ mem_univ x
  let L : Edge X → G := fun e ↦
    if h : e.val.1 ∈ U then
      label F ⟨(⟨_, h⟩, ⟨_, up e.property.le h⟩), e.property⟩
    else
      let k := (cover _).resolve_left h
      label D ⟨(⟨_, k⟩, ⟨_, vp e.property.le k⟩), e.property⟩
  have lf : restrictLabel U L = label F := by
    apply funext
    rintro ⟨⟨x, y⟩, h⟩
    simp only [restrict_apply, L, dite_eq_left x.property]
  have ld : restrictLabel V L = label D := by
    apply funext
    rintro ⟨⟨x, y⟩, h⟩
    by_cases hx : x.val ∈ U
    · let a : ↥(U ∩ V) := ⟨x.val, hx, x.property⟩
      let b : ↥(U ∩ V) := ⟨y.val, up h.le hx, y.property⟩
      simp only [restrict_apply, L, dite_eq_left hx]
      have eq := congrArg (fun H ↦ label H ⟨(a, b), h⟩) agree
      rw [sub_label, sub_label] at eq
      exact eq
    · simp only [restrict_apply, L, dite_eq_right hx]
  have hL : IsCocycle L := by
    intro a b c hab hbc
    rcases cover a with h | h
    · have t : IsCocycle (restrictLabel U L) := lf.symm ▸ triangle F
      simpa only [restrict_apply] using t ⟨a, h⟩ ⟨b, up hab.le h⟩
        ⟨c, up (hab.trans hbc).le h⟩ hab hbc
    · have t : IsCocycle (restrictLabel V L) := ld.symm ▸ triangle D
      simpa only [restrict_apply] using t ⟨a, h⟩ ⟨b, vp hab.le h⟩
        ⟨c, vp (hab.trans hbc).le h⟩ hab hbc
  exact ⟨L, hL, (holonomy_congr lf _ (triangle F)).trans (recover F),
    (holonomy_congr ld _ (triangle D)).trans (recover D)⟩

end TopologyByExample.AsphericalUnion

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

end TopologyByExample.AsphericalUnion
