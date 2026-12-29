/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Guide
public import TopologyByExample.Theorems.FixedPointCancellation.Shear
public import TopologyByExample.Theorems.FixedPointCancellation.Assemble
import Mathlib.Tactic.Choose
import Mathlib.Tactic.Linarith

/-!
# Preparing finitely many crossings on an edge

Use the actual zeros singled out by a sign guide. After installing
affine germs there, the adjusted height can be chosen to agree with
the new homeomorphism on a relative neighbourhood of every crossing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ}

open Cancellation

variable {K O : Set (E m)} {H : E m ≃ₜ E m} {δ : ℝ}

/-- A small change of the ambient map and a continuous height on the
edge which could be used to remove all other crossings. -/
theorem guided_adjustment (hH : Inside H univ) (hk : IsCompact K)
    (hz : ∀ x ∈ K, x.2 = 0) {i : Fin m} {e : ℝ → E m} (he : Continuous e)
    (hki : ∀ x ∈ K, e (x.1 i) = x) (ho : IsOpen O) (hko : MapsTo H K O) (hδ : 0 < δ) :
    ∃ L : E m ≃ₜ E m, Inside L O ∧ (∀ y, dist (L y) y < δ) ∧
      ∃ S ⊆ K, S.Finite ∧ (∀ x ∈ S, AffineAt (H.trans L) x) ∧
        ∃ p : E m → ℝ, ContinuousOn p K ∧ (∀ x ∈ K, |p x - (L (H x)).2| ≤ 4 * δ) ∧
          (∀ x ∈ S, ∀ᶠ y in 𝓝[K] x, p y = (L (H y)).2) ∧
          ∀ x ∈ K, p x = 0 → x ∈ S := by
  let f (t : ℝ) := (H (e t)).2
  let j (x : E m) := x.1 i
  have hf : Continuous f := (H.continuous.comp he).snd
  have hj : Continuous j := by unfold j; fun_prop
  let T := (j '' K) ∩ {t | 2 * δ ≤ |f t|}
  have ht : IsCompact T := (hk.image hj).inter_right (isClosed_le continuous_const hf.abs)
  obtain ⟨q, hq⟩ := exists_guide hf ht (show 0 < 2 * δ by positivity) (fun _ h ↦ h.2)
  let S := K ∩ {x | q (j x) = 0}
  have hs : S.Finite := (hq.finite.image e).subset (fun x hx ↦
    ⟨j x, hx.2, hki x hx.1⟩)
  have h₀ (x) (hx : x ∈ S) : (H x).2 = 0 := by
    have h := hq.root (j x) hx.2
    unfold f j at h
    rwa [hki x hx.1] at h
  choose! u hu hn hfac using fun x (hx : x ∈ S) ↦ hq.simple (j x) hx.2
  let c (x : E m) := 2 * u x (j x)
  let A (x y : E m) := y - x + slope i (c x) (y - x) + H x
  have hfix (x) (_ : x ∈ S) : A x x = H x := by simp [A]
  obtain ⟨L, hl, hd, ha⟩ := compact_models hH hs ho (hko.mono_left inter_subset_left) hfix
    (fun x _ ↦ install_shear i (c x) x (H x)) hδ
  let v (x : E m) := (L (H x)).2
  have hv : Continuous v := (L.continuous.comp H.continuous).snd
  let p (x : E m) := adjust δ (q (j x)) (v x)
  have hp (x) (hx : x ∈ S) : ∀ᶠ y in 𝓝[K] x, p y = v y := by
    have hcv : Continuous (u x ∘ j) := (hu x hx).comp hj
    apply eventually_adjust_eq (q := q ∘ j) (p := j) hδ hcv (hn x hx)
      (fun y ↦ hfac x hx (j y))
    filter_upwards [(ha x hx).filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin]
      with y he hy
    unfold v
    rw [he]
    change y.2 - x.2 + (j y - j x) * c x + (H x).2 = _
    rw [hz y hy, hz x hx.1, sub_zero, zero_add, h₀ x hx, add_zero]
    rfl
  refine ⟨L, hl, hd, S, inter_subset_left, hs, fun x hx ↦
    affine_of_shear (i := i) (c := c x) (b := H x) (ha x hx),
    p, fun x hx ↦ continuous_adjust (hq.cont.comp hj) hv (fun h ↦ hp x ⟨hx, h⟩) hx,
    fun x hx ↦ ?_, hp, fun x hx h ↦ ⟨hx, ?_⟩⟩
  · have hu' := hd (H x)
    rw [Prod.dist_eq, max_lt_iff, Real.dist_eq] at hu'
    apply adjust_bound hδ hu'.2
    intro h
    have h' : f (j x) = (H x).2 := congrArg (fun y ↦ (H y).2) (hki x hx)
    rw [← h'] at h ⊢
    exact hq.agree (j x) ⟨mem_image_of_mem _ hx, h⟩
  by_contra hn'
  exact adjust_ne hδ hn' _ h

end TopologyByExample.FixedPointIndex.Sweep
