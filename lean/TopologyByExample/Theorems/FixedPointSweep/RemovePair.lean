/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Isolated
public import TopologyByExample.Theorems.FixedPointSweep.ShrinkAll
import Mathlib.Tactic.Linarith

/-!
# Removing a pair of middle dimensions

A neighbourhood of each time slice of the rectangle at an event
misses the previously treated source blocks. A single supported
correction on the union of these neighbourhoods deletes the whole
pair while preserving the previous avoidances.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {δ : ℝ} {P Q : Tiling m} {R S : Route m δ}
  {A B C D : Panel m} {x y : V m} {z w : E m}
variable {L : Set (Panel m × Panel m)}

theorem remove_pair (h : Regular R P Q) (ha : A ∈ P.faces) (hb : B ∈ Q.faces)
    (hd : A.dim + B.dim = m + 1) (hlt : B.dim < m) (hl : L.Finite)
    (he : ∀ d ∈ L, d.1 ∈ P.faces ∧ A ≠ d.1 ∧ A.dim ≤ d.1.dim)
    (hav : Avoid R P L) : ∃ S : Route m δ, Avoid S P (insert (A, B) L) := by
  let W := {z | Hit R P A B z}
  have hw : W ⊆ events R P Q (m + 1) := fun _ hz ↦ ⟨_, ha, _, hb, hd.ge, hz⟩
  obtain ⟨a, hpos, h₁, h₂⟩ := R.ends
  let U := {z : E m | ‖z.1‖ < 1 / 2 ∧ a < z.2 ∧ z.2 < 1 - a}
  have hu : IsOpen U := (isOpen_lt continuous_fst.norm continuous_const).inter
    ((isOpen_lt continuous_const continuous_snd).inter (isOpen_lt continuous_snd continuous_const))
  let F (d : L) := {z : E m | (R.e.symm z).1 ∉ P.dual d.val.1}
  have hf (d) : IsOpen (F d) :=
    (P.dual_compact _).isClosed.isOpen_compl.preimage R.e.symm.continuous.fst
  let := hl.to_subtype
  let O := U ∩ ⋂ d, F d
  have ho : IsOpen O := hu.inter (isOpen_iInter_of_finite hf)
  have hs (z) (hz : z ∈ W) : B.target ×ˢ {z.2} ⊆ O := by
    intro w h'
    have hnorm : ‖w.1‖ ≤ 1 / 4 := h'.1.2
    have ht : w.2 = z.2 := h'.2
    refine ⟨⟨by linarith, ht.symm ▸ event_time h.toPositioned h₁ h₂ (hw hz)⟩,
      mem_iInter.mpr fun d ↦ ?_⟩
    obtain ⟨hc, hn, hd'⟩ := he _ d.property
    exact isolated h ha hb hd hz hc hn hd' h'
  obtain ⟨u, hu', hm⟩ := shrink_all hlt (h.finite.subset hw) (h.separate.mono hw) ho hs
  obtain ⟨S, hS⟩ := hu'.route R hpos (fun _ h ↦ h.1)
  refine ⟨S, ?_⟩
  rintro d (rfl | hd') z ⟨hx, hy⟩
  · rw [hS] at hx
    exact hm z hy ⟨hx, hu'.target _ hy⟩
  · rw [hS] at hx
    have heq : z = u z := by
      apply u.injective
      exact (hu'.outside _ fun h ↦ mem_iInter.mp h.2 ⟨_, hd'⟩ hx).symm
    rw [← heq] at hx
    exact hav _ hd' z ⟨hx, hy⟩

end TopologyByExample.FixedPointIndex.Sweep
