/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.TentDisk
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Where iterated returns can occur

The inverse orbit of every point on the raised side stays on
the initial part of the axis after one backward step. The forward
orbit of the lower side stays on the final part. Thus an arbitrarily
long finite list of returns can be altered while fixing the image
of the whole axis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

namespace Tent

open Crossing

variable {X : Type} [MetricSpace X] {e : Space → X} {f : X ≃ₜ X}
  {O : Set X} {a b : ℝ} {l : ℝ → ℝ}

private theorem before (h : Tent f e O a b l) (he : IsOpenEmbedding e)
    (hr : Radial f e) (hfast : Fast f e a b) {x : X} {t : ℝ} (ht : t ∈ Icc (0 : ℝ) b)
    (hx : f x = e (t, 0, l t)) :
    ∃ s ∈ Ico (0 : ℝ) a, x = e (s, 0) := by
  obtain ⟨s, hs, hst⟩ := h.parameter_surjective he hr t ⟨ht.1, ht.2.trans h.right.le⟩
  refine ⟨s, ⟨hs.1, ?_⟩, f.injective (hx.trans hst.symm)⟩
  by_contra! hsa
  obtain ⟨u, hu, heq⟩ := hfast s ⟨hsa, hs.2⟩
  have hut : u = t := congrArg Prod.fst (he.injective (heq.symm.trans hst))
  exact hu.not_ge (hut ▸ ht.2)

private theorem before_iterate (h : Tent f e O a b l) (he : IsOpenEmbedding e)
    (hr : Radial f e) (hfast : Fast f e a b) {x : X} (n : ℕ) {t : ℝ}
    (ht : t ∈ Ico (0 : ℝ) a) (hx : (f ^ n) x = e (t, 0)) :
    ∃ s ∈ Ico (0 : ℝ) a, x = e (s, 0) := by
  induction n generalizing t with
  | zero =>
    rw [pow_zero, Homeomorph.one_apply] at hx
    exact ⟨t, ht, hx⟩
  | succ n ih =>
    rw [pow_succ', Homeomorph.mul_apply] at hx
    have heq : f ((f ^ n) x) = e (t, 0, l t) := by
      rw [h.zero t fun h' ↦ ht.2.not_ge h'.1.le]
      exact hx
    obtain ⟨s, hs, h₁⟩ := h.before he hr hfast ⟨ht.1, (ht.2.trans h.lt).le⟩ heq
    exact ih hs h₁

theorem returns (h : Tent f e O a b l) (he : IsOpenEmbedding e)
    (hr : Radial f e) (hfast : Fast f e a b) (N : ℕ) :
    PlaneReturns.ReturnsIn f (disk e a b l) (offEnds e O \ f '' source e) N := by
  intro n hn _ x hx hy
  refine ⟨h.disk_offEnds he hy, ?_⟩
  rintro ⟨_, ⟨s, hs, rfl⟩, hxy⟩
  obtain ⟨t, ht, heq, _⟩ := h.image s hs
  have hyt := hxy.symm.trans heq
  rw [hyt] at hy
  have htb : t ≤ b := (disk_parameter he hy).2
  cases n with
  | zero => exact (lt_irrefl 0 hn).elim
  | succ n =>
    rw [pow_succ', Homeomorph.mul_apply] at hyt
    obtain ⟨v, hv, hv'⟩ := h.before he hr hfast ⟨ht.1, htb⟩ hyt
    obtain ⟨u, hu, rfl⟩ := h.before_iterate he hr hfast n hv hv'
    exact hu.2.not_ge (disk_parameter he hx).1

theorem forward (h : Tent f e O a b l) (he : IsOpenEmbedding e)
    (hfast : Fast f e a b) {s : ℝ} (hs : s ∈ Icc a 1) (n : ℕ) (hn : 0 < n) :
    ∃ t ∈ Ioc b 1, (f ^ n) (e (s, 0)) = e (t, 0) := by
  have hstep (u : ℝ) (hu : u ∈ Icc a 1) : ∃ t ∈ Ioc b 1, f (e (u, 0)) = e (t, 0) := by
    obtain ⟨t, ht, heq⟩ := hfast u hu
    obtain ⟨v, hv, hv', -⟩ := h.image u ⟨h.left.le.trans hu.1, hu.2⟩
    have htv : t = v := congrArg Prod.fst (he.injective (heq.symm.trans hv'))
    exact ⟨t, ⟨ht, htv.le.trans hv.2⟩, heq⟩
  obtain _ | n := n
  · exact (lt_irrefl 0 hn).elim
  clear hn
  induction n with
  | zero =>
    rw [pow_one]
    exact hstep s hs
  | succ n ih =>
    obtain ⟨t, ht, heq⟩ := ih
    rw [pow_succ', Homeomorph.mul_apply, heq]
    exact hstep t ⟨(h.lt.trans ht.1).le, ht.2⟩

end Tent

end TopologyByExample.FixedPointIndex.Cancellation.Three
