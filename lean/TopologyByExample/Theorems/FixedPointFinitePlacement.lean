/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointRelocate
public import Mathlib.Topology.Perfect
import TopologyByExample.Theorems.FixedPointJointChart
import TopologyByExample.Theorems.FixedPointDenseChart
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph

/-!
# Placing finitely many points in a perfect set

In a connected manifold of dimension at least two, send finitely many points
into a given nonempty perfect set one at a time. Each next move can keep
the previous destinations fixed. The same argument works within a chart box.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] {P U s : Set X}
local notation "V" => Fin m → ℝ

private theorem fresh_point (hp : Perfect P) (hU : IsOpen U) (hn : (U ∩ P).Nonempty)
    (hs : s.Finite) : ∃ y ∈ U ∩ P, y ∉ s := by
  obtain ⟨x, hx, hx'⟩ := hn
  have ho : IsOpen (U \ (s \ {x})) := hU.sdiff (hs.sdiff.isClosed)
  have hm : x ∈ U \ (s \ {x}) := ⟨hx, fun h ↦ h.2 rfl⟩
  obtain ⟨y, ⟨hy, hy'⟩, hne⟩ := preperfect_iff_nhds.mp hp.preperfect x hx' _
    (ho.mem_nhds hm)
  exact ⟨y, ⟨hy.1, hy'⟩, fun h ↦ hy.2 ⟨h, hne⟩⟩

private theorem finite_placement (hm : 1 < m) (hp : Perfect P)
    (hU : IsOpen U) (hn : (U ∩ P).Nonempty)
    (hc : ∀ x ∈ U, ∀ y ∈ U, ∃ e : (V) → X, IsOpenEmbedding e ∧
      x ∈ range e ∧ y ∈ range e ∧ range e ⊆ U) (hs : s.Finite) :
    ∃ φ : X ≃ₜ X, (∀ z, z ∉ U → φ z = z) ∧ ∀ z ∈ s, z ∈ U → φ z ∈ P := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨.refl X, fun _ _ ↦ rfl, fun _ h ↦ h.elim⟩
  | @insert x s hx hs ih =>
    obtain ⟨φ, ho, hφ⟩ := ih
    by_cases hu : x ∈ U
    · have hv : φ x ∈ U := (image_of_supported φ ho).le (mem_image_of_mem _ hu)
      obtain ⟨y, ⟨hy, hy'⟩, hn'⟩ := fresh_point hp hU hn (hs.image φ)
      obtain ⟨e, he, hx', hy'', hsub⟩ := hc _ hv _ hy
      have him : φ x ∉ φ '' s := fun h ↦ hx (φ.injective.mem_set_image.mp h)
      obtain ⟨ψ, hψ, hfix⟩ := move_in_chart_off_finite hm he (hs.image φ)
        ⟨hx', him⟩ ⟨hy'', hn'⟩
      refine ⟨φ.trans ψ, fun z hz ↦ ?_, ?_⟩
      · exact (congrArg ψ (ho z hz)).trans (hfix z fun h ↦ hz (hsub h.1))
      · rintro z (rfl | hz) h
        · exact show ψ (φ z) ∈ P from hψ.symm ▸ hy'
        · change ψ (φ z) ∈ P
          rw [hfix _ (fun h ↦ h.2 (mem_image_of_mem _ hz))]
          exact hφ z hz h
    · refine ⟨φ, ho, ?_⟩
      rintro z (rfl | hz) h
      · exact (hu h).elim
      · exact hφ z hz h

/-- Send any finite set into a given nonempty perfect set. -/
theorem move_finite_to_perfect [ConnectedSpace X] (hm : 1 < m)
    (hc : ∀ x : X, ∃ e : (V) → X, IsOpenEmbedding e ∧ e 0 = x)
    (hp : Perfect P) (hn : P.Nonempty) (hs : s.Finite) :
    ∃ φ : X ≃ₜ X, MapsTo φ s P := by
  have h (x : X) (_ : x ∈ univ) (y : X) (_ : y ∈ univ) :
      ∃ e : (V) → X, IsOpenEmbedding e ∧ x ∈ range e ∧ y ∈ range e ∧ range e ⊆ univ := by
    obtain ⟨e, he, hx, hy⟩ := joint_chart hm.le hc x y
    exact ⟨e, he, ⟨0, hx⟩, image_subset_range _ _ hy, subset_univ _⟩
  obtain ⟨φ, -, hφ⟩ := finite_placement hm hp isOpen_univ
    (by rwa [univ_inter]) h hs
  exact ⟨φ, fun x hx ↦ hφ x hx (mem_univ _)⟩

/-- The finite placement can be supported inside a chart box meeting the target. -/
theorem move_finite_in_chart_box (hm : 1 < m) {e : V → X} (he : IsOpenEmbedding e)
    (hp : Perfect P) (hn : (e '' ball 0 1 ∩ P).Nonempty) (hs : s.Finite) :
    ∃ φ : X ≃ₜ X, (∀ z, z ∉ e '' ball 0 1 → φ z = z) ∧
      ∀ z ∈ s, z ∈ e '' ball 0 1 → φ z ∈ P := by
  let g : (V) → X := fun x ↦ e (Homeomorph.unitBall x).val
  have hg : IsOpenEmbedding g := he.comp
    (isOpen_ball.isOpenEmbedding_subtypeVal.comp Homeomorph.unitBall.isOpenEmbedding)
  have hr : range g = e '' ball 0 1 := by
    ext y
    constructor
    · rintro ⟨x, rfl⟩
      exact mem_image_of_mem _ (Homeomorph.unitBall x).property
    · rintro ⟨x, hx, rfl⟩
      obtain ⟨z, hz⟩ := Homeomorph.unitBall.surjective ⟨x, hx⟩
      exact ⟨z, congrArg e (congrArg Subtype.val hz)⟩
  exact finite_placement hm hp (he.isOpenMap _ isOpen_ball) hn
    (fun _ hx _ hy ↦ ⟨g, hg, hr.ge hx, hr.ge hy, hr.le⟩) hs

end TopologyByExample.FixedPointIndex
