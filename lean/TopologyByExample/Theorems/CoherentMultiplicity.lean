/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoherentWeakBases
import all TopologyByExample.Theorems.CoherentWeakBases
import all TopologyByExample.Theorems.WeakBaseLimits

/-!
# Bounded multiplicity of limits in coherent spaces

In a coherent T₁ space two limits already force arbitrarily many
simultaneous limits on a subsequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Topology Filter

namespace TopologyByExample.WeakLimits

variable {X : Type*} [TopologicalSpace X] [T1Space X] [CoherentSpace X]


/-- A uniform finite bound on the number of simultaneous limits
gives uniqueness in coherent T₁ spaces. -/
theorem Bounded.unique (h : Bounded X) : UniqueSequentialLimitsSpace X := by
  obtain ⟨m, hm⟩ := h
  refine ⟨fun {u x y} hx hy ↦ ?_⟩
  by_contra hxy
  have hi : (range u).Infinite := by
    intro hf
    have he (a : X) (ha : Tendsto u atTop (𝓝 a)) : ∀ᶠ n in atTop, u n = a := by
      have hU := (hf.sdiff (t := {a})).isClosed.isOpen_compl
      filter_upwards [ha.eventually (hU.mem_nhds (show a ∈ _ from fun h ↦ h.2 rfl))] with n hn
      exact by_contra fun h ↦ hn ⟨mem_range_self n, h⟩
    obtain ⟨n, hn, hn'⟩ := ((he x hx).and (he y hy)).exists
    exact hxy (hn.symm.trans hn')
  obtain ⟨M, -, hi', hc⟩ := RadialMore.Weak.cofinite_of_two_limits hxy hi
    (range_converges hx) (range_converges hy)
  let f := hi'.natEmbedding _
  let p (i : Fin m) := (f i).val
  refine hm M p hi' (fun _ _ he ↦ Fin.ext (f.injective (Subtype.ext he))) ?_
  intro i U hu
  obtain ⟨V, hvu, hv, hp⟩ := mem_nhds_iff.mp hu
  exact (hc V hv ⟨p i, (f i).property, hp⟩).subset (sdiff_subset_sdiff_right hvu)

end TopologyByExample.WeakLimits
