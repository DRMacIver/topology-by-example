/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Local
public import TopologyByExample.Theorems.CantorBendixsonRank
import all TopologyByExample.Theorems.CantorBendixsonRank
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Computing α-properties from the image and the fibres

A closed continuous map may have infinite fibres yet be finite-to-one on
the first Cantor–Bendixson derivative. At each fibre remove its isolated
points which are isolated even in the domain. The remainder of the domain
is closed and the map restricted to it has finite fibre at the given
point. This yields an exact local test by combining the two subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    {k : Kind} {x : X} {y : Y}

/-- Finite-fibre ascent at one point requires no hypotheses at any
other fibre. -/
theorem Selects.lift_finite_fibre [T2Space X] (h : Selects k (f x)) (hk : k ≠ .half)
    (hf : Continuous f) (hc : IsClosedMap f) (hfin : (f ⁻¹' {f x}).Finite) :
    Selects k x := by
  obtain ⟨D, hd, hD, hx⟩ := Fibres.isolate x hfin
  apply Selects.of_neighbourhood hd
  let g : D → Y := f ∘ Subtype.val
  refine Selects.lift_singleton (f := g) h hk (hf.comp continuous_subtypeVal)
    (hc.comp hD.isClosedMap_subtypeVal) fun z hz ↦ ?_
  exact Subtype.ext (hx z.val z.property hz)

/-- Two arbitrary pieces through a common point detect its local
selection properties provided their union is a neighbourhood. -/
theorem Selects.of_pair {P Q : Set X} {hp : x ∈ P} {hq : x ∈ Q}
    (hP : Selects k (⟨x, hp⟩ : P)) (hQ : Selects k (⟨x, hq⟩ : Q)) (hu : P ∪ Q ∈ 𝓝 x) :
    Selects k x := by
  let E (b : Bool) := if b then P else Q
  have hm (b : Bool) : x ∈ E b := by cases b <;> assumption
  refine Selects.of_finite_cover hm (mem_of_superset hu ?_) ?_
  · exact union_subset (subset_iUnion E true) (subset_iUnion E false)
  intro b
  cases b
  · exact hQ
  exact hP

private theorem isolated_selects (ho : IsOpen ({x} : Set X)) : Selects k x := by
  intro s hs _
  exact ((hs 0).2.1 (((hs 0).2.2 _ (ho.mem_nhds rfl)).of_sdiff (finite_singleton x))).elim

private theorem remove_isolated (F : Set X) : IsClosed (F \ cbDerivedSet univ)ᶜ := by
  apply IsOpen.isClosed_compl
  exact isOpen_iff_forall_mem_open.mpr fun z hz ↦
    ⟨{z}, singleton_subset_iff.mpr hz, not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mp hz.2,
      mem_singleton z⟩

private theorem finite_rest {F : Set X} (hfin : (F ∩ cbDerivedSet univ).Finite) :
    ((Subtype.val : ↥((F \ cbDerivedSet univ)ᶜ : Set X) → X) ⁻¹' F).Finite := by
  let D := (F \ cbDerivedSet univ)ᶜ
  refine (hfin.preimage (f := (Subtype.val : D → X)) Subtype.val_injective.injOn).subset ?_
  exact fun z hz ↦ ⟨hz, by_contra fun hn ↦ z.property ⟨hz, hn⟩⟩

/-- If a fibre contains only finitely many points non-isolated in the
whole domain then all five α-properties descend there. -/
theorem selects_of_finite_on_derived [T2Space X] (hf : Continuous f) (hc : IsClosedMap f)
    (hs : Surjective f) (hfin : ((f ⁻¹' {y}) ∩ cbDerivedSet univ).Finite)
    (h : ∀ z, f z = y → Selects k z) : Selects k y := by
  let F := f ⁻¹' {y}
  let D := (F \ cbDerivedSet univ)ᶜ
  have hd : IsClosed D := remove_isolated F
  let g : D → Y := f ∘ Subtype.val
  by_cases hy : y ∈ f '' D
  · have hg : Surjective g := by
      intro b
      obtain ⟨z, rfl⟩ := hs b
      by_cases he : f z = y
      · obtain ⟨p, hp, he'⟩ := hy
        exact ⟨⟨p, hp⟩, he'.trans he.symm⟩
      exact ⟨⟨z, fun hz ↦ he hz.1⟩, rfl⟩
    apply selects_of_finite_fibre (hf.comp continuous_subtypeVal)
      (hc.comp hd.isClosedMap_subtypeVal) hg (finite_rest hfin)
    exact fun z hz ↦ (h z.val hz).of_embedding IsEmbedding.subtypeVal rfl
  have he : ({y} : Set Y) = (f '' D)ᶜ := by
    ext b
    constructor
    · rintro rfl
      exact hy
    intro hb
    obtain ⟨z, rfl⟩ := hs b
    exact by_contra fun hn ↦ hb ⟨z, fun hz ↦ hn hz.1, rfl⟩
  exact isolated_selects (he.symm ▸ (hc _ hd).isOpen_compl)

/-- At a fibre containing only finitely many globally non-isolated
points, four local α-properties are determined exactly by the image
point and the fibre as a subspace. -/
theorem selects_on_fibre_iff [T2Space X] (hk : k ≠ .half) (hf : Continuous f)
    (hc : IsClosedMap f) (hs : Surjective f)
    (hfin : ((f ⁻¹' {y}) ∩ cbDerivedSet univ).Finite) :
    (∀ z, f z = y → Selects k z) ↔ Selects k y ∧ Space k (f ⁻¹' {y}) := by
  constructor
  · exact fun h ↦ ⟨selects_of_finite_on_derived hf hc hs hfin h,
      ⟨fun z ↦ (h z.val z.property).of_embedding IsEmbedding.subtypeVal rfl⟩⟩
  rintro ⟨hy, hF⟩ z rfl
  by_cases hz : z ∈ cbDerivedSet (univ : Set X)
  · let F := f ⁻¹' {f z}
    let D := (F \ cbDerivedSet univ)ᶜ
    have hd : IsClosed D := remove_isolated F
    have hm : z ∈ D := fun h ↦ h.2 hz
    let g : D → Y := f ∘ Subtype.val
    have hD : Selects k (⟨z, hm⟩ : D) :=
      Selects.lift_finite_fibre (f := g) hy hk (hf.comp continuous_subtypeVal)
        (hc.comp hd.isClosedMap_subtypeVal) (finite_rest hfin)
    have hu : D ∪ F ∈ 𝓝 z := by
      apply mem_of_superset univ_mem
      intro w _
      exact or_iff_not_imp_left.mpr fun hn ↦ (not_not.mp hn).1
    exact hD.of_pair (hF.out ⟨z, rfl⟩) hu
  exact isolated_selects (not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mp hz)

/-- Four of the five α-properties are exactly the conjunction of the
property on the image and on every fibre, assuming finiteness only on
the first derivative. -/
theorem image_fibres_iff [T2Space X] (hk : k ≠ .half) (hf : Continuous f)
    (hc : IsClosedMap f) (hs : Surjective f)
    (hfin : ∀ y, ((f ⁻¹' {y}) ∩ cbDerivedSet univ).Finite) :
    Space k X ↔ Space k Y ∧ ∀ y, Space k (f ⁻¹' {y}) := by
  refine ⟨fun h ↦ ⟨⟨fun y ↦ selects_of_finite_on_derived hf hc hs (hfin y)
    (fun z _ ↦ h.out z)⟩, fun _ ↦ of_embedding IsEmbedding.subtypeVal⟩, ?_⟩
  rintro ⟨h, h'⟩
  exact ⟨fun x ↦ (selects_on_fibre_iff hk hf hc hs (hfin (f x))).mpr
    ⟨h.out (f x), h' (f x)⟩ x rfl⟩

end TopologyByExample.Alpha
