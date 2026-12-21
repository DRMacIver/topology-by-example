/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Compact-open group operations on a space with two invariant layers

Suppose a compact set meets the closed layer in only finitely many points.
Prescribing their images in an open target also controls all their generalizations.
If the remainder is compact, it gives a compact-open test on the open layer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample

/-- The homeomorphisms of both layers carry the compact-open topology. -/
local instance twoLayerTopology {X : Type} [TopologicalSpace X] :
    TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X

/-- Lift continuity of the group operations on an invariant open subspace to the
whole space. On its complement assume locally constant point evaluations, finite
intersections with compact sets and compact remainders after deleting the
generalizations of the points in those intersections. -/
theorem compactOpen_of_two_layers {Y : Type} [TopologicalSpace Y] (S : Set Y)
    (ho : IsOpen Sᶜ) (hinv : ∀ (e : Y ≃ₜ Y) y, e y ∈ S ↔ y ∈ S)
    (ha : ∀ (e : Y ≃ₜ Y) y, y ∈ S → ∀ᶠ g in @nhds _ (compactOpenHomeoTopology Y) e, g y = e y)
    (hfin : ∀ K : Set Y, IsCompact K → (K ∩ S).Finite)
    (hc : ∀ K : Set Y, IsCompact K → IsCompact (K \ {z | ∃ s ∈ K ∩ S, z ⤳ s}))
    (hg : CompactOpenHomeoGroup ↥(Sᶜ)) : CompactOpenHomeoGroup Y := by
  let r (e : Y ≃ₜ Y) : ↥(Sᶜ) ≃ₜ ↥(Sᶜ) := e.subtype fun y ↦ (hinv e y).symm.not
  have hr : Continuous r := by
    rw [continuous_induced_rng, continuous_iff_continuousAt]
    intro e
    apply ContinuousMap.tendsto_nhds_compactOpen.mpr
    intro L hL W hW hLW
    have hm : MapsTo e.toContinuousMap (Subtype.val '' L) (Subtype.val '' W) := by
      rintro _ ⟨x, hx, rfl⟩
      exact ⟨r e x, hLW hx, rfl⟩
    have ht : Continuous (Homeomorph.toContinuousMap : (Y ≃ₜ Y) → C(Y, Y)) :=
      continuous_induced_dom
    filter_upwards [ht.continuousAt.tendsto (ContinuousMap.eventually_mapsTo
      (hL.image continuous_subtypeVal) (ho.isOpenMap_subtypeVal W hW) hm)] with g h
    intro x hx
    obtain ⟨y, hy, he⟩ := h (mem_image_of_mem _ hx)
    exact (show y = r g x from Subtype.ext he) ▸ hy
  have lift {Z : Type} [TopologicalSpace Z] {f : Z → (Y ≃ₜ Y)}
      (hf : Continuous (r ∘ f)) (hs : ∀ z s, s ∈ S → ∀ᶠ w in 𝓝 z, f w s = f z s) :
      Continuous f := by
    rw [continuous_induced_rng] at hf ⊢
    rw [continuous_iff_continuousAt]
    intro z
    apply ContinuousMap.tendsto_nhds_compactOpen.mpr
    intro K hK V hV hKV
    let L := K \ {x | ∃ s ∈ K ∩ S, x ⤳ s}
    have hsub : L ⊆ Sᶜ := fun x hx hxs ↦ hx.2 ⟨x, ⟨hx.1, hxs⟩, specializes_refl x⟩
    have hL : IsCompact ((Subtype.val : ↥(Sᶜ) → Y) ⁻¹' L) := by
      apply IsEmbedding.subtypeVal.isInducing.isCompact_preimage' (hc K hK)
      exact fun x hx ↦ ⟨⟨x, hsub hx⟩, rfl⟩
    have htest := ContinuousMap.tendsto_nhds_compactOpen.mp (hf.continuousAt (x := z)).tendsto
      _ hL _ (hV.preimage continuous_subtypeVal) (fun _ hx ↦ hKV hx.1)
    have he := (eventually_all_finite (hfin K hK)).mpr fun s hs' ↦ hs z s hs'.2
    filter_upwards [htest, he] with w hw hw'
    intro x hx
    by_cases hxL : x ∈ L
    · exact hw (x := ⟨x, hsub hxL⟩) hxL
    obtain ⟨s, hs', hxs⟩ := by_contra fun hn ↦ hxL ⟨hx, hn⟩
    apply (hxs.map (f w).continuous).mem_open hV
    rw [hw' s hs']
    exact hKV hs'.1
  constructor
  · refine lift ?_ ?_
    · exact hg.continuous_comp.comp (hr.prodMap hr)
    rintro ⟨h, k⟩ x hx
    filter_upwards [(continuous_fst.continuousAt (x := (h, k))).tendsto (ha h x hx),
      (continuous_snd.continuousAt (x := (h, k))).tendsto (ha k (h x) ((hinv h x).mpr hx))]
      with q hq hr'
    change q.2 (q.1 x) = k (h x)
    rw [show q.1 x = h x from hq, show q.2 (h x) = k (h x) from hr']
  · refine lift ?_ ?_
    · exact hg.continuous_symm.comp hr
    intro h x hx
    filter_upwards [ha h (h.symm x) ((hinv h.symm x).mpr hx)] with k hk
    exact k.symm_apply_eq.mpr (by simpa using hk.symm)

end TopologyByExample
