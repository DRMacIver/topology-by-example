/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactGroup.CoverLog
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import TopologyByExample.Theorems.SevenSphere.Characters
import Mathlib.Analysis.Convex.Contractible

/-!
# The kernel of a circle projection up to homotopy

If the second factor admits a compact universal cover, every complex
character of the complementary kernel lifts to a continuous logarithm.
Indeed its pullback under the retraction has a logarithm on the product
of a line and the second factor. This product admits a lift of the kernel
inclusion because the first projection has a logarithm there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Function Topology

namespace TopologyByExample.CompactGroup

variable {G X Y : Type} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
    [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace Y] [SimplyConnectedSpace Y]
    [LocallyPathConnectedSpace Y]

private theorem log_on_line {q : Y → X} (hq : IsCoveringMap q) (hs : Surjective q)
    {f : ℝ × X → ℂ} (hc : Continuous f) (hn : ∀ z, f z ≠ 0) : HasContinuousLog f := by
  have : CompactSpace X := hs.compactSpace hq.continuous
  have : ConnectedSpace X := hs.connectedSpace hq.continuous
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  exact HasContinuousLog.product hc hn 0 x
    (HasContinuousLog.of_compact_cover hq hs (hc.comp (continuous_const.prodMk continuous_id))
      (fun _ ↦ hn _))
    (HasContinuousLog.of_simplyConnected (hc.comp (continuous_id.prodMk continuous_const))
      (fun _ ↦ hn _))

/-- If the second factor has a compact simply connected cover and a circle
character gives the first projection up to an exponential and a translation,
a retracting kernel has no nontrivial complex characters. -/
public theorem kernel_character_trivial {q : Y → X} (hq : IsCoveringMap q)
    (hs : Surjective q) (e : G ≃ₜ Circle × X) {χ : G →* Circle}
    [CompactSpace χ.ker] [ConnectedSpace χ.ker]
    (b : C(G, ℝ)) (hχ : ∀ g, χ g = (e g).1 / (e 1).1 * Circle.exp (b g))
    (E : G ≃ₜ Circle × χ.ker) (hE : ∀ k : χ.ker, E k.val = (1, k))
    (ψ : χ.ker →* ℂ) (hψ : Continuous ψ) (k : χ.ker) : ψ k = 1 := by
  let p : C(ℝ × X, G) := ⟨fun z ↦ e.symm (Circle.exp z.1 * (e 1).1, z.2), by fun_prop⟩
  let i : C(χ.ker, ℝ × X) := ⟨fun u ↦ (-b u.val, (e u.val).2), by fun_prop⟩
  have hi (u : χ.ker) : p (i u) = u.val := by
    have h : (e u.val).1 / (e 1).1 = (Circle.exp (b u.val))⁻¹ :=
      eq_inv_iff_mul_eq_one.mpr ((hχ _).symm.trans (MonoidHom.mem_ker.mp u.property))
    change e.symm (Circle.exp (-b u.val) * (e 1).1, (e u.val).2) = u.val
    rw [Circle.exp_neg, ← h, div_mul_cancel, Prod.mk.eta, e.symm_apply_apply]
  let f := fun z ↦ ψ (E (p z)).2
  have hc : Continuous f := hψ.comp (E.continuous.comp p.continuous).snd
  have hn (z) : f z ≠ 0 := (IsUnit.map ψ (Group.isUnit _)).ne_zero
  obtain ⟨u, hu, he⟩ := (log_on_line hq hs hc hn).comp i.continuous
  refine SevenSphere.character_trivial_of_log ⟨u, hu⟩ (fun v ↦ ?_) k
  exact (he v).trans (by simp only [comp_apply, f, hi, hE])

end TopologyByExample.CompactGroup
