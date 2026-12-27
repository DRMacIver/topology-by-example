/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MapSpaceComponents
public import TopologyByExample.Spaces.PseudoArcExtension
import TopologyByExample.Theorems.ChartWalks
import Mathlib.Topology.UrysohnsLemma

/-!
# Approximating the identity through one of two pseudo-arc maps

Take two maps with disjoint images on a subcontinuum and with the
first map nonconstant there. Compose both maps on the left and on
the right by the same two maps. We can make the first composition
arbitrarily close to the identity and the second exactly constant.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set

namespace TopologyByExample.PseudoArcConstruction

open OpenProblems.Solutions.PseudoArcExtension PseudoArcPseudoContraction

variable {f g : C(Space, Space)}

/-- Choose a coordinate separating two values of the first map, vanishing
on the entire image of the second. The parameter space can be restricted
to a subcontinuum with those marked points as ends. -/
private theorem separating_coordinate (h : SeparatingContinuum f g) :
    ∃ (D : Type) (_ : MetricSpace D) (_ : CompactSpace D) (_ : ConnectedSpace D)
      (a b : D) (i : D → Space) (v : C(Space, ℝ)) (A : Set Space),
      HasEndpointCharts a b ∧ Continuous i ∧ (∀ x, v x ∈ Icc (0 : ℝ) 1) ∧
      v (f (i a)) = 0 ∧ v (f (i b)) = 1 ∧ IsClosed A ∧ IsConnected A ∧
      (∀ x ∈ A, v x = 0) ∧ ∀ y, g (i y) ∈ A := by
  obtain ⟨B, hk, hc, hd, x, hx, y, hy, he⟩ := h
  have : CompactSpace B := isCompact_iff_compactSpace.mp hk
  have : ConnectedSpace B := isConnected_iff_connectedSpace.mp hc
  let x' : B := ⟨x, hx⟩
  let y' : B := ⟨y, hy⟩
  have hxy : x' ≠ y' := fun h => he (congrArg f (congrArg Subtype.val h))
  have : Nontrivial B := ⟨⟨x', y', hxy⟩⟩
  obtain ⟨D, m, k, c, i, a, b, hi, ha, hb, hcharts⟩ := exists_endpoint_domain
    (hasNestedSubcontinua.of_injective continuous_subtypeVal Subtype.val_injective)
    (fineChains_pseudoArc.restrict hc) hxy
  let A := g '' B
  have hA : IsClosed A := (hk.image g.continuous).isClosed
  have hd' : Disjoint (A ∪ {f x}) {f y} := by
    rw [disjoint_singleton_right]
    rintro (h | h)
    · exact disjoint_left.mp hd ⟨y, hy, rfl⟩ h
    exact he (mem_singleton_iff.mp h).symm
  obtain ⟨v, hv₀, hv₁, hvI⟩ :=
    exists_continuous_zero_one_of_isClosed (hA.union isClosed_singleton) isClosed_singleton hd'
  refine ⟨D, m, k, c, a, b, Subtype.val ∘ i, v, A, hcharts, continuous_subtypeVal.comp hi,
    hvI, ?_, ?_, hA, hc.image g g.continuous.continuousOn, fun _ hx => hv₀ (Or.inl hx),
    fun y => ⟨i y, (i y).property, rfl⟩⟩
  · rw [Function.comp_apply, ha]
    exact hv₀ (Or.inr rfl)
  rw [Function.comp_apply, hb]
  exact hv₁ rfl

/-- A simultaneous approximation through two maps separated on a
subcontinuum. One composition approximates the identity and the other
is constant at the distinguished first endpoint. -/
public theorem simultaneous_approximation (h : SeparatingContinuum f g)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ Q R : C(Space, Space), (∀ x, Q (g (R x)) = p) ∧ ∀ x, dist (Q (f (R x))) x < ε := by
  obtain ⟨D, m, k, c, a, b, i, v, A, hd, hi, hvI, ha, hb, hA, hc, hv, hg⟩ :=
    separating_coordinate h
  obtain ⟨w, hw, hwI, -, hp, hq, hwf⟩ := retained_endpoint_charts ε hε
  obtain ⟨ρ, hρ, hscale⟩ := OpenProblems.Resolved.Walks.exists_radius hw hwf
  obtain ⟨z, hz⟩ := hc.nonempty
  obtain ⟨Q, hQ, hQA, hQw⟩ := retained_endpoint_charts.approximate_lift
    hasNestedSubcontinua hA hc.2 hz (π := fun _ => p) continuousOn_const rfl
    hw hwI hp hq v.continuous hvI (fun x hx => hp.trans (hv x hx).symm) (half_pos hρ)
  obtain ⟨r, hr, -, hrw⟩ := hd.approximate_lift hasNestedSubcontinua isClosed_singleton
    isPreconnected_singleton (mem_singleton p) (π := fun _ => a) continuousOn_const rfl
    (v.continuous.comp (f.continuous.comp hi)) (fun _ => hvI _) ha hb hw hwI
    (by rintro _ rfl; exact ha.trans hp.symm) (half_pos hρ)
  refine ⟨⟨Q, hQ⟩, ⟨i ∘ r, hi.comp hr⟩, fun x => hQA (hg (r x)), fun x => hscale _ _ ?_⟩
  have h₁ := hQw (f (i (r x)))
  have h₂ : |v (f (i (r x))) - w x| ≤ ρ / 2 := hrw x
  exact (abs_sub_le _ (v (f (i (r x)))) _).trans ((add_le_add h₁ h₂).trans (add_halves ρ).le)

/-- A nontrivial connected family of pseudo-arc maps containing a
nonconstant map forces every space of maps into the pseudo-arc to be
connected, regardless of the domain. -/
public theorem connected_maps_of_family {S : Set C(Space, Space)} (hc : IsConnected S)
    (hs : S.Nontrivial) (hf : f ∈ S) (hn : ¬ ∃ c, ∀ x, f x = c)
    (Z : Type*) [TopologicalSpace Z] : ConnectedSpace C(Z, Space) :=
  connected_maps_of_separated_approximation p simultaneous_approximation hc hs hf hn Z

/-- Either all self-maps belong to a single connected component, or
every nonconstant self-map is a one-point component. -/
public theorem map_space_dichotomy :
    ConnectedSpace C(Space, Space) ∨ ∀ f : C(Space, Space), (¬ ∃ c, ∀ x, f x = c) →
      connectedComponent f = {f} := by
  by_cases h : ConnectedSpace C(Space, Space)
  · exact Or.inl h
  right
  intro f hf
  apply (subsingleton_iff_singleton mem_connectedComponent).mp
  exact not_nontrivial_iff.mp fun hn =>
    h (connected_maps_of_family isConnected_connectedComponent hn mem_connectedComponent hf Space)

end TopologyByExample.PseudoArcConstruction
