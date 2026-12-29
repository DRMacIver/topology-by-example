/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Affine
public import TopologyByExample.Theorems.FixedPointCancellation.Side
import TopologyByExample.Theorems.FiniteTracks.Stationary
import TopologyByExample.Theorems.FixedPointAlexander
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Linear changes relative to all fixed points

A regular path changes one affine germ by a compactly supported
precomposition in the chart. Lift its Alexander isotopy, straighten
the tracks of all marks together, then compose with the original
isotopy. No restriction on the image of the whole chart is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

variable {X : Type} [MetricSpace X] {e : D 1 → X} {S : Set (D 1)}
  {J : Isotopy X} {A B : D 1 →ₗ[ℝ] D 1} {x : D 1}

/-- All marked points remain stationary, including at intermediate times. -/
def Relative (J : Isotopy X) (e : D 1 → X) (S : Set (D 1)) : Prop :=
  ∀ t z, z ∈ S → J.map t (e z) = e z

/-- Extend a compactly supported change of coordinates fixing the marks
to the end of an isotopy relative to the same marks. -/
theorem lift_relative (he : IsOpenEmbedding e) (hs : S.Finite) {g : D 1 ≃ₜ D 1}
    (h : Inside g univ) (hf : ∀ z ∈ S, g z = z) :
    ∃ F : Isotopy X, Relative F e S ∧ (∀ z, F.map 1 (e z) = e (g z)) ∧
      ∀ x ∉ range e, F.map 1 x = x := by
  obtain ⟨K, -, hk, hg⟩ := h
  obtain ⟨r, hr, hs'⟩ := hk.isBounded.subset_ball_lt 0 0
  obtain ⟨G, hG, hG'⟩ := Isotopy.alexander hr (φ := g)
    (fun z hz ↦ hg z (fun h ↦ hz (hs' h)))
  have hm : G ∈ Isotopy.supportedIn (closedBall 0 r) :=
    fun t z hz ↦ hG t z (fun h ↦ hz (ball_subset_closedBall h))
  obtain ⟨F, hF, heq⟩ := extend_compact_isotopy he (isCompact_closedBall _ _) hm
  have hf' : ∀ x ∈ e '' S, F.map 1 x = x := by
    rintro _ ⟨z, hz, rfl⟩
    rw [heq, hG', hf z hz]
  let W : D 1 ≃L[ℝ] Sweep.V 3 :=
    ContinuousLinearEquiv.ofFinrankEq (by simp [D, Sweep.V, Module.finrank_prod])
  have hc : ∀ x ∈ e '' S, ∃ b : Sweep.V 3 → X, IsOpenEmbedding b ∧
      ∀ t, F.map t x ∈ range b := by
    rintro _ ⟨z, -, rfl⟩
    refine ⟨e ∘ W.symm, he.comp W.symm.toHomeomorph.isOpenEmbedding,
      fun t ↦ ⟨W (G.map t z), ?_⟩⟩
    rw [comp_apply, W.symm_apply_apply, heq]
  obtain ⟨L, hL, hl⟩ := F.stationary_finite (hs.image e) hf' hc
  refine ⟨L, fun t z hz ↦ hl t _ (mem_image_of_mem _ hz), ?_, ?_⟩
  · intro z
    rw [hL, heq, hG']
  intro y hy
  rw [hL]
  exact hF 1 y (fun ⟨z, _, hz⟩ ↦ hy ⟨z, hz⟩)

/-- Change one affine germ while retaining stationarity at all marks
and the original germs at the other marks. -/
theorem change_relative (hr : Connects A B) (a : FiniteAffine (J.map 1) e S)
    (h : Relative J e S) (hg : Germ (J.map 1) e x A) :
    ∃ J' : Isotopy X, FiniteAffine (J'.map 1) e S ∧ Relative J' e S ∧
      Germ (J'.map 1) e x B ∧
      ∀ z ∈ S, z ≠ x → ∀ᶠ y in 𝓝 z, J'.map 1 (e y) = J.map 1 (e y) := by
  obtain ⟨K, hK, hfix, he⟩ := hr.installs.local_change a hg isOpen_univ (mem_univ _)
  have hf (z) (hz : z ∈ S) : K z = z :=
    a.chart.injective ((J.map 1).injective (((hfix z).mpr (h 1 z hz)).trans (h 1 z hz).symm))
  obtain ⟨F, hf', hF, hF'⟩ := lift_relative a.chart a.finite hK.global hf
  let J' := F.trans J
  have hj (z) : J'.map 1 (e z) = J.map 1 (e (K z)) := congrArg (J.map 1) (hF z)
  have hg' : Germ (J'.map 1) e x B := by
    filter_upwards [he] with z hz
    exact (hj z).trans hz
  have hold (z) (hz : z ∈ S) (hn : z ≠ x) :
      ∀ᶠ y in 𝓝 z, J'.map 1 (e y) = J.map 1 (e y) := by
    have hz' : z ∉ univ \ (S \ {x}) := fun h ↦ h.2 ⟨hz, hn⟩
    filter_upwards [hK.germ hz'] with y hy
    rw [hj, hy]
  refine ⟨J', ⟨a.chart, a.finite, fun y ↦ ?_, fun z hz ↦ ?_⟩,
    fun t z hz ↦ (congrArg (J.map t) (hf' t z hz)).trans (h t z hz), hg', hold⟩
  · rw [← a.fixed]
    by_cases hy : y ∈ range e
    · obtain ⟨z, rfl⟩ := hy
      rw [hj, hfix]
    change J.map 1 (F.map 1 y) = y ↔ _
    rw [hF' y hy]
  by_cases hn : z = x
  · subst z
    exact ⟨B, hg'⟩
  obtain ⟨L, hL⟩ := a.affine z hz
  exact ⟨L, hL.congr (hold z hz hn)⟩

assert_standard_axioms change_relative

end TopologyByExample.FixedPointIndex.Cancellation.Three
