/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferMotion
public import Mathlib.Analysis.Convex.Contractible

/-!
# Contraction of the Prüfer surfaces

The two-factor motion gives a homotopy from the identity to a map
into the upper half-plane. That open subspace is contractible.
This is the contractibility result recalled by Baillif in Section 5
of *Non-metrizable manifolds and contractibility*.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Pruefer

open Set Topology TopologicalSpace

variable {A : Set ℝ}

private theorem continuous_patch_motion (a : A) :
    Continuous ((fun p : unitInterval × Space A ↦ motion p.1 p.2) ∘
      Prod.map id (patch a)) := by
  simp only [Function.comp_def, Prod.map_fst, Prod.map_snd, id_eq, motion_patch]
  apply (isOpenEmbedding_patch a).continuous.comp
  unfold factor elevation gap
  fun_prop

private theorem continuous_sky_motion (A : Set ℝ) :
    Continuous ((fun p : unitInterval × Space A ↦ motion p.1 p.2) ∘
      Prod.map id (sky A)) := by
  simp only [Function.comp_def, Prod.map_fst, Prod.map_snd, id_eq, motion_sky]
  apply (isOpenEmbedding_sky A).continuous.comp
  unfold factor elevation gap
  fun_prop

/-- Changing slope and height by the two factors is continuous in both variables. -/
theorem continuous_motion (A : Set ℝ) :
    Continuous (fun p : unitInterval × Space A ↦ motion p.1 p.2) := by
  apply continuous_iff_continuousAt.mpr
  rintro ⟨t, p⟩
  rcases cases_space p with ⟨x, rfl⟩ | ⟨a, s, rfl⟩
  · have h : IsOpenEmbedding (Prod.map (@id unitInterval) (sky A)) :=
      .prodMap .id (isOpenEmbedding_sky A)
    exact h.continuousAt_iff.mp ((continuous_sky_motion A).continuousAt (x := (t, x)))
  rw [← patch_zero a s]
  have h : IsOpenEmbedding (Prod.map (@id unitInterval) (patch a)) :=
    .prodMap .id (isOpenEmbedding_patch a)
  exact h.continuousAt_iff.mp
    ((continuous_patch_motion a).continuousAt (x := (t, s, ⟨0, le_rfl⟩)))

/-- Every partially Prüferised half-plane is contractible. -/
theorem contractible (A : Set ℝ) : ContractibleSpace (Space A) := by
  have : ContractibleSpace (Ioi (0 : ℝ)) :=
    (convex_Ioi _).contractibleSpace ⟨1, zero_lt_one⟩
  choose f hf using motion_one (A := A)
  have hc : Continuous f := by
    apply (isOpenEmbedding_sky A).isEmbedding.continuous_iff.mpr
    have he : sky A ∘ f = motion 1 := funext hf
    rw [he]
    exact (continuous_motion A).comp (continuous_const.prodMk continuous_id)
  let u : C(Space A, Upper) := ⟨f, hc⟩
  let v : C(Upper, Space A) := ⟨sky A, (isOpenEmbedding_sky A).continuous⟩
  have hh : (ContinuousMap.id (Space A)).Homotopic (v.comp u) :=
    ⟨⟨⟨_, continuous_motion A⟩, motion_zero, fun p ↦ (hf p).symm⟩⟩
  obtain ⟨q, hq⟩ := ((id_nullhomotopic Upper).comp_left u).comp_right v
  exact (contractible_iff_id_nullhomotopic _).mpr ⟨q, hh.trans hq⟩

end TopologyByExample.Pruefer
