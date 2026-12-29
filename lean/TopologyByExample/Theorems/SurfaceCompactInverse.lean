/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceRegularAt
import Mathlib.Topology.Compactness.Compact

/-!
# Injectivity near a compact set

For a regular plane map injective on a compact set, the relation
that equal values require equal arguments holds on an open
neighbourhood of its square. This gives a single neighbourhood
of the compact set on which the map is regular and injective.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

namespace Atlas

variable {X : Type*} [TopologicalSpace X] {A : Atlas X} {F : X → ℂ} {x : X}

theorem RegularAt.injOn (h : A.RegularAt F x) : ∃ U ∈ 𝓝 x, InjOn F U := by
  obtain ⟨e, he, hr⟩ := h
  obtain ⟨d, hd, hd', _⟩ := hr.chart
  have hx := admits_source he
  refine ⟨e.source ∩ e ⁻¹' d.source,
    inter_mem (e.open_source.mem_nhds hx) ((e.continuousAt hx) (d.open_source.mem_nhds hd)), ?_⟩
  intro a ha b hb heq
  refine e.injOn ha.1 hb.1 (d.injOn ha.2 hb.2 ?_)
  rw [hd', comp_apply, comp_apply, e.left_inv ha.1, e.left_inv hb.1, heq]

theorem regular_neighbourhood {K : Set X} (hk : IsCompact K) (hi : InjOn F K)
    (hr : ∀ x ∈ K, A.RegularAt F x) :
    ∃ U : Set X, IsOpen U ∧ K ⊆ U ∧ InjOn F U ∧ ∀ x ∈ U, A.RegularAt F x := by
  let S := {p : X × X | A.RegularAt F p.1 ∧ (F p.1 = F p.2 → p.1 = p.2)}
  have hs : K ×ˢ K ⊆ interior S := by
    rintro ⟨x, y⟩ ⟨hx, hy⟩
    apply mem_interior_iff_mem_nhds.mpr
    obtain ⟨N, hn, hN⟩ := (hr x hx).injOn
    by_cases h : x = y
    · subst y
      filter_upwards [prod_mem_nhds (inter_mem (hr x hx).eventually hn) hn] with p hp
      exact ⟨hp.1.1, hN hp.1.2 hp.2⟩
    have hc : ContinuousAt (fun p : X × X ↦ F p.1 - F p.2) (x, y) :=
      ((hr x hx).continuousAt.comp continuousAt_fst).sub
        ((hr y hy).continuousAt.comp continuousAt_snd)
    have hne : F x - F y ≠ 0 := sub_ne_zero.mpr (hi.ne hx hy h)
    filter_upwards [hc.eventually_ne hne,
      continuousAt_fst.eventually (hr x hx).eventually] with p hp hp'
    exact ⟨hp', fun he ↦ (hp (sub_eq_zero.mpr he)).elim⟩
  obtain ⟨U, V, hu, hv, hU, hV, hsub⟩ := generalized_tube_lemma hk hk isOpen_interior hs
  have hp (x y : X) (hx : x ∈ U ∩ V) (hy : y ∈ U ∩ V) : (x, y) ∈ S :=
    interior_subset (hsub ⟨hx.1, hy.2⟩)
  exact ⟨U ∩ V, hu.inter hv, subset_inter hU hV,
    fun x hx y hy ↦ (hp x y hx hy).2, fun x hx ↦ (hp x x hx hx).1⟩

end Atlas

end TopologyByExample.FixedPointIndex.Surface
