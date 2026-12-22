/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SharedInterval
public import TopologyByExample.Theorems.CoherentLimits

/-!
# Irreducible sets and limits in a shared interval extension

If an ultrafilter contains an interval copy, its limit on that copy
specializes to every other limit. Otherwise its limits are determined
by projection to the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.SharedInterval

open Space

variable {K : Type} [TopologicalSpace K] (D : Set K)

/-- An irreducible closed set meeting a strip has its generic point there.
One missing every strip inherits a generic point from the original space. -/
theorem quasiSober_of_base [QuasiSober K] : QuasiSober (Space D) := by
  constructor
  intro F hi hc
  by_cases h : ∃ (i : Option D) (t : I), strip i t ∈ F
  · obtain ⟨i, t, ht⟩ := h
    refine ⟨strip i t, (isGenericPoint_iff_forall_closed hc ht).mpr ?_⟩
    intro T hT hmem y hy
    by_contra hn
    obtain ⟨_, hz, ⟨s, rfl⟩, hs⟩ := hi.2 _ _ (stripEmbedding i).isOpen_range hT.isOpen_compl
      ⟨_, ht, mem_range_self t⟩ ⟨_, hy, hn⟩
    have he : t = s :=
      (hi.isPreirreducible.preimage (stripEmbedding i)).subsingleton ht hz
    exact hs (he ▸ hmem)
  have horig : F ⊆ range old := by
    intro z hz
    cases z with
    | old x => exact ⟨x, rfl⟩
    | strip i t => exact (h ⟨i, t, hz⟩).elim
  have hi' : IsIrreducible (old ⁻¹' F) := by
    obtain ⟨z, hz⟩ := hi.nonempty
    obtain ⟨x, rfl⟩ := horig hz
    refine ⟨⟨x, hz⟩, ?_⟩
    rintro U V hu hv ⟨a, ha, hau⟩ ⟨b, hb, hbv⟩
    obtain ⟨y, hy, hyu, hyv⟩ := hi.2 _ _ (open_E D hu) (open_E D hv)
      ⟨old a, ha, hau⟩ ⟨old b, hb, hbv⟩
    obtain ⟨c, rfl⟩ := horig hy
    exact ⟨c, hy, hyu, hyv⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hi' (hc.preimage (oldEmbedding D).continuous)
  have hg := hx.image (oldEmbedding D).continuous
  rw [image_preimage_eq_of_subset horig, hc.closure_eq] at hg
  exact ⟨old x, hg⟩

/-- Hausdorff spaces in particular are quasi-sober. -/
theorem quasiSober [T2Space K] : QuasiSober (Space D) := quasiSober_of_base D

private theorem strip_limit (f : Ultrafilter (Space D)) {i : Option D} {t : I}
    (ht : f.toFilter ≤ 𝓝 (strip i t)) {z : Space D} (hz : f.toFilter ≤ 𝓝 z) :
    SpecLE z (strip i t) := by
  have hi := ht ((stripEmbedding i).isOpen_range.mem_nhds (mem_range_self t))
  apply specLE_iff_specializes.mpr
  cases z with
  | old x =>
    cases i with
    | none => exact common D t x
    | some d =>
      refine specializes_iff_forall_open.mpr fun W hw hx ↦ ?_
      have hx := hz ((open_E D hw.1).mem_nhds hx)
      obtain ⟨_, ⟨s, rfl⟩, hs⟩ := Filter.nonempty_of_mem (inter_mem hi hx)
      exact hw.2.2.2 d hs t
  | strip j s =>
    have hj := hz ((stripEmbedding j).isOpen_range.mem_nhds (mem_range_self s))
    obtain ⟨_, ⟨a, rfl⟩, b, he⟩ := Filter.nonempty_of_mem (inter_mem hi hj)
    cases he
    suffices h : t = s by rw [h]
    by_contra hne
    obtain ⟨U, V, hu, hv, htu, hsv, hd⟩ := t2_separation hne
    have h₁ := ht (((stripEmbedding i).isOpenMap _ hu).mem_nhds (mem_image_of_mem _ htu))
    have h₂ := hz (((stripEmbedding i).isOpenMap _ hv).mem_nhds (mem_image_of_mem _ hsv))
    obtain ⟨_, ⟨u, hu', rfl⟩, v, hv', he⟩ := Filter.nonempty_of_mem (inter_mem h₁ h₂)
    exact disjoint_left.mp hd hu' ((stripEmbedding i).injective he ▸ hv')

/-- A strip in the ultrafilter supplies a greatest limit by compactness.
If no strip belongs to it, project to the base to find a common upper limit. -/
theorem directed_of_base (hK : DirectedUltrafilterLimits K) :
    DirectedUltrafilterLimits (Space D) := by
  intro f a b ha hb
  by_cases h : ∃ i : Option D, range (strip i) ∈ f
  · obtain ⟨i, hi⟩ := h
    obtain ⟨_, ⟨t, rfl⟩, ht⟩ :=
      (isCompact_range (stripEmbedding i).continuous).ultrafilter_le_nhds' f hi
    exact ⟨_, ht, strip_limit D f ht ha, strip_limit D f ht hb⟩
  have horig (z : Space D) (hz : f.toFilter ≤ 𝓝 z) : ∃ x, old x = z := by
    cases z with
    | old x => exact ⟨x, rfl⟩
    | strip i t =>
      exact (h ⟨i, hz ((stripEmbedding i).isOpen_range.mem_nhds (mem_range_self t))⟩).elim
  obtain ⟨x, rfl⟩ := horig a ha
  obtain ⟨y, rfl⟩ := horig b hb
  let q : Space D → K
    | old z => z
    | strip none _ => x
    | strip (some d) _ => d.val
  have hm : (range (strip none))ᶜ ∈ f.toFilter :=
    Ultrafilter.compl_mem_iff_notMem.mpr (fun h' ↦ h ⟨none, h'⟩)
  have hq (z : K) : (f.map q).toFilter ≤ 𝓝 z ↔ f.toFilter ≤ 𝓝 (old z) := by
    change Tendsto q f.toFilter (𝓝 z) ↔ _
    rw [tendsto_nhds, (basis_old D z).ge_iff]
    constructor
    · rintro hz U ⟨hu, hzu⟩
      refine mem_of_superset (hz U hu hzu) ?_
      rintro (w | ⟨(_ | d), t⟩) hw
      · exact hw
      · exact trivial
      · exact hw
    · intro hz U hu hzu
      refine mem_of_superset (inter_mem (hz U ⟨hu, hzu⟩) hm) ?_
      rintro (w | ⟨(_ | d), t⟩) ⟨hw, hw'⟩
      · exact hw
      · exact (hw' (mem_range_self t)).elim
      · exact hw
  obtain ⟨z, hz, hx, hy⟩ := hK (f.map q) x y ((hq x).mpr ha) ((hq y).mpr hb)
  exact ⟨_, (hq z).mp hz, specLE_iff_specializes.mpr
    ((specLE_iff_specializes.mp hx).map (oldEmbedding D).continuous),
    specLE_iff_specializes.mpr ((specLE_iff_specializes.mp hy).map (oldEmbedding D).continuous)⟩

/-- Uniqueness of limits in a Hausdorff base suffices for coherence of the extension. -/
theorem coherent [T2Space K] : CoherentSpace (Space D) := by
  apply DirectedUltrafilterLimits.coherentSpace
  apply directed_of_base
  intro f x y hx hy
  obtain rfl := eq_of_nhds_neBot (neBot_of_le (le_inf hx hy))
  exact ⟨_, hx, specLE_refl _, specLE_refl _⟩

end TopologyByExample.SharedInterval
