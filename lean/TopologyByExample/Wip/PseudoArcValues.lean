/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Consolidated.PseudoArcExtension
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
public import TopologyByExample.Theorems.PolishSpacesPseudoArcBase
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.TinyBundle008
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.SparseTwin014
import Mathlib.Analysis.Complex.Tietze
import Mathlib.Tactic.TypeStar

/-!
# Bihomogeneity and fixed points for the pseudo-arc and its countable power

* The pseudo-arc is bihomogeneous (`PseudoArcConstruction.bihomogeneousSpace`). Points in
  different composants are interchanged by Bing's chain construction
  (`PolishSpaces.pseudoArc_homeomorph_of_not_mem_composant`). Two distinct points in one composant
  lie in a smallest proper subcontinuum `K`, inside which they lie in different composants; they
  are interchanged inside `K`, and the homeomorphism of `K` extends to the pseudo-arc
  (`extend_with_endpoint`).
* Hence its countable power is bihomogeneous (`piNat_bihomogeneous`).
* The countable power of an arc-like metric continuum has the fixed-point property: an interval
  map `φ` with small fibres and a self-map `f` of the power have a coincidence `φ(xᵢ) = φ(f(x)ᵢ)`
  in every coordinate (by the coincidence theorem on the Hilbert cube, applied along paths in a
  neighbourhood of an embedded copy of the continuum), which gives approximate fixed points and
  then, by compactness, a fixed point.

The arguments are those of the open-problem solutions TBE-OP-5697, TBE-OP-5586 and TBE-OP-5587
(`OpenProblems/Resolved/MultiCatLayer015.lean`, `MultiCatLayer016.lean` and
`FrontierMinedNamedABC.lean`), restated here so that the main library does not depend on
`OpenProblems`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.PseudoArcExtension TopologyByExample.PseudoArcChains

namespace TopologyByExample

namespace PseudoArcValues

variable {X : Type*} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]

omit [CompactSpace X] [ConnectedSpace X] in
/-- Restricting to a subcontinuum preserves the existence of fine taut chains. -/
theorem fineChains_restrict (hf : FineChains X) {K : Set X} (hk : IsConnected K) :
    FineChains K := by
  intro ε hε
  obtain ⟨C, hcov, ht, hm⟩ := hf ε hε
  exact subchain hk C hcov ht hm

/-- Points in different composants can be interchanged. -/
theorem swap_distinct [Nontrivial X] (hNest : HasNestedSubcontinua X) (hf : FineChains X)
    {p q : X} (h : q ∉ composant p) : ∃ g : X ≃ₜ X, g p = q ∧ g q = p := by
  let x : ({p} : Set X) := ⟨p, rfl⟩
  let e := Homeomorph.homeomorphOfUnique ({p} : Set X) ({q} : Set X)
  have he : (e x : X) = q := (e x).property
  have h' : p ∉ composant (e x : X) := by
    rw [he]
    exact fun h' ↦ h (mem_composant_symm h')
  have hne (y : X) : ({y} : Set X) ≠ univ := by
    obtain ⟨z, hz⟩ := exists_ne y
    exact fun h ↦ hz (mem_singleton_iff.mp (h ▸ mem_univ z))
  obtain ⟨g, hg, hgq⟩ := extend_with_endpoint hNest hf
    isCompact_singleton isPreconnected_singleton (hne p)
    isCompact_singleton isPreconnected_singleton (hne q) e x h h'
  exact ⟨g, (hg x).trans he, hgq⟩

/-- A pair in a common composant can be interchanged while fixing a point outside that
composant. -/
theorem swap_with_fixed_point [Nontrivial X] (hNest : HasNestedSubcontinua X)
    (hf : FineChains X) (hi : IndecomposableSpace X) {p q z : X} (h : q ∈ composant p)
    (hz : z ∉ composant p) : ∃ g : X ≃ₜ X, g p = q ∧ g q = p ∧ g z = z := by
  by_cases heq : p = q
  · exact ⟨Homeomorph.refl X, heq, heq.symm, rfl⟩
  obtain ⟨K, hk, hc, hne, hp, hq, hdist⟩ := minimal_pair hNest h
  let x : K := ⟨p, hp⟩
  let y : K := ⟨q, hq⟩
  have hcon : IsConnected K := ⟨⟨p, hp⟩, hc⟩
  let : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let : ConnectedSpace K := isConnected_iff_connectedSpace.mp hcon
  let : Nontrivial K := ⟨x, y, fun hxy ↦ heq (congrArg Subtype.val hxy)⟩
  have hn : HasNestedSubcontinua K :=
    hNest.of_injective continuous_subtypeVal Subtype.val_injective
  obtain ⟨e, hex, hey⟩ := swap_distinct hn (fineChains_restrict hf hcon) hdist
  have hz' : z ∉ composant (e x : X) := by
    have he : (e x : X) = q := congrArg Subtype.val hex
    rw [he]
    exact fun hzq ↦ hz (hi.mem_composant_trans h hzq)
  obtain ⟨g, hg, hgz⟩ := extend_with_endpoint hNest hf hk hc hne hk hc hne e x hz hz'
  exact ⟨g, (hg x).trans (congrArg Subtype.val hex),
    (hg y).trans (congrArg Subtype.val hey), hgz⟩

theorem locallyPathConnected_cube : LocallyPathConnectedSpace (ℕ → unitInterval) := by
  have hp : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
  exact Pi.locallyPathConnectedSpace_iff.mpr (.inr
    ⟨fun _ ↦ (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace,
      finite_empty.subset fun _ h ↦ h hp⟩)

/-- The countable power of an interval surjection on a metric continuum has a coincidence
point with every continuous map from the same product to the Hilbert cube. -/
theorem power_coincidence (φ : C(X, unitInterval)) (hφ : Function.Surjective φ)
    (v : C(ℕ → X, ℕ → unitInterval)) : ∃ x, (fun i ↦ φ (x i)) = v x := by
  let := locallyPathConnected_cube
  obtain ⟨e, he⟩ := HilbertCube.exists_isEmbedding X
  have hclosed := he.continuous.isClosedEmbedding he.injective
  let E (x : ℕ → X) (i : ℕ) := e (x i)
  have hE : IsClosedEmbedding E :=
    (continuous_pi fun i ↦ he.continuous.comp (continuous_apply i)).isClosedEmbedding
      fun _ _ h ↦ funext fun i ↦ he.injective (congrFun h i)
  obtain ⟨G, hG⟩ := φ.exists_extension' hclosed
  obtain ⟨H, hH⟩ := v.exists_extension' hE
  let U (y : ℕ → ℕ → unitInterval) (i : ℕ) := G (y i)
  have hU : Continuous U := continuous_pi fun i ↦ G.continuous.comp (continuous_apply i)
  suffices ∃ y, U y = H y ∧ ∀ i, y i ∈ range e by
    obtain ⟨y, hy, hyr⟩ := this
    choose x hx using hyr
    have heq : E x = y := funext hx
    subst y
    refine ⟨x, ?_⟩
    rw [← show H (E x) = v x from congrFun hH x, ← hy]
    exact funext fun i ↦ (congrFun hG (x i)).symm
  refine product_adherence hclosed.isClosed_range (isClosed_eq hU H.continuous) ?_
  intro V hV heV
  obtain ⟨a, ha⟩ := hφ 0
  obtain ⟨b, hb⟩ := hφ 1
  obtain ⟨γ, hγa, hγb, hγV⟩ := nearby_path (isPreconnected_range he.continuous)
    hV heV (mem_range_self a) (mem_range_self b)
  let Γ (t : ℕ → unitInterval) (i : ℕ) := γ (t i)
  have hΓ : Continuous Γ := continuous_pi fun i ↦ γ.continuous.comp (continuous_apply i)
  obtain ⟨t, ht⟩ := cube_coincidence (U ∘ Γ) (H ∘ Γ) (hU.comp hΓ) (H.continuous.comp hΓ)
    (fun x i hi ↦ by
      change G (γ (x i)) = 0
      rw [hi, hγa]
      exact (congrFun hG a).trans ha)
    (fun x i hi ↦ by
      change G (γ (x i)) = 1
      rw [hi, hγb]
      exact (congrFun hG b).trans hb)
  exact ⟨Γ t, ht, fun i ↦ hγV (t i)⟩

/-- The countable power of an arc-like metric continuum has the fixed-point property. -/
theorem fixedPointProperty_power
    (harc : ∀ ε : ℝ, 0 < ε → ∃ φ : C(X, unitInterval), Function.Surjective φ ∧
      ∀ x y, φ x = φ y → dist x y < ε) : FixedPointProperty (ℕ → X) := by
  constructor
  intro f hf
  apply fixed_of_approx hf
  intro ε hε
  obtain ⟨φ, hφ, hsmall⟩ := harc ε hε
  let v : C(ℕ → X, ℕ → unitInterval) :=
    ⟨fun x i ↦ φ (f x i), continuous_pi fun i ↦
      φ.continuous.comp ((continuous_apply i).comp hf)⟩
  obtain ⟨x, hx⟩ := power_coincidence φ hφ v
  exact ⟨x, fun i ↦ hsmall _ _ (congrFun hx i)⟩

end PseudoArcValues

namespace PseudoArcConstruction

open PseudoArcValues PolishSpaces

/-- The planar construction of the pseudo-arc provides fine taut covering chains. -/
theorem fineChains : FineChains Space := by
  intro ε hε
  obtain ⟨C, hm⟩ := exists_stageChain_hasMesh hε
  exact ⟨C.toOpenChain, C.cover, C.taut, hm⟩

/-- The pseudo-arc is bihomogeneous. -/
theorem bihomogeneousSpace : BihomogeneousSpace Space := by
  refine ⟨fun x y ↦ ?_⟩
  by_cases hxy : y ∈ composant x
  · obtain ⟨z, hz⟩ : ∃ z, z ∉ composant x := by
      by_contra! h
      exact pseudoArc_indecomposable.composant_ne_univ x (eq_univ_of_forall h)
    obtain ⟨g, hg, hg', _⟩ := swap_with_fixed_point hasNestedSubcontinua fineChains
      pseudoArc_indecomposable hxy hz
    exact ⟨g, hg, hg'⟩
  · exact pseudoArc_homeomorph_of_not_mem_composant hxy
      (fun hyx ↦ hxy (mem_composant_symm hyx))

/-- The countable power of the pseudo-arc is bihomogeneous. -/
theorem countablePower_bihomogeneousSpace : BihomogeneousSpace (ℕ → Space) :=
  have : BihomogeneousSpace Space := bihomogeneousSpace
  piNat_bihomogeneous

/-- The countable power of the pseudo-arc has the fixed-point property. -/
theorem countablePower_fixedPointProperty : FixedPointProperty (ℕ → Space) :=
  fixedPointProperty_power arc_like

end PseudoArcConstruction

end TopologyByExample
