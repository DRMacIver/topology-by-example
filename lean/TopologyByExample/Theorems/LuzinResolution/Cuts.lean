/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Avoidance
public import TopologyByExample.Theorems.LuzinResolution.Model
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CutPoints
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Tactic.FunProp

/-!
# Deleting countable sets from the resolution

Choose a level missing the deleted set. Every surviving point can
reach it, and inside the level straight segments connect any two points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

open scoped unitInterval

variable {E : Set ℝ} {D : Set (Space E)}

private theorem join_level {b : ℝ} (hb : 0 < b) (hs : b ∉ v '' D)
    {p q : Space E} (hp : v p = b) (hq : v q = b) : JoinedIn Dᶜ p q := by
  have h (s : I) : v (segment s p q) = b := by rw [v_segment, hp, hq, mix_self]
  have hc : Continuous fun s ↦ segment s p q := by
    refine continuous_positive ?_ (fun s ↦ hb.trans_eq (h s).symm)
    change Continuous fun s ↦
      (mix s (t p) (t q), mix s (u p) (u q), mix s (v p) (v q))
    unfold mix
    fun_prop
  refine ⟨⟨⟨_, hc⟩, ?_, ?_⟩, fun s hd ↦ hs ⟨_, hd, h s⟩⟩
  · exact eq_of_base (hb.trans_eq (h 0).symm)
      (Prod.ext (mix_zero _ _) (Prod.ext (mix_zero _ _) (mix_zero _ _)))
  exact eq_of_base (hb.trans_eq (h 1).symm)
    (Prod.ext (mix_one _ _) (Prod.ext (mix_one _ _) (mix_one _ _)))

private theorem level {b : ℝ} (hb : b ∈ Ioo (0 : ℝ) 1) (hs : b ∉ v '' D) :
    ∃ p ∈ Dᶜ, ∃ q ∈ Dᶜ, p ≠ q ∧ v p = b := by
  let p := up E (0, 0, b) ⟨by simp, by simp [hb.1.le], hb.2.le⟩
  let q := up E (1, 0, b) ⟨by simp, by simp [hb.1.le], hb.2.le⟩
  exact ⟨p, fun hd ↦ hs ⟨_, hd, rfl⟩, q, fun hd ↦ hs ⟨_, hd, rfl⟩,
    fun he ↦ zero_ne_one (congrArg t he), rfl⟩

/-- A level avoiding D exists as long as D contains only countably
many positive-height points. -/
private theorem level_outside (hd : (above D).Countable) :
    ∃ b, b ∈ Ioo (0 : ℝ) 1 ∧ b ∉ v '' D := by
  obtain ⟨b, hs, hb⟩ := ((hd.image v).dense_compl ℝ).exists_mem_open
    isOpen_Ioo (nonempty_Ioo.mpr zero_lt_one)
  refine ⟨b, hb, ?_⟩
  rintro ⟨p, hp, he⟩
  exact hs ⟨p, ⟨hb.1.trans_eq he.symm, hp⟩, he⟩

/-- Delete an arbitrary part of the axis, as well as a countable
set elsewhere. The remainder is path connected. -/
theorem pathConnected_compl (hd : (above D).Countable) : IsPathConnected Dᶜ := by
  obtain ⟨b, hb, hs⟩ := level_outside hd
  obtain ⟨p, hp, -, -, -, he⟩ := level hb hs
  refine ⟨p, hp, fun y hy ↦ ?_⟩
  obtain ⟨q, hq, hj⟩ := join_height hd hy hb
  exact (join_level hb.1 hs he hq).trans hj.symm

namespace Model

variable {Y : Type*} [TopologicalSpace Y] (A : Model E Y)

/-- Pulling back the deleted set to a model only adds missing axis points. -/
private theorem removed {S : Set Y} (hs : S.Countable) :
    (above (A.map '' Sᶜ)ᶜ).Countable := by
  refine (hs.image A.map).mono ?_
  rintro p ⟨hp, hn⟩
  obtain ⟨q, rfl⟩ := A.covers p hp
  exact ⟨q, by_contra fun h ↦ hn (mem_image_of_mem _ h), rfl⟩

include A

/-- All intermediate spaces retain path connectedness after any
countable deletion. -/
theorem survives {S : Set Y} (hs : S.Countable) : IsPathConnected Sᶜ := by
  rw [A.embed.isInducing.isPathConnected_iff]
  simpa only [compl_compl] using pathConnected_compl (A.removed hs)

/-- In particular no point cuts the space. -/
theorem no_cut : ¬HasCutPoint Y := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  exact hp (A.survives (countable_singleton p)).isConnected.isPreconnected

/-- The surviving subspace always has two distinct points. -/
theorem no_dispersion : ¬HasCountableDispersionSet Y := by
  intro h
  obtain ⟨S, hs, hn⟩ := h.exists_set
  obtain ⟨b, hb, hm⟩ := level_outside (A.removed hs)
  obtain ⟨p, hp, q, hq, he, -⟩ := level hb hm
  rw [compl_compl] at hp hq
  obtain ⟨x, hx, rfl⟩ := hp
  obtain ⟨y, hy, rfl⟩ := hq
  exact he (congrArg A.map (hn _ Subset.rfl (A.survives hs).isConnected.isPreconnected hx hy))

end Model

end TopologyByExample.LuzinResolution
