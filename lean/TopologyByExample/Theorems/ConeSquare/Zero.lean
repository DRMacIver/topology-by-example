/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Collapse
public import TopologyByExample.Theorems.ConeSquare.Taper
import TopologyByExample.Theorems.ConeSquare.Shrink

/-!
# Collapsing a cube over a Z-point

A cube of variable size over a Hilbert cube factor remains a Hilbert
cube when the height vanishes precisely at a single Z-point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.ConeSquare

open Unknot

attribute [local instance] cubeMetric

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- For compact metric spaces a Z-set can equivalently be avoided by
arbitrarily small changes of the identity in a compatible metric. -/
theorem z_iff_uniform {A : Set X} (ha : IsClosed A) :
    IsZSet A ↔ ∀ ε > 0, ∃ f : X → X, Continuous f ∧
      (∀ x, f x ∉ A) ∧ ∀ x, dist x (f x) < ε := by
  constructor
  · intro h ε hε
    let 𝒰 := range (fun x : X ↦ ball x (ε / 2))
    have ho : ∀ U ∈ 𝒰, IsOpen U := by
      rintro _ ⟨x, rfl⟩
      exact isOpen_ball
    have hu : ⋃₀ 𝒰 = univ := eq_univ_of_forall fun x ↦
      mem_sUnion.mpr ⟨_, ⟨x, rfl⟩, mem_ball_self (half_pos hε)⟩
    obtain ⟨f, hf, hm, hc⟩ := h.2 𝒰 ho hu
    refine ⟨f, hf, hm, fun x ↦ ?_⟩
    obtain ⟨_, ⟨y, rfl⟩, hx, hy⟩ := hc x
    exact (dist_triangle _ y _).trans_lt ((add_lt_add (mem_ball.mp hx)
      ((dist_comm _ _).trans_lt (mem_ball.mp hy))).trans_eq (add_halves ε))
  · intro h
    refine ⟨ha, fun 𝒰 ho hu ↦ ?_⟩
    let U := ⋃ V ∈ 𝒰, V ×ˢ V
    have hU : IsOpen U := isOpen_biUnion fun V hV ↦ (ho _ hV).prod (ho _ hV)
    have hd (x : X) : (x, x) ∈ U := by
      obtain ⟨V, hV, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ 𝒰 by rw [hu]; exact mem_univ _)
      exact mem_iUnion₂.mpr ⟨V, hV, hx, hx⟩
    obtain ⟨δ, hδ, hm⟩ := diagonal_radius hU hd
    obtain ⟨f, hf, he, hc⟩ := h δ hδ
    refine ⟨f, hf, he, fun x ↦ ?_⟩
    obtain ⟨V, hV, hx, hx'⟩ := mem_iUnion₂.mp (hm _ _ (hc x))
    exact ⟨V, hV, hx, hx'⟩

/-- The whole product fibre over a Z-point is a Z-set. -/
theorem z_fibre {v : X} (hv : IsZSet ({v} : Set X)) :
    IsZSet (range (fun q : Q ↦ (v, q))) := by
  have hc : Continuous (fun q : Q ↦ (v, q)) := continuous_const.prodMk continuous_id
  refine (z_iff_uniform (isCompact_range hc).isClosed).mpr fun ε hε ↦ ?_
  obtain ⟨f, hf, he, hm⟩ := (z_iff_uniform isClosed_singleton).mp hv ε hε
  refine ⟨Prod.map f id, hf.prodMap continuous_id, fun x ↦ ?_, fun x ↦ ?_⟩
  · rintro ⟨q, hq⟩
    have h : v = f x.1 := congrArg Prod.fst hq
    exact he x.1 h.symm
  · rw [Prod.dist_eq, max_lt_iff]
    exact ⟨hm _, (dist_self _).trans_lt hε⟩

/-- If the zero-height fibre is over a single Z-point, collapsing it
in the product with a Hilbert cube gives another Hilbert cube. -/
theorem Taper.isCube {h : X → I} (hh : Continuous h) (hX : IsFactor X)
    {v : X} (he : ∀ x, h x = 0 ↔ x = v) (hz : IsZSet ({v} : Set X)) :
    IsCube (Taper h) := by
  have : CompactSpace (Taper h) := compact hh
  let i := fun q : Q ↦ (v, q)
  have hi : Injective i := fun _ _ h' ↦ congrArg Prod.snd h'
  have hmem (z : X × Q) : z ∈ range i ↔ z.1 = v := by
    constructor
    · rintro ⟨q, rfl⟩
      rfl
    · exact fun hx ↦ ⟨z.2, Prod.ext hx.symm rfl⟩
  refine IsCube.collapse (f := i) hX (continuous_const.prodMk continuous_id) hi (z_fibre hz)
    (continuous_project hh) (project_surjective h) fun z w ↦ ?_
  rw [project_eq, hmem, hmem, he]
  constructor
  · rintro ⟨hx, hy | hy⟩
    · exact .inr ⟨hy, hx.symm.trans hy⟩
    · exact .inl (Prod.ext hx hy)
  · rintro (rfl | ⟨hx, hy⟩)
    · exact ⟨rfl, .inr rfl⟩
    · exact ⟨hx.trans hy.symm, .inl hx⟩

end TopologyByExample.ConeSquare
