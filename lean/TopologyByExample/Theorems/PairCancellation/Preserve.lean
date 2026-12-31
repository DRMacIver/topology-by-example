/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Tent
public import TopologyByExample.Theorems.PairCancellation.Preparation.Separate
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Combining the changes of coordinates in a pair removal

Both precomposition and postcomposition are convenient for moving a
graph. Forward invariance of the open set allows them to be recorded
as one postcomposition, preserving the local maps at all fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

open Crossing

variable {X : Type} [MetricSpace X] {e : Space → X} {f : X ≃ₜ X}
  {O : Set X} {P Q : Isotopy X}

theorem Preserves.trans (hp : Preserves f P O)
    (hq : Preserves (f.trans (P.map 1)) Q O) :
    Preserves f (P.trans Q) O := by
  refine ⟨Isotopy.trans_mem_supportedIn hp.support hq.support,
    fun x ↦ (hq.fixed x).trans (hp.fixed x), fun x hx ↦ ?_⟩
  filter_upwards [hp.last x hx, hq.last x ((hp.fixed x).mpr hx)] with y hy hy'
  exact (congrArg (Q.map 1) hy).trans hy'

theorem Preserves.of_post {U : Set X} (h : Supported Q U) (hu : U ⊆ O)
    (hf : ∀ x ∈ U, f x ≠ x) (heq : ∀ x, Q.map 1 (f x) = x ↔ f x = x) :
    Preserves f Q O := by
  obtain ⟨K, hk, hs, hj⟩ := h
  refine ⟨fun t z hz ↦ hj t z fun h ↦ hz (hu (hs h)), heq, fun z hz ↦ ?_⟩
  have hn : z ∈ Kᶜ := fun h ↦ hf z (hs h) hz
  filter_upwards [hk.isClosed.isOpen_compl.mem_nhds hn] with x hx
  exact hj 1 x hx

theorem conjugate_trans_apply (P Q : Isotopy X) (f : X ≃ₜ X) (x : X) :
    ((P.conjugate f).trans Q).map 1 (f x) = Q.map 1 (f (P.map 1 x)) := by
  change Q.map 1 (f (P.map 1 (f.symm (f x)))) = _
  rw [f.symm_apply_apply]

/-- Record supported precomposition and postcomposition by a single
isotopy, provided neither support contains fixed points. -/
theorem Preserves.pair {U : Set X} (hp : Supported P U) (hq : Supported Q U)
    (hu : U ⊆ O) (hO : MapsTo f O O) (hf : ∀ x ∈ U, f x ≠ x)
    (heq : ∀ x, Q.map 1 (f (P.map 1 x)) = x ↔ f x = x) :
    Preserves f ((P.conjugate f).trans Q) O := by
  have hc : Supported (P.conjugate f) (f '' U) := by
    obtain ⟨K, hk, hs, hj⟩ := hp
    refine ⟨f '' K, hk.image f.continuous, image_mono hs, fun t x hx ↦ ?_⟩
    change f (P.map t (f.symm x)) = x
    rw [hj _ _ fun h ↦ hx ⟨_, h, f.apply_symm_apply x⟩, f.apply_symm_apply]
  refine of_post ((hc.mono (subset_union_left (t := U))).trans
    (hq.mono subset_union_right)) (union_subset ((hO.mono_left hu).image_subset) hu) ?_
      fun x ↦ (iff_of_eq (congrArg (· = x) (conjugate_trans_apply P Q f x))).trans (heq x)
  rintro _ (⟨x, hx, rfl⟩ | h)
  · exact fun h' ↦ hf x hx (f.injective h')
  exact hf _ h

theorem Preserves.follow {g : X ≃ₜ X} {K : Isotopy X} (hp : Preserves f P O)
    (hg : ∀ x, P.map 1 (f x) = g x)
    (hk : Preserves g K O) (ha : Advances (K.map 1 ∘ g) e) :
    ∃ J, Preserves f J O ∧ Advances (J.map 1 ∘ f) e := by
  have heq : f.trans (P.map 1) = g := Homeomorph.ext hg
  refine ⟨P.trans K, hp.trans (heq.symm ▸ hk), ?_⟩
  intro s hs
  change ∃ u ∈ _, K.map 1 (P.map 1 (f _)) = _ ∧ _
  rw [hg]
  exact ha s hs

end TopologyByExample.FixedPointIndex.Cancellation.Three
