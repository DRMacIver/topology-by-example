/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnstablePointRemoval
public import TopologyByExample.Spaces.PointStar

/-!
# Homology after removing a homotopically unstable point

A map with a left inverse on each prescribed compact part of its domain
is injective on singular homology. For the inclusion of the punctured space
each such inverse can be taken to be a right inverse up to homotopy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function CategoryTheory ContinuousMap

namespace TopologyByExample

universe u

/-- Continuous maps back, inverting a map on prescribed compact subsets of its
domain, suffice for injectivity on singular homology. -/
theorem injective_singularHomologyMap_of_compact {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (i : C(Y, X))
    (h : ∀ K : Set Y, IsCompact K → ∃ g : C(X, Y), ∀ y ∈ K, g (i y) = y)
    (R : Type) [CommRing R] (n : ℕ) : Injective (singularHomologyMap R i n) := by
  apply (injective_iff_map_eq_zero _).mpr
  intro x hx
  obtain ⟨K, hk, y, rfl⟩ := compact_support_singularHomology R n x
  obtain ⟨g, hg⟩ := h K hk
  let j := subtypeVal K
  have he : g.comp (i.comp j) = j := ContinuousMap.ext fun z ↦ hg z.val z.property
  have hz := congrArg (singularHomologyMap R g n) hx
  change (singularHomologyMap R j n ≫ singularHomologyMap R i n ≫
    singularHomologyMap R g n) y = singularHomologyMap R g n 0 at hz
  rwa [map_zero, ← Category.assoc, ← singularHomologyMap_comp, ← singularHomologyMap_comp,
    he] at hz

namespace UnstablePoint

variable {X : Type*} [MetricSpace X] {a : X}

/-- Removing a homotopically unstable point preserves singular homology in
every degree over any commutative coefficient ring. -/
theorem SmallPushes.bijective_singularHomologyMap (h : SmallPushes a)
    (R : Type) [CommRing R] (n : ℕ) :
    Bijective (singularHomologyMap R (subtypeVal ({a}ᶜ : Set X)) n) := by
  let i := subtypeVal ({a}ᶜ : Set X)
  constructor
  · apply injective_singularHomologyMap_of_compact
    intro K hk
    obtain ⟨g, -, hg⟩ := h.returns hk
    exact ⟨g, hg⟩
  · intro x
    obtain ⟨g, hg, -⟩ := h.returns isCompact_empty
    refine ⟨singularHomologyMap R g n x, ?_⟩
    change (singularHomologyMap R g n ≫ singularHomologyMap R i n) x = x
    rw [← singularHomologyMap_comp, ← singularHomologyMap_congr_homotopic R hg.homotopic,
      singularHomologyMap_id, ModuleCat.id_apply]

/-- The homology isomorphism induced by the inclusion of the punctured space. -/
def SmallPushes.singularHomologyEquiv (h : SmallPushes a) (R : Type) [CommRing R] (n : ℕ) :
    SingularHomology R ↥({a}ᶜ : Set X) n ≃ₗ[R] SingularHomology R X n :=
  LinearEquiv.ofBijective (singularHomologyMap R (subtypeVal ({a}ᶜ : Set X)) n).hom
    (h.bijective_singularHomologyMap R n)

end UnstablePoint

end TopologyByExample
