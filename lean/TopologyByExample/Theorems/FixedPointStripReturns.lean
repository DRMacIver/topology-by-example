/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointStripSeparate
import TopologyByExample.Theorems.FixedPointProjectedPatch

/-!
# Concentrating projected returns near the bottom edge

Protect a compact neighbourhood of the bottom edge. The projected
returns in it are already confined to that edge. A small perturbation
can now remove all other projected returns without creating any at
the boundary of the protected neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex.ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X] [CompactSpace X]
  {c : ℝ → ℝ} {e : Space n → X}

/-- After a perturbation preserving the image of N, every return
to the strip with the same first coordinate starts inside N. -/
theorem concentrate_returns (hn : 2 ≤ n) (he : IsOpenEmbedding e)
    (f : X ≃ₜ X) (hc : Continuous c) {N : Set (Space n)} (hN : IsCompact N)
    (hb : ∀ s ∈ Icc 0 1, (s, 0, 0) ∈ interior N)
    (hfix : ∀ x ∈ stripSet n c, f (e x) = e x → x.2.1 = 0)
    (hnear : ∀ x ∈ stripSet n c, x ∈ N → ∀ y ∈ stripSet n c,
      x.1 = y.1 → f (e x) = e y → x.2.1 = 0) :
    ∃ H ∈ Isotopy.supportedIn (range e),
      (∀ x, H.map 1 (f x) = x ↔ f x = x) ∧ (∀ x, f x = x → H.map 1 =ᶠ[𝓝 x] id) ∧
      (∀ x ∈ N, H.map 1 (f (e x)) = f (e x)) ∧
      ∀ x ∈ stripSet n c, ∀ y ∈ stripSet n c, x.1 = y.1 →
        H.map 1 (f (e x)) = e y → x ∈ interior N := by
  let A := stripSet n c ∩ (interior N)ᶜ
  have ht := stripSet_compact n hc
  have ha : IsCompact A := ht.inter_right isOpen_interior.isClosed_compl
  have hne (x) (hx : x ∈ A) : x.2.1 ≠ 0 := by
    intro h
    have heq : x = (x.1, 0, 0) := Prod.ext rfl (Prod.ext h hx.1.2.2)
    exact hx.2 (mem_of_eq_of_mem heq (hb _ hx.1.1))
  obtain ⟨K, δ, hk, hK, hdis, hδ, hcap⟩ :=
    projected_patch ha ht hN.isClosed (f.continuous.comp he.continuous) he.continuous
      continuous_fst (fun x hx h y hy hxy h' ↦ hne x hx (hnear x hx.1 h y hy hxy h'))
  obtain ⟨H, hH, hd, hf, hg, hp, hsep⟩ := separate_on_strip hn he f hc hk
    (hK.trans inter_subset_left) hN hdis
    (fun x hx h ↦ hne x (hK hx) (hfix x (hK hx).1 h)) hδ
  refine ⟨H, hH, hf, hg, hp, fun x hx y hy hxy h ↦ ?_⟩
  by_contra h'
  have hdist : dist (f (e x)) (e y) < δ := by
    rw [← h, dist_comm]
    exact hd _
  exact hsep x (hcap x ⟨hx, h'⟩ y hy hxy hdist) y hy h hxy

end TopologyByExample.FixedPointIndex.ChartStrip
