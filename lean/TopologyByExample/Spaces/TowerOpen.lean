/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TowerSigns
public import TopologyByExample.Spaces.DenseDyadic
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import all TopologyByExample.Spaces.TowerSigns
import all TopologyByExample.Spaces.TowerLocal

/-!
# Inverse evaluation on the circle tower

Every point above a circle has an antipodal pair of generalizations on
that circle. Near the identity the images of all these pairs still lie in
the saturations of disjoint arcs. Thus no point above the circle can map
to the circle or below it. A compact-open test on the complementary arc
then gives inverse continuity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CircleTower

attribute [local instance] locallyCompact compactOpenHomeoTopology

private theorem antipodes {i : ℤ} {z : Space} (h : i < z.index) :
    ∃ a : Circle, level i a ⤳ z ∧ level i (-a) ⤳ z := by
  obtain ⟨f, he, hf⟩ := rotations z.index 1 z.point
  rw [mul_one] at he
  have hs := along hf (show i + 1 ≤ z.index by omega)
  rw [he, hf i] at hs
  have hs' : level (i + 1) (f i ^ 2) ⤳ z := hs
  have both (a : Circle) : level i a ⤳ level (i + 1) (a ^ 2) :=
    specializes_iff_forall_open.mpr fun _ ho hx ↦ ho.2 i a hx
  have hneg : (-f i) ^ 2 = f i ^ 2 := by
    apply Subtype.ext
    simp
  exact ⟨f i, (both _).trans hs', (both _).trans (hneg.symm ▸ hs')⟩

private def separated (i : ℤ) (x y : Space) : Prop :=
  ∃ U V : Set Circle, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ x ∈ sat i U ∧ y ∈ sat i V

private theorem trace_mem {i : ℤ} {x : Space} {a : Circle} {U : Set Circle}
    (hx : x ⤳ level i a) (hs : x ∈ sat i U) : a ∈ U := by
  obtain ⟨_, ⟨b, hb, rfl⟩, hy⟩ := mem_nhdsKer_iff_specializes.mp hs
  exact (unique_level hx.pure_le_nhds hy.pure_le_nhds).symm ▸ hb

private theorem bound {i : ℤ} {g : C(Space, Space)}
    (h : ∀ a : Circle, separated i (g (level i a)) (g (level i (-a))))
    {V : Set Circle} {z : Space} (hz : g z ∈ sat i V) : z.index ≤ i := by
  by_contra! hi
  obtain ⟨a, ha, hb⟩ := antipodes hi
  obtain ⟨U, W, -, -, hd, hu, hw⟩ := h a
  obtain ⟨_, ⟨b, -, rfl⟩, hs⟩ := mem_nhdsKer_iff_specializes.mp hz
  exact disjoint_left.mp hd (trace_mem ((ha.map g.continuous).trans hs) hu)
    (trace_mem ((hb.map g.continuous).trans hs) hw)

private theorem near (i : ℤ) : ∀ᶠ g in 𝓝 (ContinuousMap.id Space),
    ∀ a : Circle, separated i (g (level i a)) (g (level i (-a))) := by
  let S : Set (C(Space, Space) × Circle) :=
    {p | separated i (p.1 (level i p.2)) (p.1 (level i (-p.2)))}
  have hs : IsOpen S := by
    apply isOpen_iff_forall_mem_open.mpr
    rintro p ⟨U, V, hu, hv, hd, hp, hq⟩
    have hf : Continuous (fun q : C(Space, Space) × Circle ↦ q.1 (level i q.2)) :=
      continuous_eval.comp (continuous_fst.prodMk ((level i).continuous.comp continuous_snd))
    have hg : Continuous (fun q : C(Space, Space) × Circle ↦ q.1 (level i (-q.2))) :=
      continuous_eval.comp (continuous_fst.prodMk ((level i).continuous.comp continuous_snd.neg))
    exact ⟨_, fun _ h ↦ ⟨U, V, hu, hv, hd, h⟩,
      ((sat_open i hu).preimage hf).inter ((sat_open i hv).preimage hg), hp, hq⟩
  have hsub : {ContinuousMap.id Space} ×ˢ (univ : Set Circle) ⊆ S := by
    rintro ⟨g, x⟩ ⟨hg, -⟩
    change g = ContinuousMap.id Space at hg
    subst g
    obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation (Circle.neg_ne_self x).symm
    exact ⟨U, V, hu, hv, hd, subset_nhdsKer (mem_image_of_mem (level i) hx),
      subset_nhdsKer (mem_image_of_mem (level i) hy)⟩
  obtain ⟨A, B, ha, -, ha', hb, h⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ hs hsub
  filter_upwards [ha.mem_nhds (ha' rfl)] with g hg x
  exact h (show (g, x) ∈ A ×ˢ B from ⟨hg, hb (mem_univ x)⟩)

private theorem control (x : Space) {U : Set Space} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set Space, IsOpen V ∧ x ∈ V ∧
      ∀ᶠ g : C(Space, Space) in 𝓝 (ContinuousMap.id Space), g ⁻¹' V ⊆ U := by
  obtain ⟨i, a⟩ := x
  let W := level i ⁻¹' U
  have hw : IsOpen W := ho.preimage (level i).continuous
  obtain ⟨K, hk, hs, hc⟩ := local_compact_nhds (hw.mem_nhds (show a ∈ W from hx))
  have hkc := hc.isClosed.isOpen_compl
  have ht : MapsTo (ContinuousMap.id Space) (level i '' Wᶜ) (sat i Kᶜ) :=
    (image_mono (compl_subset_compl.mpr hs)).trans subset_nhdsKer
  refine ⟨sat i (interior K), sat_open i isOpen_interior,
    subset_nhdsKer (mem_image_of_mem (level i) (mem_interior_iff_mem_nhds.mpr hk)), ?_⟩
  have hd := sat_disjoint i isOpen_interior hkc (disjoint_compl_right.mono_left interior_subset)
  filter_upwards [near i, ContinuousMap.eventually_mapsTo
    (hw.isClosed_compl.isCompact.image (level i).continuous) (sat_open i hkc) ht] with g hg hm
  intro z hz
  obtain ⟨b, hb⟩ := forward z (bound hg hz)
  apply hb.mem_open ho
  by_contra hn
  have he : g (level i b) ∈ sat i Kᶜ := hm (mem_image_of_mem (level i) (show b ∈ Wᶜ from hn))
  exact disjoint_left.mp hd hz ((hb.map g.continuous).mem_open (sat_open i hkc) he)

/-- Antipodal separation on compact levels makes inverse evaluation continuous. -/
theorem compactOpen : CompactOpenHomeoGroup Space := by
  constructor
  · rw [continuous_induced_rng]
    have hc : Continuous (fun p : (Space ≃ₜ Space) × (Space ≃ₜ Space) ↦
        (p.1.toContinuousMap, p.2.toContinuousMap)) :=
      (continuous_induced_dom.comp continuous_fst).prodMk
        (continuous_induced_dom.comp continuous_snd)
    exact ContinuousMap.continuous_comp'.comp hc
  rw [continuous_induced_rng]
  apply ContinuousMap.continuous_of_continuous_uncurry
  refine continuous_def.mpr fun U hu ↦ isOpen_prod_iff.mpr ?_
  intro f x hx
  let r (g : Space ≃ₜ Space) := g.toContinuousMap.comp f.symm.toContinuousMap
  have hr : Continuous r :=
    (ContinuousMap.continuous_precomp f.symm.toContinuousMap).comp continuous_induced_dom
  have ht := hr.tendsto f
  rw [show r f = ContinuousMap.id Space from ContinuousMap.ext f.apply_symm_apply] at ht
  obtain ⟨V, hv, hxv, h⟩ := control x (hu.preimage f.symm.continuous) hx
  obtain ⟨W, hw, hwo, hf⟩ := mem_nhds_iff.mp (ht.eventually h)
  refine ⟨W, V, hwo, hv, hf, hxv, ?_⟩
  rintro ⟨g, y⟩ ⟨hg, hy⟩
  have he : r g (f (g.symm y)) = y := by
    change g (f.symm (f (g.symm y))) = y
    rw [f.symm_apply_apply, g.apply_symm_apply]
  have hm : f (g.symm y) ∈ f.symm ⁻¹' U := hw hg (show r g (f (g.symm y)) ∈ V by rwa [he])
  exact (show g.symm y ∈ U by simpa using hm)

end TopologyByExample.CircleTower
