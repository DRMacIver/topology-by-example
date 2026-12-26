/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TripleArrow.Fibres

/-!
# Compact neighbourhoods in the family of triple arrows

Start with a compact rectangle about a point p at height y. The vertical
part consists of whole chains at nearby heights, but only p at height y
in its own fibre. Enlarge this rectangle at height y by including the
middle points of the other fibres in the rectangle. These additional
points together with p form a continuous image of the horizontal part.
The resulting set is a compact neighbourhood in the coarser topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.TripleArrowFibres

open TripleArrow

variable {C : Type*} [TopologicalSpace C] [T1Space C]

private noncomputable def fill (t : C) (x : TripleArrow) (s : C) : TripleArrowFibres C := by
  classical
  exact if s = t then mk t x else mk s (mid (height x))

private theorem continuous_fill (t : C) (x : TripleArrow) : Continuous (fill t x) := by
  classical
  apply continuous_iff_continuousAt.mpr
  intro s
  by_cases h : s = t
  · subst s
    refine continuousAt_def.mpr fun U hu ↦ ?_
    obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp hu
    have hx : mk t x ∈ V := by simpa [fill] using hm
    filter_upwards [eventually_nhdsWithin_iff.mp (ho.2 t x hx)] with u h
    apply hv
    by_cases e : u = t
    · rwa [fill, ite_eq_left e]
    · rw [fill, ite_eq_right e]
      exact h e
  · have hc : Continuous (fun u : C ↦ mk u (mid (height x))) :=
      continuous_pack.comp (continuous_id.prodMk continuous_const)
    refine hc.continuousAt.congr ?_
    filter_upwards [isClosed_singleton.isOpen_compl.mem_nhds
      (show s ∈ ({t}ᶜ : Set C) from h)] with u hu
    exact (ite_eq_right hu).symm

private def patch (t : C) (x : TripleArrow) (B : Set C) (T : Set TripleArrow) :
    Set (TripleArrowFibres C) :=
  {p | p.base ∈ B ∧ (p.value ∈ T ∨ p.base ≠ t ∧ p.value = mid (height x))}

private theorem compact_patch {t : C} {x : TripleArrow} {B : Set C} {T : Set TripleArrow}
    (hb : IsCompact B) (hc : IsCompact T) (hx : x ∈ T) :
    IsCompact (patch t x B T) := by
  classical
  have he : patch t x B T = pack '' (B ×ˢ T) ∪ fill t x '' B := by
    ext ⟨s, y⟩
    constructor
    · rintro ⟨hs, hy | ⟨hne, he⟩⟩
      · exact Or.inl ⟨(s, y), ⟨hs, hy⟩, rfl⟩
      · exact Or.inr ⟨s, hs, by change y = _ at he; rw [fill, ite_eq_right hne, he]⟩
    · rintro (⟨⟨s, y⟩, h, he⟩ | ⟨s, hs, he⟩)
      · cases he
        exact ⟨h.1, Or.inl h.2⟩
      · rw [← he, fill]
        split
        · subst s
          exact ⟨hs, Or.inl hx⟩
        · rename_i h
          exact ⟨hs, Or.inr ⟨h, rfl⟩⟩
  rw [he]
  exact ((hb.prod hc).image continuous_pack).union (hb.image (continuous_fill t x))

private theorem open_patch {t : C} {x : TripleArrow} {B : Set C} {T : Set TripleArrow}
    (hb : IsOpen B) (ho : IsOpen T)
    (hs : ∀ y ∈ T, height y ≠ height x → mid (height y) ∈ T) :
    IsOpen (patch t x B T) := by
  constructor
  · have he : pack ⁻¹' patch t x B T =
        B ×ˢ T ∪ (B \ {t}) ×ˢ {mid (height x)} := by
      ext ⟨s, y⟩
      simp [pack, patch, and_or_left, and_assoc]
    rw [he]
    exact (hb.prod ho).union ((hb.sdiff isClosed_singleton).prod (isOpen_mid _))
  · rintro s y ⟨hs', hy⟩
    have h : ∀ᶠ u in 𝓝[≠] s, u ≠ t := by
      by_cases he : s = t
      · subst s
        exact self_mem_nhdsWithin
      · exact mem_nhdsWithin_of_mem_nhds (isClosed_singleton.isOpen_compl.mem_nhds he)
    filter_upwards [h, mem_nhdsWithin_of_mem_nhds (hb.mem_nhds hs')] with u hu hub
    refine ⟨hub, ?_⟩
    rcases hy with hy | ⟨_, he⟩
    · by_cases he : height y = height x
      · exact Or.inr ⟨hu, congrArg mid he⟩
      · exact Or.inl (hs y hy he)
    · change y = _ at he
      exact Or.inr ⟨hu, by rw [he]; rfl⟩

private theorem small_neighbourhood {t : C} {x : TripleArrow}
    {B : Set C} {S : Set TripleArrow} {K : Set unitInterval}
    (hb : B ∈ 𝓝 t) (hs : IsClopen S) (hx : x ∈ S)
    (hmid : ∀ y ∈ S, height y ≠ height x → mid (height y) ∈ S) (hk : K ∈ 𝓝 (height x)) :
    patch t x B (S ∩ height ⁻¹' K) ∈ 𝓝 (mk t x) := by
  have ho : IsOpen (patch t x (interior B) (S ∩ height ⁻¹' interior K)) :=
    open_patch isOpen_interior (hs.2.inter (isOpen_interior.preimage continuous_height))
      (fun y hy he ↦ ⟨hmid y hy.1 he, hy.2⟩)
  refine mem_of_superset (ho.mem_nhds ⟨mem_interior_iff_mem_nhds.mpr hb, Or.inl
    ⟨hx, mem_interior_iff_mem_nhds.mpr hk⟩⟩) ?_
  rintro p ⟨hp, hv | hv⟩
  · exact ⟨interior_subset hp, Or.inl ⟨hv.1, preimage_mono interior_subset hv.2⟩⟩
  · exact ⟨interior_subset hp, Or.inr hv⟩

public instance [LocallyCompactSpace C] : LocallyCompactSpace (TripleArrowFibres C) := by
  refine ⟨fun ⟨t, x⟩ U hU ↦ ?_⟩
  obtain ⟨W, hw, ho, hm⟩ := mem_nhds_iff.mp hU
  obtain ⟨B, T, hb, ht, hT, hx, hsub⟩ := mem_nhds_prod_iff'.mp
    (ho.1.mem_nhds (show (t, x) ∈ pack ⁻¹' W from hm))
  have hfill : ∀ᶠ s in 𝓝 t, s ≠ t → mk s (mid (height x)) ∈ W :=
    eventually_nhdsWithin_iff.mp (ho.2 t x hm)
  obtain ⟨D, hd, hdb, hdc⟩ := local_compact_nhds (inter_mem (hb.mem_nhds ht) hfill)
  obtain ⟨S, hs, hxs, he, hmid⟩ := exists_side x
  have hc : IsClosed (height '' (S \ T)) :=
    ((hs.1.sdiff hT).isCompact.image continuous_height).isClosed
  have hn : height x ∉ height '' (S \ T) := by
    rintro ⟨z, ⟨hz, hz'⟩, h⟩
    exact hz' ((he z hz h).symm ▸ hx)
  obtain ⟨K, hk, hk', hkc⟩ := local_compact_nhds (hc.isOpen_compl.mem_nhds hn)
  refine ⟨_, small_neighbourhood hd hs hxs hmid hk, ?_,
    compact_patch hdc (hs.1.inter (hkc.isClosed.preimage continuous_height)).isCompact
      ⟨hxs, show height x ∈ K from mem_of_mem_nhds hk⟩⟩
  rintro ⟨s, y⟩ ⟨hsd, ⟨hy, hy'⟩ | ⟨hne, he⟩⟩
  · apply hw
    apply hsub (a := (s, y))
    exact ⟨(hdb hsd).1, by_contra fun h ↦ hk' hy' ⟨y, ⟨hy, h⟩, rfl⟩⟩
  · change y = _ at he
    subst y
    exact hw ((hdb hsd).2 hne)

end TopologyByExample.TripleArrowFibres
