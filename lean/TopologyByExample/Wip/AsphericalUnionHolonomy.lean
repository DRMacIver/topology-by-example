/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Beat
public import TopologyByExample.Slices.FiniteT0.VanKampen
public import TopologyByExample.Wip.AsphericalUnion
public import TopologyByExample.Wip.FiniteT0FullEdgePathCharts

/-!
# `π₁`-injectivity of subposets from the holonomy of an edge labelling

Let `X` be a partial order with the upper-set topology and `L` a cocycle on its strictly
comparable pairs with values in a group `G`. Its holonomy is a functor from the fundamental
groupoid of `X` to `G`. For a subset `S`, the restriction of `L` is a cocycle on `S`, and the
holonomy of the restriction is the holonomy of `L` along the inclusion
(`TopologyByExample.AsphericalUnion.holonomy_restrict_map`). Hence, if the holonomy of the
restriction is faithful, loops in `S` that are homotopic in `X` are homotopic in `S`: `S` is
`π₁`-injective (`TopologyByExample.AsphericalUnion.piOneInjective_of_faithful`).

Faithfulness of a functor from a fundamental groupoid to a group may be checked at one point of
each path component (`TopologyByExample.AsphericalUnion.faithful_of_injective`).

This is the form in which `π₁`-injectivity enters Whitehead's union theorem
(`Wip/AsphericalUnion.lean`): one labelling of the whole space by a group in which the
fundamental groups of the pieces embed (for Higman's complex, Higman's group) certifies all the
pieces at once.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory Set Topology

namespace TopologyByExample.AsphericalUnion

open FinitePoset FinitePoset.EdgePath Wedge Wedge.IsOpenWedge

universe u v

section Faithful

variable {Y : Type u} [TopologicalSpace Y] {G : Type v} [Group G]

/-- A functor from a fundamental groupoid to a group is faithful when it is injective on the
loops at one point of each path component. -/
theorem faithful_of_injective (F : FundamentalGroupoid Y ⥤ SingleObj G)
    (h : ∀ y : Y, ∃ s : Y, Joined s y ∧
      ∀ f g : FundamentalGroupoid.mk s ⟶ FundamentalGroupoid.mk s, F.map f = F.map g → f = g) :
    F.Faithful where
  map_injective {a b} f g hfg := by
    obtain ⟨s, hs, hinj⟩ := h a.as
    let p : FundamentalGroupoid.mk s ⟶ a :=
      FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk hs.somePath)
    have key : p ≫ f ≫ inv g ≫ inv p = 𝟙 _ := by
      apply hinj
      simp only [Functor.map_comp, Functor.map_inv, hfg, IsIso.hom_inv_id_assoc,
        IsIso.hom_inv_id]
      exact (F.map_id _).symm
    have : f ≫ inv g = 𝟙 _ := by
      have := congrArg (fun k ↦ inv p ≫ k ≫ p) key
      simpa using this
    simpa using congrArg (· ≫ g) this

end Faithful

section Restrict

variable {X : Type u} [PartialOrder X] {G : Type v} [Group G]

/-- The restriction of an edge labelling to a subset. -/
def restrictLabel (S : Set X) (L : Edge X → G) : Edge S → G :=
  fun e ↦ L ⟨(e.val.1.val, e.val.2.val), e.property⟩

variable {L : Edge X → G}

theorem isCocycle_restrictLabel (hL : IsCocycle L) (S : Set X) :
    IsCocycle (restrictLabel S L) :=
  fun a b c hab hbc ↦ hL a.val b.val c.val hab hbc

theorem eps_restrictLabel (S : Set X) (L : Edge X → G) (i z : S) :
    eps (restrictLabel S L) i z = eps L i.val z.val := by
  by_cases h : i < z
  · rw [eps_of_lt _ h, eps_of_lt _ (show i.val < z.val from h)]
    rfl
  · have h' : ¬ i.val < z.val := h
    simp [eps, h, h']

variable [TopologicalSpace X] [Topology.IsUpperSet X]

/-- The holonomy of the restriction of a cocycle to `S` is the holonomy of the cocycle along the
inclusion of `S`. -/
theorem holonomy_restrict_eq (hL : IsCocycle L) (S : Set X) :
    holonomy (isCocycle_restrictLabel hL S) = FundamentalGroupoid.map (incl S) ⋙ holonomy hL := by
  apply fundamentalGroupoid_functor_ext_of_openCover (fun i : S ↦ Ici i) isOpen_Ici'
    EdgePath.iUnion_Ici
  intro i a b γ hγ
  have hγ' : range (γ.map continuous_subtypeVal) ⊆ Ici i.val := by
    rintro _ ⟨t, rfl⟩
    exact hγ ⟨t, rfl⟩
  change _ = ((holonomy hL).map
    (FundamentalGroupoid.fromPath
      (Path.Homotopic.Quotient.mk (γ.map continuous_subtypeVal))) : G)
  rw [holonomy_map_fromPath _ γ i hγ, holonomy_map_fromPath hL _ i.val hγ',
    eps_restrictLabel, eps_restrictLabel]

/-- The holonomy of the restriction along a path in `S` is the holonomy along its image. -/
theorem holonomy_restrict_map (hL : IsCocycle L) (S : Set X) {a b : S} (γ : Path a b) :
    ((holonomy (isCocycle_restrictLabel hL S)).map
        (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) : G) =
      (holonomy hL).map
        (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (γ.map continuous_subtypeVal))) :=
  by rw [holonomy_restrict_eq hL S]; rfl

/-- A loop of generalized loops of dimension one as a path. -/
private theorem genLoop_homotopic_iff {Y : Type*} [TopologicalSpace Y] {y : Y}
    (f g : GenLoop (Fin 1) Y y) :
    GenLoop.Homotopic f g ↔
      (genLoopEquivOfUnique (Fin 1) f).Homotopic (genLoopEquivOfUnique (Fin 1) g) := by
  have e := (homotopyGroupEquivFundamentalGroupOfUnique (X := Y) (x := y) (Fin 1)).injective
  constructor
  · intro h
    have h1 : (Quotient.mk _ f : HomotopyGroup (Fin 1) Y y) = Quotient.mk _ g := Quotient.sound h
    have h2 := congrArg (homotopyGroupEquivFundamentalGroupOfUnique (X := Y) (x := y) (Fin 1)) h1
    exact Quotient.exact (End.homEquiv.symm.injective h2)
  · intro h
    have h2 : (homotopyGroupEquivFundamentalGroupOfUnique (X := Y) (x := y) (Fin 1))
        (Quotient.mk _ f) = homotopyGroupEquivFundamentalGroupOfUnique (Fin 1) (Quotient.mk _ g) :=
      congrArg End.homEquiv.symm (Quotient.sound h)
    exact Quotient.exact (e h2)

/-- If the holonomy of the restriction of a cocycle to `S` is faithful, then `S` is
`π₁`-injective. -/
theorem piOneInjective_of_faithful (hL : IsCocycle L) (S : Set X)
    [(holonomy (isCocycle_restrictLabel hL S)).Faithful] : PiOneInjective S := by
  refine fun s f g hfg ↦ ?_
  rw [genLoop_homotopic_iff] at hfg ⊢
  rw [← FundamentalGroupoid.fromPath_eq_iff_homotopic] at hfg ⊢
  apply (holonomy (isCocycle_restrictLabel hL S)).map_injective
  have hf := holonomy_restrict_map hL S (genLoopEquivOfUnique (Fin 1) f)
  have hg := holonomy_restrict_map hL S (genLoopEquivOfUnique (Fin 1) g)
  change ((holonomy (isCocycle_restrictLabel hL S)).map _ : G) =
    (holonomy (isCocycle_restrictLabel hL S)).map _
  rw [hf, hg]
  exact congrArg (fun k ↦ ((holonomy hL).map k : G)) hfg

end Restrict

end TopologyByExample.AsphericalUnion
