/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedPathLight
public import TopologyByExample.Spaces.TwistedDisk
public import Mathlib.Topology.Compactification.OnePoint.Sphere
import Mathlib.Topology.Connected.LocallyPathConnected
import TopologyByExample.Theorems.SparseTwin007

/-!
# Path components above a sphere

The twisted disk under CH gives point and circle fibres, each a path component.
Under open colouring, every nonconstant continuous map from a locally connected
perfectly normal continuum to a metrizable space with point, circle or empty fibres
admits a path in the domain whose endpoints have different images.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Crossing

/-- A vertical line cuts the unit circle in at most a conjugate pair. -/
theorem circle_re_fibre_subset (z : Circle) :
    {w : Circle | (w : ℂ).re = (z : ℂ).re} ⊆ {z, z⁻¹} := by
  intro w hw
  change (w : ℂ).re = (z : ℂ).re at hw
  have hs : (w : ℂ).im ^ 2 = (z : ℂ).im ^ 2 := by
    have h : ‖(w : ℂ)‖ ^ 2 = ‖(z : ℂ)‖ ^ 2 := by rw [Circle.norm_coe, Circle.norm_coe]
    rw [Complex.sq_norm, Complex.sq_norm, Complex.normSq_apply, Complex.normSq_apply, hw] at h
    simpa only [sq] using add_left_cancel h
  rcases sq_eq_sq_iff_eq_or_eq_neg.mp hs with he | he
  · exact Or.inl (Subtype.ext (Complex.ext hw he))
  · right
    apply Subtype.ext
    rw [Circle.coe_inv_eq_conj]
    exact Complex.ext hw he

/-- Every level of the real coordinate on the circle is countable. -/
theorem circle_re_level_countable (r : ℝ) : {z : Circle | (z : ℂ).re = r}.Countable := by
  by_cases hr : ∃ z : Circle, (z : ℂ).re = r
  · obtain ⟨z, rfl⟩ := hr
    exact ((countable_singleton z⁻¹).insert z).mono (circle_re_fibre_subset z)
  · exact countable_empty.mono (fun x hx ↦ (hr ⟨x, hx⟩).elim)

/-- The points with rational real part form a countable subset of the circle
meeting every nondegenerate connected subset. -/
theorem circle_rational_marks :
    let D := {z : Circle | (z : ℂ).re ∈ range (fun q : ℚ ↦ (q : ℝ))}
    D.Countable ∧ ∀ K : Set Circle, IsPreconnected K → K.Nontrivial → (D ∩ K).Nonempty :=
  countable_meeting_of_light (g := fun z : Circle ↦ (z : ℂ).re)
    (Complex.continuous_re.comp continuous_subtypeVal)
    (fun r ↦ (circle_re_level_countable r).isTotallyDisconnected)
    (countable_range _) Rat.denseRange_cast fun r _ ↦ circle_re_level_countable r

/-- A point or a circle admits a continuous countable-to-one map to the line. -/
theorem exists_countable_height_of_circle {Z : Type*} [TopologicalSpace Z]
    (h : Subsingleton Z ∨ Nonempty (Z ≃ₜ Circle)) :
    ∃ g : Z → ℝ, Continuous g ∧ ∀ r, (g ⁻¹' {r}).Countable := by
  rcases h with h | h
  · exact ⟨fun _ ↦ 0, continuous_const, fun _ ↦ to_countable _⟩
  let e := Classical.choice h
  refine ⟨fun z ↦ (e z : ℂ).re, Complex.continuous_re.comp
    (continuous_subtypeVal.comp e.continuous), fun r ↦ ?_⟩
  exact (circle_re_level_countable r).preimage e.injective

variable {X : Type} [TopologicalSpace X] {Y : Type*} {p : X → Y}

/-- A map separating path components into at least two classes obstructs
metrizability of a locally connected compact connected space. -/
theorem obstructions_of_constant_paths [ConnectedSpace X] [LocallyConnectedSpace X]
    [CompactSpace X] [Nontrivial Y] (sp : Function.Surjective p)
    (he : ∀ x z, Joined x z → p x = p z) :
    ¬PathConnectedSpace X ∧ ¬LocallyPathConnectedSpace X ∧ ¬MetrizableSpace X := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  obtain ⟨x, rfl⟩ := sp a
  obtain ⟨z, rfl⟩ := sp b
  have hn : ¬ PathConnectedSpace X := fun h ↦ hab (he x z (h.joined x z))
  have hl : ¬ LocallyPathConnectedSpace X :=
    fun _ ↦ hn PathConnectedSpace.of_locallyPathConnectedSpace
  refine ⟨hn, hl, fun _ ↦ ?_⟩
  let := metrizableSpaceMetric X
  exact hl locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected

/-- Fibres which are points, circles or empty are Suslinian. -/
theorem HasSuslinianFibres.of_point_or_circle [T35Space X]
    (h : ∀ y, Subsingleton ↥(p ⁻¹' {y}) ∨ Nonempty (↥(p ⁻¹' {y}) ≃ₜ Circle)) :
    HasSuslinianFibres p := by
  apply HasSuslinianFibres.of_countable_transversals
  intro y
  obtain ⟨g, hg, hc⟩ := exists_countable_height_of_circle (h y)
  exact HasCountableTransversal.of_light hg (fun r ↦ (hc r).isTotallyDisconnected)
    (dense_univ.mono fun r _ ↦ hc r)

variable [CompactSpace X] [T2Space X] [PerfectlyNormalSpace X] [LocallyConnectedSpace X]
  [TopologicalSpace Y] [MetrizableSpace Y]

/-- Under open colouring, point or circle fibres suffice for local path connectedness. -/
theorem locallyPathConnectedSpace_of_point_or_circle (oca : SetTheory.OCA) (hp : Continuous p)
    (h : ∀ y, Subsingleton ↥(p ⁻¹' {y}) ∨ Nonempty (↥(p ⁻¹' {y}) ≃ₜ Circle)) :
    LocallyPathConnectedSpace X :=
  locallyPathConnectedSpace_of_countable_heights oca hp fun y ↦
    exists_countable_height_of_circle (h y)

/-- Under open colouring, a map with point or circle fibres identifying the ends of
every path on a connected domain in this class must be constant. -/
theorem constant_of_point_or_circle [ConnectedSpace X] (oca : SetTheory.OCA) (hp : Continuous p)
    (h : ∀ y, Subsingleton ↥(p ⁻¹' {y}) ∨ Nonempty (↥(p ⁻¹' {y}) ≃ₜ Circle))
    (he : ∀ x z, Joined x z → p x = p z) : ∀ x z, p x = p z := by
  let : LocallyPathConnectedSpace X := locallyPathConnectedSpace_of_point_or_circle oca hp h
  let : PathConnectedSpace X := .of_locallyPathConnectedSpace
  exact fun x z ↦ he x z (PathConnectedSpace.joined x z)

end TopologyByExample.Crossing

namespace TopologyByExample.TwistedDisk

/-- The sphere model for the quotient of the disk by its boundary. -/
noncomputable def sphereHomeomorph :
    OnePoint ℂ ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 :=
  onePointEquivSphereOfFinrankEq (by rw [Complex.finrank_real_complex, Fintype.card_fin])

/-- A continuous surjection onto the sphere with point or circle fibres cannot
identify the endpoints of every path under open colouring. -/
theorem not_sphere_of_oca (oca : SetTheory.OCA) {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [PerfectlyNormalSpace X] [ConnectedSpace X]
    [LocallyConnectedSpace X] {p : X → OnePoint ℂ} (hp : Continuous p)
    (sp : Function.Surjective p)
    (h : ∀ d, Subsingleton ↥(p ⁻¹' {d}) ∨ Nonempty (↥(p ⁻¹' {d}) ≃ₜ Circle)) :
    ¬ (∀ x z, Joined x z → p x = p z) := by
  let : MetrizableSpace (OnePoint ℂ) := sphereHomeomorph.isEmbedding.metrizableSpace
  intro he
  obtain ⟨x, hx⟩ := sp ↑(0 : ℂ)
  obtain ⟨z, hz⟩ := sp OnePoint.infty
  exact OnePoint.coe_ne_infty _ (hx.symm.trans
    ((Crossing.constant_of_point_or_circle oca hp h he x z).trans hz))

/-- A projection from a locally connected perfectly normal continuum onto the sphere,
with its path components as fibres, each a point or a circle and both kinds present. -/
@[expose] def SphereResolution : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (p : X → OnePoint ℂ),
    CompactSpace X ∧ T2Space X ∧ PerfectlyNormalSpace X ∧ ConnectedSpace X ∧
    LocallyConnectedSpace X ∧ Continuous p ∧ Function.Surjective p ∧
    (∀ x z, Joined x z ↔ p x = p z) ∧
    (∀ d, Subsingleton ↥(p ⁻¹' {d}) ∨ Nonempty (↥(p ⁻¹' {d}) ≃ₜ Circle)) ∧
    (∃ d, Subsingleton ↥(p ⁻¹' {d})) ∧ (∃ d, Nonempty (↥(p ⁻¹' {d}) ≃ₜ Circle))

/-- CH gives the prescribed sphere projection and open colouring excludes it. -/
theorem sphere_alternatives :
    (Cardinal.continuum.{0} = Cardinal.aleph 1 → SphereResolution) ∧
      (SetTheory.OCA → ¬SphereResolution) := by
  refine ⟨exists_over_sphere, ?_⟩
  rintro oca ⟨X, t, p, hc, ht, hn, hx, hl, hp, sp, he, h, -⟩
  exact not_sphere_of_oca oca hp sp h fun x z ↦ (he x z).mp

end TopologyByExample.TwistedDisk
