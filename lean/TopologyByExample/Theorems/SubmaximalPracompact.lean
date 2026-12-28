/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubmaximalFiltered
public import TopologyByExample.Theorems.Pracompactness
import all TopologyByExample.Theorems.SubmaximalFiltered
import Mathlib.Tactic.TypeStar

/-!
# Dense isolated points from countable pracompactness and submaximality

A dense set witnessing countable pracompactness can contain only
finitely many nonisolated points in a submaximal space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SubmaximalSpace

variable {X : Type*} [TopologicalSpace X]

private theorem finite_of_cluster (h : SubmaximalSpace X) {A : Set X}
    (hi : ∀ x ∈ A, ¬IsOpen ({x} : Set X))
    (hc : ∀ u : ℕ → X, (∀ n, u n ∈ A) → ∃ x, MapClusterPt x atTop u) : A.Finite := by
  by_contra hn
  obtain ⟨S, hs, hinf, hcl, hd⟩ := h.infinite_closed_discrete hn hi
  let e : ℕ ↪ S := hinf.natEmbedding _
  let u := Subtype.val ∘ e
  have hu : Function.Injective u := Subtype.val_injective.comp e.injective
  obtain ⟨x, hx⟩ := hc u (fun n ↦ hs (e n).property)
  have he : IsClosed (S \ {x}) := isClosed_of_subset_discrete_closed sdiff_subset hd hcl
  have hh : (S \ {x})ᶜ ∈ 𝓝 x := he.isOpen_compl.mem_nhds (by simp)
  have hf : ∃ᶠ n in atTop, u n = x := (mapClusterPt_iff_frequently.mp hx _ hh).mono
    fun n h ↦ by_contra fun hne ↦ h ⟨(e n).property, hne⟩
  obtain ⟨m, hm⟩ := hf.exists
  obtain ⟨n, hn, hmn⟩ := (hf.and_eventually (eventually_gt_atTop m)).exists
  exact hmn.ne (hu (hm.trans hn.symm))

/-- In a countably pracompact submaximal space, every nonempty open set
contains an isolated point. -/
theorem denseIsolated_of_countablyPracompact (h : SubmaximalSpace X)
    (hp : CountablyPracompactSpace X) : DenseIsolatedPoints X := by
  obtain ⟨D, hd, hc⟩ := hp
  refine DenseIsolatedPoints.iff.mpr fun U ho hn ↦ ?_
  by_contra! hi
  obtain ⟨x, hx, hxD⟩ := hd.inter_open_nonempty U ho hn
  let A := U ∩ D
  have ha : A.Finite := h.finite_of_cluster (fun y hy ↦ hi y hy.1)
    fun u hu ↦ hc u (fun n ↦ (hu n).2)
  have hcl : IsClosed (A \ {x}) := h.closed_of_finite (ha.sdiff)
    fun y hy ↦ hi y hy.1.1
  have he : A \ (A \ {x}) = {x} := by
    have hm : x ∈ A := ⟨hx, hxD⟩
    rw [sdiff_sdiff_right_self, inter_eq_right.mpr (singleton_subset_iff.mpr hm)]
  have hop : IsOpen A := ho.inter (h D hd)
  exact hi x hx (he ▸ hop.sdiff hcl)

end TopologyByExample.SubmaximalSpace
