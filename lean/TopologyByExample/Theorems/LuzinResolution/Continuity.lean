/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Push
import Mathlib.Tactic.FunProp

/-!
# Continuity of the push homotopy

The correction is bounded but is only continuous at positive times.
At zero the projected motion tends to the identity, and the uniform
estimate gives continuity in the possible free coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

open scoped unitInterval

variable {E : Set ℝ} {S : Set E}

namespace Correction

variable (A : Correction S)

theorem base_cont (a : I × Space E) :
    ContinuousAt (fun b : I × Space E ↦ base (A.push b.1 b.2)) a := by
  have hr : ContinuousAt (fun b : I × Space E ↦
      rise b.1 b.2 * A.val (b.1, b.2)) a := by
    rcases a.1.property.1.eq_or_lt with hs | hs
    · have h : a.1 = 0 := Subtype.ext hs.symm
      rw [ContinuousAt, h, rise_zero, zero_mul]
      refine squeeze_zero_norm (a := fun b ↦ rise b.1 b.2) ?_ ?_
      · intro b
        rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (rise_nonneg _ _)]
        exact mul_le_of_le_one_right (rise_nonneg _ _) (A.bound _)
      simpa [h] using continuous_rise.tendsto a
    exact continuous_rise.continuousAt.mul ((A.cont (a.1, a.2) hs).comp
      (f := fun b : I × Space E ↦ ((b.1 : ℝ), b.2)) (by fun_prop))
  have he : (fun b : I × Space E ↦ base (A.push b.1 b.2)) =
      (fun b ↦ (t b.2, u b.2 + rise b.1 b.2 * A.val (b.1, b.2), v b.2 + rise b.1 b.2)) :=
    funext fun b ↦ Prod.ext (A.t_push _ _) (Prod.ext (A.u_push _ _) (A.v_push _ _))
  rw [he]
  exact (continuous_t.comp continuous_snd).continuousAt.prodMk
    (((continuous_u.comp continuous_snd).continuousAt.add hr).prodMk
      ((continuous_v.comp continuous_snd).continuousAt.add continuous_rise.continuousAt))

/-- For positive times there is no restriction on the point. -/
theorem positive_cont (a : I × Space E) (ha : 0 < (a.1 : ℝ)) :
    ContinuousAt (fun b : I × Space E ↦ A.push b.1 b.2) a :=
  tendsto_of_coordinates (A.base_cont a)
    (fun _ hx ↦ ((A.positive a.1 ha a.2).ne' hx.2).elim)

/-- Each selected coordinate is continuous everywhere, including
at the initial time. -/
theorem selected_cont {x : E} (hx : x ∈ S) :
    Continuous fun b : I × Space E ↦ z x (A.push b.1 b.2) := by
  refine continuous_iff_continuousAt.mpr fun a ↦ ?_
  rcases a.1.property.1.eq_or_lt with hs | hs
  · have h : a.1 = 0 := Subtype.ext hs.symm
    rw [ContinuousAt, h, A.push_zero]
    obtain ⟨ε, he, he'⟩ := A.estimate hx
    have ht : Tendsto (fun b : I × Space E ↦ (b.1 : ℝ)) (𝓝 a) (𝓝 0) := by
      have h' : Continuous fun b : I × Space E ↦ (b.1 : ℝ) := by fun_prop
      have ht' : Tendsto (fun b : I × Space E ↦ (b.1 : ℝ)) (𝓝 a) (𝓝 (a.1 : ℝ)) :=
        h'.tendsto a
      rw [h] at ht'
      exact ht'
    refine ((continuous_z x).comp continuous_snd |>.tendsto a).congr_dist ?_
    refine squeeze_zero' (Eventually.of_forall fun _ ↦ dist_nonneg) ?_
      (show Tendsto (fun b : I × Space E ↦ 2 * (b.1 : ℝ)) (𝓝 a) (𝓝 0) by
        simpa using (tendsto_const_nhds (x := (2 : ℝ))).mul ht)
    filter_upwards [ht.eventually_lt_const he] with b hb
    rw [dist_comm, Real.dist_eq]
    exact he' b.1 b.2 hb
  exact (continuous_z x).continuousAt.comp (A.positive_cont a hs)

/-- The only restriction on the starting point is that every
exceptional fibre containing it has been selected. -/
theorem push_cont (a : I × Space E) (ha : ∀ x, Over a.2 x → x ∈ S) :
    ContinuousAt (fun b : I × Space E ↦ A.push b.1 b.2) a := by
  refine tendsto_of_coordinates (A.base_cont a) ?_
  intro x hx
  refine (A.selected_cont ?_).tendsto a
  apply ha
  rcases a.1.property.1.eq_or_lt with hs | hs
  · have h : a.1 = 0 := Subtype.ext hs.symm
    simpa [h] using hx
  exact ((A.positive a.1 hs a.2).ne' hx.2).elim

/-- A map whose image meets only the selected exceptional fibres
can be pushed continuously off the axis. -/
theorem push_map {M : Type*} [TopologicalSpace M] {f : M → Space E}
    (hf : Continuous f) (hs : sites (range f) ⊆ S) :
    Continuous fun a : I × M ↦ A.push a.1 (f a.2) := by
  refine continuous_iff_continuousAt.mpr fun a ↦ ?_
  have hc : Continuous fun b : I × M ↦ (b.1, f b.2) :=
    continuous_fst.prodMk (hf.comp continuous_snd)
  exact (A.push_cont _ (fun x hx ↦ hs ⟨f a.2, mem_range_self _, hx⟩)).comp
    (f := fun b : I × M ↦ (b.1, f b.2)) hc.continuousAt

end Correction

/-- For countably many selected sites there is a push with all the
properties used later. It starts at the identity and retracts onto a slab
at each positive time. Maps meeting only selected fibres move continuously. -/
theorem push_exists (hS : S.Countable) : ∃ P : I → Space E → Space E,
    (∀ p, P 0 p = p) ∧
    (∀ s : I, 0 < (s : ℝ) → Continuous (P s) ∧ (∀ p, (s : ℝ) ^ 2 ≤ v (P s p)) ∧
      ∀ p, (s : ℝ) ^ 2 ≤ v p → P s p = p) ∧
    (∀ {M : Type*} [TopologicalSpace M] {f : M → Space E}, Continuous f →
      sites (range f) ⊆ S → Continuous fun a : I × M ↦ P a.1 (f a.2)) ∧
    (Continuous fun a : I × Space E ↦ base (P a.1 a.2)) ∧
    ∀ x ∈ S, Continuous fun a : I × Space E ↦ z x (P a.1 a.2) := by
  obtain ⟨A⟩ := correction hS
  refine ⟨A.push, A.push_zero, fun s hs ↦ ⟨?_, A.raised s, A.fixed s⟩, A.push_map,
    continuous_iff_continuousAt.mpr A.base_cont, fun _ hx ↦ A.selected_cont hx⟩
  exact continuous_iff_continuousAt.mpr fun p ↦
    (A.positive_cont (s, p) hs).comp (f := fun q ↦ (s, q)) (by fun_prop)

end TopologyByExample.LuzinResolution
