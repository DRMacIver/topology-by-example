/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Exchanging the pieces of two maps in homology

Let two open sets cover a space. Suppose that four continuous maps agree in pairs on the
first set, and in the crossed pairs on the second set. Then the sum of the maps induced by
the first pair equals the sum of the maps induced by the second pair, since this holds for
every singular simplex lying in one of the two sets, and such simplices carry the homology.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public section

open CategoryTheory Set

namespace TopologyByExample

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

private theorem swap_simplex {U V : Set X} {f₁ f₂ g₁ g₂ : C(X, Y)}
    (hU : ∀ x ∈ U, f₁ x = g₁ x ∧ f₂ x = g₂ x) (hV : ∀ x ∈ V, f₁ x = g₂ x ∧ f₂ x = g₁ x)
    (R : Type) [CommRing R] (n : ℕ) :
    (concreteMapChain R f₁ n + concreteMapChain R f₂ n).comp (smallChainIncl R U V n) =
      (concreteMapChain R g₁ n + concreteMapChain R g₂ n).comp (smallChainIncl R U V n) := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, smallChainIncl,
    Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, LinearMap.add_apply,
    concreteMapChain_single]
  rcases s.property with h | h
  · rw [show f₁.comp s.val = g₁.comp s.val from
        ContinuousMap.ext fun t ↦ (hU _ (h (mem_range_self t))).1,
      show f₂.comp s.val = g₂.comp s.val from
        ContinuousMap.ext fun t ↦ (hU _ (h (mem_range_self t))).2]
  · rw [show f₁.comp s.val = g₂.comp s.val from
        ContinuousMap.ext fun t ↦ (hV _ (h (mem_range_self t))).1,
      show f₂.comp s.val = g₁.comp s.val from
        ContinuousMap.ext fun t ↦ (hV _ (h (mem_range_self t))).2, add_comm]

/-- Maps agreeing in pairs on one open set and in crossed pairs on another have equal sums
in homology. -/
theorem homology_swap {U V : Set X} (ho : IsOpen U) (ho' : IsOpen V) (hc : U ∪ V = univ)
    {f₁ f₂ g₁ g₂ : C(X, Y)}
    (hU : ∀ x ∈ U, f₁ x = g₁ x ∧ f₂ x = g₂ x) (hV : ∀ x ∈ V, f₁ x = g₂ x ∧ f₂ x = g₁ x)
    (R : Type) [CommRing R] (n : ℕ) :
    singularHomologyMap R f₁ n + singularHomologyMap R f₂ n =
      singularHomologyMap R g₁ n + singularHomologyMap R g₂ n := by
  have := isIso_smallChainInclusion_homology R ho ho' hc n
  have hs : smallChainInclusion R U V ≫
      (concreteSingularChainMap R f₁ + concreteSingularChainMap R f₂) =
      smallChainInclusion R U V ≫
      (concreteSingularChainMap R g₁ + concreteSingularChainMap R g₂) := by
    ext k : 2
    exact swap_simplex hU hV R k
  have hh := congrArg (fun f ↦ HomologicalComplex.homologyMap f n) hs
  simp only [HomologicalComplex.homologyMap_comp, HomologicalComplex.homologyMap_add] at hh
  replace hh := (cancel_epi _).mp hh
  have hn (f : C(X, Y)) : singularHomologyMap R f n ≫ (singularHomologyIsoConcrete R Y n).hom =
      (singularHomologyIsoConcrete R X n).hom ≫
        HomologicalComplex.homologyMap (concreteSingularChainMap R f) n :=
    singularHomologyIsoConcrete_naturality R f n
  rw [← cancel_mono (singularHomologyIsoConcrete R Y n).hom, Preadditive.add_comp,
    Preadditive.add_comp, hn, hn, hn, hn, ← Preadditive.comp_add, ← Preadditive.comp_add, hh]

end TopologyByExample
