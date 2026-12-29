/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Finite
public import TopologyByExample.Theorems.FixedPointCancellation.Coordinates
public import TopologyByExample.Theorems.FixedPointSupportedSpace
import Mathlib.Tactic.Abel
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Reading local affine germs in a common chart

The fixed points in a region and their germs are determined by the
part of the graph over the region which also lands there. This allows
disjoint modifications to be combined without changing the conclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
open Cancellation

variable {m : ℕ} {X : Type} [MetricSpace X] {e : E m → X} {U : Set X}
  {h : X ≃ₜ X}

/-- Finite fixed set in a region, with affine germs read in given coordinates. -/
def Regular (h : X ≃ₜ X) (e : E m → X) (U : Set X) : Prop :=
  {x ∈ U | h x = x}.Finite ∧
  ∀ x ∈ U, h x = x → ∃ z, e z = x ∧ ∃ A, Germ h e z A

theorem regular_of_model (he : IsOpenEmbedding e) {R : ℝ} {H : E m ≃ₜ E m}
    (ha : ∀ z ∈ ball 0 R, h (e z) = e (H z))
    (hf : {x | ‖x‖ ≤ R ∧ H x = x}.Finite)
    (hg : ∀ x, ‖x‖ ≤ R → H x = x → AffineAt H x) : Regular h e (e '' ball 0 R) := by
  refine ⟨(hf.image e).subset ?_, ?_⟩
  · rintro _ ⟨⟨z, hz, rfl⟩, hfix⟩
    exact ⟨z, ⟨(mem_ball_zero_iff.mp hz).le, he.injective ((ha z hz).symm.trans hfix)⟩, rfl⟩
  rintro _ ⟨z, hz, rfl⟩ hfix
  have heq := he.injective ((ha z hz).symm.trans hfix)
  obtain ⟨A, b, hb⟩ := hg z (mem_ball_zero_iff.mp hz).le heq
  have he' : z = A z + b := heq.symm.trans hb.self_of_nhds
  refine ⟨z, rfl, A, ?_⟩
  filter_upwards [hb, isOpen_ball.mem_nhds hz] with y hy hy'
  rw [ha y hy', hy, map_sub]
  exact congrArg e (by rw [show z + (A y - A z) = A y + (z - A z) by abel,
    show z - A z = b from sub_eq_iff_eq_add'.mpr he'])

theorem Regular.congr (he : Continuous e) (hu : IsOpen U) {g : X ≃ₜ X} (hr : Regular h e U)
    (ha : ∀ x ∈ U, h x ∈ U → g x = h x) (hb : ∀ x ∈ U, g x ∈ U → g x = h x) :
    Regular g e U := by
  have hfix (x) (hx : x ∈ U) (h' : g x = x) : h x = x :=
    (hb x hx (h'.symm ▸ hx)).symm.trans h'
  refine ⟨hr.1.subset fun x hx ↦ ⟨hx.1, hfix x hx.1 hx.2⟩, fun x hx hf ↦ ?_⟩
  have hf' := hfix x hx hf
  obtain ⟨z, rfl, A, hA⟩ := hr.2 x hx hf'
  refine ⟨z, rfl, A, ?_⟩
  filter_upwards [hA, (hu.preimage he).mem_nhds hx,
    (hu.preimage (h.continuous.comp he)).mem_nhds
      (show h (e z) ∈ U by rwa [hf'])] with y hy hy' hy''
  exact (ha _ hy' hy'').trans hy

theorem Regular.replace (he : Continuous e) (hu : IsOpen U) {P Q A B : X ≃ₜ X}
    (hr : Regular ((P.trans h).trans Q) e U)
    (hq : ∀ x ∉ U, Q x = x) (hp : EqOn A P U) (hb : EqOn B Q U) :
    Regular ((A.trans h).trans B) e U := by
  have heq (x : X) (hx : x ∈ U) (hy : h (P x) ∈ U) :
      ((A.trans h).trans B) x = ((P.trans h).trans Q) x := by
    change B (h (A x)) = Q (h (P x))
    rw [hp hx, hb hy]
  apply hr.congr he hu
  · intro x hx hy
    apply heq x hx
    by_contra hn
    exact hn ((hq _ hn) ▸ (show Q (h (P x)) ∈ U from hy))
  intro x hx hy
  apply heq x hx
  change B (h (A x)) ∈ U at hy
  rw [hp hx] at hy
  have hm : Q.symm (B (h (P x))) ∈ U := by
    by_contra hn
    have h' := (hq _ hn).symm.trans (Q.apply_symm_apply _)
    exact hn (h'.symm ▸ hy)
  exact B.injective ((hb hm).trans (Q.apply_symm_apply _)) ▸ hm

theorem Regular.global (he : IsOpenEmbedding e) (hr : Regular h e U)
    (hf : ∀ x, h x = x → x ∈ U) : ∃ S, FiniteAffine h e S := by
  let S := {z | h (e z) = e z}
  refine ⟨S, he, ?_, fun x ↦ ⟨fun hx ↦ ?_, ?_⟩, fun z hz ↦ ?_⟩
  · exact (hr.1.preimage he.injective.injOn).subset fun z hz ↦ ⟨hf _ hz, hz⟩
  · obtain ⟨z, hz, -⟩ := hr.2 x (hf x hx) hx
    exact ⟨z, show h (e z) = e z by rwa [hz], hz⟩
  · rintro ⟨z, hz, rfl⟩
    exact hz
  obtain ⟨y, hy, A, hA⟩ := hr.2 _ (hf _ hz) hz
  exact ⟨A, he.injective hy ▸ hA⟩

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
