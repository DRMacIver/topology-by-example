/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphFrame
public import TopologyByExample.Spaces.JonesGraphInterpolation
public import TopologyByExample.Spaces.CDHBernsteinDense

/-!
# Matching on either side of a growing partial graph

For a point in one dense set, use the other dense set. Otherwise
extend the partial graph over a fresh first coordinate. This can
be done arbitrarily close to the current image or inverse image.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open CDHBernstein
open Draft (Frozen)

namespace Room

variable {a : Frame} {r : Room a} {p : Plane} {U : Set Draft}

theorem nearby {M : Set Plane} (hm : M ⊆ r.graph) (hd : Dense M)
    (B : Prop) {z : Plane} {W : Plane → Prop} (hw : ∀ᶠ x in 𝓝 z, W x) :
    ∃ S ⊇ r.graph, S.Countable ∧ Stable a.maps S ∧ ∃ x ∈ S, (B ↔ x ∈ M) ∧ W x := by
  by_cases hb : B
  · obtain ⟨x, hx, hx'⟩ := hd.inter_nhds_nonempty hw
    exact ⟨_, Subset.rfl, r.countable, r.stable, x, hm hx, iff_of_true hb hx, hx'⟩
  have hc : (domain r.graph).Countable := r.countable.image _
  have ht : Tendsto (fun t : ℝ ↦ (t, z.2)) (𝓝 z.1) (𝓝 z) :=
    (continuous_id.prodMk continuous_const).tendsto z.1
  obtain ⟨t, hn, hv⟩ := (dense_compl hc).inter_nhds_nonempty (ht.eventually hw)
  obtain ⟨S, h, hs, hk, hx, -⟩ := r.stable.assign a.closed a.countable r.countable
    (a := (t, z.2)) hn
  exact ⟨_, h, hk, hs, _, hx, iff_of_false hb (fun hm' ↦ hn ⟨_, hm hm', rfl⟩), hv⟩

theorem forth (hp : p ∈ r.graph) (hu : U ∈ 𝓝 r.d) :
    ∃ s : Room a, r ≤ s ∧ s.d ∈ U ∧ p.1 ∈ s.marks := by
  by_cases hx : p.1 ∈ r.marks
  · exact ⟨_, le_rfl, mem_of_mem_nhds hu, hx⟩
  have ht : Tendsto (fun q ↦ (p, q)) (𝓝 (r.d.skew p)) (𝓝 (p, r.d.skew p)) :=
    (continuous_const.prodMk continuous_id).tendsto _
  obtain ⟨S, h, hc, hs, q, hq, hm, e, he, hf, heq⟩ := nearby r.target a.E.property.2
    (p ∈ a.D.val) (ht.eventually (Draft.interpolate r.finite hu hx))
  obtain ⟨s, hr, hse, -, hz⟩ := commit h hc hs hf (h hp) hq hm heq
  exact ⟨_, hr, hse.symm ▸ he, hz⟩

/-- The target is already the image of a marked pair. -/
def Reached (r : Room a) (q : Plane) : Prop :=
  ∃ x ∈ r.graph, x.1 ∈ r.marks ∧ r.d.skew x = q

theorem Reached.mono {s : Room a} (h : r.Reached p) (hr : r ≤ s) : s.Reached p := by
  obtain ⟨x, hx, hm, he⟩ := h
  exact ⟨x, hr.1 hx, hr.2.1 hm, (hr.2.2.action hm).symm.trans he⟩

theorem back (hp : p ∈ r.graph) (hu : U ∈ 𝓝 r.d) :
    ∃ s : Room a, r ≤ s ∧ s.d ∈ U ∧ s.Reached p := by
  let y := r.d.skew.symm p
  have hy : r.d.skew y = p := r.d.skew.apply_symm_apply p
  by_cases hx : y.1 ∈ r.marks
  · obtain ⟨q, hq, he, hq', -⟩ := r.tagged _ hx
    have ht := congrArg r.d.axis he
    have heq : r.d.skew q = p := r.stable.single hq' hp (ht.trans (congrArg Prod.fst hy))
    exact ⟨_, le_rfl, mem_of_mem_nhds hu, q, hq, he.symm ▸ hx, heq⟩
  have ht : Tendsto (fun q ↦ (q, p)) (𝓝 y) (𝓝 (y, r.d.skew y)) := by
    rw [hy]
    exact (continuous_id.prodMk continuous_const).tendsto _
  obtain ⟨S, h, hc, hs, q, hq, hm, e, he, hf, heq⟩ := nearby r.source a.D.property.2
    (p ∈ a.E.val) (ht.eventually (Draft.interpolate r.finite hu hx))
  obtain ⟨s, hr, hse, hz, hm'⟩ := commit h hc hs hf hq (h hp) hm.symm heq
  refine ⟨_, hr, hse.symm ▸ he, q, hz, hm', ?_⟩
  rw [hse]
  exact heq

end Room

end TopologyByExample.JonesGraph
