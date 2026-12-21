/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RatioCompact
public import TopologyByExample.Theorems.RatioCover
public import TopologyByExample.Theorems.CoherentLimits

/-!
# Ultrafilter limits in the quotient of words with bounded ratios

Lift an ultrafilter near its first limit. The labels now lie in a finite
set, so the lift selects one translate of every other limit. A greatest
limit upstairs thus supplies a common generalisation downstairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RatioBlocks

variable {G : Type*} [Group G] [Countable G]

private theorem lift_at {u : Ultrafilter (Space G)} {x : Total G}
    (hx : u.toFilter ≤ 𝓝 (project x)) :
    ∃ v : Ultrafilter (Total G), v.toFilter ≤ 𝓝 x ∧ v.map project = u := by
  have h : NeBot (𝓝 x ⊓ comap project u.toFilter) := by
    rw [neBot_inf_comap_iff_map]
    exact neBot_of_le (le_inf (hx.trans (quotient_covering.isCoveringMap.isOpenMap.nhds_le x))
      le_rfl)
  obtain ⟨v, hv⟩ := exists_ultrafilter_iff.mpr h
  obtain ⟨ha, hb⟩ := le_inf_iff.mp hv
  exact ⟨v, ha, Ultrafilter.eq_of_le (map_le_iff_le_comap.mpr hb)⟩

private theorem injective_slice (n i : ℕ) (a : G) : InjOn project (slice n i a) := by
  rintro x hx y hy h
  obtain ⟨g, rfl⟩ := quotient_covering.apply_eq_iff_mem_orbit.mp h
  change (g • y).val.val n i = some a at hx
  rw [smul_val, show y.val.val n i = some a from hy, Option.map_some] at hx
  have : g = 1 := mul_right_cancel ((Option.some.inj hx).trans (one_mul a).symm)
  rw [this]
  exact one_smul G y

private theorem lift_other {v : Ultrafilter (Total G)} {x y : Total G}
    (hx : v.toFilter ≤ 𝓝 x) (hy : (v.map project).toFilter ≤ 𝓝 (project y)) :
    ∃ z : Total G, v.toFilter ≤ 𝓝 z ∧ project z = project y := by
  obtain ⟨m, hm⟩ := x.val.property
  obtain ⟨i, a, ha⟩ := hm.after m le_rfl
  obtain ⟨n, hn⟩ := y.val.property
  obtain ⟨j, b, hb⟩ := hn.after n le_rfl
  have hu : project ⁻¹' (project '' slice n j b) ∈ v.toFilter :=
    hy ((quotient_covering.isCoveringMap.isOpenMap _ (open_slice n j b)).mem_nhds
      (mem_image_of_mem _ (show y ∈ slice n j b from hb)))
  have h : ∀ᶠ t in v.toFilter, ∃ c ∈ (a * ·) '' D G m, t ∈ slice n j c := by
    filter_upwards [hx ((open_slice m i a).mem_nhds ha), hu] with t ht hu'
    obtain ⟨w, hw, he⟩ := hu'
    obtain ⟨g, rfl⟩ := quotient_covering.apply_eq_iff_mem_orbit.mp he.symm
    have hw' : (g • w).val.val n j = some (g * b) := by
      rw [smul_val, show w.val.val n j = some b from hw, Option.map_some]
    exact ⟨_, labels_subset ht ⟨n, j, hw'⟩, hw'⟩
  obtain ⟨c, -, hc⟩ := (Ultrafilter.eventually_exists_mem_iff
    ((finite (G := G) m).image (a * ·))).mp h
  let z := (c * b⁻¹) • y
  have hz : z ∈ slice n j c := by
    change ((c * b⁻¹) • y).val.val n j = some c
    rw [smul_val, hb, Option.map_some, inv_mul_cancel_right]
  refine ⟨z, ?_, project_smul _ _⟩
  rw [← show project z = project y from project_smul _ _] at hy
  intro U hU
  obtain ⟨V, hV, ho, hv⟩ := mem_nhds_iff.mp hU
  have hp : project ⁻¹' (project '' (V ∩ slice n j c)) ∈ v.toFilter :=
    hy ((quotient_covering.isCoveringMap.isOpenMap _ (ho.inter (open_slice n j c))).mem_nhds
      (mem_image_of_mem _ ⟨hv, hz⟩))
  filter_upwards [hc, hp] with w hw he
  obtain ⟨t, ⟨ht, ht'⟩, he⟩ := he
  exact (injective_slice n j c ht' hw he) ▸ hV ht

/-- The limits downstairs lift simultaneously into one ultrafilter upstairs. -/
theorem coherent : CoherentSpace (Space G) := by
  apply DirectedUltrafilterLimits.coherentSpace
  intro u a b ha hb
  obtain ⟨x, rfl⟩ := quotient_covering.surjective a
  obtain ⟨y, rfl⟩ := quotient_covering.surjective b
  obtain ⟨v, hx, rfl⟩ := lift_at ha
  obtain ⟨z, hz, he⟩ := lift_other hx hb
  obtain ⟨w, hw, hg⟩ := greatest_limit hx
  refine ⟨project w, (quotient_covering.continuous.tendsto w).mono_left hw, ?_, ?_⟩
  · exact specLE_iff_specializes.mpr ((hg x hx).map quotient_covering.continuous)
  · rw [← he]
    exact specLE_iff_specializes.mpr ((hg z hz).map quotient_covering.continuous)

/-- Images of compact open neighbourhoods give a compact neighbourhood basis. -/
theorem locallyCompact : LocallyCompactSpace (Space G) := by
  have := total_locallyCompact (G := G)
  exact quotient_covering.isOpenQuotientMap.locallyCompactSpace

/-- Quasi-sobriety descends along the covering charts. -/
theorem quasiSober : QuasiSober (Space G) := by
  have : QuasiSober (Total G) := total_quasiSober
  have hq := quotient_covering (G := G)
  let e := hq.isLocalHomeomorph.localInverseAt
  have hc : ⋃ x, (e x).source = univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨x, rfl⟩ := hq.surjective y
    exact mem_iUnion.mpr ⟨x, hq.isLocalHomeomorph.apply_self_mem_localInverseAt_source⟩
  apply (IsOpenCover.of_sets (fun x ↦ (e x).open_source) hc).quasiSober_iff_forall.mpr
  intro x
  have : QuasiSober (e x).target := (e x).open_target.isOpenEmbedding_subtypeVal.quasiSober
  exact (e x).toHomeomorphSourceTarget.isOpenEmbedding.quasiSober

end TopologyByExample.RatioBlocks
