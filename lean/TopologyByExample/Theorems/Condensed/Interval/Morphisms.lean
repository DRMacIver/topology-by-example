/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.Interval.Sheaf

/-!
# Morphisms of condensed intervals

The points of an interval compactology determine every morphism out of it into another
interval compactology. The possible functions are exactly those preserving admissible probes.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open CategoryTheory Opposite unitInterval

namespace TopologyByExample.CondensedTopology.Interval.Compactology

variable {F G : Compactology}

/-- The function on interval points underlying a morphism of condensed sets. -/
def pointMap (a : F.condensed ⟶ G.condensed) : I → I :=
  G.pointEquiv.symm ∘ condensedSetToTopCat.map a ∘ F.pointEquiv

/-- Naturality on one-point probes determines the action on all sections. -/
theorem pointMap_comp (a : F.condensed ⟶ G.condensed) (K : CompHaus.{0})
    (s : F.condensed.obj.obj (op K)) :
    pointMap a ∘ ((F.sectionEquiv K).symm s).val =
      ((G.sectionEquiv K).symm (a.hom.app (op K) s)).val := by
  funext k
  exact congrArg G.pointEquiv.symm
    (NatTrans.naturality_apply a.hom ((CompHaus.of PUnit.{1}).const k).op s)

/-- Morphisms agree if they agree on points. -/
theorem pointMap_injective : Function.Injective (pointMap (F := F) (G := G)) := by
  intro a b h
  apply (sheafToPresheaf _ _).map_injective
  refine NatTrans.ext (funext fun K ↦ ConcreteCategory.hom_ext _ _ fun s ↦ ?_)
  apply (G.sectionEquiv K.unop).symm.injective
  exact Subtype.ext ((pointMap_comp a K.unop s).symm.trans
    ((congrArg (fun f ↦ f ∘ ((F.sectionEquiv K.unop).symm s).val) h).trans
      (pointMap_comp b K.unop s)))

/-- Every morphism acts by a function preserving admissible maps. -/
theorem admissible_of_hom (a : F.condensed ⟶ G.condensed)
    {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    {f : K → I} (hf : F.Admissible f) :
    G.Admissible (pointMap a ∘ f) := by
  let S := CompHaus.of K
  let s := F.sectionEquiv S ⟨f, hf⟩
  change G.Admissible (pointMap a ∘ ((F.sectionEquiv S).symm s).val)
  rw [pointMap_comp]
  exact ((G.sectionEquiv S).symm _).property

/-- A function preserving admissible probes induces a morphism by postcomposition. -/
def map (g : I → I)
    (hg : ∀ {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]
      {f : K → I}, F.Admissible f → G.Admissible (g ∘ f)) :
    F.condensed ⟶ G.condensed where
  hom := {
    app K := ↾fun s ↦
      let f := (F.sectionEquiv K.unop).symm s
      G.sectionEquiv K.unop ⟨g ∘ f.val, hg f.property⟩
    naturality _ _ _ := rfl }

/-- Morphisms of condensed intervals are precisely functions preserving admissible probes. -/
def homEquiv (F G : Compactology) :
    (F.condensed ⟶ G.condensed) ≃
      {g : I → I // ∀ {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]
        {f : K → I}, F.Admissible f → G.Admissible (g ∘ f)} where
  toFun a := ⟨pointMap a, admissible_of_hom a⟩
  invFun g := map g.val g.property
  left_inv _ := pointMap_injective rfl
  right_inv _ := rfl

/-- An isomorphism of condensed sets induces an isomorphism of compactologies on points. -/
def isoOfCondensedIso (e : F.condensed ≅ G.condensed) : F.Iso G where
  toEquiv := F.pointEquiv.trans
    ((TopCat.homeoOfIso (condensedSetToTopCat.mapIso e)).toEquiv.trans G.pointEquiv.symm)
  map := admissible_of_hom e.hom
  inv := admissible_of_hom e.inv

/-- An isomorphism of compactologies induces an isomorphism of condensed sets. -/
def Iso.toCondensedIso (e : F.Iso G) : F.condensed ≅ G.condensed where
  hom := Compactology.map e.toEquiv e.map
  inv := Compactology.map e.toEquiv.symm e.inv
  hom_inv_id := pointMap_injective (funext e.toEquiv.symm_apply_apply)
  inv_hom_id := pointMap_injective (funext e.toEquiv.apply_symm_apply)

/-- Condensation preserves and reflects isomorphism of interval compactologies. -/
theorem nonempty_iso_iff :
    Nonempty (F.condensed ≅ G.condensed) ↔ Nonempty (F.Iso G) :=
  ⟨Nonempty.map isoOfCondensedIso, Nonempty.map Iso.toCondensedIso⟩

end TopologyByExample.CondensedTopology.Interval.Compactology
