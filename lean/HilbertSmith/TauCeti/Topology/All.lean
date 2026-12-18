/-
Copyright (c) 2026 The Tau Ceti contributors, Lucas Wiman, Kim Morrison. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors, Lucas Wiman, Kim Morrison
-/
module

import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.CategoryTheory.CommSq
public import Mathlib.CategoryTheory.ComposableArrows.Basic
public import Mathlib.Topology.Category.TopCat.EpiMono
public import Mathlib.Topology.Category.TopCat.Limits.Products
public import Mathlib.Topology.Category.TopPair
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.Subpath
public import Mathlib.Topology.UnitInterval

/-!
# `TauCeti.Topology.All`

Consolidated from 6 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TauCeti.Topology.Category.TopCat.Subspace
section _Consolidated_001

/-!
# Subspace inclusions in `TopCat`

The canonical inclusions of subspaces are monomorphisms, and the inclusions of nested subspaces
compose to an inclusion. These supply the monomorphism hypotheses for the subspace inclusions in
the Mayer–Vietoris pushout square, and the functoriality of homology along nested subspaces.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open CategoryTheory Topology

universe u

namespace TopCat

variable {X : TopCat.{u}}

/-- The inclusion of a subspace is a monomorphism of topological spaces. -/
instance mono_ofHom_subtypeVal (S : Set X) : Mono (ofHom (ContinuousMap.subtypeVal S)) :=
  (TopCat.mono_iff_injective _).mpr Subtype.val_injective

/-- The inclusion of one subspace in another is a monomorphism of topological spaces. -/
instance mono_ofHom_inclusion {S T : Set X} (h : S ⊆ T) :
    Mono (ofHom (ContinuousMap.inclusion h)) :=
  (TopCat.mono_iff_injective _).mpr (Set.inclusion_injective h)

/-- Composing the inclusions `r ⊆ s` and `s ⊆ t` gives the inclusion `r ⊆ t`. -/
@[reassoc (attr := simp)]
lemma ofHom_inclusion_comp_ofHom_inclusion {α : Type u} [TopologicalSpace α] {r s t : Set α}
    (hrs : r ⊆ s) (hst : s ⊆ t) :
    ofHom (ContinuousMap.inclusion hrs) ≫ ofHom (ContinuousMap.inclusion hst) =
      ofHom (ContinuousMap.inclusion (hrs.trans hst)) := by
  rw [← ofHom_comp, ContinuousMap.inclusion_comp_inclusion]

variable (U V : Set X)

/-- The square of inclusions of `U ∩ V`, `U` and `V` into `X` commutes. -/
lemma commSq_ofHom_inter :
    CommSq (ofHom (ContinuousMap.inclusion (Set.inter_subset_left (t := V))))
      (ofHom (ContinuousMap.inclusion (Set.inter_subset_right (s := U))))
      (ofHom (ContinuousMap.subtypeVal U)) (ofHom (ContinuousMap.subtypeVal V)) :=
  ⟨rfl⟩

end TopCat

end

end _Consolidated_001

-- Source: TauCeti.Topology.Category.TopPair
section _Consolidated_002

/-!
# Topological pairs of nested subsets, and maps between pairs of subsets

A continuous map `g : X ⟶ Y` carrying a subset `B ⊆ X` into a subset `B' ⊆ Y` induces a map of
topological pairs `TopPair.ofSubsetMap g hB : (X, B) ⟶ (Y, B')`, where the pairs are
`TopPair.ofSubset B` and `TopPair.ofSubset B'`, and a homotopy that keeps `B` inside `B'` at every
time induces a homotopy of maps of pairs `TopPair.ofSubsetHomotopy`.

Nested subsets `s ⊆ t` of a topological space form the topological pair
`TopPair.ofInclusion : (t, s)`, whose embedding is `Set.inclusion`.  `TopPair.ofSubset` is the
special case `t = X`; the general form is the one a filtration of a space, such as the skeletal
filtration of a CW complex, produces.  A continuous map `t → t'` carrying `s` into `s'` induces a
map of such pairs `TopPair.ofInclusionMap`, and a homotopy that keeps `s` inside `s'` at every
time induces a homotopy of maps of pairs `TopPair.ofInclusionHomotopy`.

A map of pairs which is an isomorphism of the ambient spaces and is surjective on the subspaces is
an isomorphism of pairs (`TopPair.isIso_of_isIso_fst_of_surjective_snd`): the inverse on the
subspaces is continuous because subspaces are embedded.

The disjoint union `TopPair.sigma P = (Σ i, Xᵢ, Σ i, Aᵢ)` of a family of pairs `P i = (Xᵢ, Aᵢ)`,
with the inclusions `TopPair.sigmaι P i` of the summands, is the coproduct of the family in
`TopPair` (`TopPair.sigmaCofanIsColimit`).  Relative singular homology is additive along it.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open CategoryTheory

universe u

namespace TopPair

/-- The topological pair `(t, s)` determined by nested subsets `s ⊆ t` of a topological space,
with the inclusion of `s` into `t` as its embedding. -/
abbrev ofInclusion {X : TopCat.{u}} {s t : Set X} (h : s ⊆ t) : TopPair.{u} :=
  TopPair.of (A := TopCat.of s) (X := TopCat.of t)
    (TopCat.ofHom (ContinuousMap.inclusion h)) (Topology.IsEmbedding.inclusion h)

variable {X Y Z : TopCat.{u}} (g : X ⟶ Y) (g' : Y ⟶ Z) {B : Set X} {B' : Set Y} {B'' : Set Z}
  (hB : Set.MapsTo g B B') (hB' : Set.MapsTo g' B' B'')

/-- A continuous map `g : X ⟶ Y` carrying `B` into `B'` induces a map of pairs
`(X, B) ⟶ (Y, B')`. -/
def ofSubsetMap : ofSubset B ⟶ ofSubset B' :=
  TopPair.ofHom g (TopCat.ofHom ⟨hB.restrict, g.hom.continuous.restrict hB⟩)

@[simp]
lemma ofSubsetMap_fst_apply (x : (ofSubset B).fst) : Hom.fst (ofSubsetMap g hB) x = g x := (rfl)

@[simp]
lemma ofSubsetMap_snd_apply (x : (ofSubset B).snd) :
    (Hom.snd (ofSubsetMap g hB) x).1 = g x.1 := (rfl)

@[simp]
lemma ofSubsetMap_id (h : Set.MapsTo (𝟙 X) B B) : ofSubsetMap (𝟙 X) h = 𝟙 (ofSubset B) := by
  ext : 2 <;> rfl

@[reassoc]
lemma ofSubsetMap_comp (h : Set.MapsTo (g ≫ g') B B'') :
    ofSubsetMap (g ≫ g') h = ofSubsetMap g hB ≫ ofSubsetMap g' hB' := by
  ext : 2 <;> rfl

/-- A homotopy between maps `X ⟶ Y` which keeps `B` inside `B'` at every time induces a homotopy
between the induced maps of pairs `(X, B) ⟶ (Y, B')`. -/
def ofSubsetHomotopy {g₀ g₁ : X ⟶ Y} (F : g₀.hom.Homotopy g₁.hom)
    (hF : ∀ (τ : unitInterval) (x : X), x ∈ B → F (τ, x) ∈ B') :
    Homotopy (ofSubsetMap g₀ fun x hx ↦ F.apply_zero x ▸ hF 0 x hx)
      (ofSubsetMap g₁ fun x hx ↦ F.apply_one x ▸ hF 1 x hx) where
  fst := F
  snd :=
    { toFun (p : unitInterval × B) := ⟨F (p.1, p.2), hF p.1 _ p.2.2⟩
      continuous_toFun := by fun_prop
      map_zero_left x := Subtype.ext (F.apply_zero x.1)
      map_one_left x := Subtype.ext (F.apply_one x.1) }

section ofInclusion

variable {X Y Z : TopCat.{u}} {s t : Set X} {s' t' : Set Y} {s'' t'' : Set Z}
  (hst : s ⊆ t) (hst' : s' ⊆ t') (hst'' : s'' ⊆ t'')

/-- A continuous map `g : t → t'` carrying `s` into `s'` induces a map of pairs
`(t, s) ⟶ (t', s')`. -/
def ofInclusionMap (g : C(t, t')) (hg : ∀ x : t, (x : X) ∈ s → (g x : Y) ∈ s') :
    ofInclusion hst ⟶ ofInclusion hst' :=
  TopPair.ofHom (TopCat.ofHom g)
    (TopCat.ofHom ⟨fun x ↦ ⟨g ⟨x, hst x.2⟩, hg _ x.2⟩, by fun_prop⟩)

variable {hst hst'}

@[simp]
lemma ofInclusionMap_fst_apply (g : C(t, t')) (hg : ∀ x : t, (x : X) ∈ s → (g x : Y) ∈ s')
    (x : t) : Hom.fst (ofInclusionMap hst hst' g hg) x = g x := (rfl)

@[simp]
lemma ofInclusionMap_snd_apply (g : C(t, t')) (hg : ∀ x : t, (x : X) ∈ s → (g x : Y) ∈ s')
    (x : s) : (Hom.snd (ofInclusionMap hst hst' g hg) x).1 = (g ⟨x.1, hst x.2⟩).1 := (rfl)

@[simp]
lemma ofInclusionMap_id :
    ofInclusionMap hst hst (ContinuousMap.id t) (fun _ hx ↦ hx) = 𝟙 (ofInclusion hst) := by
  ext : 2 <;> rfl

@[reassoc]
lemma ofInclusionMap_comp (g : C(t, t')) (g' : C(t', t''))
    (hg : ∀ x : t, (x : X) ∈ s → (g x : Y) ∈ s')
    (hg' : ∀ x : t', (x : Y) ∈ s' → (g' x : Z) ∈ s'') :
    ofInclusionMap hst hst'' (g'.comp g) (fun x hx ↦ hg' (g x) (hg x hx)) =
      ofInclusionMap hst hst' g hg ≫ ofInclusionMap hst' hst'' g' hg' := by
  ext : 2 <;> rfl

/-- A homotopy between maps `t → t'` which keeps `s` inside `s'` at every time induces a homotopy
between the induced maps of pairs `(t, s) ⟶ (t', s')`. -/
def ofInclusionHomotopy {g₀ g₁ : C(t, t')} (F : g₀.Homotopy g₁)
    (hF : ∀ (τ : unitInterval) (x : t), (x : X) ∈ s → (F (τ, x) : Y) ∈ s') :
    Homotopy (ofInclusionMap hst hst' g₀ fun x hx ↦ F.apply_zero x ▸ hF 0 x hx)
      (ofInclusionMap hst hst' g₁ fun x hx ↦ F.apply_one x ▸ hF 1 x hx) where
  fst := F
  snd :=
    { toFun (p : unitInterval × s) := ⟨F (p.1, ⟨p.2.1, hst p.2.2⟩), hF p.1 _ p.2.2⟩
      continuous_toFun := by fun_prop
      map_zero_left x := Subtype.ext (congrArg Subtype.val (F.apply_zero ⟨x.1, hst x.2⟩) :)
      map_one_left x := Subtype.ext (congrArg Subtype.val (F.apply_one ⟨x.1, hst x.2⟩) :) }

end ofInclusion

section isIso

variable {P Q : TopPair.{u}} (f : P ⟶ Q)

/-- A map of topological pairs which is an isomorphism of the ambient spaces and is surjective
on the subspaces is an isomorphism of pairs.  The inverse on the subspaces is continuous because
the subspace of the source is embedded in its ambient space. -/
lemma isIso_of_isIso_fst_of_surjective_snd [IsIso (Hom.fst f)]
    (hf : Function.Surjective (Hom.snd f)) : IsIso f := by
  let e := TopCat.homeoOfIso (asIso (Hom.fst f))
  let g : Q.snd → P.snd := Function.surjInv hf
  have hg (b : Q.snd) : Hom.snd f (g b) = b := Function.surjInv_eq hf b
  have hmap (b : Q.snd) : P.map (g b) = e.symm (Q.map b) :=
    (e.symm_apply_eq.2 ((congrArg Q.map (hg b)).symm.trans (Hom.w_apply f (g b)))).symm
  have hgc : Continuous g := by
    rw [P.isEmbedding_map.isInducing.continuous_iff, show P.map ∘ g = e.symm ∘ Q.map from
      funext hmap]
    fun_prop
  refine ⟨TopPair.ofHom (inv (Hom.fst f)) (TopCat.ofHom ⟨g, hgc⟩)
    (by ext b; exact hmap b), ?_, ?_⟩
  · ext a : 2
    · refine P.isEmbedding_map.injective ?_
      -- The subspace component of the composite sends `a` to `g (Hom.snd f a)`.
      change P.map (g (Hom.snd f a)) = P.map a
      rw [hmap, Hom.w_apply]
      exact e.symm_apply_apply _
    · exact e.symm_apply_apply a
  · ext b : 2
    · exact hg b
    · exact e.apply_symm_apply b

end isIso

section sigma

open Limits

variable {ι : Type u}

/-- The disjoint union `∐ᵢ (Xᵢ, Aᵢ) = (Σ i, Xᵢ, Σ i, Aᵢ)` of a family of topological pairs, the
coproduct of the family in `TopPair` (`TopPair.sigmaCofanIsColimit`). -/
abbrev sigma (P : ι → TopPair.{u}) : TopPair.{u} :=
  TopPair.of (A := TopCat.of (Σ i, (P i).snd)) (X := TopCat.of (Σ i, (P i).fst))
    (TopCat.ofHom ⟨Sigma.map id fun i ↦ (P i).map,
      continuous_sigma_map.2 fun i ↦ (P i).map.hom.continuous⟩)
    ((Topology.isEmbedding_sigmaMap Function.injective_id).2 fun i ↦ (P i).isEmbedding_map :
      Topology.IsEmbedding (Sigma.map id fun i ↦ ⇑(P i).map : (Σ i, (P i).snd) → Σ i, (P i).fst))

variable (P : ι → TopPair.{u})

/-- The inclusion `(Xᵢ, Aᵢ) ⟶ ∐ᵢ (Xᵢ, Aᵢ)` of a summand into the disjoint union of a family of
topological pairs. -/
abbrev sigmaι (i : ι) : P i ⟶ sigma P :=
  TopPair.ofHom (TopCat.sigmaι (fun i ↦ (P i).fst) i) (TopCat.sigmaι (fun i ↦ (P i).snd) i)

/-- The cofan of a family of topological pairs given by their disjoint union. -/
abbrev sigmaCofan : Cofan P :=
  Cofan.mk (sigma P) (sigmaι P)

/-- The disjoint union of a family of topological pairs is their coproduct in `TopPair`. -/
def sigmaCofanIsColimit : IsColimit (sigmaCofan P) :=
  Cofan.IsColimit.mk _
    (fun s ↦ TopPair.ofHom
      (TopCat.ofHom ⟨fun x ↦ Hom.fst (s.inj x.1) x.2,
        continuous_sigma fun i ↦ (Hom.fst (s.inj i)).hom.continuous⟩)
      (TopCat.ofHom ⟨fun x ↦ Hom.snd (s.inj x.1) x.2,
        continuous_sigma fun i ↦ (Hom.snd (s.inj i)).hom.continuous⟩)
      (by
        ext ⟨i, x⟩
        exact Hom.w_apply (s.inj i) x))
    (fun s i ↦ by ext : 2 <;> rfl)
    (fun s m hm ↦ by
      ext ⟨i, x⟩ : 2
      · exact ConcreteCategory.congr_hom (congrArg Hom.snd (hm i)) x
      · exact ConcreteCategory.congr_hom (congrArg Hom.fst (hm i)) x)

end sigma

end TopPair

end

end _Consolidated_002

-- Source: TauCeti.Topology.Category.TopTriple
section _Consolidated_003

/-!
# Triples of topological spaces

A *triple* `(X, A, B)` of topological spaces consists of subspaces `B ⊆ A ⊆ X`, recorded here as
a pair of composable embeddings `B ⟶ A ⟶ X` in `TopCat`.  Triples carry the long exact sequence
of a triple in relative homology, exactly as pairs carry the long exact sequence of a pair; this
file supplies that carrier together with the three pairs `(A, B)`, `(X, B)` and `(X, A)` it
determines and the two maps of pairs relating them.

Like `TopPair`, `TauCeti.TopTriple` is a full subcategory of a category of diagrams in `TopCat`,
so a morphism of triples is a triple of continuous maps commuting with the two embeddings.  All
three pair constructions are therefore functorial, and the two maps of pairs between them are
natural.

Nested subsets `s ⊆ t ⊆ u` of a topological space give the triple `TopTriple.ofInclusions`, whose
three pairs are the pairs `TopPair.ofInclusion` of the three inclusions among them.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open CategoryTheory Topology

universe u

namespace TauCeti

/-- A triple of topological spaces `B ⊆ A ⊆ X`, recorded as a pair of composable embeddings
`B ⟶ A ⟶ X` in `TopCat`. -/
abbrev TopTriple : Type _ :=
  ObjectProperty.FullSubcategory (fun F : ComposableArrows TopCat.{u} 2 ↦
    IsEmbedding (F.map' 0 1) ∧ IsEmbedding (F.map' 1 2))

namespace TopTriple

variable (T : TopTriple.{u})

/-- The ambient space `X` of a triple `(X, A, B)`. -/
abbrev fst : TopCat.{u} := T.obj.obj 2

/-- The middle space `A` of a triple `(X, A, B)`. -/
abbrev snd : TopCat.{u} := T.obj.obj 1

/-- The smallest space `B` of a triple `(X, A, B)`. -/
abbrev thd : TopCat.{u} := T.obj.obj 0

/-- The embedding `B ⟶ A` of a triple `(X, A, B)`. -/
abbrev innerMap : T.thd ⟶ T.snd := T.obj.map' 0 1

/-- The embedding `A ⟶ X` of a triple `(X, A, B)`. -/
abbrev outerMap : T.snd ⟶ T.fst := T.obj.map' 1 2

/-- The embedding `B ⟶ X` of a triple `(X, A, B)`. -/
abbrev totalMap : T.thd ⟶ T.fst := T.obj.map' 0 2

@[reassoc, elementwise]
lemma innerMap_comp_outerMap : T.innerMap ≫ T.outerMap = T.totalMap :=
  (T.obj.map'_comp 0 1 2).symm

lemma isEmbedding_innerMap : IsEmbedding T.innerMap := T.property.1

lemma isEmbedding_outerMap : IsEmbedding T.outerMap := T.property.2

lemma isEmbedding_totalMap : IsEmbedding T.totalMap := by
  rw [← T.innerMap_comp_outerMap]
  exact T.property.2.comp T.property.1

/-- Construct a triple of topological spaces from two composable embeddings. -/
abbrev of {B A X : TopCat.{u}} (i : B ⟶ A) (j : A ⟶ X) (hi : IsEmbedding i)
    (hj : IsEmbedding j) : TopTriple.{u} := ⟨.mk₂ i j, hi, hj⟩

section

variable {B A X : TopCat.{u}} (i : B ⟶ A) (j : A ⟶ X) (hi : IsEmbedding i) (hj : IsEmbedding j)

@[simp] lemma of_innerMap : (of i j hi hj).innerMap = i := rfl

@[simp] lemma of_outerMap : (of i j hi hj).outerMap = j := rfl

@[simp] lemma of_totalMap : (of i j hi hj).totalMap = i ≫ j := rfl

end

/-- The triple `(u, t, s)` determined by nested subsets `s ⊆ t ⊆ u` of a topological space, with
the two inclusions as its embeddings. -/
abbrev ofInclusions {X : TopCat.{u}} {s t u : Set X} (hst : s ⊆ t) (htu : t ⊆ u) : TopTriple.{u} :=
  of (B := TopCat.of s) (A := TopCat.of t) (X := TopCat.of u)
    (TopCat.ofHom (ContinuousMap.inclusion hst)) (TopCat.ofHom (ContinuousMap.inclusion htu))
    (Topology.IsEmbedding.inclusion hst) (Topology.IsEmbedding.inclusion htu)

variable {T} {T' : TopTriple.{u}}

/-- Morphisms of triples of topological spaces. -/
abbrev Hom (T T' : TopTriple.{u}) : Type _ := T ⟶ T'

/-- The map between the ambient spaces induced by a morphism of triples. -/
abbrev Hom.fst (φ : T ⟶ T') : T.fst ⟶ T'.fst := φ.hom.app 2

/-- The map between the middle spaces induced by a morphism of triples. -/
abbrev Hom.snd (φ : T ⟶ T') : T.snd ⟶ T'.snd := φ.hom.app 1

/-- The map between the smallest spaces induced by a morphism of triples. -/
abbrev Hom.thd (φ : T ⟶ T') : T.thd ⟶ T'.thd := φ.hom.app 0

@[reassoc]
lemma Hom.thd_comp_innerMap (φ : T ⟶ T') :
    Hom.thd φ ≫ T'.innerMap = T.innerMap ≫ Hom.snd φ :=
  (φ.hom.naturality _).symm

@[reassoc]
lemma Hom.snd_comp_outerMap (φ : T ⟶ T') :
    Hom.snd φ ≫ T'.outerMap = T.outerMap ≫ Hom.fst φ :=
  (φ.hom.naturality _).symm

@[ext]
lemma Hom.ext {φ ψ : T ⟶ T'} (h₀ : Hom.thd φ = Hom.thd ψ) (h₁ : Hom.snd φ = Hom.snd ψ)
    (h₂ : Hom.fst φ = Hom.fst ψ) : φ = ψ :=
  ObjectProperty.hom_ext _ (ComposableArrows.hom_ext₂ h₀ h₁ h₂)

-- The three pair functors are `abbrev`s rather than `def`s so that the two spaces of each pair
-- stay visible to unification; the maps of pairs below are built from identity morphisms whose
-- source and target are the same space of two different pairs.

/-- The pair `(A, B)` of a triple `(X, A, B)`. -/
abbrev innerPair : TopTriple.{u} ⥤ TopPair.{u} where
  obj T := { left := T.thd, right := T.snd, hom := T.innerMap, prop := T.property.1 }
  map φ := TopPair.ofHom (Hom.snd φ) (Hom.thd φ) (Hom.thd_comp_innerMap φ)

/-- The pair `(X, B)` of a triple `(X, A, B)`. -/
abbrev totalPair : TopTriple.{u} ⥤ TopPair.{u} where
  obj T := { left := T.thd, right := T.fst, hom := T.totalMap, prop := T.isEmbedding_totalMap }
  map φ := TopPair.ofHom (Hom.fst φ) (Hom.thd φ) (φ.hom.naturality _).symm

/-- The pair `(X, A)` of a triple `(X, A, B)`. -/
abbrev outerPair : TopTriple.{u} ⥤ TopPair.{u} where
  obj T := { left := T.snd, right := T.fst, hom := T.outerMap, prop := T.property.2 }
  map φ := TopPair.ofHom (Hom.fst φ) (Hom.snd φ) (Hom.snd_comp_outerMap φ)

@[simp] lemma innerPair_obj_map : (innerPair.obj T).map = T.innerMap := rfl

@[simp] lemma totalPair_obj_map : (totalPair.obj T).map = T.totalMap := rfl

@[simp] lemma outerPair_obj_map : (outerPair.obj T).map = T.outerMap := rfl

section

variable {X : TopCat.{u}} {s t u : Set X} (hst : s ⊆ t) (htu : t ⊆ u)

@[simp] lemma innerPair_obj_ofInclusions :
    innerPair.obj (ofInclusions hst htu) = TopPair.ofInclusion hst := rfl

@[simp] lemma totalPair_obj_ofInclusions :
    totalPair.obj (ofInclusions hst htu) = TopPair.ofInclusion (hst.trans htu) := rfl

@[simp] lemma outerPair_obj_ofInclusions :
    outerPair.obj (ofInclusions hst htu) = TopPair.ofInclusion htu := rfl

end

@[simp] lemma innerPair_map_fst (φ : T ⟶ T') :
    TopPair.Hom.fst (innerPair.map φ) = Hom.snd φ := rfl

@[simp] lemma innerPair_map_snd (φ : T ⟶ T') :
    TopPair.Hom.snd (innerPair.map φ) = Hom.thd φ := rfl

@[simp] lemma totalPair_map_fst (φ : T ⟶ T') :
    TopPair.Hom.fst (totalPair.map φ) = Hom.fst φ := rfl

@[simp] lemma totalPair_map_snd (φ : T ⟶ T') :
    TopPair.Hom.snd (totalPair.map φ) = Hom.thd φ := rfl

@[simp] lemma outerPair_map_fst (φ : T ⟶ T') :
    TopPair.Hom.fst (outerPair.map φ) = Hom.fst φ := rfl

@[simp] lemma outerPair_map_snd (φ : T ⟶ T') :
    TopPair.Hom.snd (outerPair.map φ) = Hom.snd φ := rfl

/-- The map of pairs `(A, B) ⟶ (X, B)` determined by a triple `(X, A, B)`. -/
@[no_expose]
def innerToTotal : innerPair.{u} ⟶ totalPair.{u} where
  app T := TopPair.ofHom T.outerMap (𝟙 _)
    ((Category.id_comp _).trans T.innerMap_comp_outerMap.symm)
  naturality _ _ φ := MorphismProperty.Arrow.Hom.ext
    ((Category.comp_id _).trans (Category.id_comp _).symm) (Hom.snd_comp_outerMap φ)

/-- The map of pairs `(X, B) ⟶ (X, A)` determined by a triple `(X, A, B)`. -/
@[no_expose]
def totalToOuter : totalPair.{u} ⟶ outerPair.{u} where
  app T := TopPair.ofHom (𝟙 _) T.innerMap
    (T.innerMap_comp_outerMap.trans (Category.comp_id _).symm)
  naturality _ _ φ := MorphismProperty.Arrow.Hom.ext (Hom.thd_comp_innerMap φ)
    ((Category.comp_id _).trans (Category.id_comp _).symm)

@[simp] lemma innerToTotal_app_fst : TopPair.Hom.fst (innerToTotal.app T) = T.outerMap := (rfl)

@[simp] lemma innerToTotal_app_snd : TopPair.Hom.snd (innerToTotal.app T) = 𝟙 T.thd := (rfl)

@[simp] lemma totalToOuter_app_fst : TopPair.Hom.fst (totalToOuter.app T) = 𝟙 T.fst := (rfl)

@[simp] lemma totalToOuter_app_snd : TopPair.Hom.snd (totalToOuter.app T) = T.innerMap := (rfl)

end TopTriple

end TauCeti

end

end _Consolidated_003

-- Source: TauCeti.Topology.UnitInterval
section _Consolidated_004

/-!
# Partitions of the unit interval

`unitInterval.Partition n` is a monotone sequence `0 = t₀ ≤ ⋯ ≤ tₙ = 1` in the unit interval.
It indexes the segments of the tube neighbourhoods of paths in
`TauCeti.Topology.Homotopy.TubeNeighborhood`.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

-- Ported from https://github.com/leanprover-community/mathlib4/pull/44183.

public section

namespace unitInterval

/-- A partition `0 = t₀ ≤ ⋯ ≤ tₙ = 1` of the unit interval into `n` segments. -/
structure Partition (n : ℕ) where
  /-- The partition points. -/
  t : Fin (n + 1) → I
  /-- The partition points are monotone. -/
  mono : Monotone t
  /-- The first partition point is `0`. -/
  t_zero : t 0 = 0
  /-- The last partition point is `1`. -/
  t_last : t (Fin.last n) = 1

namespace Partition

attribute [simp] t_zero t_last

/-- There is no partition into zero segments, since `t 0` would be both `0` and `1`. -/
instance : IsEmpty (Partition 0) :=
  ⟨fun p ↦ zero_ne_one (p.t_zero.symm.trans p.t_last)⟩

/-- Consecutive partition points are ordered. -/
theorem t_castSucc_le_succ {n : ℕ} (part : Partition n) (i : Fin n) :
    part.t i.castSucc ≤ part.t i.succ :=
  part.mono i.castSucc_lt_succ.le

end Partition

end unitInterval

end

end _Consolidated_004

-- Source: TauCeti.Topology.Homotopy.Path
section _Consolidated_005

/-!
# Path homotopy helpers

Small path and path-homotopy lemmas, mostly for the universal-cover construction. The
quotient subpath identities are adapted from Kim Morrison's Mathlib universal-cover drafts,
especially [#31576](https://github.com/leanprover-community/mathlib4/pull/31576) and
[#38292](https://github.com/leanprover-community/mathlib4/pull/38292), following the earlier
Tau Ceti work in [#42](https://github.com/TauCetiProject/TauCeti/pull/42).

`Path.exists_homotopy_forall_mem_of_isSimplyConnected` is not from that source: it records that
`SimplyConnectedSpace.paths_homotopic`, applied in a subspace `↥V`, yields a homotopy in the
ambient space whose intermediate paths all stay in `V`. Analytic continuation consumes it in
`Analysis/Complex/Conformal/GlobalBranch.lean`.

`Path.homotopic_of_continuous_square` is likewise adapted from Kim Morrison's
[#38292](https://github.com/leanprover-community/mathlib4/pull/38292). It is used by
`AlgebraicTopology/UniversalCover/BasedPath.lean`, where it previously lived privately, and by
`AlgebraicTopology/Sphere/Puncture.lean`. The lemma
`Path.Homotopic.refl_of_forall_mem_of_nullhomotopic` is not from #38292; it was factored out of
`AlgebraicTopology/SemilocallySimplyConnected/Basic.lean`.

`Path.exists_monotone_range_subpath_subset` subdivides a path, by the Lebesgue number lemma on the
unit interval, so that each consecutive subpath lies in a member of a given family of sets. It is
used for the generation half of the groupoid van Kampen theorem in
`AlgebraicTopology/FundamentalGroupoid/CoverGeneration.lean`, and, repackaged over a
`unitInterval.Partition` as `Path.exists_partition_with_property`, for the tube construction in
`Topology/Homotopy/TubeNeighborhood.lean`. That construction also uses
`unitInterval.exists_vertex_family`, the path-connected vertex neighbourhoods of such a
subdivision; `IsPathHomotopyTrivial`, the property of a set that paths in it with common endpoints
are homotopic in the ambient space; and the pasting lemma
`Path.Homotopic.trans_of_subpath_trans`, which assembles homotopies over the segments of a
partition into a homotopy of the whole paths.

`Path.trans_apply_of_le` and `Path.trans_apply_of_ge` express a value of a concatenation as a
value of one of its two halves, and `Path.subpath_apply_mem` bounds the values of a subpath by the
values of the path on an interval containing its endpoints. They are used by the gluing
construction in `AlgebraicTopology/FundamentalGroupoid/Glue.lean`.

The path-homotopy quotient API also records that reversing twice is the identity and that the
reverse of the constant class is constant.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open scoped unitInterval
open Topology Set

namespace Path
variable {X : Type*} [TopologicalSpace X]

/-- Restrict a path whose image lies in a subset to a path in the corresponding subtype.
The source and target are the given subtype endpoints, and coercing the restricted path back to
`X` recovers the original path pointwise. -/
def codRestrict {s : Set X} {x y : s} (γ : Path x.val y.val) (hmem : ∀ t, γ t ∈ s) :
    Path x y where
  toFun := s.codRestrict γ hmem
  continuous_toFun := γ.continuous.codRestrict hmem
  source' := Subtype.ext γ.source
  target' := Subtype.ext γ.target

/-- The underlying point of `γ.codRestrict hmem` at time `t` is just `γ t`, viewed in `X`. -/
@[simp]
theorem codRestrict_coe {s : Set X} {x y : s} (γ : Path x.val y.val) (hmem : ∀ t, γ t ∈ s) (t : I) :
    (γ.codRestrict hmem t : X) = γ t := by
  rfl

/-- Mapping `γ.codRestrict hmem` back along the subtype inclusion recovers `γ`. -/
@[simp]
theorem map_codRestrict {s : Set X} {x y : s} (γ : Path x.val y.val) (hmem : ∀ t, γ t ∈ s) :
    (γ.codRestrict hmem).map continuous_subtypeVal = γ := by
  ext t
  simp only [map_coe, Function.comp_apply, codRestrict_coe]

/-- Mapping a constant path gives the constant path at the image point. -/
@[simp]
theorem map_refl {Y : Type*} [TopologicalSpace Y] {f : X → Y} (hf : Continuous f) (a : X) :
    (Path.refl a).map hf = Path.refl (f a) :=
  rfl

/-- The value of `γ.trans δ` at a parameter in the first half is a value of `γ`. -/
theorem trans_apply_of_le {x y z : X} (γ : Path x y) (δ : Path y z) {u : I}
    (hu : (u : ℝ) ≤ 1 / 2) (v : I) (hv : (v : ℝ) = 2 * u) : γ.trans δ u = γ v := by
  rw [trans_apply]
  split_ifs
  exact congrArg γ (Subtype.ext hv.symm)

/-- The value of `γ.trans δ` at a parameter in the second half is a value of `δ`. -/
theorem trans_apply_of_ge {x y z : X} (γ : Path x y) (δ : Path y z) {u : I}
    (hu : 1 / 2 ≤ (u : ℝ)) (v : I) (hv : (v : ℝ) = 2 * u - 1) : γ.trans δ u = δ v := by
  rw [trans_apply]
  split_ifs with h
  · have hu' : (u : ℝ) = 1 / 2 := le_antisymm h hu
    have hv_zero : v = 0 := Subtype.ext (by rw [hv, hu']; norm_num)
    rw [hv_zero, δ.source]
    convert γ.target using 2
    exact Subtype.ext (by norm_num [hu'])
  · exact congrArg δ (Subtype.ext hv.symm)

/-- A subpath of `γ` between two parameters of an interval that `γ` maps into `V` lies in `V`. -/
theorem subpath_apply_mem {x y : X} {γ : Path x y} {V : Set X} {lo hi : I}
    (hγ : ∀ t ∈ Icc lo hi, γ t ∈ V) {a b : I} (ha : a ∈ Icc lo hi) (hb : b ∈ Icc lo hi) (t : I) :
    γ.subpath a b t ∈ V := by
  obtain ⟨s, hs, hst⟩ : γ.subpath a b t ∈ γ '' uIcc a b :=
    range_subpath γ a b ▸ mem_range_self t
  exact hst ▸ hγ s (uIcc_subset_Icc ha hb hs)

/-- If the extended path stays inside `U` throughout `[t₀, t₁]`, then the truncated subpath has
range in `U`. -/
theorem truncateOfLE_range_subset {a b : X} (γ : Path a b) {t₀ t₁ : ℝ}
    (h : t₀ ≤ t₁) {U : Set X} (hU : Set.Icc t₀ t₁ ⊆ γ.extend ⁻¹' U) :
    Set.range (γ.truncateOfLE h) ⊆ U := by
  rintro _ ⟨s, rfl⟩
  dsimp only [truncateOfLE, truncate, cast_coe, coe_mk', ContinuousMap.coe_mk]
  apply hU
  constructor
  · exact le_min (le_max_right _ _) h
  · exact min_le_right _ _

/-- The family of initial segments of `γ : Path a b`: at parameter `t : I`, the path
`s ↦ γ.extend (min s t)` from `a` to `γ t` (`initialSegmentFamily_apply`). At `t = 0` this is
the constant path at `a` (`initialSegmentFamily_zero`); at `t = 1` it is `γ` itself, up to a
trivial right-endpoint cast (`initialSegmentFamily_one`). The property consumers actually need
is joint continuity in `(t, s)`, recorded as `continuous_initialSegmentFamily_uncurry`. -/
noncomputable def initialSegmentFamily {a b : X} (γ : Path a b) (t : I) :
    Path a (γ t) :=
  (γ.truncate 0 t).cast (by rw [min_eq_left t.2.1, γ.extend_zero]) (γ.extend_apply t.2).symm

/-- Every point on a path lies in the path component of its source. -/
theorem mem_pathComponent {a b : X} (γ : Path a b) (t : I) : γ t ∈ pathComponent a :=
  ⟨γ.initialSegmentFamily t⟩

/-- A path whose source lies in a path component remains in that path component. -/
theorem mem_pathComponent_of_mem {a b x₀ : X} (γ : Path a b) (ha : a ∈ pathComponent x₀)
    (t : I) : γ t ∈ pathComponent x₀ :=
  Joined.mem_pathComponent (γ.mem_pathComponent t) ha

theorem continuous_initialSegmentFamily_uncurry {a b : X} (γ : Path a b) :
    Continuous ↿(initialSegmentFamily γ) := by
  have hincl : Continuous (fun ts : I × I ↦ ((ts.1 : ℝ), ts.2) : I × I → ℝ × I) := by fun_prop
  have htrunc : Continuous (fun ts : I × I ↦ γ.truncate 0 ts.1 ts.2 : I × I → X) :=
    (γ.truncate_const_continuous_family 0).comp hincl
  simpa only using! htrunc

@[simp] theorem initialSegmentFamily_apply {a b : X} (γ : Path a b) (t s : I) :
    initialSegmentFamily γ t s = γ.extend (min (s : ℝ) t) := by
  simp only [initialSegmentFamily, truncate, cast_coe, coe_mk', ContinuousMap.coe_mk,
      max_eq_left s.2.1]

@[simp] theorem initialSegmentFamily_zero {a b : X} (γ : Path a b) :
    initialSegmentFamily γ 0 = (Path.refl a).cast rfl (by simp) := by
  ext s
  simp only [initialSegmentFamily_apply, Icc.coe_zero, min_eq_right s.2.1, γ.extend_zero, refl,
      cast_coe]
  -- `simp` unfolds `Path.refl` to its structure literal; applying that literal to `s` returns
  -- `a` by definition.
  rfl

@[simp] theorem initialSegmentFamily_one {a b : X} (γ : Path a b) :
    initialSegmentFamily γ 1 = γ.cast rfl (by simp) := by
  ext s
  simp only [initialSegmentFamily_apply, Icc.coe_one, min_eq_left s.2.2, γ.extend_apply s.2,
      Subtype.coe_eta, cast_coe]

/-- **Two paths with the same endpoints in a simply connected set are homotopic inside it.** For
`p` and `q` running in `V` between the same two points of `V`, there is a homotopy from `p` to `q`
every intermediate path of which again lies in `V`.

The homotopy is stated in the ambient space rather than in `↥V`, with membership in `V` as a
separate conclusion: that is the form consumers want, and it spares them transporting along the
subtype. -/
theorem exists_homotopy_forall_mem_of_isSimplyConnected {V : Set X} (hV : IsSimplyConnected V)
    {a b : X} {p q : Path a b} (hp : ∀ t, p t ∈ V) (hq : ∀ t, q t ∈ V) :
    ∃ K : p.Homotopy q, ∀ t x, K (t, x) ∈ V := by
  have := hV.simplyConnectedSpace
  have haV : a ∈ V := p.source ▸ hp 0
  have hbV : b ∈ V := p.target ▸ hp 1
  obtain ⟨h⟩ := SimplyConnectedSpace.paths_homotopic
    (Path.codRestrict (x := ⟨a, haV⟩) (y := ⟨b, hbV⟩) p hp)
    (Path.codRestrict (x := ⟨a, haV⟩) (y := ⟨b, hbV⟩) q hq)
  -- map the subspace homotopy back down, and read its endpoints through `map_codRestrict`
  refine ⟨(h.map (⟨Subtype.val, continuous_subtypeVal⟩ : C(V, X))).cast
    (Path.map_codRestrict (x := ⟨a, haV⟩) (y := ⟨b, hbV⟩) p hp)
    (Path.map_codRestrict (x := ⟨a, haV⟩) (y := ⟨b, hbV⟩) q hq), fun t x => ?_⟩
  simp only [ContinuousMap.coe_mk, Homotopy.cast_apply, Homotopy.map_apply, Function.comp_apply,
      Subtype.coe_prop]

/-- **A square with prescribed edges is a path homotopy.** A continuous map on `I × I` that
restricts to `p` at `t = 0` and to `q` at `t = 1`, and is constant along each of the edges `s = 0`
and `s = 1`, exhibits `p` and `q` as homotopic paths. -/
theorem homotopic_of_continuous_square {a b : X} {p q : Path a b} (K : I × I → X)
    (hK_cont : Continuous K) (hK_zero : ∀ s, K (0, s) = p s) (hK_one : ∀ s, K (1, s) = q s)
    (hK_left : ∀ t, K (t, 0) = a) (hK_right : ∀ t, K (t, 1) = b) : p.Homotopic q :=
  ⟨{ toFun := K
     continuous_toFun := hK_cont
     map_zero_left := hK_zero
     map_one_left := hK_one
     prop' := by
       intro t s hs
       rcases hs with rfl | hs
       · exact (hK_left t).trans p.source.symm
       · rw [Set.mem_singleton_iff] at hs
         subst hs
         exact (hK_right t).trans p.target.symm }⟩

/-- If every parameter `s` has some `γ ⁻¹' U i` as a neighbourhood, then `γ` can be subdivided
at finitely many monotone times, starting at `0` and ending at `1`, so that the subpath between
any two consecutive times has range in some `U i`. -/
theorem exists_monotone_range_subpath_subset {ι : Type*} {U : ι → Set X} {x y : X}
    (γ : Path x y) (hU : ∀ s, ∃ i, γ ⁻¹' U i ∈ 𝓝 s) :
    ∃ (n : ℕ) (t : Fin (n + 1) → I), t 0 = 0 ∧ t (Fin.last n) = 1 ∧ Monotone t ∧
      ∀ k : Fin n, ∃ i, range (γ.subpath (t k.castSucc) (t k.succ)) ⊆ U i := by
  obtain ⟨t, ht0, ht_mono, ⟨N, hN⟩, ht_cover⟩ :=
    exists_monotone_Icc_subset_open_cover_unitInterval
      (c := fun i ↦ interior (γ ⁻¹' U i))
      (fun i ↦ isOpen_interior)
      (fun s _ ↦ by
        obtain ⟨i, hi⟩ := hU s
        exact mem_iUnion.2 ⟨i, mem_interior_iff_mem_nhds.2 hi⟩)
  refine ⟨N, fun k ↦ t k, by simpa using ht0, by simpa using hN N le_rfl,
    fun a b hab ↦ ht_mono (by simpa using hab), fun k ↦ ?_⟩
  obtain ⟨i, hi⟩ := ht_cover k
  refine ⟨i, ?_⟩
  rw [range_subpath_of_le _ _ _ (ht_mono (by simp))]
  rintro _ ⟨s, hs, rfl⟩
  have hs' : s ∈ γ ⁻¹' U i := interior_subset (hi (by simpa using hs))
  exact hs'

-- The statement is ported from https://github.com/leanprover-community/mathlib4/pull/44183.
/-- If every point on a path has an open neighborhood satisfying `P`, then there is a partition
`0 = t₀ ≤ ⋯ ≤ tₙ = 1` such that each segment `γ [tᵢ, tᵢ₊₁]` lies in an open set satisfying
`P`. -/
theorem exists_partition_with_property {x y : X} (γ : Path x y) (P : Set X → Prop)
    (h : ∀ z ∈ range γ, ∃ U : Set X, IsOpen U ∧ z ∈ U ∧ P U) :
    ∃ (n : ℕ) (part : unitInterval.Partition n),
      ∀ i : Fin n, ∃ U : Set X, IsOpen U ∧ P U ∧
        MapsTo γ (Icc (part.t i.castSucc) (part.t i.succ)) U := by
  choose U hU_open hU_mem hU_P using h
  obtain ⟨N, t, ht0, htN, ht_mono, ht_cover⟩ :=
    γ.exists_monotone_range_subpath_subset (U := fun z : range γ ↦ U z.val z.property)
      fun s ↦ ⟨⟨γ s, s, rfl⟩, γ.continuous.continuousAt.preimage_mem_nhds
        ((hU_open _ _).mem_nhds (hU_mem _ _))⟩
  refine ⟨N, ⟨t, ht_mono, ht0, htN⟩, fun i ↦ ?_⟩
  obtain ⟨⟨z, hz⟩, h_seg⟩ := ht_cover i
  rw [range_subpath_of_le _ _ _ (ht_mono i.castSucc_le_succ)] at h_seg
  exact ⟨U z hz, hU_open z hz, hU_P z hz, fun s hs ↦ h_seg ⟨s, hs, rfl⟩⟩

end Path

-- Ported from https://github.com/leanprover-community/mathlib4/pull/44183.
/-- Given open sets `U i` into which `f` maps the consecutive segments `[t i, t (i + 1)]` of a
monotone sequence in the unit interval, the path components of `f (t j)` in the intersections of
the adjacent `U i` are open, path-connected vertex sets, each contained in its adjacent `U i`. -/
theorem unitInterval.exists_vertex_family {X : Type*} [TopologicalSpace X]
    [LocallyPathConnectedSpace X] {n : ℕ} {f : I → X} {t : Fin (n + 1) → I} {U : Fin n → Set X}
    (h_mono : Monotone t)
    (hU_open : ∀ i, IsOpen (U i))
    (hU : ∀ i : Fin n, MapsTo f (Icc (t i.castSucc) (t i.succ)) (U i)) :
    ∃ V : Fin (n + 1) → Set X, (∀ j, IsOpen (V j)) ∧ (∀ j, IsPathConnected (V j)) ∧
      (∀ j, f (t j) ∈ V j) ∧ (∀ i : Fin n, V i.castSucc ⊆ U i) ∧ ∀ i : Fin n, V i.succ ⊆ U i := by
  let W : Fin (n + 1) → Set X := fun j ↦ ⋂ i : Fin n, ⋂ (_ : j = i.castSucc ∨ j = i.succ), U i
  have hW_open : ∀ j, IsOpen (W j) := fun j ↦
    isOpen_iInter_of_finite fun i ↦ isOpen_iInter_of_finite fun _ ↦ hU_open i
  have hfW : ∀ j, f (t j) ∈ W j := by
    intro j
    simp only [W, mem_iInter]
    rintro i (rfl | rfl)
    · exact hU i ⟨le_rfl, h_mono i.castSucc_lt_succ.le⟩
    · exact hU i ⟨h_mono i.castSucc_lt_succ.le, le_rfl⟩
  refine ⟨fun j ↦ pathComponentIn (W j) (f (t j)), fun j ↦ (hW_open j).pathComponentIn _,
    fun j ↦ isPathConnected_pathComponentIn (hfW j), fun j ↦ mem_pathComponentIn_self (hfW j),
    fun i ↦ pathComponentIn_subset.trans ?_, fun i ↦ pathComponentIn_subset.trans ?_⟩
  · exact iInter_subset_of_subset i (iInter_subset _ (Or.inl rfl))
  · exact iInter_subset_of_subset i (iInter_subset _ (Or.inr rfl))

namespace Path
variable {X : Type*} [TopologicalSpace X] {x y : X}

namespace Homotopic.Quotient

/-- Reversing a path-homotopy class twice recovers the original class. -/
@[simp]
theorem symm_symm {x₀ x₁ : X} (γ : Homotopic.Quotient x₀ x₁) : γ.symm.symm = γ := by
  induction γ using Quotient.ind with
  | mk γ => exact congrArg mk (Path.symm_symm γ)

/-- The reverse of the constant path-homotopy class is the constant class. -/
@[simp]
theorem symm_refl (x : X) : (refl x).symm = refl x := by
  rw [← mk_refl, ← mk_symm, Path.refl_symm, mk_refl]

/-- The quotient topology on path-homotopy classes. This instance is load-bearing:
`Path.Homotopic.Quotient` is a `def` over `Quotient`, and instance search does not unfold it to
find the generic `TopologicalSpace (Quotient _)`. -/
instance instTopologicalSpace (x₀ x : X) :
    TopologicalSpace (Path.Homotopic.Quotient x₀ x) :=
  inferInstanceAs (TopologicalSpace (Quotient _))

/-- A set of path-homotopy classes is open exactly when its preimage under quotient
construction is open. -/
theorem isOpen_iff_preimage_mk {x₀ x₁ : X} {S : Set (Path.Homotopic.Quotient x₀ x₁)} :
    IsOpen S ↔ IsOpen ((Path.Homotopic.Quotient.mk : Path x₀ x₁ →
      Path.Homotopic.Quotient x₀ x₁) ⁻¹' S) :=
  -- `Iff.rfl` is valid because `instTopologicalSpace` above is by definition the quotient
  -- topology (`inferInstanceAs`), so `IsOpen S` unfolds to openness of the `mk`-preimage.
  Iff.rfl

/-- The concatenation identity `Path.Homotopic.mk_subpath_trans_mk_subpath` with endpoints
recast to given points. This cuts a path into pieces with prescribed, named endpoints. -/
theorem subpath_cast_trans {x y : X} (p : Path x y) (a b c : unitInterval) {x₀ x₁ x₂ : X}
    (h₀ : x₀ = p a) (h₁ : x₁ = p b) (h₂ : x₂ = p c) :
    trans (mk ((p.subpath a b).cast h₀ h₁)) (mk ((p.subpath b c).cast h₁ h₂)) =
      mk ((p.subpath a c).cast h₀ h₂) := by
  subst h₀ h₁ h₂
  simp only [Path.cast_rfl_rfl, mk_subpath_trans_mk_subpath]

/-- A degenerate subpath represents the reflexivity class at its endpoint. -/
theorem subpath_self {x y : X} (p : Path x y) (a : unitInterval) :
    mk (p.subpath a a) = refl (p a) := by
  simp only [← mk_refl, eq]
  rw [Path.subpath_self]

/-- The full `[0,1]` subpath represents the original path, up to the endpoint casts inserted by
`Path.subpath`. -/
theorem subpath_zero_one {x y : X} (p : Path x y) :
    mk (p.subpath 0 1) = (mk p).cast (by simp) (by simp) := by
  simp only [← mk_cast, eq]
  rw [Path.subpath_zero_one]

end Homotopic.Quotient

end Path

namespace Path.Homotopic
variable {X : Type*} [TopologicalSpace X] {x₀ x₁ : X}

/-- Composing on the left with a null-homotopic loop does not change the homotopy class. -/
theorem trans_left_of_nullhomotopic {γ₀ : Path x₀ x₀} {γ₁ : Path x₀ x₁}
    (hγ₀ : γ₀.Homotopic (Path.refl x₀)) : (γ₀.trans γ₁).Homotopic γ₁ :=
  (hcomp hγ₀ (.refl γ₁)).trans (refl_trans γ₁)

/-- Composing on the right with a null-homotopic loop does not change the homotopy class. -/
theorem trans_right_of_nullhomotopic {γ₀ : Path x₀ x₁} {γ₁ : Path x₁ x₁}
    (hγ₁ : γ₁.Homotopic (Path.refl x₁)) : (γ₀.trans γ₁).Homotopic γ₀ :=
  (hcomp (.refl γ₀) hγ₁).trans (trans_refl γ₀)

/-- If `γ.trans γ'.symm` is nullhomotopic, then `γ` and `γ'` are homotopic.
This is the path-homotopy analogue of `a * b⁻¹ = 1 → a = b`. -/
theorem of_trans_symm {γ γ' : Path x₀ x₁}
    (h : (γ.trans γ'.symm).Homotopic (Path.refl x₀)) : γ.Homotopic γ' :=
  (trans_refl γ).symm |>.trans <|
  (hcomp (.refl γ) (symm_trans γ').symm) |>.trans <|
  (trans_assoc γ γ'.symm γ').symm |>.trans <|
  (hcomp h (.refl γ')) |>.trans <|
  refl_trans γ'

/-- Right cancellation in the fundamental groupoid: if `γ.trans e` and `δ.trans e` are homotopic,
then `γ` and `δ` are homotopic. This is the path-homotopy analogue of `a * c = b * c → a = b`. -/
theorem trans_right_cancel {x₀ x₁ x₂ : X} {γ δ : Path x₀ x₁} {e : Path x₁ x₂}
    (h : (γ.trans e).Homotopic (δ.trans e)) : γ.Homotopic δ := by
  have hγ : ((γ.trans e).trans e.symm).Homotopic γ :=
    (trans_assoc γ e e.symm).trans (trans_right_of_nullhomotopic (trans_symm e))
  have hδ : ((δ.trans e).trans e.symm).Homotopic δ :=
    (trans_assoc δ e e.symm).trans (trans_right_of_nullhomotopic (trans_symm e))
  exact hγ.symm.trans ((h.hcomp (refl e.symm)).trans hδ)

/-- Left cancellation in the fundamental groupoid: if `e.trans γ` and `e.trans δ` are homotopic,
then `γ` and `δ` are homotopic. This is the path-homotopy analogue of `c * a = c * b → a = b`. -/
theorem trans_left_cancel {x₀ x₁ x₂ : X} {e : Path x₀ x₁} {γ δ : Path x₁ x₂}
    (h : (e.trans γ).Homotopic (e.trans δ)) : γ.Homotopic δ := by
  have hγ : (e.symm.trans (e.trans γ)).Homotopic γ :=
    (trans_assoc e.symm e γ).symm.trans (trans_left_of_nullhomotopic (symm_trans e))
  have hδ : (e.symm.trans (e.trans δ)).Homotopic δ :=
    (trans_assoc e.symm e δ).symm.trans (trans_left_of_nullhomotopic (symm_trans e))
  exact hγ.symm.trans (((refl e.symm).hcomp h).trans hδ)

/-- A loop whose conjugate by a path is null-homotopic is itself null-homotopic. This is the
path-homotopy analogue of `a * b * a⁻¹ = 1 → b = 1`. -/
theorem of_conj_nullhomotopic {x₀ x₁ : X} {α : Path x₀ x₁} {δ : Path x₁ x₁}
    (h : ((α.trans δ).trans α.symm).Homotopic (Path.refl x₀)) :
    δ.Homotopic (Path.refl x₁) :=
  trans_left_cancel ((of_trans_symm h).trans (trans_refl α).symm)

/-- The image of a based loop under a null-homotopic continuous map is null-homotopic in the
target: a map homotopic to a constant collapses every loop to the constant loop. -/
theorem map_nullhomotopic_of_nullhomotopic {Y : Type*} [TopologicalSpace Y] {f : C(X, Y)}
    (hf : f.Nullhomotopic) {a : X} (γ : Path a a) :
    (γ.map (map_continuous f)).Homotopic (Path.refl (f a)) := by
  obtain ⟨c, ⟨F⟩⟩ := hf
  have key := Path.Homotopic.map_trans_evalAt F γ
  have hconst : γ.map (map_continuous (ContinuousMap.const X c)) = Path.refl c := by ext t; rfl
  rw [hconst] at key
  exact Path.Homotopic.trans_right_cancel
    ((key.trans (Path.Homotopic.trans_refl _)).trans (Path.Homotopic.refl_trans _).symm)

/-- A loop that stays in a set whose inclusion is null-homotopic is itself null-homotopic in the
ambient space. -/
theorem refl_of_forall_mem_of_nullhomotopic {s : Set X}
    (hs : (ContinuousMap.mk (Subtype.val : s → X) continuous_subtypeVal).Nullhomotopic)
    {x : X} (γ : Path x x) (hγ : ∀ t, γ t ∈ s) : γ.Homotopic (Path.refl x) := by
  have hx : x ∈ s := γ.source ▸ hγ 0
  have hmap := map_nullhomotopic_of_nullhomotopic hs
    (γ.codRestrict (x := ⟨x, hx⟩) (y := ⟨x, hx⟩) hγ)
  rwa [Path.map_codRestrict] at hmap

namespace Quotient
variable {x₀ x₁ : X}

/-- Casting the reflexivity class at `x` along `h : y = x` gives the reflexivity class at `y`. -/
@[simp, grind =]
theorem refl_cast {x y : X} (h : y = x) : (refl x).cast h h = refl y := by
  -- After `cases h` the cast is along `rfl`, and `Quotient.cast` on a literal `refl` class
  -- reduces definitionally, so `rfl` closes the goal.
  cases h; rfl

/-- If `trans γ (symm γ') = refl`, then `γ = γ'`.
This is the quotient analogue of `eq_of_div_eq_one : a / b = 1 → a = b`. -/
theorem eq_of_trans_symm {γ γ' : Homotopic.Quotient x₀ x₁}
    (h : trans γ (symm γ') = refl x₀) : γ = γ' := by
  induction γ using Quotient.ind with | mk γ =>
  induction γ' using Quotient.ind with | mk γ' =>
  simp only [← mk_trans, ← mk_symm, ← mk_refl] at h
  exact Quotient.sound (Homotopic.of_trans_symm (Quotient.exact h))

end Quotient
end Path.Homotopic

section IsPathHomotopyTrivial

variable {X : Type*} [TopologicalSpace X]

/-- A subset `U` of a topological space `X` is *path-homotopy-trivial* if any two paths
in `X` whose images lie in `U` and which share endpoints are homotopic in `X`.
This is the form of "`U` is simply connected" used in the universal-cover
construction: it is weaker than `IsSimplyConnected U` because the homotopy is not required
to lie inside `U`. -/
def IsPathHomotopyTrivial (U : Set X) : Prop :=
  ∀ ⦃a b : X⦄ (p q : Path a b), range p ⊆ U → range q ⊆ U → Path.Homotopic p q

/-- The defining characterization of a path-homotopy-trivial set. -/
theorem isPathHomotopyTrivial_def {U : Set X} :
    IsPathHomotopyTrivial U ↔
      ∀ ⦃a b : X⦄ (p q : Path a b), range p ⊆ U → range q ⊆ U → Path.Homotopic p q :=
  Iff.rfl

/-- A loop in a path-homotopy-trivial set is nullhomotopic. -/
theorem IsPathHomotopyTrivial.nullhomotopic {U : Set X} (hU : IsPathHomotopyTrivial U)
    {x : X} (γ : Path x x) (hγ : range γ ⊆ U) : γ.Homotopic (Path.refl x) :=
  hU γ _ hγ (by simpa using hγ ⟨0, γ.source⟩)

end IsPathHomotopyTrivial

section Pasting
variable {X : Type*} [TopologicalSpace X] {n : ℕ}

-- Ported from https://github.com/leanprover-community/mathlib4/pull/44183.
/-- The class of `p.subpath` over the endpoints of a partition is the class of `p`. Casts keep the
endpoints fixed when rewriting the partition endpoints. -/
private theorem Path.Homotopic.Quotient.cast_mk_subpath_t_zero_t_last {x y : X} (p : Path x y)
    (part : unitInterval.Partition n) (h₁ : x = p (part.t 0)) (h₂ : y = p (part.t (Fin.last n))) :
    (Path.Homotopic.Quotient.mk (p.subpath (part.t 0) (part.t (Fin.last n)))).cast h₁ h₂ =
      Path.Homotopic.Quotient.mk p := by
  revert h₁ h₂
  rw [part.t_zero, part.t_last]
  intro h₁ h₂
  rw [Path.Homotopic.Quotient.subpath_zero_one]
  simp only [cast_cast, cast_rfl_rfl]

/-- The pasting lemma. Let `γ : Path x y` and `γ' : Path x' y'`, and let `α j` be "rung" paths
from `γ (t j)` to `γ' (t j)` at the vertices of a partition. If on each segment
`γ|[tᵢ, tᵢ₊₁] · αᵢ₊₁` is homotopic to `αᵢ · γ'|[tᵢ, tᵢ₊₁]`, then `γ · αₙ` is homotopic to
`α₀ · γ'`. -/
theorem Path.Homotopic.trans_of_subpath_trans {x y x' y' : X}
    (γ : Path x y) (γ' : Path x' y') (part : unitInterval.Partition n)
    (α : (j : Fin (n + 1)) → Path (γ (part.t j)) (γ' (part.t j)))
    (h_rect : ∀ i : Fin n,
      ((γ.subpath (part.t i.castSucc) (part.t i.succ)).trans (α i.succ)).Homotopic
        ((α i.castSucc).trans (γ'.subpath (part.t i.castSucc) (part.t i.succ)))) :
    (γ.trans ((α (Fin.last n)).cast (by simp) (by simp))).Homotopic
      (((α 0).cast (by simp) (by simp)).trans γ') := by
  open Path.Homotopic.Quotient in
  -- `γ_aux j` follows `γ` up to `t j`, crosses along `α j`, then follows `γ'`.
  let γ_aux : Fin (n + 1) → Path x y' := fun j ↦
    (((γ.subpath (part.t 0) (part.t j)).trans (α j)).trans
      (γ'.subpath (part.t j) (part.t (Fin.last n)))).cast (by simp) (by simp)
  have h_zero : (γ_aux 0).Homotopic (((α 0).cast (by simp) (by simp)).trans γ') := by
    apply Path.Homotopic.Quotient.exact
    dsimp only [unitInterval.Partition.t_zero, Path.source, cast_trans, mk_trans, mk_cast, γ_aux]
    rw [subpath_self, cast_mk_subpath_t_zero_t_last γ' part]
    simp only [mk_refl, refl_cast, Quotient.refl_trans]
  have h_last : (γ_aux (Fin.last n)).Homotopic
      (γ.trans ((α (Fin.last n)).cast (by simp) (by simp))) := by
    apply Path.Homotopic.Quotient.exact
    dsimp only [unitInterval.Partition.t_last, Path.target, cast_trans, mk_trans, mk_cast, γ_aux]
    rw [subpath_self, cast_mk_subpath_t_zero_t_last γ part]
    simp only [mk_refl, refl_cast, Quotient.trans_refl]
  have h_rect' : ∀ (i : Fin n) {w : X} (q : Path.Homotopic.Quotient (γ' (part.t i.succ)) w),
      (Path.Homotopic.Quotient.mk (γ.subpath (part.t i.castSucc) (part.t i.succ))).trans
          ((Path.Homotopic.Quotient.mk (α i.succ)).trans q) =
        (Path.Homotopic.Quotient.mk (α i.castSucc)).trans
          ((Path.Homotopic.Quotient.mk (γ'.subpath (part.t i.castSucc) (part.t i.succ))).trans
            q) := by
    intro i w q
    rw [← Path.Homotopic.Quotient.trans_assoc, ← Path.Homotopic.Quotient.trans_assoc]
    rw [← mk_trans, ← mk_trans, Path.Homotopic.Quotient.eq.mpr (h_rect i)]
  have h_step : ∀ i : Fin n, (γ_aux i.succ).Homotopic (γ_aux i.castSucc) := by
    intro i
    apply Path.Homotopic.Quotient.exact
    simp only [γ_aux, mk_trans, mk_cast]
    rw [← Path.Homotopic.mk_subpath_trans_mk_subpath γ (part.t 0) (part.t i.castSucc),
      ← Path.Homotopic.mk_subpath_trans_mk_subpath γ' (part.t i.castSucc) (part.t i.succ)]
    simp only [Path.Homotopic.Quotient.trans_assoc]
    rw [h_rect']
  have h_chain : ∀ j : Fin (n + 1), (γ_aux j).Homotopic (γ_aux 0) := by
    intro j
    induction j using Fin.induction with
    | zero => exact .refl _
    | succ i ih => exact (h_step i).trans ih
  exact h_last.symm.trans ((h_chain (Fin.last n)).trans h_zero)

end Pasting

end

end _Consolidated_005

-- Source: TauCeti.Topology.PathComponent
section _Consolidated_006

/-!
# Point-set topology of path components

Paths and path homotopies based in `pathComponent x₀` remain in that component, without any
local path-connectedness assumption. This gives path connectedness of the component as a
subspace; under local path connectedness of the ambient space, openness of path components also
gives local path connectedness of the subspace.

## Main declarations

* `TauCeti.homotopic_pathComponent_of_map_subtypeVal_homotopic`: path homotopies reflect along
  the inclusion of a path component.
* Instances making `↥(pathComponent x₀)` path connected and locally path connected.
* `TauCeti.pathComponentSelf`: a point viewed in its own path component.
* `Joined.eq_of_totallyDisconnectedSpace` and
  `ZerothHomotopy.mk_injective_of_totallyDisconnectedSpace`: in a totally disconnected space,
  the path components are the points.

## References

This supplies point-set prerequisites for the "or one builds the cover of `pathComponent x₀`"
clause in `TauCetiRoadmap/UniversalCovers/README.md`.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open scoped unitInterval
open Topology

namespace TauCeti

variable {X : Type*} [TopologicalSpace X] (x₀ : X)

/-- Two paths in a path component which are homotopic in the ambient space are already
homotopic in the path component. -/
theorem homotopic_pathComponent_of_map_subtypeVal_homotopic
    {a b : pathComponent x₀} {γ δ : Path a b}
    (h : (γ.map continuous_subtypeVal).Homotopic
      (δ.map continuous_subtypeVal)) :
    γ.Homotopic δ := by
  obtain ⟨H⟩ := h
  have hγmem : ∀ t, (γ.map continuous_subtypeVal) t ∈ pathComponent x₀ := fun t =>
    (γ t).2
  have hmem : ∀ p : I × I, H p ∈ pathComponent x₀ := fun p =>
    Joined.mem_pathComponent
      ((H.evalAt p.2).mem_pathComponent p.1)
      (H.map_zero_left p.2 ▸ hγmem p.2)
  exact Path.homotopic_of_continuous_square (fun p => ⟨H p, hmem p⟩)
    (H.continuous.subtype_mk hmem) (fun t => Subtype.ext (H.map_zero_left t))
    (fun t => Subtype.ext (H.map_one_left t)) (fun t => Subtype.ext (H.source t))
    (fun t => Subtype.ext (H.target t))

/-- The path component of a point, as a subspace, is path connected. -/
instance instPathConnectedSpaceSubtypePathComponent :
    PathConnectedSpace (pathComponent x₀) :=
  isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent

/-- In a locally path connected space the path components are open, hence locally path connected
as subspaces. -/
instance instLocallyPathConnectedSpaceSubtypePathComponent [LocallyPathConnectedSpace X] :
    LocallyPathConnectedSpace (pathComponent x₀) :=
  (IsOpen.pathComponent x₀).locallyPathConnectedSpace

/-- The basepoint of `X`, viewed as a point of its own path component. -/
abbrev pathComponentSelf : (pathComponent x₀ : Set X) :=
  ⟨x₀, mem_pathComponent_self x₀⟩

/-- In a totally disconnected space, points joined by a path are equal. -/
theorem _root_.Joined.eq_of_totallyDisconnectedSpace [TotallyDisconnectedSpace X] {x y : X}
    (h : Joined x y) : x = y := by
  obtain ⟨γ⟩ := h
  simpa using (isPreconnected_range γ.continuous).subsingleton
    (Set.mem_range_self 0) (Set.mem_range_self 1)

/-- In a totally disconnected space, distinct points lie in distinct path components. -/
theorem _root_.ZerothHomotopy.mk_injective_of_totallyDisconnectedSpace
    [TotallyDisconnectedSpace X] : Function.Injective (ZerothHomotopy.mk (X := X)) :=
  fun _ _ h ↦ Joined.eq_of_totallyDisconnectedSpace (Quotient.exact h)

end TauCeti

end

end _Consolidated_006
