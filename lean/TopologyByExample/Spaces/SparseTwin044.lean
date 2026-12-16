/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.TietzeExtension
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Spaces.GillmanJerisonLambda

/-!
# `TopologyByExample.Spaces.SparseTwin044`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.LambdaCompactHulls
section _Consolidated_001

/-!
# Compact hulls retained by Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
open scoped unitInterval
namespace TopologyByExample

/-- In a normal space, disjoint closed sets have disjoint Stone–Čech hulls. -/
theorem disjoint_stoneCech_hulls {X : Type*} [TopologicalSpace X] [NormalSpace X]
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hd : Disjoint A B) :
    Disjoint (closure (stoneCechUnit '' A)) (closure (stoneCechUnit '' B)) := by
  obtain ⟨f, hzero, hone, hI⟩ := exists_continuous_zero_one_of_isClosed hA hB hd
  let g : X → I := fun x ↦ ⟨f x, hI x⟩
  have hg : Continuous g := f.continuous.subtype_mk _
  let G : StoneCech X → ℝ := fun p ↦ (stoneCechExtend hg p : I)
  have hG : Continuous G := continuous_subtypeVal.comp (continuous_stoneCechExtend hg)
  have hGzero : EqOn G 0 (stoneCechUnit '' A) := by
    rintro _ ⟨x, hx, rfl⟩
    change (stoneCechExtend hg (stoneCechUnit x) : I).val = 0
    rw [stoneCechExtend_stoneCechUnit]
    exact hzero hx
  have hGone : EqOn G 1 (stoneCechUnit '' B) := by
    rintro _ ⟨x, hx, rfl⟩
    change (stoneCechExtend hg (stoneCechUnit x) : I).val = 1
    rw [stoneCechExtend_stoneCechUnit]
    exact hone hx
  apply disjoint_left.2
  intro p hpA hpB
  have h0 := hGzero.closure hG continuous_const hpA
  have h1 := hGone.closure hG continuous_const hpB
  exact zero_ne_one (h0.symm.trans h1)

namespace GillmanJerisonLambda

/-- A closed real subset disjoint from the naturals has its whole compact hull inside Λ. -/
theorem hull_subset_range_inclusion {A : Set ℝ} (hA : IsClosed A)
    (hd : Disjoint A (range (Nat.cast : ℕ → ℝ))) :
    closure (stoneCechUnit '' A) ⊆ range inclusion := by
  have hdis := disjoint_stoneCech_hulls hA Nat.isClosedEmbedding_coe_real.isClosed_range hd
  have hnat : stoneCechUnit '' range (Nat.cast : ℕ → ℝ) = range lambdaNat := by
    rw [← range_comp]
    rfl
  rw [hnat] at hdis
  intro p hp
  have hn : p ∉ closure (range lambdaNat) := fun hc ↦ disjoint_left.1 hdis hp hc
  exact ⟨⟨p, fun h ↦ hn h.1⟩, rfl⟩

/-- The lift to Λ of such a closed real subset's Stone–Čech hull is compact. -/
theorem isCompact_lifted_hull {A : Set ℝ} (hA : IsClosed A)
    (hd : Disjoint A (range (Nat.cast : ℕ → ℝ))) :
    IsCompact (inclusion ⁻¹' closure (stoneCechUnit '' A)) :=
  isEmbedding_inclusion.isInducing.isCompact_preimage'
    isClosed_closure.isCompact (hull_subset_range_inclusion hA hd)

/-- Every point of a real set belongs to its lifted hull. -/
theorem real_mem_lifted_hull {A : Set ℝ} {x : ℝ} (hx : x ∈ A) :
    real x ∈ inclusion ⁻¹' closure (stoneCechUnit '' A) :=
  subset_closure ⟨x, hx, rfl⟩

end GillmanJerisonLambda
end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.LambdaNaturalHull
section _Consolidated_002

/-!
# The natural-number hull in the Stone–Čech compactification of the real line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace
open scoped unitInterval BoundedContinuousFunction

namespace TopologyByExample.GillmanJerisonLambda

/-- Every interval-valued function on the naturals extends continuously to the real line. -/
theorem exists_interval_extension (f : ℕ → I) : ∃ g : C(ℝ, I), ∀ n : ℕ, g n = f n := by
  let F : C(ℕ, ℝ) := ⟨fun n ↦ (f n : ℝ), continuous_of_discreteTopology⟩
  obtain ⟨g, hg, he⟩ := F.exists_extension_forall_mem_of_isClosedEmbedding
    (fun n ↦ (f n).property) (show (Icc (0 : ℝ) 1).Nonempty from ⟨0, by simp⟩)
    Nat.isClosedEmbedding_coe_real
  refine ⟨⟨fun x ↦ ⟨g x, hg x⟩, g.continuous.subtype_mk _⟩, ?_⟩
  intro n
  apply Subtype.ext
  exact congrFun he n

/-- Extend the natural-number inclusion to its ultrafilter compactification. -/
noncomputable def naturalHullMap : Ultrafilter ℕ → StoneCech ℝ := Ultrafilter.extend lambdaNat

/-- The hull map is continuous. -/
theorem continuous_naturalHullMap : Continuous naturalHullMap :=
  continuous_ultrafilter_extend lambdaNat

/-- The hull map extends the prescribed natural-number inclusion. -/
theorem naturalHullMap_pure (n : ℕ) : naturalHullMap (pure n) = lambdaNat n :=
  ultrafilter_extend_pure lambdaNat n

/-- The hull map has range exactly the closed natural-number hull. -/
theorem range_naturalHullMap : range naturalHullMap = closure (range lambdaNat) := by
  apply le_antisymm
  · have h := image_closure_subset_closure_image continuous_naturalHullMap
      (s := range (pure : ℕ → Ultrafilter ℕ))
    rw [denseRange_pure.closure_eq, image_univ, ← range_comp] at h
    simpa only [naturalHullMap, ultrafilter_extend_extends] using h
  · apply closure_minimal
    · rintro _ ⟨n, rfl⟩
      exact ⟨pure n, naturalHullMap_pure n⟩
    · exact isCompact_range continuous_naturalHullMap |>.isClosed

/-- Continuous interval-valued functions on βℕ extend along the hull map to βℝ. -/
theorem exists_hull_extension {f : Ultrafilter ℕ → I} (hf : Continuous f) :
    ∃ g : StoneCech ℝ → I, Continuous g ∧ g ∘ naturalHullMap = f := by
  obtain ⟨g, hg⟩ := exists_interval_extension (fun n ↦ f (pure n))
  refine ⟨stoneCechExtend g.continuous, continuous_stoneCechExtend g.continuous, ?_⟩
  apply denseRange_pure.equalizer
    ((continuous_stoneCechExtend g.continuous).comp continuous_naturalHullMap) hf
  funext n
  change stoneCechExtend g.continuous (naturalHullMap (pure n)) = f (pure n)
  rw [naturalHullMap_pure]
  change stoneCechExtend g.continuous (stoneCechUnit (n : ℝ)) = f (pure n)
  rw [stoneCechExtend_stoneCechUnit]
  exact hg n

/-- The hull map does not identify distinct ultrafilters. -/
theorem injective_naturalHullMap : Function.Injective naturalHullMap := by
  intro u v huv
  by_contra hne
  obtain ⟨f, hf, hsep⟩ := separatesPoints_continuous_of_t35Space_Icc hne
  obtain ⟨g, _, hg⟩ := exists_hull_extension hf
  apply hsep
  rw [← congrFun hg u, ← congrFun hg v]
  exact congrArg g huv

/-- βℕ embeds as a closed subspace of βℝ by the natural-number inclusion. -/
theorem isClosedEmbedding_naturalHullMap : IsClosedEmbedding naturalHullMap :=
  continuous_naturalHullMap.isClosedEmbedding injective_naturalHullMap

/-- The closed natural-number hull is homeomorphic to the ultrafilter model of βℕ. -/
noncomputable def naturalHullHomeomorph :
    Ultrafilter ℕ ≃ₜ closure (range lambdaNat) :=
  isClosedEmbedding_naturalHullMap.isEmbedding.toHomeomorph.trans
    (Homeomorph.setCongr range_naturalHullMap)

/-- The deleted part of the hull is exactly the image of the nonprincipal ultrafilters. -/
theorem image_natural_remainder :
    naturalHullMap '' (range (pure : ℕ → Ultrafilter ℕ))ᶜ =
      closure (range lambdaNat) \ range lambdaNat := by
  ext p
  constructor
  · rintro ⟨u, hu, rfl⟩
    refine ⟨range_naturalHullMap ▸ mem_range_self u, ?_⟩
    rintro ⟨n, hn⟩
    apply hu
    refine ⟨n, injective_naturalHullMap ?_⟩
    exact (naturalHullMap_pure n).trans hn
  · rintro ⟨hp, hn⟩
    rw [← range_naturalHullMap] at hp
    obtain ⟨u, rfl⟩ := hp
    refine ⟨u, ?_, rfl⟩
    rintro ⟨n, rfl⟩
    exact hn ⟨n, (naturalHullMap_pure n).symm⟩

/-- Every interval-valued function on the natural-number subspace extends to Λ. -/
theorem exists_natural_interval_extension (f : ℕ → I) :
    ∃ g : GillmanJerisonLambda → I, Continuous g ∧ ∀ n, g (natural n) = f n := by
  obtain ⟨g, hg⟩ := exists_interval_extension f
  refine ⟨stoneCechExtend g.continuous ∘ inclusion,
    (continuous_stoneCechExtend g.continuous).comp isEmbedding_inclusion.continuous, ?_⟩
  intro n
  change stoneCechExtend g.continuous (stoneCechUnit (n : ℝ)) = f n
  rw [stoneCechExtend_stoneCechUnit]
  exact hg n

/-- The hull homeomorphism agrees with the ambient hull map. -/
theorem naturalHullHomeomorph_val (u : Ultrafilter ℕ) :
    (naturalHullHomeomorph u : StoneCech ℝ) = naturalHullMap u := rfl

/-- Every bounded continuous real function on the naturals extends continuously to Λ. -/
theorem exists_natural_bounded_extension (f : ℕ →ᵇ ℝ) :
    ∃ g : GillmanJerisonLambda → ℝ, Continuous g ∧
      (∀ x, |g x| ≤ ‖f‖) ∧ ∀ n, g (natural n) = f n := by
  obtain ⟨g, hnorm, hg⟩ := f.exists_extension_norm_eq_of_isClosedEmbedding
    Nat.isClosedEmbedding_coe_real
  let G : ℝ → Icc (-‖g‖) ‖g‖ := fun x ↦ ⟨g x, abs_le.1 (g.norm_coe_le_norm x)⟩
  have hG : Continuous G := g.continuous.subtype_mk _
  refine ⟨fun x ↦ ((stoneCechExtend hG (inclusion x) : Icc (-‖g‖) ‖g‖) : ℝ),
    continuous_subtypeVal.comp ((continuous_stoneCechExtend hG).comp
      isEmbedding_inclusion.continuous), ?_, ?_⟩
  · intro x
    have hb := abs_le.2 (stoneCechExtend hG (inclusion x)).property
    simpa only [hnorm] using hb
  intro n
  change ((stoneCechExtend hG (stoneCechUnit (n : ℝ)) : Icc (-‖g‖) ‖g‖) : ℝ) = f n
  rw [stoneCechExtend_stoneCechUnit]
  exact congrFun hg n

end TopologyByExample.GillmanJerisonLambda

end
end _Consolidated_002
