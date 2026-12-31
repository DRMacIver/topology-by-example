/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DirectionalCancellation.Comparison
public import TopologyByExample.Theorems.FixedPointCompactExtension
public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Removable
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cancelling fixed points along an invariant segment

A compactly supported isotopy of the range removes the two endpoints
of a forward invariant arc and preserves all other fixed germs.
The argument uses continuity, even for a map which is not invertible.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.DirectionalCancellation

open Cancellation

variable {E X : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
  [TietzeExtension.{0, 0} (ℝ × E)] [MetricSpace X] {e : ℝ × E → X}
  {f : X → X} {O : Set X}

/-- Postcompose to remove precisely the two ends of the invariant arc.
The motion can be supported in any open neighbourhood of the arc. -/
theorem Forward.remove (h : Forward f e) (he : IsOpenEmbedding e) (hf : Continuous f)
    (ho : IsOpen O) (ha : ∀ s ∈ Icc (0 : ℝ) 1, e (s, 0) ∈ O) :
    ∃ J ∈ Isotopy.supportedIn O,
      (∀ x, J.map 1 (f x) = x ↔ f x = x ∧ x ≠ e (0, 0) ∧ x ≠ e (1, 0)) ∧
      ∀ x, f x = x → x ≠ e (0, 0) → x ≠ e (1, 0) → J.map 1 =ᶠ[𝓝 x] id := by
  obtain ⟨ν, R, hν, hR, hc⟩ := h.tube he hf ho ha
  obtain ⟨A, ha', hA⟩ := transverse E hν hR
  obtain ⟨H, hh, hH, hd⟩ := backwards E hR
  let K := DirectionalCancellation.tube E R
  have hk : IsCompact K := compact_tube _ _
  obtain ⟨J, hJ, hj⟩ := extend_compact_isotopy he hk
    (Isotopy.trans_mem_supportedIn hh (Isotopy.inverse_mem_supportedIn ha'))
  have hout (x) (hx : f x = x) (h₀ : x ≠ e (0, 0)) (h₁ : x ≠ e (1, 0)) : x ∉ e '' K := by
    rintro ⟨p, hp, rfl⟩
    rcases (hc _ hp).2.fixed h he hx with hl | hr
    · exact h₀ (congrArg _ hl)
    exact h₁ (congrArg _ hr)
  have hfree (x) (hx : x ∈ e '' K) : J.map 1 (f x) ≠ x := by
    intro heq
    have hm : f x ∈ e '' K := by
      by_contra hn
      exact hn (mem_of_eq_of_mem ((hJ 1 _ hn).symm.trans heq) hx)
    obtain ⟨p, hp, rfl⟩ := hx
    obtain ⟨q, -, hq⟩ := hm
    rw [← hq, hj] at heq
    have he' : (A.map 1).symm (H.map 1 q) = p := he.injective heq
    exact (hc _ hp).2.compare he h hq.symm (hA p) (hH q) hd ((A.map 1).symm_apply_eq.mp he')
  have hs : e '' K ⊆ O := image_subset_iff.mpr fun p hp ↦ (hc p hp).1
  refine ⟨J, fun t x hx ↦ hJ _ _ fun hm ↦ hx (hs hm),
    fun x ↦ ⟨fun hfix ↦ ?_, fun ⟨hx, h₀, h₁⟩ ↦ ?_⟩, fun x hx h₀ h₁ ↦ ?_⟩
  · have hn : x ∉ e '' K := fun hm ↦ hfree x hm hfix
    refine ⟨(J.map 1).injective (hfix.trans (hJ 1 x hn).symm), ?_, ?_⟩
    · rintro rfl
      exact hn (mem_image_of_mem _ (axis_mem hR ⟨le_rfl, zero_le_one⟩))
    rintro rfl
    exact hn (mem_image_of_mem _ (axis_mem hR ⟨zero_le_one, le_rfl⟩))
  · rw [hx]
    exact hJ 1 _ (hout x hx h₀ h₁)
  exact Filter.eventually_of_mem
    ((hk.image he.continuous).isClosed.isOpen_compl.mem_nhds (hout x hx h₀ h₁))
    (fun y hy ↦ hJ 1 y hy)

/-- The invariant-arc criterion for a homeomorphism. -/
theorem Forward.removable {g : X ≃ₜ X} (h : Forward g e) (he : IsOpenEmbedding e)
    (ho : IsOpen O) (ha : ∀ s ∈ Icc (0 : ℝ) 1, e (s, 0) ∈ O) :
    Removable g O (e (0, 0)) (e (1, 0)) :=
  h.remove he g.continuous ho ha

assert_standard_axioms Forward.remove
assert_standard_axioms Forward.removable

end TopologyByExample.FixedPointIndex.DirectionalCancellation
