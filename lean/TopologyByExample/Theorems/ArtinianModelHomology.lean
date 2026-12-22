/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianModelTests
public import TopologyByExample.Spaces.PointStar
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.FiniteT0
import TopologyByExample.Slices.FiniteT0.BundlePart03

/-!
# Singular homology of the finite retract of an Artinian space

Over every principal open the retraction is a map between ultraconnected
Alexandrov spaces. Compact supports show that each of these restricted maps
induces a homology isomorphism. The finite comparison theorem then applies.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set CategoryTheory Topology TopologicalSpace

namespace TopologyByExample.ArtinianSpace

universe u

variable (R : Type) [CommRing R] {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

private theorem map_self [Nonempty X] [UltraconnectedSpace X] [AlexandrovDiscrete X]
    (g : C(X, X)) (n : ℕ) : singularHomologyMap R g n = 𝟙 _ := by
  ext v
  obtain ⟨C, hc, w, rfl⟩ := compact_support_singularHomology R n v
  let i := ContinuousMap.subtypeVal C
  have : UltraconnectedSpace (univ : Set X) := by
    refine ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦ ?_
    obtain ⟨z, hx, hy⟩ := UltraconnectedSpace.exists_specializes x.val y.val
    exact ⟨⟨z, trivial⟩, (subtype_specializes_iff _ _).mpr hx, (subtype_specializes_iff _ _).mpr hy⟩
  obtain ⟨x, -, hx⟩ := compact_bound univ_nonempty (hc.union (hc.image g.continuous))
    (subset_univ _)
  have hi : i.Homotopic (ContinuousMap.const C x) :=
    SpecializationContractions.homotopic_of_specializes fun y ↦ hx _ (Or.inl y.property)
  have hg : (g.comp i).Homotopic (ContinuousMap.const C x) :=
    SpecializationContractions.homotopic_of_specializes fun y ↦
      hx _ (Or.inr ⟨y, y.property, rfl⟩)
  change (singularHomologyMap R i n ≫ singularHomologyMap R g n) w = singularHomologyMap R i n w
  rw [← singularHomologyMap_comp, singularHomologyMap_congr_homotopic R (hg.trans hi.symm)]

/-- Maps between nonempty ultraconnected Alexandrov spaces induce singular
homology isomorphisms in every degree. -/
theorem iso_ultraconnected [Nonempty X] [UltraconnectedSpace X] [AlexandrovDiscrete X]
    [Nonempty Y] [UltraconnectedSpace Y] [AlexandrovDiscrete Y]
    (f : C(X, Y)) (n : ℕ) : IsIso (singularHomologyMap R f n) := by
  let g := ContinuousMap.const Y (Classical.arbitrary X)
  exact (show SingularHomology R X n ≅ SingularHomology R Y n from {
    hom := singularHomologyMap R f n
    inv := singularHomologyMap R g n
    hom_inv_id := by rw [← singularHomologyMap_comp, map_self]
    inv_hom_id := by rw [← singularHomologyMap_comp, map_self] }).isIso_hom

/-- A surjection from an Alexandrov space onto a finite T₀ space with
ultraconnected inverse images of principal opens induces homology isomorphisms. -/
theorem iso_of_principal [AlexandrovDiscrete X] [Finite Y] [T0Space Y] (f : C(X, Y))
    (hs : Function.Surjective f) (hu : ∀ y, UltraconnectedSpace (f ⁻¹' nhdsKer {y}))
    (n : ℕ) : IsIso (singularHomologyMap R f n) := by
  let := specializationOrder Y
  have := FiniteT0.isUpperSet_specializationOrder Y
  refine (McCord.quasiIso_concreteSingularChainMap_iff R f).mp
    (McCord.quasiIso_of_principalOpen R f ?_) n
  intro a
  rw [McCord.quasiIso_concreteSingularChainMap_iff]
  have h : Ici a = nhdsKer {a} := by
    ext y
    exact mem_nhdsKer_singleton.symm
  have : UltraconnectedSpace (Ici a) := by
    refine ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦ ?_
    exact ⟨⟨a, self_mem_Ici⟩, (subtype_specializes_iff _ _).mpr x.property,
      (subtype_specializes_iff _ _).mpr y.property⟩
  have : UltraconnectedSpace (f ⁻¹' Ici a) := h.symm ▸ hu a
  obtain ⟨x, hx⟩ := hs a
  have : Nonempty (f ⁻¹' Ici a) := ⟨⟨x, hx.ge⟩⟩
  exact iso_ultraconnected R _

/-- Every Artinian space has a finite T₀ retract inducing isomorphisms on
singular homology over every commutative coefficient ring. -/
theorem finite_homology_retract [ArtinianSpace X] :
    ∃ S : Set X, S.Finite ∧ T0Space S ∧ ∃ r : C(X, S), (∀ y : S, r y.val = y) ∧
      ∀ (R : Type) [CommRing R] (n : ℕ), IsIso (singularHomologyMap R r n) := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  obtain ⟨S, hs, ht, r, hr, hu, -⟩ := finite_test_retract.{u,u} (X := X)
  have : Finite S := hs
  exact ⟨S, hs, ht, r, hr, fun R _ ↦ iso_of_principal R r (fun y ↦ ⟨y.val, hr y⟩) hu⟩

end TopologyByExample.ArtinianSpace
