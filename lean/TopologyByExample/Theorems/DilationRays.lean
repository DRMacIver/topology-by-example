/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LogarithmicRays
public import TopologyByExample.Theorems.DilationLanding
import Mathlib.Analysis.Normed.Group.Bounded
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Landing under strict increase of short distances

A continuous exterior coordinate can be used even in the
absence of uniform derivative bounds. We require only a strict
increase of short distances in a compact neighbourhood of the
inner ends of the rays. The target may be any complete metric
space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Filter Topology

namespace TopologyByExample

/-- A power relation and short distance expansion imply uniform radial limits. -/
theorem exists_tendstoUniformlyOn_of_short_expansion {Y : Type*}
    [PseudoMetricSpace Y] [CompleteSpace Y] {φ : ℂ → Y} {G : Y → Y} {d : ℕ}
    (hφ : ContinuousOn φ {w | 1 < ‖w‖}) (hG : Continuous G) (hd : 1 < d)
    (he : ∀ w : ℂ, 1 < ‖w‖ → G (φ w) = φ (w ^ d))
    {K : Set Y} (hk : IsCompact K) {r R : ℝ} (hr : 0 < r) (hR : 0 < R)
    (hm : ∀ w : ℂ, 1 < ‖w‖ → Real.log ‖w‖ ≤ R → φ w ∈ K)
    (hexp : ExpandsShortDistances G K r) :
    ∃ g : ℂ → Y, TendstoUniformlyOn (fun s : ℝ ↦ fun z ↦ φ (s • z)) g
      (𝓝[>] 1) (sphere 0 1) := by
  have hp : MapsTo (fun z : ℂ ↦ z ^ d) (sphere 0 1) (sphere 0 1) := by
    intro z hz
    rw [mem_sphere_zero_iff_norm, norm_pow, mem_sphere_zero_iff_norm.mp hz, one_pow]
  have hc : ContinuousOn (fun p : ℝ × ℂ ↦ logarithmicRay φ p.1 p.2)
      (Ioc 0 R ×ˢ sphere 0 1) :=
    hφ.comp (f := fun p : ℝ × ℂ ↦ Real.exp p.1 • p.2)
      ((Real.continuous_exp.comp continuous_fst).smul continuous_snd).continuousOn
      fun _ h ↦ one_lt_norm_exp_smul h.1.1 h.2
  have hm' (t) (ht : t ∈ Ioc 0 R) (z) (hz : z ∈ sphere (0 : ℂ) 1) :
      logarithmicRay φ t z ∈ K :=
    hm _ (one_lt_norm_exp_smul ht.1 hz) ((log_norm_exp_smul t hz).trans_le ht.2)
  obtain ⟨g, hg⟩ := hexp.exists_tendstoUniformlyOn_of_compact (F := logarithmicRay φ)
    hr hk hG (isCompact_sphere _ _) hp (d := d) (by exact_mod_cast hd) hR hc hm'
    (fun _ ht _ hz ↦ map_logarithmicRay he ht.1 hz)
  exact ⟨g, tendstoUniformlyOn_radial_of_log hg⟩

end TopologyByExample
