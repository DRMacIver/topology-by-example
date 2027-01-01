/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
public import TopologyByExample.Theorems.Condensed.Interval.Morphisms
public import TopologyByExample.Theorems.Condensed.Interval.Light

/-!
# Recovering an interval compactology from its light sheaf

Each nonempty stage is compact metrizable and so a quotient of Cantor space. Consequently,
preservation of admissible Cantor probes forces preservation of all admissible probes.
Every isomorphism of light sheaves therefore gives an isomorphism of the compactologies.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open CategoryTheory Opposite Function Set Topology unitInterval

namespace TopologyByExample.CondensedTopology.Interval

namespace Compactology

variable {F G : Compactology}

/-- It suffices to test a map of compactologies on Cantor probes, because every stage
can be enlarged to a nonempty stage and then covered by Cantor space. -/
theorem admissible_comp_of_cantor {g : I → I}
    (h : ∀ f : (ℕ → Bool) → I, F.Admissible f → G.Admissible (g ∘ f))
    {K : Type*} [TopologicalSpace K] {f : K → I} (hf : F.Admissible f) :
    G.Admissible (g ∘ f) := by
  obtain ⟨hc, s, hs, hfs⟩ := hf
  let t := s ∪ {0}
  have ht : t ∈ F.stages := F.union hs (F.singleton 0)
  have : Nonempty t := ⟨⟨0, Or.inr rfl⟩⟩
  have : CompactSpace t := isCompact_iff_compactSpace.mp (F.compact ht)
  obtain ⟨q, hq, hsQ⟩ := exists_nat_bool_continuous_surjective_of_compact t
  let j : t → I := Subtype.val
  obtain ⟨hgc, u, hu, hgu⟩ := h (j ∘ q)
    ⟨continuous_subtypeVal.comp hq, t, ht, fun _ ⟨x, hx⟩ ↦ hx ▸ (q x).property⟩
  have hgj : Continuous (g ∘ j) :=
    (IsQuotientMap.of_surjective_continuous hsQ hq).continuous_iff.mpr hgc
  let f' : K → t := fun k ↦ ⟨f k, Or.inl (hfs ⟨k, rfl⟩)⟩
  refine ⟨hgj.comp (hc.subtype_mk (fun k ↦ (f' k).property)), u, hu, ?_⟩
  rintro _ ⟨k, rfl⟩
  obtain ⟨x, hx⟩ := hsQ (f' k)
  exact hgu ⟨x, congrArg (g ∘ j) hx⟩

/-- The point function of a morphism of light interval sheaves. -/
def lightMap (a : F.light ⟶ G.light) : I → I :=
  G.lightPoint.symm ∘ a.hom.app (op (LightProfinite.of PUnit.{1})) ∘ F.lightPoint

/-- Naturality along point inclusions describes the action on every section. -/
theorem lightMap_comp (a : F.light ⟶ G.light) (K : LightProfinite.{0})
    (s : F.light.obj.obj (op K)) :
    lightMap a ∘ s.val = (a.hom.app (op K) s).val := by
  funext k
  exact congrArg G.lightPoint.symm
    (a.hom.naturality_apply ((LightProfinite.of PUnit.{1}).const (show K from k)).op s)

/-- The point function of a light morphism preserves admissibility on arbitrary spaces. -/
theorem admissible_of_lightHom (a : F.light ⟶ G.light) {K : Type*} [TopologicalSpace K]
    {f : K → I} (hf : F.Admissible f) : G.Admissible (lightMap a ∘ f) := by
  refine admissible_comp_of_cantor (F := F) ?_ hf
  intro g hg
  let C := LightProfinite.of (ℕ → Bool)
  let s : F.light.obj.obj (op C) := ⟨g, hg⟩
  change G.Admissible (lightMap a ∘ s.val)
  rw [lightMap_comp]
  exact (a.hom.app (op C) s).property

/-- Isomorphisms of light interval sheaves induce isomorphisms of compactologies. -/
def isoOfLightIso (e : F.light ≅ G.light) : F.Iso G where
  toEquiv := F.lightPoint.trans
    ((((sheafToPresheaf _ _).mapIso e).app (op (LightProfinite.of PUnit.{1}))).toEquiv.trans
      G.lightPoint.symm)
  map := admissible_of_lightHom e.hom
  inv := admissible_of_lightHom e.inv

/-- Light morphisms agree if they agree on points. -/
theorem lightMap_injective : Injective (lightMap (F := F) (G := G)) := by
  intro a b h
  apply (sheafToPresheaf _ _).map_injective
  refine NatTrans.ext (funext fun K ↦ ConcreteCategory.hom_ext _ _ fun s ↦ Subtype.ext ?_)
  exact (lightMap_comp a K.unop s).symm.trans
    ((congrArg (fun g ↦ g ∘ s.val) h).trans (lightMap_comp b K.unop s))

/-- On interval compactologies, restricting to light tests preserves and detects all maps. -/
def restrictHomEquiv (F G : Compactology) :
    (F.condensed ⟶ G.condensed) ≃ (F.light ⟶ G.light) where
  toFun a := ⟨{
    app K := ↾fun s ↦ (G.lightSectionEquiv K.unop).symm
      (a.hom.app (op (lightProfiniteToCompHaus.obj K.unop)) (F.lightSectionEquiv K.unop s))
    naturality K L i := by
      apply ConcreteCategory.hom_ext
      intro s
      exact congrArg (G.lightSectionEquiv L.unop).symm
        (a.hom.naturality_apply (lightProfiniteToCompHaus.map i.unop).op
          (F.lightSectionEquiv K.unop s)) }⟩
  invFun a := map (lightMap a) (admissible_of_lightHom a)
  left_inv _ := pointMap_injective rfl
  right_inv _ := lightMap_injective rfl

/-- A compactology isomorphism induces an isomorphism of light sheaves. -/
def Iso.toLightIso (e : F.Iso G) : F.light ≅ G.light where
  hom := restrictHomEquiv F G e.toCondensedIso.hom
  inv := restrictHomEquiv G F e.toCondensedIso.inv
  hom_inv_id := lightMap_injective (funext e.toEquiv.symm_apply_apply)
  inv_hom_id := lightMap_injective (funext e.toEquiv.apply_symm_apply)

/-- The light sheaf determines and is determined by the compactology up to isomorphism. -/
theorem nonempty_lightIso_iff :
    Nonempty (F.light ≅ G.light) ↔ Nonempty (F.Iso G) :=
  ⟨Nonempty.map isoOfLightIso, Nonempty.map Iso.toLightIso⟩

/-- Existence of a Cantor section hitting every point. -/
def HasCantorSurjection (F : Compactology) : Prop :=
  ∃ s : F.light.obj.obj (op (LightProfinite.of (ℕ → Bool))), Surjective s.val

/-- A point-surjective Cantor section forces the whole interval to be admissible.
Conversely, the binary expansion map supplies such a section. -/
theorem hasCantorSurjection_iff :
    F.HasCantorSurjection ↔ univ ∈ F.stages := by
  constructor
  · rintro ⟨s, hs⟩
    exact hs.range_eq ▸ (F.admissible_iff.mp s.property).2
  · intro h
    exact ⟨⟨Real.fromBinary, Real.fromBinary_continuous, univ, h, subset_univ _⟩,
      Real.fromBinary_surjective⟩

private theorem map_hasCantorSurjection (e : F.light ≅ G.light)
    (h : F.HasCantorSurjection) : G.HasCantorSurjection := by
  obtain ⟨s, hs⟩ := h
  let K := LightProfinite.of (ℕ → Bool)
  refine ⟨e.hom.hom.app (op K) s, ?_⟩
  rw [← lightMap_comp]
  exact (isoOfLightIso e).toEquiv.surjective.comp hs

/-- Surjectivity on points of a Cantor section is invariant under a light isomorphism. -/
theorem hasCantorSurjection_congr (e : F.light ≅ G.light) :
    F.HasCantorSurjection ↔ G.HasCantorSurjection :=
  ⟨map_hasCantorSurjection e, map_hasCantorSurjection e.symm⟩

end Compactology

/-- The middle-thirds Cantor injection separates countable and nowhere dense compacta. -/
theorem countable_not_iso_nowhereDense_light :
    ¬Nonempty (countableCompacts.light ≅ nowhereDenseCompacts.light) :=
  fun h ↦ countable_not_iso_nowhereDense (Compactology.nonempty_lightIso_iff.mp h)

/-- The countable and full families remain distinct on light tests. -/
theorem countable_not_iso_all_light :
    ¬Nonempty (countableCompacts.light ≅ allCompacts.light) :=
  fun h ↦ countable_not_iso_all (Compactology.nonempty_lightIso_iff.mp h)

/-- The binary expansion section separates nowhere dense compacta from all compacta. -/
theorem nowhereDense_not_iso_all_light :
    ¬Nonempty (nowhereDenseCompacts.light ≅ allCompacts.light) := by
  rintro ⟨e⟩
  have h := (Compactology.hasCantorSurjection_congr e).mpr
    (Compactology.hasCantorSurjection_iff.mpr isCompact_univ)
  have hd : IsNowhereDense (univ : Set I) :=
    (Compactology.hasCantorSurjection_iff.mp h).2
  simp [IsNowhereDense] at hd

end TopologyByExample.CondensedTopology.Interval
