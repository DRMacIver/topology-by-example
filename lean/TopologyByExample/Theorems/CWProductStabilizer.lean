/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWThetaProductsStabilizer
public import TopologyByExample.Theorems.PolishSpacesExclusionsV3
public import TopologyByExample.Theorems.Category

/-!
# Point stabilizers of homogeneous compact connected CW complexes

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X] [CWComplexSpace X] [CompactSpace X]
  [h : HomogeneousSpace X] [PreconnectedSpace X] [Nontrivial X]

/-- A compact connected homogeneous CW complex has no cut points. A cut
point would force a compatible linear order. Deleting its minimum preserves
connectedness, which is incompatible with homogeneity in that case. -/
theorem homogeneous_noCut (p : X) : IsPreconnected ({p}ᶜ : Set X) := by
  by_contra hn
  have : LocallyConnectedSpace X := cw_locallyConnected
  have : MetrizableSpace X := cw_compact_metrizable
  have : SeparableSpace X := cw_compact_separable
  have : IsCompletelyMetrizableSpace X :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  obtain ⟨o, ho⟩ :=
    PolishSpaces.connected_locallyConnected_homogeneous_polish_of_cutPoint_linearlyOrderable
      ⟨p, hn⟩
  obtain ⟨m, -, hm⟩ :=
    isCompact_univ.exists_isMinOn (univ_nonempty (α := X)) continuous_id.continuousOn
  have hmin (x : X) : m ≤ x := hm (mem_univ x)
  obtain ⟨g, hg⟩ := h.out m p
  have he : g '' ({m}ᶜ : Set X) = {p}ᶜ := by
    rw [← hg, Set.image_compl_eq g.bijective, image_singleton]
  apply hn
  rw [← he]
  apply IsPreconnected.image _ g g.continuous.continuousOn
  rintro U V hU hV hc ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
  let f (t : X) := max (min x y) t
  have hf : Continuous f := continuous_const.max continuous_id
  have hmxy : m < min x y := lt_min ((hmin x).lt_of_ne (Ne.symm hx))
    ((hmin y).lt_of_ne (Ne.symm hy))
  have hs : range f ⊆ ({m}ᶜ : Set X) := by
    rintro _ ⟨t, rfl⟩
    exact (hmxy.trans_le (le_max_left _ t)).ne'
  obtain ⟨w, hw, hv⟩ := isPreconnected_range hf U V hU hV (hs.trans hc)
    ⟨x, ⟨x, max_eq_right (min_le_left _ _)⟩, hxu⟩
    ⟨y, ⟨y, max_eq_right (min_le_right _ _)⟩, hyv⟩
  exact ⟨w, hs hw, hv⟩

/-- On a nontrivial compact connected homogeneous CW complex, a point
stabilizer acts transitively on its complement. -/
theorem finiteStabilizerOrbits_of_homogeneous (p : X) : FiniteStabilizerOrbits p := by
  classical
  have : T2Space X := cw_t2
  have : FiniteDimensionalSpace X := cw_compact_finiteDimensional
  have hs : StronglyLocallyHomogeneousSpace X :=
    cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous
  obtain ⟨a, ha⟩ := exists_ne p
  let R (x : X) := ∃ f : X ≃ₜ X, f p = p ∧ f a = x
  have hloc (x : X) (hx : x ≠ p) :
      ∀ᶠ y in 𝓝 x, y ≠ p ∧ (R x ↔ R y) := by
    obtain ⟨U, ho, hu, hsub, ht⟩ := hs.out x {p}ᶜ isClosed_singleton.isOpen_compl hx
    apply Filter.Eventually.mono (ho.mem_nhds hu)
    intro y hy
    have hp : p ∉ U := fun h ↦ hsub h rfl
    obtain ⟨g, hg, hfix⟩ := ht x hu y hy
    refine ⟨hsub hy, ?_, ?_⟩
    · rintro ⟨f, hf, hfa⟩
      exact ⟨f.trans g, by simp [hf, hfix p hp], by simp [hfa, hg]⟩
    · rintro ⟨f, hf, hfa⟩
      exact ⟨f.trans g.symm, by simp [hf, g.symm_apply_eq.mpr (hfix p hp).symm],
        by simp [hfa, g.symm_apply_eq.mpr hg.symm]⟩
  let S : Set X := {x | x ≠ p ∧ R x}
  let T : Set X := {x | x ≠ p ∧ ¬R x}
  have hs : IsOpen S := isOpen_iff_mem_nhds.mpr fun x hx ↦
    (hloc x hx.1).mono fun y hy ↦ ⟨hy.1, hy.2.mp hx.2⟩
  have ht : IsOpen T := isOpen_iff_mem_nhds.mpr fun x hx ↦
    (hloc x hx.1).mono fun y hy ↦ ⟨hy.1, mt hy.2.mpr hx.2⟩
  refine ⟨{p, a}, by simp, fun x ↦ ?_⟩
  by_cases hx : x = p
  · exact ⟨p, by simp, Homeomorph.refl _, rfl, hx.symm⟩
  refine ⟨a, by simp, show R x from ?_⟩
  by_contra hn
  have hc : ({p}ᶜ : Set X) ⊆ S ∪ T :=
    fun z hz ↦ (em (R z)).imp (fun h ↦ ⟨hz, h⟩) fun h ↦ ⟨hz, h⟩
  obtain ⟨z, _, hz, hz'⟩ := homogeneous_noCut p S T hs ht hc
    ⟨a, ha, ha, Homeomorph.refl X, rfl, rfl⟩ ⟨x, hx, hx, hn⟩
  exact hz'.2 hz.2

end TopologyByExample.CWComplexes
