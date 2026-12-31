/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Prefix
public import TopologyByExample.Theorems.FixedPointCubical.Sphere
public import TopologyByExample.Theorems.FixedPointCubical.Down
import Mathlib.Topology.Connected.Clopen
import Mathlib.Tactic.Linarith

/-!
# Shortening an entire straight segment of a wall

Nearby parameters of a ray can be related in either order by slides.
Apply connectedness on the half-open interval, leaving the initial
point completely outside the support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Sweep
open scoped Topology

theorem Apex.at_point {S : Set Pt} {x : Pt} (hs : Sphere id S) (hx : x ∈ S) :
    ∃ A : Apex, Model id S x A.mask.wall := by
  obtain ⟨f, p, hi, he⟩ := hs.without id_sheet x hx
  have h : Model id S x f.wall := he ▸ hs.orthogonal.model x
  exact ⟨⟨f, p, hi, h.here.mp hx⟩, h⟩

namespace Slide

variable {S O U V : Set Pt} {w c : Pt} {p : ℝ → Pt} {a b d : ℝ}

theorem Prefix.between (hs : Sphere id S) (ho : IsOpen O)
    (hp : Continuous p) (hinj : Function.Injective p) (hw : ∀ t s, p t + s • w = p (t + s))
    (ht : ∀ t ∈ Ioc (0 : ℝ) 1, p t ∈ O ∩ S)
    (ha : a ∈ Ioc (0 : ℝ) 1) (hb : b ∈ Ioc (0 : ℝ) 1) : Prefix O S p a b := by
  refine isPreconnected_Ioc.induction₂' (Prefix O S p) ?_
    (fun _ _ _ _ _ _ ↦ Prefix.trans) ha hb
  intro t ht'
  obtain ⟨A, hA⟩ := Apex.at_point hs (ht _ ht').2
  obtain ⟨U, hUs, hUo, hUm⟩ := _root_.mem_nhds_iff.mp
    (inter_mem (ho.mem_nhds (ht _ ht').1) hA)
  obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp (hUo.preimage hp) t hUm
  let d := min (r / 4) (t / 4)
  have hd : 0 < d := lt_min (by linarith) (by linarith [ht'.1])
  have hd₀ : d ≤ r / 4 := min_le_left _ _
  have hd₁ : d ≤ t / 4 := min_le_right _ _
  have step (u v : ℝ) (hu : u ≤ 1)
      (hu' : u < t + d) (hv' : t - d < v) (huv : u - v < d) :
      Prefix O S p u v := by
    rcases le_total u v with h | h
    · exact .of_le h
    apply Prefix.shorten A (c := p t) hp hinj hw hUo (fun x hx ↦ (hUs hx).1)
      (fun x hx ↦ (hUs hx).2) hd h (by linarith) huv
    intro z hz
    refine ⟨hsub (show z ∈ ball t r from ?_), (ht z ⟨?_, hz.2.trans hu⟩).2⟩
    · rw [mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith [hz.1, hz.2]
    · linarith [hz.1]
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (ball_mem_nhds t hd)]
    with u hu hu'
  rw [mem_ball, Real.dist_eq, abs_lt] at hu'
  constructor
  · exact step t u ht'.2 (by linarith) (by linarith [hu'.1]) (by linarith [hu'.1])
  · exact step u t hu.2 (by linarith [hu'.2]) (by linarith) hu'.2

/-- Slide a nondegenerate segment of the wall into a neighbourhood of its start. -/
theorem compress {x y : Pt} (hs : Sphere id S) (ho : IsOpen O) (hne : x ≠ y)
    (ht : segment ℝ x y ⊆ S) (hu : segment ℝ x y \ {x} ⊆ O) (hv : V ∈ 𝓝 x) :
    ∃ g : Pt ≃ₜ Pt, Slide O S g ∧ MapsTo g (segment ℝ x y) V := by
  let p (t : ℝ) := x + t • (y - x)
  have hp : Continuous p := by unfold p; fun_prop
  have h₀ : p 0 = x := by simp [p]
  have hi : Function.Injective p := by
    intro u v h
    exact smul_left_injective ℝ (sub_ne_zero.mpr hne.symm) (add_left_cancel h)
  have hw (t s : ℝ) : p t + s • (y - x) = p (t + s) := by simp [p, add_smul, add_assoc]
  rw [segment_eq_image'] at ht hu ⊢
  have hh (t) (h : t ∈ Ioc (0 : ℝ) 1) : p t ∈ O ∩ S := by
    have he : p t ∈ p '' Icc 0 1 := ⟨_, ⟨h.1.le, h.2⟩, rfl⟩
    exact ⟨hu ⟨he, fun e ↦ h.1.ne (hi (h₀.trans e.symm))⟩, ht he⟩
  obtain ⟨r, hr, hr'⟩ := Metric.nhds_basis_closedBall.mem_iff.mp
    (show p ⁻¹' V ∈ 𝓝 (0 : ℝ) from
      hp.continuousAt (show V ∈ 𝓝 (p 0) by rwa [h₀]))
  have h₁ : (1 : ℝ) ∈ Ioc 0 1 := ⟨zero_lt_one, le_rfl⟩
  obtain ⟨g, hg, hm⟩ := Prefix.between hs ho hp hi hw hh h₁
    (show min r 1 ∈ Ioc (0 : ℝ) 1 from ⟨lt_min hr zero_lt_one, min_le_right _ _⟩)
  refine ⟨g, hg, fun z hz ↦ ?_⟩
  obtain ⟨t, ⟨ht, ht'⟩, e⟩ := hm hz
  rw [← e]
  exact hr' (show t ∈ closedBall (0 : ℝ) r by
    rw [mem_closedBall, Real.dist_eq, sub_zero, abs_of_nonneg ht]
    exact ht'.trans (min_le_left _ _))

end Slide

end TopologyByExample.FixedPointIndex.Cubical
