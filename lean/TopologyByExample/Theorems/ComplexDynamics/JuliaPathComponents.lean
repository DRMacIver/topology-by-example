/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.JuliaGraphSections
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticPathLifts
public import TopologyByExample.Theorems.BackwardSaturation
import TopologyByExample.Theorems.ComplexDynamics.JuliaBackwardDensity
import TopologyByExample.Theorems.ComplexDynamics.JuliaSections
import TopologyByExample.Theorems.ComplexDynamics.RealJuliaPaths

/-!
# Large path components from sections of the Julia graph

Any finite preimage of a continuous section can follow it along
a parameter path. When the path ends at the interval, this puts a
dense set in each fibre in a common path component of the graph.
Path connected fibres are then contained in this component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

variable {R : Set (ℂ × ℂ)} {A : Set ℂ} {c z : ℂ}

/-- Follow a point of the backwards orbit of a section to a
specified parameter in the same path component of the base. -/
theorem exists_joinedIn_lift_juliaSection {s : ℂ → ℂ} {b : ℂ} (hs : ContinuousOn s A)
    (hj : ∀ a ∈ A, s a ∈ juliaSet a) (hr : ∀ a ∈ A, ∀ w ∈ juliaSet a, (a, w) ∈ R)
    (hc : JoinedIn A c b) (hz : z ∈ backwardSaturation (quadraticMap c) {s c}) :
    ∃ w ∈ juliaSet b, JoinedIn R (c, z) (b, w) := by
  obtain ⟨n, hn⟩ := mem_backwardSaturation.mp hz
  obtain ⟨p, hp⟩ := hc
  have hsp : Continuous (s ∘ p) := hs.comp_continuous p.continuous hp
  have h₀ : (quadraticMap (p 0))^[n] z = (s ∘ p) 0 := by
    rw [Function.comp_apply, p.source]
    exact hn
  obtain ⟨f, hf, he, hf'⟩ := exists_quadratic_path_lift_iterate p.continuous hsp h₀
  have hmem (t : I) : f t ∈ juliaSet (p t) := by
    rw [← iterate_quadraticMap_mem_juliaSet_iff n, hf']
    exact hj _ (hp t)
  refine ⟨f 1, by simpa using hmem 1, ⟨⟨fun t ↦ (p t, f t), p.continuous.prodMk hf⟩,
    Prod.ext p.source he, Prod.ext p.target rfl⟩, fun t ↦ hr _ (hp t) _ (hmem t)⟩

/-- Over a path connected part of the Mandelbrot set containing
minus two, all preimages of a common fixed point section lie in
one path component. -/
theorem exists_juliaSection_pathComponent (hp : IsPathConnected A) (ha : A ⊆ mandelbrotSet)
    (hb : (-2 : ℂ) ∈ A) (hr : ∀ a ∈ A, ∀ w ∈ juliaSet a, (a, w) ∈ R) :
    ∃ s : ℂ → ℂ, ContinuousOn s A ∧ ∀ a ∈ A, s a ∈ juliaSet a ∧
      quadraticMap a (s a) = s a ∧
      ∀ w ∈ backwardSaturation (quadraticMap a) {s a}, (a, w) ∈ pathComponentIn R (-2, 0) := by
  obtain ⟨s, hs, hj⟩ := exists_continuous_rightFixedPoint
  refine ⟨s, hs.mono ha, fun a h ↦ ⟨(hj a (ha h)).1, (hj a (ha h)).2.1, fun w hw ↦ ?_⟩⟩
  obtain ⟨u, hu, hw'⟩ := exists_joinedIn_lift_juliaSection (hs.mono ha)
    (fun t ht ↦ (hj t (ha ht)).1) hr (hp.joinedIn a h _ hb) hw
  exact (joinedIn_juliaSet_neg_two (hr _ hb) hu).trans hw'.symm

/-- The distinguished path component is dense in each Julia
fibre separately, even a fibre failing local connectedness. -/
theorem juliaSet_subset_closure_pathComponent (hp : IsPathConnected A) (ha : A ⊆ mandelbrotSet)
    (hb : (-2 : ℂ) ∈ A) (hr : ∀ a ∈ A, ∀ w ∈ juliaSet a, (a, w) ∈ R) (hc : c ∈ A) :
    juliaSet c ⊆ closure (Prod.mk c ⁻¹' pathComponentIn R (-2, 0)) := by
  obtain ⟨s, _, hj⟩ := exists_juliaSection_pathComponent hp ha hb hr
  rw [← closure_backwardSaturation_eq_juliaSet (hj c hc).1]
  exact closure_mono fun w hw ↦ (hj c hc).2.2 w hw

/-- Any path connected fibre containing the Julia set and lying
in the relation belongs to the distinguished path component. -/
theorem mem_pathComponent_of_isPathConnected (hp : IsPathConnected A) (ha : A ⊆ mandelbrotSet)
    (hb : (-2 : ℂ) ∈ A) (hr : ∀ a ∈ A, ∀ w ∈ juliaSet a, (a, w) ∈ R) (hc : c ∈ A)
    {F : Set ℂ} (hf : IsPathConnected F) (hs : juliaSet c ⊆ F) (ht : ∀ w ∈ F, (c, w) ∈ R)
    (hz : z ∈ F) : (c, z) ∈ pathComponentIn R (-2, 0) := by
  obtain ⟨s, _, hj⟩ := exists_juliaSection_pathComponent hp ha hb hr
  have hj' : JoinedIn R (-2, 0) (c, s c) :=
    (hj c hc).2.2 _ (mem_backwardSaturation.mpr ⟨0, rfl⟩)
  have hf' := hf.joinedIn _ (hs (hj c hc).1) _ hz
  exact hj'.trans ((hf'.map (f := Prod.mk c)
    (continuous_const.prodMk continuous_id).continuousOn).mono (image_subset_iff.mpr ht))

end TopologyByExample
