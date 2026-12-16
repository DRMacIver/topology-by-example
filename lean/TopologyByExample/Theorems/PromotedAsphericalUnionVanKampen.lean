/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.PushoutI
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import TopologyByExample.Slices.FiniteT0.BundlePart03
public import TopologyByExample.Slices.FiniteT0.BundlePart05
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02
public import TopologyByExample.Theorems.PromotedAsphericalUnion

/-!
# `TopologyByExample.Theorems.PromotedAsphericalUnionVanKampen`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Wip.AsphericalUnionHolonomy
section _Consolidated_001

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

end
end _Consolidated_001

-- Source: TopologyByExample.Wip.AsphericalUnionCircle
section _Consolidated_002

/-!
# `π₁`-injectivity of pieces with cyclic fundamental groups

Whitehead's union theorem (`Wip/AsphericalUnion.lean`) needs each piece of an open cover to be
`π₁`-injective. For the pieces of a mapping-torus model of a Baumslag–Solitar group, every path
component has an infinite cyclic fundamental group. This file reduces `π₁`-injectivity of such a
piece to finitely many checks:

* a homomorphism from a cyclic group is injective as soon as some element has an image of
  infinite order (`TopologyByExample.AsphericalUnion.injective_of_isCyclic`);
* the holonomy of a cocycle gives a homomorphism on each fundamental group
  (`TopologyByExample.AsphericalUnion.loopHom`);
* a covering map is injective on fundamental groups
  (`TopologyByExample.AsphericalUnion.fundamentalGroup_map_injective`), which, with a covering
  of the four-point circle, shows that a fundamental group is cyclic;
* comparable points of a poset are joined by a path, so a chain of comparabilities joins its
  ends (`TopologyByExample.AsphericalUnion.joined_of_chain`).

The main result, `TopologyByExample.AsphericalUnion.piOneInjective_of_isCyclic`, assembles them:
a subset `S` is `π₁`-injective if every point of `S` is joined in `S` to a point at which the
fundamental group of `S` is cyclic and the holonomy of a cocycle of the whole poset takes a value
of infinite order on some loop in `S`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Set Topology

namespace TopologyByExample.AsphericalUnion

open FinitePoset FinitePoset.EdgePath

universe u v

section Cyclic

variable {Γ G : Type*} [Group Γ] [Group G]

/-- A homomorphism from a cyclic group is injective as soon as the image of some element has
infinite order. -/
theorem injective_of_isCyclic [IsCyclic Γ] (ρ : Γ →* G) (δ : Γ) (hδ : ¬ IsOfFinOrder (ρ δ)) :
    Function.Injective ρ := by
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := Γ)
  rw [injective_iff_map_eq_one]
  intro γ hγ
  obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp (hg γ)
  obtain ⟨m, rfl⟩ := Subgroup.mem_zpowers_iff.mp (hg δ)
  rcases eq_or_ne n 0 with rfl | hn
  · exact zpow_zero g
  refine absurd ?_ hδ
  rw [map_zpow] at hγ ⊢
  have hfin : IsOfFinOrder (ρ g) := isOfFinOrder_iff_zpow_eq_one.mpr ⟨n, hn, hγ⟩
  exact hfin.zpow

end Cyclic

section Loop

variable {X : Type u} [TopologicalSpace X] {G : Type v} [Group G]

/-- A functor from the fundamental groupoid to a group, restricted to the loops at a point. -/
def loopHom (F : FundamentalGroupoid X ⥤ SingleObj G) (x : X) : FundamentalGroup X x →* G where
  toFun p := F.map p.asHom
  map_one' := F.map_id _
  map_mul' p q := by
    change F.map (q.asHom ≫ p.asHom) = _
    rw [F.map_comp, SingleObj.comp_as_mul]

theorem loopHom_apply (F : FundamentalGroupoid X ⥤ SingleObj G) (x : X)
    (p : FundamentalGroup X x) : loopHom F x p = F.map p.asHom :=
  rfl

end Loop

section Covering

variable {E : Type u} {X : Type v} [TopologicalSpace E] [TopologicalSpace X]

/-- A covering map is injective on fundamental groups. -/
theorem fundamentalGroup_map_injective (p : C(E, X)) (hp : IsCoveringMap p) (e : E) :
    Function.Injective (FundamentalGroup.map p e) := by
  rintro ⟨a⟩ ⟨b⟩ hab
  replace hab := congrArg End.asHom hab
  congr 1
  induction a using Path.Homotopic.Quotient.ind with | mk γ =>
  induction b using Path.Homotopic.Quotient.ind with | mk δ =>
  have h : (γ.map p.continuous).Homotopic (δ.map p.continuous) :=
    Path.Homotopic.Quotient.exact hab
  exact Path.Homotopic.Quotient.eq.mpr <| (hp.homotopicRel_iff_comp
    (f₀ := γ.toContinuousMap) (f₁ := δ.toContinuousMap) (S := {0, 1})
    ⟨0, Or.inl rfl, by simp⟩).mpr h

/-- A space with a covering map to a space with cyclic fundamental groups has cyclic
fundamental groups. -/
theorem isCyclic_of_isCoveringMap (p : C(E, X)) (hp : IsCoveringMap p) (e : E)
    [IsCyclic (FundamentalGroup X (p e))] : IsCyclic (FundamentalGroup E e) :=
  isCyclic_of_injective _ (fundamentalGroup_map_injective p hp e)

end Covering

section Joined

variable {X : Type u} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]

/-- Comparable points of a poset with the upper-set topology are joined by a path. -/
theorem joined_of_le {x y : X} (h : x ≤ y) : Joined x y :=
  ⟨chartPath x le_rfl h⟩

/-- Comparable points are joined by a path. -/
theorem joined_of_comparable {x y : X} (h : x ≤ y ∨ y ≤ x) : Joined x y :=
  h.elim joined_of_le fun h ↦ (joined_of_le h).symm

/-- Every point of a chain of comparabilities is joined to its first point. -/
theorem joined_of_chain : ∀ (x : X) (l : List X),
    List.IsChain (fun a b ↦ a ≤ b ∨ b ≤ a) (x :: l) → ∀ y ∈ x :: l, Joined x y
  | x, [], _, y, hy => by
    rw [List.mem_singleton.mp hy]
  | x, z :: l, h, y, hy => by
    rw [List.isChain_cons_cons] at h
    have hz := joined_of_comparable h.1
    rcases List.mem_cons.mp hy with rfl | hy
    · exact Joined.refl _
    exact hz.trans (joined_of_chain z l h.2 y hy)

end Joined

section Piece

variable {X : Type u} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
  {G : Type v} [Group G] {L : Edge X → G}

/-- **`π₁`-injectivity from cyclic fundamental groups.** A subset `S` is `π₁`-injective if every
point of `S` is joined in `S` to a point `s` at which the fundamental group of `S` is cyclic and
the holonomy of the restriction of a cocycle has a value of infinite order on some loop. -/
theorem piOneInjective_of_isCyclic (hL : IsCocycle L) (S : Set X)
    (h : ∀ y : S, ∃ s : S, Joined s y ∧ IsCyclic (FundamentalGroup S s) ∧
      ∃ δ : FundamentalGroup S s,
        ¬ IsOfFinOrder (loopHom (holonomy (isCocycle_restrictLabel hL S)) s δ)) :
    PiOneInjective S := by
  have : (holonomy (isCocycle_restrictLabel hL S)).Faithful := by
    refine faithful_of_injective _ fun y ↦ ?_
    obtain ⟨s, hs, hcyc, δ, hδ⟩ := h y
    refine ⟨s, hs, fun f g hfg ↦ ?_⟩
    have := injective_of_isCyclic _ δ hδ (a₁ := .of f) (a₂ := .of g) hfg
    exact congrArg End.asHom this
  exact piOneInjective_of_faithful hL S

end Piece

end TopologyByExample.AsphericalUnion

end
end _Consolidated_002

-- Source: TopologyByExample.Wip.AsphericalUnionVanKampen
section _Consolidated_003

/-!
# Generation of fundamental groups by an open cover, and holonomy isomorphisms

Let `X = U ∪ V` with `U` and `V` open, and let `r` be a point joined to every point of `U`
inside `U`, to every point of `V` inside `V`, and to every point of `U ∩ V` inside `U ∩ V`. Then
the fundamental group `π₁(X, r)` is generated by the loops at `r` inside `U` and inside `V`: two
homomorphisms out of `π₁(X, r)` that agree on such loops are equal
(`TopologyByExample.AsphericalUnion.fundamentalGroup_hom_ext_of_cover`). This is the easy half of
the Seifert–van Kampen theorem; it is proved by conjugating with routes chosen inside the pieces
and using that a functor out of a fundamental groupoid is determined by its values on paths
inside the members of an open cover.

The consequence used for the finite models of Higman's group: if a homomorphism
`F : π₁(X, r) → PushoutI φ` sends the loops of `U` and of `V` into the two factors through
isomorphisms `π₁(U, r) ≃* G₀` and `π₁(V, r) ≃* G₁`, compatibly with the amalgamated subgroup,
then `F` is an isomorphism (`TopologyByExample.AsphericalUnion.pushoutMulEquiv`): the inverse is
assembled from the inverses of the two isomorphisms by the universal property of the pushout.

The file also records three facts about the holonomy of an edge labelling of a poset: it
commutes with group homomorphisms (`holonomy_mapLabel`), it is natural along order embeddings
(`holonomy_pullLabel`), and when the labelling is trivial on the edges of a rooted spanning tree
the loop of an edge has holonomy the label of the edge (`loopHom_holonomy_edgeLoop`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Set Topology

namespace TopologyByExample.AsphericalUnion

open FinitePoset FinitePoset.EdgePath

universe u v w

/-! ### Generation by an open cover -/

section Generation

variable {X : Type u} [TopologicalSpace X]

/-- Conjugation by routes from a base point, as a functor to the fundamental group. -/
def routeConjFunctor {r : X} (ρ : ∀ x : X, FundamentalGroupoid.mk r ⟶ FundamentalGroupoid.mk x) :
    FundamentalGroupoid X ⥤ SingleObj (FundamentalGroup X r) where
  obj _ := SingleObj.star _
  map {x y} γ := End.of (ρ x.as ≫ γ ≫ inv (ρ y.as))
  map_id x := by
    apply End.ext
    simp only [Category.id_comp, IsIso.hom_inv_id]
    rfl
  map_comp f g := by
    apply End.ext
    rw [SingleObj.comp_as_mul, End.mul_asHom]
    simp

theorem fromPath_trans {a b c : X} (p : Path a b) (q : Path b c) :
    FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (p.trans q)) =
      FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk p) ≫
        FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk q) :=
  rfl

theorem inv_fromPath {a b : X} (p : Path a b) :
    inv (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk p)) =
      FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk p.symm) := by
  rw [← Groupoid.inv_eq_inv]
  rfl

/-- **Generation by an open cover.** If `X = U ∪ V` with `U`, `V` open and every point is
joined to `r` by a path inside each piece that contains it, then homomorphisms out of
`π₁(X, r)` that agree on the loops inside `U` and inside `V` are equal. -/
theorem fundamentalGroup_hom_ext_of_cover {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hUV : U ∪ V = univ) {r : X}
    (route : ∀ x : X, ∃ γ : Path r x, (x ∈ U → range γ ⊆ U) ∧ (x ∈ V → range γ ⊆ V))
    {M : Type w} [Group M] (f g : FundamentalGroup X r →* M)
    (hfU : ∀ γ : Path r r, range γ ⊆ U →
      f (.of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ))) =
        g (.of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ))))
    (hfV : ∀ γ : Path r r, range γ ⊆ V →
      f (.of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ))) =
        g (.of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)))) :
    f = g := by
  choose R hR using route
  let ρ : ∀ x : X, FundamentalGroupoid.mk r ⟶ FundamentalGroupoid.mk x := fun x ↦
    FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (R x))
  let C : Bool → Set X := fun b ↦ bif b then U else V
  have hC : ∀ b, IsOpen (C b) := fun b ↦ by cases b <;> assumption
  have hCU : (⋃ b, C b) = univ := by
    rw [← hUV]
    ext x
    simp only [mem_iUnion, mem_union]
    constructor
    · rintro ⟨b, hb⟩
      cases b
      · exact Or.inr hb
      · exact Or.inl hb
    · rintro (h | h)
      · exact ⟨true, h⟩
      · exact ⟨false, h⟩
  have key := fundamentalGroupoid_functor_ext_of_openCover C hC hCU
    (routeConjFunctor ρ ⋙ SingleObj.mapHom _ _ f) (routeConjFunctor ρ ⋙ SingleObj.mapHom _ _ g)
    (by
      intro b a c γ hγ
      have ha : a ∈ C b := hγ ⟨0, γ.source⟩
      have hc : c ∈ C b := hγ ⟨1, γ.target⟩
      have hRa : range (R a) ⊆ C b := by
        cases b
        · exact (hR a).2 ha
        · exact (hR a).1 ha
      have hRc : range (R c) ⊆ C b := by
        cases b
        · exact (hR c).2 hc
        · exact (hR c).1 hc
      have hloop : range ((R a).trans (γ.trans (R c).symm)) ⊆ C b := by
        rw [Path.trans_range, Path.trans_range, Path.symm_range]
        exact union_subset hRa (union_subset hγ hRc)
      change f (End.of (ρ a ≫ _ ≫ inv (ρ c))) = g (End.of (ρ a ≫ _ ≫ inv (ρ c)))
      have he : ρ a ≫ FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ) ≫
          inv (ρ c) = FundamentalGroupoid.fromPath
            (Path.Homotopic.Quotient.mk ((R a).trans (γ.trans (R c).symm))) := by
        rw [fromPath_trans, fromPath_trans, ← inv_fromPath]
      rw [he]
      cases b
      · exact hfV _ hloop
      · exact hfU _ hloop)
  refine MonoidHom.ext fun q ↦ ?_
  have h := congrArg (fun F ↦ (F.map (inv (ρ r) ≫ q.asHom ≫ ρ r) : M)) key
  change f (End.of (ρ r ≫ (inv (ρ r) ≫ q.asHom ≫ ρ r) ≫ inv (ρ r))) =
    g (End.of (ρ r ≫ (inv (ρ r) ≫ q.asHom ≫ ρ r) ≫ inv (ρ r))) at h
  simpa using h

end Generation

/-! ### Isomorphisms onto amalgamated products -/

section Pushout

variable {X : Type u} [TopologicalSpace X] {G : Bool → Type v} [∀ i, Group (G i)]
  {H : Type v} [Group H] {φ : ∀ i, H →* G i}

/-- **The fundamental group of a union is an amalgamated product.** Let `X = U₀ ∪ U₁` be an
open cover as in `fundamentalGroup_hom_ext_of_cover`, with `r ∈ U₀ ∩ U₁`, and let
`F : π₁(X, r) → PushoutI φ` send the loops of `Uᵢ` into the factor `i` through an isomorphism
`hᵢ : π₁(Uᵢ, r) ≃* Gᵢ`. If the inverses of `h₀` and `h₁` agree on the amalgamated subgroup,
then `F` is an isomorphism. -/
def pushoutMulEquiv (U : Bool → Set X) (hU : ∀ i, IsOpen (U i)) (hcov : U false ∪ U true = univ)
    {r : X} (hr : ∀ i, r ∈ U i)
    (route : ∀ x : X, ∃ γ : Path r x, ∀ i, x ∈ U i → range γ ⊆ U i)
    (F : FundamentalGroup X r →* Monoid.PushoutI φ)
    (h : ∀ i, FundamentalGroup (U i) ⟨r, hr i⟩ ≃* G i)
    (hF : ∀ i, F.comp (FundamentalGroup.map ⟨Subtype.val, continuous_subtypeVal⟩ ⟨r, hr i⟩) =
      (Monoid.PushoutI.of i).comp (h i).toMonoidHom)
    (hcompat : ((FundamentalGroup.map ⟨Subtype.val, continuous_subtypeVal⟩ ⟨r, hr false⟩).comp
        (h false).symm.toMonoidHom).comp (φ false) =
      ((FundamentalGroup.map ⟨Subtype.val, continuous_subtypeVal⟩ ⟨r, hr true⟩).comp
        (h true).symm.toMonoidHom).comp (φ true)) :
    FundamentalGroup X r ≃* Monoid.PushoutI φ :=
  let ψi : ∀ i, G i →* FundamentalGroup X r := fun i ↦
    (FundamentalGroup.map ⟨Subtype.val, continuous_subtypeVal⟩ ⟨r, hr i⟩).comp
      (h i).symm.toMonoidHom
  let ψ : Monoid.PushoutI φ →* FundamentalGroup X r :=
    Monoid.PushoutI.lift ψi ((ψi false).comp (φ false)) (fun i ↦ by
      cases i
      · rfl
      · exact hcompat.symm)
  have hFψ : ∀ i (x : G i), F (ψi i x) = Monoid.PushoutI.of i x := fun i x ↦ by
    have := congrArg (fun k ↦ k ((h i).symm x)) (hF i)
    simpa [ψi] using this
  have hloop : ∀ i (γ : Path r r), range γ ⊆ U i →
      ψ (F (.of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)))) =
        .of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) := fun i γ hγ ↦ by
    let γ' : Path (⟨r, hr i⟩ : U i) ⟨r, hr i⟩ :=
      { toFun := fun t ↦ ⟨γ t, hγ ⟨t, rfl⟩⟩
        continuous_toFun := by fun_prop
        source' := Subtype.ext γ.source
        target' := Subtype.ext γ.target }
    have hmap : FundamentalGroup.map ⟨Subtype.val, continuous_subtypeVal⟩ ⟨r, hr i⟩
        (.of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ'))) =
        .of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) := by
      apply End.ext
      change Path.Homotopic.Quotient.mk (γ'.map continuous_subtypeVal) = _
      congr 1
    have := congrArg (fun k ↦ k (.of (FundamentalGroupoid.fromPath
      (Path.Homotopic.Quotient.mk γ')))) (hF i)
    simp only [MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom] at this
    rw [← hmap, this, Monoid.PushoutI.lift_of]
    simp [ψi]
  have hroute : ∀ x : X, ∃ γ : Path r x, (x ∈ U true → range γ ⊆ U true) ∧
      (x ∈ U false → range γ ⊆ U false) := fun x ↦
    let ⟨γ, hγ⟩ := route x
    ⟨γ, hγ true, hγ false⟩
  have hcov' : U true ∪ U false = univ := by rw [union_comm]; exact hcov
  have left : ψ.comp F = MonoidHom.id _ :=
    fundamentalGroup_hom_ext_of_cover (hU true) (hU false) hcov' hroute _ _
      (fun γ hγ ↦ hloop true γ hγ) (fun γ hγ ↦ hloop false γ hγ)
  have right : F.comp ψ = MonoidHom.id _ :=
    Monoid.PushoutI.hom_ext_nonempty fun i ↦ MonoidHom.ext fun x ↦ by
      simp only [MonoidHom.comp_apply, Monoid.PushoutI.lift_of, MonoidHom.id_apply, ψ]
      exact hFψ i x
  MonoidHom.toMulEquiv F ψ left right

theorem pushoutMulEquiv_apply (U : Bool → Set X) (hU : ∀ i, IsOpen (U i))
    (hcov : U false ∪ U true = univ) {r : X} (hr : ∀ i, r ∈ U i)
    (route : ∀ x : X, ∃ γ : Path r x, ∀ i, x ∈ U i → range γ ⊆ U i)
    (F : FundamentalGroup X r →* Monoid.PushoutI φ)
    (h : ∀ i, FundamentalGroup (U i) ⟨r, hr i⟩ ≃* G i) (hF) (hcompat)
    (p : FundamentalGroup X r) :
    pushoutMulEquiv U hU hcov hr route F h hF hcompat p = F p :=
  rfl

end Pushout

/-! ### Holonomy along homomorphisms and order embeddings -/

section Holonomy

variable {P : Type u} [PartialOrder P] {G : Type v} [Group G] {K : Type w} [Group K]

/-- The image of an edge labelling under a group homomorphism. -/
def mapLabel (f : G →* K) (L : Edge P → G) : Edge P → K := fun e ↦ f (L e)

variable {L : Edge P → G}

theorem isCocycle_mapLabel (f : G →* K) (hL : IsCocycle L) : IsCocycle (mapLabel f L) :=
  fun a b c hab hbc ↦ by simp only [mapLabel, ← map_mul, hL a b c hab hbc]

theorem eps_mapLabel (f : G →* K) (L : Edge P → G) (i z : P) :
    eps (mapLabel f L) i z = f (eps L i z) := by
  rw [map_eps]
  rfl

variable [TopologicalSpace P] [Topology.IsUpperSet P]

/-- The holonomy of the image of a cocycle under a homomorphism is the image of its
holonomy. -/
theorem holonomy_mapLabel (f : G →* K) (hL : IsCocycle L) :
    holonomy (isCocycle_mapLabel f hL) = holonomy hL ⋙ SingleObj.mapHom _ _ f := by
  apply fundamentalGroupoid_functor_ext_of_openCover (fun i : P ↦ Ici i) isOpen_Ici'
    EdgePath.iUnion_Ici
  intro i a b γ hγ
  change _ = f ((holonomy hL).map _ : G)
  rw [holonomy_map_fromPath _ γ i hγ, holonomy_map_fromPath hL γ i hγ, eps_mapLabel,
    eps_mapLabel, map_mul, map_inv]

theorem loopHom_holonomy_mapLabel (f : G →* K) (hL : IsCocycle L) (x : P) :
    loopHom (holonomy (isCocycle_mapLabel f hL)) x = f.comp (loopHom (holonomy hL) x) := by
  rw [holonomy_mapLabel]
  rfl

end Holonomy

section Pull

variable {P : Type u} [PartialOrder P] {Q : Type v} [PartialOrder Q] {G : Type w} [Group G]

/-- The pullback of an edge labelling along an order embedding. -/
def pullLabel (f : P ↪o Q) (L : Edge Q → G) : Edge P → G :=
  fun e ↦ L ⟨(f e.val.1, f e.val.2), f.lt_iff_lt.mpr e.property⟩

variable {L : Edge Q → G}

theorem isCocycle_pullLabel (f : P ↪o Q) (hL : IsCocycle L) : IsCocycle (pullLabel f L) :=
  fun a b c hab hbc ↦ hL (f a) (f b) (f c) (f.lt_iff_lt.mpr hab) (f.lt_iff_lt.mpr hbc)

theorem eps_pullLabel (f : P ↪o Q) (L : Edge Q → G) (i z : P) :
    eps (pullLabel f L) i z = eps L (f i) (f z) := by
  by_cases h : i < z
  · rw [eps_of_lt _ h, eps_of_lt _ (f.lt_iff_lt.mpr h)]
    rfl
  · have h' : ¬ f i < f z := fun h' ↦ h (f.lt_iff_lt.mp h')
    simp [eps, h, h']

variable [TopologicalSpace P] [Topology.IsUpperSet P] [TopologicalSpace Q]
  [Topology.IsUpperSet Q]

/-- An order embedding as a continuous map of upper-set topologies. -/
def embMap (f : P ↪o Q) : C(P, Q) :=
  ⟨f, Topology.IsUpperSet.monotone_iff_continuous.mp f.monotone⟩

/-- The holonomy of the pullback of a cocycle along an order embedding is the holonomy of the
cocycle along the embedding. -/
theorem holonomy_pullLabel (f : P ↪o Q) (hL : IsCocycle L) :
    holonomy (isCocycle_pullLabel f hL) = FundamentalGroupoid.map (embMap f) ⋙ holonomy hL := by
  apply fundamentalGroupoid_functor_ext_of_openCover (fun i : P ↦ Ici i) isOpen_Ici'
    EdgePath.iUnion_Ici
  intro i a b γ hγ
  have hγ' : range (γ.map (embMap f).continuous) ⊆ Ici (f i) := by
    rintro _ ⟨t, rfl⟩
    exact f.monotone (hγ ⟨t, rfl⟩)
  change _ = ((holonomy hL).map
    (FundamentalGroupoid.fromPath
      (Path.Homotopic.Quotient.mk (γ.map (embMap f).continuous))) : G)
  rw [holonomy_map_fromPath _ γ i hγ, holonomy_map_fromPath hL _ (f i) hγ', eps_pullLabel,
    eps_pullLabel]
  rfl

theorem loopHom_holonomy_pullLabel (f : P ↪o Q) (hL : IsCocycle L) (x : P) :
    loopHom (holonomy (isCocycle_pullLabel f hL)) x =
      (loopHom (holonomy hL) (f x)).comp (FundamentalGroup.map (embMap f) x) := by
  rw [holonomy_pullLabel]
  rfl

end Pull

/-! ### Labellings that are trivial on a spanning tree -/

section Tree

variable {X : Type u} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
  {G : Type v} [Group G] {L : Edge X → G} {x₀ : X} (T : RootedTree x₀) [DecidableLT X]

/-- A cocycle that is trivial on the edges of a rooted spanning tree has trivial holonomy along
the routes of the tree. -/
theorem holonomy_route_eq_one (hL : IsCocycle L) (hT : ∀ v (hv : v ≠ x₀), L (T.edge v hv) = 1)
    (v : X) : ((holonomy hL).map (T.route v) : G) = 1 := by
  induction hd : T.depth v using Nat.strong_induction_on generalizing v with
  | _ n ih =>
    by_cases hv : v = x₀
    · subst v
      rw [T.route_root]
      exact (holonomy hL).map_id _
    rw [T.route_of_ne v hv, Functor.map_comp, SingleObj.comp_as_mul,
      ih _ (hd ▸ T.depth_lt v hv) _ rfl, mul_one, RootedTree.step, holonomy_map_chartArrow]
    have he := hT v hv
    unfold RootedTree.edge at he
    unfold RootedTree.base
    split_ifs with h
    · simp only [h, ↓reduceDIte] at he
      simp [eps_of_lt _ h, he]
      rfl
    · simp only [h, ↓reduceDIte] at he
      simp [eps_of_lt _ ((T.comparable v hv).resolve_left h), he]
      rfl

/-- For a cocycle that is trivial on the edges of a rooted spanning tree, the holonomy of the
loop of an edge is its label. -/
theorem loopHom_holonomy_edgeLoop (hL : IsCocycle L)
    (hT : ∀ v (hv : v ≠ x₀), L (T.edge v hv) = 1) (e : Edge X) :
    loopHom (holonomy hL) x₀ (edgeLoop T e) = L e := by
  obtain ⟨⟨a, b⟩, h⟩ := e
  rw [loopHom_apply]
  change ((holonomy hL).map (T.route b ≫ chartArrow a h.le le_rfl ≫ inv (T.route a)) : G) = _
  rw [Functor.map_comp, Functor.map_comp, Functor.map_inv, SingleObj.comp_as_mul,
    SingleObj.comp_as_mul, SingleObj.inv_as_inv, holonomy_route_eq_one T hL hT,
    holonomy_route_eq_one T hL hT, holonomy_map_chartArrow, eps_self, eps_of_lt _ h]
  simp only [inv_one, one_mul, mul_one]

end Tree

end TopologyByExample.AsphericalUnion

end
end _Consolidated_003
