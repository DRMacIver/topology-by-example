/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeparatingContinuum
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.Connected.Basic

/-!
# Recognizing connected map spaces by self-maps

The identity and a constant map lying in the same connected component
of the space of self-maps suffice for connectedness of all map spaces
with this target. For a compact metric target one can test this by
approximating the identity through pairs of maps in connected sets,
one of which is constant.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

/-- Precompose by an arbitrary map into the target. The images of a
connected set joining a constant to the identity have a common point. -/
theorem connected_maps_of_id_mem_component {X : Type*} [TopologicalSpace X] (p : X)
    (h : ContinuousMap.id X ∈ connectedComponent (ContinuousMap.const X p))
    (Z : Type*) [TopologicalSpace Z] : ConnectedSpace C(Z, X) := by
  refine connectedSpace_iff_univ.mpr ?_
  have hfull : connectedComponent (ContinuousMap.const Z p) = univ := by
    refine eq_univ_of_forall fun f => ?_
    have hpre : Continuous (fun g : C(X, X) => g.comp f) := ContinuousMap.continuous_precomp f
    exact hpre.image_connectedComponent_subset _ ⟨ContinuousMap.id X, h, rfl⟩
  exact hfull ▸ isConnected_connectedComponent

/-- An approximation criterion for connectedness. The pair of maps in the
same connected set can be composed on each side so that one member
becomes constant while the other approximates the identity. -/
theorem id_mem_component_of_approximation {X : Type*} [MetricSpace X] [CompactSpace X]
    (p : X) {S : Set C(X, X)} (hS : IsPreconnected S) {f g : C(X, X)} (hf : f ∈ S) (hg : g ∈ S)
    (h : ∀ ε : ℝ, 0 < ε → ∃ Q R : C(X, X),
      (∀ x, Q (g (R x)) = p) ∧ ∀ x, dist (Q (f (R x))) x < ε) :
    ContinuousMap.id X ∈ connectedComponent (ContinuousMap.const X p) := by
  apply isClosed_connectedComponent.closure_subset
  refine Metric.mem_closure_iff.mpr fun ε hε => ?_
  obtain ⟨Q, R, hg', hf'⟩ := h ε hε
  let L (u : C(X, X)) := Q.comp (u.comp R)
  have hL : Continuous L := (ContinuousMap.continuous_postcomp Q).comp
    (ContinuousMap.continuous_precomp R)
  refine ⟨L f, ?_, ?_⟩
  · have hmem : ContinuousMap.const X p ∈ L '' S := ⟨g, hg, ContinuousMap.ext hg'⟩
    exact (hS.image L hL.continuousOn).subset_connectedComponent hmem ⟨f, hf, rfl⟩
  rw [dist_comm]
  exact (ContinuousMap.dist_lt_iff hε).mpr hf'

variable {X : Type*} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]

/-- If each separated pair admits the prescribed approximations, a
nontrivial connected family containing a nonconstant map forces all
spaces of maps into the target to be connected. -/
theorem connected_maps_of_separated_approximation (p : X)
    (h : ∀ {f g : C(X, X)}, SeparatingContinuum f g → ∀ ε : ℝ, 0 < ε →
      ∃ Q R : C(X, X), (∀ x, Q (g (R x)) = p) ∧ ∀ x, dist (Q (f (R x))) x < ε)
    {S : Set C(X, X)} (hc : IsConnected S) (hs : S.Nontrivial) {f : C(X, X)}
    (hf : f ∈ S) (hn : ¬ ∃ c, ∀ x, f x = c) (Z : Type*) [TopologicalSpace Z] :
    ConnectedSpace C(Z, X) := by
  obtain ⟨g, hg, hne⟩ := hs.exists_ne f
  apply connected_maps_of_id_mem_component p
  rcases separating_continuum_or_swap hn hne.symm with hfg | hgf
  · exact id_mem_component_of_approximation p hc.2 hf hg (h hfg)
  exact id_mem_component_of_approximation p hc.2 hg hf (h hgf)

omit [ConnectedSpace X] [CompactSpace X] in
/-- For a nontrivial target, the absence of a nontrivial connected
family containing a homeomorphism rules out connectedness of the
entire self-map space. -/
theorem not_connected_maps_of_homeomorphism [Nontrivial X]
    (h : ∀ S : Set C(X, X), IsConnected S →
      (∃ e : X ≃ₜ X, (⟨e, e.continuous⟩ : C(X, X)) ∈ S) → S.Subsingleton) :
    ¬ ConnectedSpace C(X, X) := by
  intro hc
  have hus := h univ isConnected_univ ⟨Homeomorph.refl _, mem_univ _⟩
  obtain ⟨x, y, hne⟩ := exists_pair_ne X
  have he : ContinuousMap.id X = ContinuousMap.const X y := hus (mem_univ _) (mem_univ _)
  exact hne (DFunLike.congr_fun he x)

end TopologyByExample
