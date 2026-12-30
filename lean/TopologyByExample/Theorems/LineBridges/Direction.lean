/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Lift

/-!
# Comparing monotone coordinates near a parameter

Away from the centre, the local coordinate is a translate of
the ordinary coordinate on the line. We compare chart directions
on these smaller neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Pattern

open scoped unitInterval

variable {J : Type} (P : Pattern J) {p : I → P.Space}

/-- Parameters admitting a monotone coordinate expression with a
prescribed direction. The chart need not be centred at the parameter. -/
def oriented (p : I → P.Space) (Q : (I → ℝ) → Set I → Prop) : Set I :=
  {t | ∃ V ∈ 𝓝 t, ∃ z : P.Space, ∃ f : I → ℝ, ContinuousOn f V ∧
    (∀ u ∈ V, p u = P.turn z (f u)) ∧ Q f V}

theorem open_oriented (p : I → P.Space) (Q : (I → ℝ) → Set I → Prop) :
    IsOpen (P.oriented p Q) := by
  apply isOpen_iff_mem_nhds.mpr
  rintro t ⟨V, hv, h⟩
  exact mem_of_superset (interior_mem_nhds.mpr hv) fun u hu ↦
    ⟨V, mem_interior_iff_mem_nhds.mp hu, h⟩

theorem cover_oriented (hp : Continuous p) (hi : Injective p) :
    univ ⊆ P.oriented p StrictMonoOn ∪ P.oriented p StrictAntiOn := by
  intro t _
  obtain ⟨V, hv, f, _, hc, he, h | h⟩ := P.local_lift hp hi t
  · exact .inl ⟨V, hv, p t, f, hc, he, h⟩
  exact .inr ⟨V, hv, p t, f, hc, he, h⟩

/-- Starting with any coordinate expression near t, move a little away
from t. On a neighbourhood of each resulting parameter the expression
differs from ordinary coordinates by a fixed translation. -/
theorem local_translation (hi : Injective p) {t : I} {V : Set I} (hv : V ∈ 𝓝 t)
    {z : P.Space} {f : I → ℝ} (hc : ContinuousOn f V)
    (he : ∀ u ∈ V, p u = P.turn z (f u)) :
    ∀ᶠ s in 𝓝[≠] t, ∃ a : ℝ, ∀ᶠ u in 𝓝 s, u ∈ V ∧ p u = P.rows.base (a + f u) := by
  have hn : ∀ᶠ u in 𝓝[≠] t, f u ≠ 0 := by
    by_cases ht : f t = 0
    · filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds hv] with u hu hum
      intro huz
      apply hu
      apply hi
      rw [he u hum, he t (mem_of_mem_nhds hv), ht, huz]
    exact ((hc.continuousAt hv).tendsto.eventually_ne ht).filter_mono nhdsWithin_le_nhds
  filter_upwards [hn, mem_nhdsWithin_of_mem_nhds (interior_mem_nhds.mpr hv)] with s hs hs'
  have hm := mem_interior_iff_mem_nhds.mp hs'
  have hk := (hc.continuousAt hm).tendsto
  rcases lt_or_gt_of_ne hs with h | h
  · refine ⟨P.enter z, ?_⟩
    filter_upwards [hm, hk.eventually (gt_mem_nhds h)] with u hu ht
    exact ⟨hu, (he u hu).trans (P.negative z ht)⟩
  refine ⟨P.leave z, ?_⟩
  filter_upwards [hm, hk.eventually (lt_mem_nhds h)] with u hu ht
  exact ⟨hu, (he u hu).trans (P.positive z ht)⟩

end Pattern

end TopologyByExample.LineBridges
