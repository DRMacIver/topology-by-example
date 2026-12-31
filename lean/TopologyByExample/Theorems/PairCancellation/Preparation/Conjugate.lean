/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Preparation.Middle

/-!
# Conjugating an arc motion by a small lift

If a lift clears the destination of the middle part of the arc,
conjugate the given motion by the lift. Then move the lifted
arc and absorb the lift into the final postcomposition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three.Preparation

open Crossing

local notation "V" => ℝ × ℝ × ℝ

variable {X : Type} [MetricSpace X] [CompactSpace X] {e : V → X} {f : X ≃ₜ X}
  {G R : Isotopy X} {U W : Set X} {u v b : ℝ} {l : ℝ → ℝ}

/-- Realise the lifted destination by precomposition and postcomposition
in the given open set, keeping the fixed set unchanged. -/
theorem move_lifted (he : IsOpenEmbedding e) (hu : 0 < u) (huv : u < v) (hv : v < 1)
    (ho : IsOpen U) (hf : ∀ x ∈ U, f x ≠ x)
    (hw : IsOpen W) (hfix : ∀ t x, x ∈ W → G.map t x = x)
    (htail : ∀ s ∈ Icc (0 : ℝ) 1, s ∉ Ioo u v → f (e (s, 0)) ∈ W)
    (ht : ∀ t s, s ∈ Ioo u v → G.map t (f (e (s, 0))) ∈ U)
    (hγ : ∀ s ∈ Icc u v, ∃ t ∈ Ioo u b, G.map 1 (f (e (s, 0))) = e (t, 0))
    (hr : Supported R U) (hfree : ∀ x, R.map 1 (f x) = x ↔ f x = x)
    (hra : ∀ s, R.map 1 (e (s, 0)) = e (s, 0, l s)) (hp : ∀ s ∈ Ioo u b, 0 < l s) :
    ∃ P Q : Isotopy X, Supported P U ∧ Supported Q U ∧
      (∀ x, Q.map 1 (f (P.map 1 x)) = x ↔ f x = x) ∧
      (∀ s ∈ Icc (0 : ℝ) 1, P.map 1 (e (s, 0)) = e (s, 0)) ∧
      ∀ s ∈ Icc (0 : ℝ) 1, Q.map 1 (f (e (s, 0))) = R.map 1 (G.map 1 (f (e (s, 0)))) := by
  let r := R.map 1
  let g := f.trans r
  let H := G.conjugate r
  have heq (t x) : H.map t (g x) = r (G.map t (f x)) := by
    change r (G.map t (r.symm (r (f x)))) = _
    rw [r.symm_apply_apply]
  have hW (t x) (hx : x ∈ r '' W) : H.map t x = x := by
    obtain ⟨y, hy, rfl⟩ := hx
    change r (G.map t (r.symm (r y))) = _
    rw [r.symm_apply_apply, hfix _ _ hy]
  have hd (s) (hs : s ∈ Icc u v) (w : ℝ) (_ : w ∈ Icc (0 : ℝ) 1) :
      H.map 1 (g (e (s, 0))) ≠ e (w, 0) := by
    obtain ⟨t, ht, h⟩ := hγ s hs
    rw [heq, h]
    intro hx
    have he' := he.injective ((hra t).symm.trans hx)
    exact (hp t ht).ne' (congrArg (fun z : V ↦ z.2.2) he')
  obtain ⟨P, Q, hP, hQ, hfix', he', hm⟩ :=
    move_middle (f := g) he hu huv hv ho (fun x hx h ↦ hf x hx ((hfree x).mp h))
      (r.isOpenMap W hw) hW (fun s hs h ↦ mem_image_of_mem r (htail s hs h))
      (fun t s hs ↦ (heq t _).symm ▸ supported_maps hr (ht t s hs)) hd
  exact ⟨P, R.trans Q, hP, hr.trans hQ, fun x ↦ (hfix' x).trans (hfree x), he',
    fun s hs ↦ (hm s hs).trans (heq 1 _)⟩

end TopologyByExample.FixedPointIndex.Cancellation.Three.Preparation
