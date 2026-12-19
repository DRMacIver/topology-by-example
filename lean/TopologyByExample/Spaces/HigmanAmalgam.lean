/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.PromotedAsphericalUnionVanKampen
import Mathlib.Tactic.TypeStar

/-!
# Holonomy isomorphisms onto amalgamated products

For posets with the upper-set topology, this file packages the van Kampen step of
`PromotedAsphericalUnionVanKampen` in terms of edge labellings.

* `bijective_loopHom_of_joined`: bijectivity of the holonomy on the loops at one point implies
  it at every point joined to it.
* `bijective_map_orderIso`: an order isomorphism induces bijections of fundamental groups.
* `rangeLabel`: a labelling of `P` moved to the range of an order embedding `g : P ↪o X`, with
  `holonomy_mapLabel_rangeLabel`, `bijective_rangeLabel`, `piOneInjective_range` (the range is
  `π₁`-injective when the labelling of `X` restricts to an injective image of a labelling of `P`
  whose holonomy is bijective).
* `isCocycle_of_charts`: a labelling that is, on each of two upward closed ranges of order
  embeddings covering `X`, the image of one cocycle, is a cocycle.
* `bijective_loopHom_amalgam`: if `X = U₀ ∪ U₁` (open), the labelling `L` with values in an
  amalgamated product restricts on `Uᵢ` to the image under `ofᵢ` of a labelling with bijective
  holonomy, and the generators of the amalgamated subgroup are the holonomies of loops in
  `U₀ ∩ U₁`, then the holonomy of `L` is bijective.

The proofs are from `AsphericalUnionAmalgam`, written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open CategoryTheory Set Topology Function

namespace TopologyByExample.AsphericalUnion

open FinitePoset FinitePoset.EdgePath

/-! ### Changing the base point -/

section Conj

variable {X : Type*} [TopologicalSpace X] {G : Type*} [Group G]

theorem loopHom_conj (F : FundamentalGroupoid X ⥤ SingleObj G) {x y : X}
    (α : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y) (γ : FundamentalGroup X x) :
    loopHom F y ((asIso α).conj γ) = MulAut.conj (F.map α : G) (loopHom F x γ) := by
  rw [loopHom_apply, loopHom_apply]
  change F.map (inv α ≫ γ.asHom ≫ α) = _
  rw [F.map_comp, F.map_comp, Functor.map_inv, SingleObj.comp_as_mul, SingleObj.comp_as_mul,
    SingleObj.inv_as_inv, MulAut.conj_apply, mul_assoc]

/-- Bijectivity of the holonomy on loops moves along paths. -/
theorem bijective_loopHom_of_joined (F : FundamentalGroupoid X ⥤ SingleObj G) {x y : X}
    (h : Joined x y) (hb : Bijective (loopHom F x)) : Bijective (loopHom F y) := by
  let α : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y :=
    FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk h.somePath)
  have hc : loopHom F y = (MulAut.conj (F.map α : G)) ∘ loopHom F x ∘ (asIso α).conj.symm := by
    funext γ
    simp only [comp_apply]
    rw [← loopHom_conj F α, MulEquiv.apply_symm_apply]
  rw [hc]
  exact (MulAut.conj _).bijective.comp (hb.comp (asIso α).conj.symm.bijective)

/-- Injectivity of the holonomy on loops moves along paths. -/
theorem injective_loopHom_of_joined (F : FundamentalGroupoid X ⥤ SingleObj G) {x y : X}
    (h : Joined x y) (hb : Injective (loopHom F x)) : Injective (loopHom F y) := by
  let α : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y :=
    FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk h.somePath)
  have hc : loopHom F y = (MulAut.conj (F.map α : G)) ∘ loopHom F x ∘ (asIso α).conj.symm := by
    funext γ
    simp only [comp_apply]
    rw [← loopHom_conj F α, MulEquiv.apply_symm_apply]
  rw [hc]
  exact (MulAut.conj _).injective.comp (hb.comp (asIso α).conj.symm.injective)

end Conj

/-! ### Fundamental groups along homeomorphisms -/

section Homeomorph

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A homeomorphism induces a bijection of fundamental groups. -/
theorem bijective_map_homeomorph (e : X ≃ₜ Y) (x : X) :
    Bijective (FundamentalGroup.map ⟨e, e.continuous⟩ x) := by
  constructor
  · have hcomp : FundamentalGroupoid.map ⟨e, e.continuous⟩ ⋙
        FundamentalGroupoid.map ⟨e.symm, e.symm.continuous⟩ = 𝟭 _ := by
      rw [← FundamentalGroupoid.map_comp]
      have : (ContinuousMap.comp ⟨e.symm, e.symm.continuous⟩ ⟨e, e.continuous⟩ : C(X, X)) =
          ContinuousMap.id X := by
        ext z
        exact e.symm_apply_apply z
      rw [this, FundamentalGroupoid.map_id]
    have : (FundamentalGroupoid.map ⟨e, e.continuous⟩).Faithful :=
      Functor.Faithful.of_comp_eq hcomp
    intro a b hab
    exact End.ext ((FundamentalGroupoid.map ⟨e, e.continuous⟩).map_injective
      (congrArg End.asHom hab))
  · intro γ
    obtain ⟨p, hp⟩ : ∃ p : Path (e x) (e x),
        Path.Homotopic.Quotient.mk p = (γ.asHom : Path.Homotopic.Quotient (e x) (e x)) :=
      Quotient.exists_rep _
    have hx : e.symm (e x) = x := e.symm_apply_apply x
    refine ⟨.of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk
      ((p.map e.symm.continuous).cast hx.symm hx.symm))), ?_⟩
    apply End.ext
    change Path.Homotopic.Quotient.mk (((p.map e.symm.continuous).cast hx.symm hx.symm).map
      e.continuous) = (γ.asHom : Path.Homotopic.Quotient (e x) (e x))
    rw [← hp]
    congr 1
    ext t
    exact e.apply_symm_apply (p t)

variable {α β : Type*} [PartialOrder α] [PartialOrder β] [TopologicalSpace α]
  [TopologicalSpace β] [Topology.IsUpperSet α] [Topology.IsUpperSet β]

/-- An order isomorphism of upper-set topologies induces bijections of fundamental groups. -/
theorem bijective_map_orderIso (e : α ≃o β) (a : α) :
    Bijective (FundamentalGroup.map (embMap e.toOrderEmbedding) a) :=
  bijective_map_homeomorph (homeomorphOfOrderIso e) a

end Homeomorph

/-! ### Labellings moved to ranges -/

section Range

variable {P X : Type*} [PartialOrder P] [PartialOrder X] {K G : Type*} [Group K] [Group G]

/-- A labelling of `P` moved to the range of an order embedding of `P`. -/
noncomputable def rangeLabel (g : P ↪o X) (ℓ : Edge P → K) : Edge (range g) → K :=
  pullLabel g.orderIso.symm.toOrderEmbedding ℓ

variable {ℓ : Edge P → K} {L : Edge X → G}

theorem isCocycle_rangeLabel (g : P ↪o X) (hℓ : IsCocycle ℓ) : IsCocycle (rangeLabel g ℓ) :=
  isCocycle_pullLabel _ hℓ

theorem holonomy_congr [TopologicalSpace P] [Topology.IsUpperSet P]
    {ℓ' : Edge P → K} (h : ℓ = ℓ') (hℓ : IsCocycle ℓ) (hℓ' : IsCocycle ℓ') :
    holonomy hℓ = holonomy hℓ' := by
  subst h
  rfl

theorem loopHom_holonomy_congr [TopologicalSpace P] [Topology.IsUpperSet P]
    {ℓ' : Edge P → K} (h : ℓ = ℓ') (hℓ : IsCocycle ℓ) (hℓ' : IsCocycle ℓ') (x : P) :
    loopHom (holonomy hℓ) x = loopHom (holonomy hℓ') x := by
  rw [holonomy_congr h hℓ hℓ']

variable [TopologicalSpace P] [Topology.IsUpperSet P] [TopologicalSpace X]
  [Topology.IsUpperSet X]

theorem embMap_eq_comp (g : P ↪o X) :
    embMap g = (Wedge.IsOpenWedge.incl (range g)).comp (embMap g.orderIso.toOrderEmbedding) := by
  ext a
  rfl

/-- The holonomy of the moved labelling, pushed forward, is the holonomy of `L` along the
inclusion of the range. -/
theorem holonomy_mapLabel_rangeLabel (hL : IsCocycle L) (g : P ↪o X) (hℓ : IsCocycle ℓ)
    (ψ : K →* G) (hrel : pullLabel g L = mapLabel ψ ℓ) :
    holonomy (isCocycle_mapLabel ψ (isCocycle_rangeLabel g hℓ)) =
      FundamentalGroupoid.map (Wedge.IsOpenWedge.incl (range g)) ⋙ holonomy hL := by
  have e1 : mapLabel ψ (rangeLabel g ℓ) =
      pullLabel g.orderIso.symm.toOrderEmbedding (pullLabel g L) := by
    rw [hrel]
    rfl
  rw [holonomy_congr e1 _ (isCocycle_pullLabel _ (isCocycle_pullLabel g hL)),
    holonomy_pullLabel _ (isCocycle_pullLabel g hL), holonomy_pullLabel g hL, ← Functor.assoc,
    ← FundamentalGroupoid.map_comp]
  congr 2
  ext y
  exact congrArg Subtype.val (g.orderIso.apply_symm_apply y)

theorem bijective_rangeLabel (g : P ↪o X) (hℓ : IsCocycle ℓ)
    (hb : ∀ x, Bijective (loopHom (holonomy hℓ) x)) (y : range g) :
    Bijective (loopHom (holonomy (isCocycle_rangeLabel g hℓ)) y) := by
  have := loopHom_holonomy_pullLabel g.orderIso.symm.toOrderEmbedding hℓ y
  change loopHom (holonomy (isCocycle_rangeLabel g hℓ)) y = _ at this
  rw [this]
  exact (hb _).comp (bijective_map_orderIso g.orderIso.symm y)

/-- The range of an order embedding is `π₁`-injective when the labelling restricts on it to an
injective image of a labelling of the source with bijective holonomy. -/
theorem piOneInjective_range (hL : IsCocycle L) (g : P ↪o X) (hℓ : IsCocycle ℓ)
    (hb : ∀ x, Bijective (loopHom (holonomy hℓ) x)) (ψ : K →* G) (hψ : Injective ψ)
    (hrel : pullLabel g L = mapLabel ψ ℓ) : PiOneInjective (range g) := by
  have : (holonomy (isCocycle_restrictLabel hL (range g))).Faithful := by
    rw [holonomy_restrict_eq hL, ← holonomy_mapLabel_rangeLabel hL g hℓ ψ hrel]
    refine faithful_of_injective _ fun y ↦ ⟨y, Joined.refl y, fun f f' hff' ↦ ?_⟩
    have hinj : Injective (loopHom (holonomy
        (isCocycle_mapLabel ψ (isCocycle_rangeLabel g hℓ))) y) := by
      rw [loopHom_holonomy_mapLabel ψ (isCocycle_rangeLabel g hℓ)]
      exact hψ.comp (bijective_rangeLabel g hℓ hb y).1
    exact congrArg End.asHom (hinj (a₁ := .of f) (a₂ := .of f') hff')
  exact piOneInjective_of_faithful hL (range g)

/-- The range of an order embedding of an aspherical space is aspherical. -/
theorem asphericalSpace_range (g : P ↪o X) [AsphericalSpace P] : AsphericalSpace (range g) :=
  asphericalSpace_of_homeomorph (homeomorphOfOrderIso g.orderIso)

/-- Points of the range of an order embedding of a path-connected space are joined in the
range. -/
theorem exists_path_range [PathConnectedSpace P] (g : P ↪o X) (a : P) {x : X}
    (hx : x ∈ range g) : ∃ γ : Path (g a) x, range γ ⊆ range g := by
  obtain ⟨b, rfl⟩ := hx
  exact ⟨(PathConnectedSpace.somePath a b).map (embMap g).continuous, by
    rintro _ ⟨t, rfl⟩
    exact ⟨_, rfl⟩⟩

end Range

/-! ### Cocycles from charts -/

section Charts

variable {P X : Type*} [PartialOrder P] [PartialOrder X] {K G : Type*} [Group K] [Group G]
  {ℓ : Edge P → K} {L : Edge X → G}

/-- A labelling that on the upward closed ranges of order embeddings covering `X` is the image
of a cocycle is a cocycle. -/
theorem isCocycle_of_charts {ι : Type*} (hℓ : IsCocycle ℓ) (f : ι → P ↪o X) (φ : ι → K →* G)
    (hrel : ∀ i, pullLabel (f i) L = mapLabel (φ i) ℓ)
    (hup : ∀ i a b, a ≤ b → a ∈ range (f i) → b ∈ range (f i))
    (hcov : ∀ a, ∃ i, a ∈ range (f i)) : IsCocycle L := by
  intro a b d hab hbd
  obtain ⟨i, a', rfl⟩ := hcov a
  obtain ⟨b', rfl⟩ := hup i _ _ hab.le ⟨a', rfl⟩
  obtain ⟨d', rfl⟩ := hup i _ _ (hab.trans hbd).le ⟨a', rfl⟩
  have hab' : a' < b' := (f i).lt_iff_lt.mp hab
  have hbd' : b' < d' := (f i).lt_iff_lt.mp hbd
  have h1 := congrFun (hrel i) ⟨(a', b'), hab'⟩
  have h2 := congrFun (hrel i) ⟨(b', d'), hbd'⟩
  have h3 := congrFun (hrel i) ⟨(a', d'), hab'.trans hbd'⟩
  simp only [pullLabel, mapLabel] at h1 h2 h3
  rw [h1, h2, h3, ← map_mul, hℓ a' b' d' hab' hbd']

end Charts

/-! ### The amalgamated product -/

section Amalgam

variable {X : Type} [TopologicalSpace X] [PartialOrder X] [Topology.IsUpperSet X]
  {K H : Type} [Group K] [Group H] {φ : Bool → H →* K}

/-- **Holonomy onto an amalgamated product.** Let `X = U₀ ∪ U₁` be an open cover with `r` in
both pieces, every point of `Uᵢ` (of `U₀ ∩ U₁`) joined to `r` inside `Uᵢ` (inside `U₀ ∩ U₁`).
Let `L` be a cocycle with values in the amalgamated product of copies of `K` along
`φᵢ : H → K` (injective), whose restriction to `Uᵢ` is the image under `ofᵢ` of a cocycle with
bijective holonomy, and suppose that the images of generators of `H` in the amalgamated product
are holonomies of loops in `U₀ ∩ U₁`. Then the holonomy of `L` is bijective at `r`. -/
theorem bijective_loopHom_amalgam {L : Edge X → Monoid.PushoutI φ} (hL : IsCocycle L)
    (hφ : ∀ i, Injective (φ i)) (U : Bool → Set X) (hU : ∀ i, IsOpen (U i))
    (hcov : U false ∪ U true = univ) {r : X} (hr : ∀ i, r ∈ U i)
    (hpath : ∀ i, ∀ x ∈ U i, ∃ γ : Path r x, range γ ⊆ U i)
    (hpath₀₁ : ∀ x ∈ U false ∩ U true, ∃ γ : Path r x, range γ ⊆ U false ∩ U true)
    (ℓ : ∀ i, Edge (U i) → K) (hℓ : ∀ i, IsCocycle (ℓ i))
    (hrel : ∀ i, holonomy (isCocycle_mapLabel (Monoid.PushoutI.of (φ := φ) i) (hℓ i)) =
      FundamentalGroupoid.map (Wedge.IsOpenWedge.incl (U i)) ⋙ holonomy hL)
    (hb : ∀ i, Bijective (loopHom (holonomy (hℓ i)) ⟨r, hr i⟩))
    {J : Type*} (gen : J → H)
    (hext : ∀ {M : Type} [Group M] (f f' : H →* M), (∀ j, f (gen j) = f' (gen j)) → f = f')
    (hgen : ∀ j, ∃ γ : Path r r, range γ ⊆ U false ∩ U true ∧
      loopHom (holonomy hL) r (.of (FundamentalGroupoid.fromPath
        (Path.Homotopic.Quotient.mk γ))) = Monoid.PushoutI.base φ (gen j)) :
    Bijective (loopHom (holonomy hL) r) := by
  classical
  let incl : ∀ i, C(U i, X) := fun _ ↦ ⟨Subtype.val, continuous_subtypeVal⟩
  let F := loopHom (holonomy hL) r
  let h : ∀ i, FundamentalGroup (U i) ⟨r, hr i⟩ ≃* K := fun i ↦ MulEquiv.ofBijective _ (hb i)
  have hres : ∀ i, F.comp (FundamentalGroup.map (incl i) ⟨r, hr i⟩) =
      (Monoid.PushoutI.of i).comp (h i).toMonoidHom := fun i ↦ by
    have e1 : loopHom (FundamentalGroupoid.map (Wedge.IsOpenWedge.incl (U i)) ⋙ holonomy hL)
        ⟨r, hr i⟩ = F.comp (FundamentalGroup.map (incl i) ⟨r, hr i⟩) := rfl
    rw [← e1, ← hrel i, loopHom_holonomy_mapLabel _ (hℓ i)]
    rfl
  -- a loop in `U₀ ∩ U₁` lifted to `Uᵢ`
  let liftPath : ∀ i (γ : Path r r), range γ ⊆ U i →
      Path (⟨r, hr i⟩ : U i) ⟨r, hr i⟩ := fun i γ hγ ↦
    { toFun := fun t ↦ ⟨γ t, hγ ⟨t, rfl⟩⟩
      continuous_toFun := by fun_prop
      source' := Subtype.ext γ.source
      target' := Subtype.ext γ.target }
  let lift : ∀ i (γ : Path r r), range γ ⊆ U i → FundamentalGroup (U i) ⟨r, hr i⟩ :=
    fun i γ hγ ↦ .of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk
      (liftPath i γ hγ)))
  have hlift : ∀ i γ hγ, FundamentalGroup.map (incl i) ⟨r, hr i⟩ (lift i γ hγ) =
      .of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) := by
    intro i γ hγ
    apply End.ext
    change Path.Homotopic.Quotient.mk ((liftPath i γ hγ).map continuous_subtypeVal) = _
    congr 1
  have hsymm : ∀ j (γ : Path r r) (hγ : range γ ⊆ U false ∩ U true),
      loopHom (holonomy hL) r (.of (FundamentalGroupoid.fromPath
        (Path.Homotopic.Quotient.mk γ))) = Monoid.PushoutI.base φ (gen j) → ∀ i,
      FundamentalGroup.map (incl i) ⟨r, hr i⟩ ((h i).symm (φ i (gen j))) =
        .of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) := by
    intro j γ hγ hhol i
    have hγi : range γ ⊆ U i := hγ.trans (by cases i <;> simp)
    rw [← hlift i γ hγi]
    congr 1
    apply (h i).injective
    rw [MulEquiv.apply_symm_apply]
    apply Monoid.PushoutI.of_injective hφ i
    have := congrArg (fun k ↦ k (lift i γ hγi)) (hres i)
    simp only [MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom] at this
    rw [← this, hlift, Monoid.PushoutI.of_apply_eq_base]
    exact hhol.symm
  have hcompat : ((FundamentalGroup.map (incl false) ⟨r, hr false⟩).comp
      (h false).symm.toMonoidHom).comp (φ false) =
      ((FundamentalGroup.map (incl true) ⟨r, hr true⟩).comp
        (h true).symm.toMonoidHom).comp (φ true) := by
    refine hext _ _ fun j ↦ ?_
    obtain ⟨γ, hγ, hhol⟩ := hgen j
    simp only [MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom]
    rw [hsymm j γ hγ hhol false, hsymm j γ hγ hhol true]
  have route : ∀ x : X, ∃ γ : Path r x, ∀ i, x ∈ U i → range γ ⊆ U i := by
    intro x
    by_cases h₀₁ : x ∈ U false ∩ U true
    · obtain ⟨γ, hγ⟩ := hpath₀₁ x h₀₁
      exact ⟨γ, fun i _ ↦ hγ.trans (by cases i <;> simp)⟩
    · have hx : x ∈ U false ∪ U true := hcov ▸ mem_univ x
      rcases hx with hx | hx
      · obtain ⟨γ, hγ⟩ := hpath false x hx
        refine ⟨γ, fun i hi ↦ ?_⟩
        cases i
        · exact hγ
        · exact absurd ⟨hx, hi⟩ h₀₁
      · obtain ⟨γ, hγ⟩ := hpath true x hx
        refine ⟨γ, fun i hi ↦ ?_⟩
        cases i
        · exact absurd ⟨hi, hx⟩ h₀₁
        · exact hγ
  exact (pushoutMulEquiv U hU hcov hr route F h hres hcompat).bijective

end Amalgam

/-! ### Two pieces glued along a third -/

section Glue

variable {P C X : Type} [PartialOrder P] [PartialOrder C]
  [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
  {K H M : Type} [Group K] [Group H] [Group M] {φ : Bool → H →* K}
  {ℓ : Edge P → K} {κ : Edge C → M} {L : Edge X → Monoid.PushoutI φ}

/-- The data of a space `X` glued from two copies `f i` of a piece `P` along a copy `g` of a
space `C`, with labellings compatible with the gluing: `L` on `X` restricts to `ofᵢ ∘ ℓ` on the
copies of `P` and to `ψ ∘ κ` on the copy of `C`. -/
structure Glue (hℓ : IsCocycle ℓ) (hκ : IsCocycle κ) (hL : IsCocycle L) where
  /-- The two copies of the piece. -/
  f : Bool → P ↪o X
  /-- The copy of the intersection. -/
  g : C ↪o X
  /-- The labelling of the intersection, seen in `X`. -/
  ψ : M →* Monoid.PushoutI φ
  ψ_injective : Function.Injective ψ
  φ_injective : ∀ i, Function.Injective (φ i)
  pull_f : ∀ i, pullLabel (f i) L = mapLabel (Monoid.PushoutI.of (φ := φ) i) ℓ
  pull_g : pullLabel g L = mapLabel ψ κ
  isOpen : ∀ i, IsOpen (range (f i))
  cover : range (f false) ∪ range (f true) = univ
  inter : range (f false) ∩ range (f true) = range g

namespace Glue

variable {hℓ : IsCocycle ℓ} {hκ : IsCocycle κ} {hL : IsCocycle L} (D : Glue hℓ hκ hL)

omit [Topology.IsUpperSet X] in
theorem mem_range (c : C) (i : Bool) : D.g c ∈ range (D.f i) := by
  have : D.g c ∈ range (D.f false) ∩ range (D.f true) := D.inter ▸ mem_range_self c
  cases i
  · exact this.1
  · exact this.2

theorem exists_path [TopologicalSpace P] [Topology.IsUpperSet P] [PathConnectedSpace P] (c : C)
    (i : Bool) (x : X) (hx : x ∈ range (D.f i)) :
    ∃ γ : Path (D.g c) x, range γ ⊆ range (D.f i) := by
  obtain ⟨p, hp⟩ := D.mem_range c i
  obtain ⟨γ, hγ⟩ := exists_path_range (D.f i) p hx
  exact ⟨γ.cast hp.symm rfl, hγ⟩

theorem joined [TopologicalSpace P] [Topology.IsUpperSet P] [PathConnectedSpace P] (c : C)
    (x : X) : Joined (D.g c) x := by
  have hx : x ∈ range (D.f false) ∪ range (D.f true) := D.cover ▸ mem_univ x
  rcases hx with hx | hx
  · exact ⟨(D.exists_path c false x hx).choose⟩
  · exact ⟨(D.exists_path c true x hx).choose⟩

include D in
theorem pathConnectedSpace [TopologicalSpace P] [Topology.IsUpperSet P] [PathConnectedSpace P]
    [Nonempty C] : PathConnectedSpace X := by
  obtain ⟨c⟩ := (inferInstance : Nonempty C)
  exact ⟨⟨D.g c⟩, fun x y ↦ (D.joined c x).symm.trans (D.joined c y)⟩

/-- **The holonomy of the glued labelling is an isomorphism** onto the amalgamated product,
at every point, given that the generators of `H` are holonomies of loops in the intersection. -/
theorem bijective [TopologicalSpace P] [Topology.IsUpperSet P] [TopologicalSpace C]
    [Topology.IsUpperSet C] [PathConnectedSpace P] [PathConnectedSpace C]
    (hbℓ : ∀ x, Bijective (loopHom (holonomy hℓ) x)) (c₀ : C) {J : Type*} (gen : J → H)
    (hext : ∀ {N : Type} [Group N] (f f' : H →* N), (∀ j, f (gen j) = f' (gen j)) → f = f')
    (hgen : ∀ j, ∃ δ : FundamentalGroup C c₀,
      D.ψ (loopHom (holonomy hκ) c₀ δ) = Monoid.PushoutI.base φ (gen j)) (x : X) :
    Bijective (loopHom (holonomy hL) x) := by
  refine bijective_loopHom_of_joined _ (D.joined c₀ x) ?_
  refine bijective_loopHom_amalgam hL D.φ_injective (fun i ↦ range (D.f i)) D.isOpen D.cover
    (D.mem_range c₀) (fun i x hx ↦ D.exists_path c₀ i x hx) (fun x hx ↦ ?_)
    (fun i ↦ rangeLabel (D.f i) ℓ) (fun i ↦ isCocycle_rangeLabel (D.f i) hℓ)
    (fun i ↦ holonomy_mapLabel_rangeLabel hL (D.f i) hℓ _ (D.pull_f i))
    (fun i ↦ bijective_rangeLabel (D.f i) hℓ hbℓ _) gen hext (fun j ↦ ?_)
  · rw [D.inter] at hx ⊢
    exact exists_path_range D.g c₀ hx
  · obtain ⟨δ, hδ⟩ := hgen j
    obtain ⟨p, hp⟩ : ∃ p : Path c₀ c₀,
        Path.Homotopic.Quotient.mk p = (δ.asHom : Path.Homotopic.Quotient c₀ c₀) :=
      Quotient.exists_rep _
    refine ⟨p.map (embMap D.g).continuous, ?_, ?_⟩
    · rw [D.inter]
      rintro _ ⟨t, rfl⟩
      exact ⟨_, rfl⟩
    · have e1 : loopHom (holonomy (isCocycle_pullLabel D.g hL)) c₀ δ =
          loopHom (holonomy hL) (D.g c₀) (FundamentalGroup.map (embMap D.g) c₀ δ) :=
        DFunLike.congr_fun (loopHom_holonomy_pullLabel D.g hL c₀) δ
      have e2 : loopHom (holonomy (isCocycle_pullLabel D.g hL)) c₀ δ =
          D.ψ (loopHom (holonomy hκ) c₀ δ) := by
        rw [loopHom_holonomy_congr D.pull_g _ (isCocycle_mapLabel D.ψ hκ),
          loopHom_holonomy_mapLabel]
        rfl
      rw [e2] at e1
      rw [← hδ, e1]
      congr 1
      apply End.ext
      change Path.Homotopic.Quotient.mk (p.map (embMap D.g).continuous) =
        Path.Homotopic.Quotient.map (δ.asHom : Path.Homotopic.Quotient c₀ c₀) _
      rw [← hp]
      rfl

include D in
/-- **The glued space is aspherical**, given the Hurewicz theorem for simply connected acyclic
spaces. -/
theorem asphericalSpace [TopologicalSpace P] [Topology.IsUpperSet P] [TopologicalSpace C]
    [Topology.IsUpperSet C] [Finite X] [T0Space X] [PathConnectedSpace P] [Nonempty C]
    [AsphericalSpace P] [AsphericalSpace C] (hbℓ : ∀ x, Bijective (loopHom (holonomy hℓ) x))
    (hbκ : ∀ x, Bijective (loopHom (holonomy hκ) x)) (hur : HurewiczAcyclic.{0}) :
    AsphericalSpace X := by
  have := D.pathConnectedSpace
  have : AsphericalSpace (range (D.f false)) := asphericalSpace_range _
  have : AsphericalSpace (range (D.f true)) := asphericalSpace_range _
  have : AsphericalSpace (range (D.f false) ∩ range (D.f true) : Set X) := by
    rw [D.inter]
    exact asphericalSpace_range _
  refine asphericalSpace_of_finite (D.isOpen false) (D.isOpen true) D.cover
    (piOneInjective_range hL _ hℓ hbℓ _ (Monoid.PushoutI.of_injective D.φ_injective _)
      (D.pull_f false))
    (piOneInjective_range hL _ hℓ hbℓ _ (Monoid.PushoutI.of_injective D.φ_injective _)
      (D.pull_f true)) ?_ hur
  rw [D.inter]
  exact piOneInjective_range hL _ hκ hbκ _ D.ψ_injective D.pull_g

end Glue

end Glue

end TopologyByExample.AsphericalUnion
