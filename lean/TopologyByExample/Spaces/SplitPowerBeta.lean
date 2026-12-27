/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerContrast
public import TopologyByExample.Spaces.SplitPowerLocal
import TopologyByExample.Cardinals.TinyBundle007

/-!
# The least power containing a copy of βℕ

The continuum power embeds into all larger powers by repeating
coordinates. In smaller powers the sharp upper bound on tightness
rules out a copy of the Stone–Čech compactification.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open Cardinal Cardinals

namespace SplitSet

variable (A : SplitSet) (I : Type)

theorem beta_large (h : 𝔠 ≤ #I) : ContainsBetaNat (I → A.Point) := by
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (mk_real.trans_le h)
  let r := invFun e
  have hr : ∀ x, r (e x) = x := leftInverse_invFun e.injective
  let f (x : ℝ → A.Point) : I → A.Point := x ∘ r
  have hf : Continuous f := continuous_pi fun i ↦ continuous_apply (r i)
  have hi : Injective f := by
    intro x y he
    funext z
    simpa only [f, comp_apply, hr] using congrFun he (e z)
  obtain ⟨g, hg⟩ := (A.contains_beta ℝ mk_real).out
  exact ⟨_, (hf.isClosedEmbedding hi).isEmbedding.comp hg⟩

theorem beta_iff [Nonempty I] : ContainsBetaNat (I → A.Point) ↔ 𝔠 ≤ #I := by
  refine ⟨fun h ↦ ?_, A.beta_large I⟩
  obtain ⟨f, hf⟩ := h.out
  have ht := Standard.beta_nat_tightness.trans (tightness_le_of_isEmbedding hf)
  rw [(A.local_cardinals I).2.2.2] at ht
  exact (le_max_iff.mp ht).resolve_left aleph0_lt_continuum.not_ge

end SplitSet

end TopologyByExample.SplitPower
