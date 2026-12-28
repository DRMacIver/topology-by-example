/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.SparseTwin014

/-!
# Injective paths in the cofinite-point extension

Changing the last value of an injective path to the new point preserves
continuity. This supplies paths between distinct components of the old space,
even though no embedded arc can have the new point as an endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology unitInterval

namespace TopologyByExample.CofinitePoint

variable {X : Type*} [TopologicalSpace X]

private theorem replace_target {x y : X} (p : Path x y) (hp : Function.Injective p) :
    ∃ q : Path (base x) point, Function.Injective q ∧
      ∀ t, q t = point ∨ q t = base (p t) := by
  classical
  let f (t : I) : CofinitePoint X := if t = 1 then point else base (p t)
  have hi : Function.Injective f := by
    intro s t h
    unfold f at h
    split_ifs at h with hs ht ht
    · exact hs.trans ht.symm
    exact hp (base_injective h)
  have hc : Continuous f := by
    apply continuous_def.mpr
    intro U hu
    by_cases hpt : point ∈ U
    · apply isClosed_compl_iff.mp
      rw [← preimage_compl]
      exact ((hu.2 hpt).preimage hi.injOn).isClosed
    have he : f ⁻¹' U = {1}ᶜ ∩ p ⁻¹' (base ⁻¹' U) := by
      ext t
      by_cases ht : t = 1
      · simp only [f, ht, mem_preimage, ite_true, hpt, mem_inter_iff, mem_compl_iff,
          mem_singleton_iff, not_true_eq_false, false_and]
      simp only [f, ht, ite_false, mem_preimage, mem_inter_iff, mem_compl_iff, mem_singleton_iff,
        not_false_eq_true, true_and]
    rw [he]
    exact isOpen_compl_singleton.inter (hu.1.preimage p.continuous)
  refine ⟨⟨⟨f, hc⟩, ?_, ?_⟩, hi, fun t ↦ ?_⟩
  · change f 0 = _
    rw [show f 0 = base (p 0) from ite_eq_right zero_ne_one, p.source]
  · exact ite_eq_left rfl
  change f t = _ ∨ f t = _
  unfold f
  split
  · exact Or.inl rfl
  exact Or.inr rfl

/-- One can join the extra point by replacing the endpoint of any injective path. -/
theorem injectively_of_injectively [Nontrivial X] [InjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace (CofinitePoint X) := by
  have leg (x : X) : ∃ p : Path (base x) point, Function.Injective p := by
    obtain ⟨y, hy⟩ := exists_ne x
    obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hy.symm
    obtain ⟨q, hq, _⟩ := replace_target p hp
    exact ⟨q, hq⟩
  constructor
  rintro (_ | x) (_ | y) h
  · exact (h rfl).elim
  · obtain ⟨p, hp⟩ := leg y
    exact ⟨p.symm, hp.comp unitInterval.symm_bijective.injective⟩
  · exact leg x
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y
    (fun e ↦ h (congrArg base e))
  exact ⟨p.map openEmbedding.continuous, base_injective.comp hp⟩

section Local

variable [LocallyInjectivelyPathConnectedSpace X] (h : ¬HasIsolatedPoint X)
include h

private theorem leg_in {x : X} {V : Set X} (hv : IsOpen V) (hx : x ∈ V) :
    ∃ p : Path (base x) point, Function.Injective p ∧
      ∀ t, p t = point ∨ p t ∈ base '' V := by
  obtain ⟨W, hw, hxw, hsub, hi⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x V hv hx
  obtain ⟨y, hy, hne⟩ : ∃ y ∈ W, y ≠ x := by
    by_contra! hs
    exact h ⟨x, (eq_singleton_iff_unique_mem.mpr ⟨hxw, hs⟩ : W = {x}) ▸ hw⟩
  obtain ⟨p, hp⟩ := hi.exists_injective_path ⟨x, hxw⟩ ⟨y, hy⟩
    (fun e ↦ hne (congrArg Subtype.val e).symm)
  obtain ⟨q, hq, ht⟩ := replace_target (p.map continuous_subtypeVal)
    (Subtype.val_injective.comp hp)
  exact ⟨q, hq, fun t ↦ (ht t).imp_right fun e ↦ ⟨_, hsub (p t).property, e.symm⟩⟩

variable [T2Space X]

/-- Every open set containing the added point is injectively path connected. -/
theorem injectively_open {U : Set (CofinitePoint X)} (hu : IsOpen U) (hm : point ∈ U) :
    InjectivelyPathConnectedSpace U := by
  have leg {x : X} (hx : base x ∈ U) (V : Set X) (hv : IsOpen V) (hxv : x ∈ V) :
      ∃ p : Path (base x) point, Function.Injective p ∧ (∀ t, p t ∈ U) ∧
        ∀ t, p t = point ∨ p t ∈ base '' V := by
    obtain ⟨p, hp, ht⟩ := leg_in h (hu.1.inter hv) (show x ∈ _ from ⟨hx, hxv⟩)
    refine ⟨p, hp, fun t ↦ ?_, fun t ↦ ?_⟩
    · rcases ht t with he | ⟨y, hy, e⟩
      · exact he.symm ▸ hm
      exact e ▸ (show base y ∈ U from hy.1)
    exact (ht t).imp_right fun hm ↦ image_mono inter_subset_right hm
  constructor
  intro a b hab
  suffices ∃ p : Path a.val b.val, Function.Injective p ∧ ∀ t, p t ∈ U by
    obtain ⟨p, hp, ht⟩ := this
    exact ⟨⟨⟨fun t ↦ ⟨p t, ht t⟩, p.continuous.subtype_mk _⟩, Subtype.ext p.source,
      Subtype.ext p.target⟩, fun _ _ e ↦ hp (congrArg Subtype.val e)⟩
  rcases a with ⟨_ | x, hx⟩ <;> rcases b with ⟨_ | y, hy⟩
  · exact (hab rfl).elim
  · obtain ⟨p, hp, ht, _⟩ := leg hy univ isOpen_univ trivial
    exact ⟨p.symm, hp.comp unitInterval.symm_bijective.injective, fun _ ↦ ht _⟩
  · obtain ⟨p, hp, ht, _⟩ := leg hx univ isOpen_univ trivial
    exact ⟨p, hp, ht⟩
  have hne : x ≠ y := fun e ↦ hab (Subtype.ext (congrArg base e))
  obtain ⟨V, W, hv, hw, hxv, hyw, hd⟩ := t2_separation hne
  obtain ⟨p, hp, hpu, hpt⟩ := leg hx V hv hxv
  obtain ⟨q, hq, hqu, hqt⟩ := leg hy W hw hyw
  refine ⟨p.trans q.symm, injective_trans hp (hq.comp unitInterval.symm_bijective.injective)
    ?_, fun t ↦ ?_⟩
  · intro s t he
    rcases hpt s with hps | ⟨x', hx', ex⟩
    · exact hps
    rcases hqt (σ t) with hqt' | ⟨y', hy', ey⟩
    · exact he.trans hqt'
    have e := base_injective (ex.trans (he.trans ey.symm))
    exact (disjoint_left.mp hd hx' (e.symm ▸ hy')).elim
  · have ht : (p.trans q.symm) t ∈ range (p.trans q.symm) := ⟨t, rfl⟩
    rw [Path.trans_range] at ht
    rcases ht with ⟨s, hs⟩ | ⟨s, hs⟩
    · exact hs ▸ hpu s
    · exact hs ▸ (show q.symm s ∈ U from hqu _)

/-- The cofinite-point extension joins the old components by injective paths. -/
theorem injectively_of_locally : InjectivelyPathConnectedSpace (CofinitePoint X) :=
  (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ _)).mp
    (injectively_open h isOpen_univ trivial)

/-- Local injective path connectedness survives adjoining the cofinite point
to a Hausdorff space with no isolated points. -/
theorem locally_of_locally : LocallyInjectivelyPathConnectedSpace (CofinitePoint X) := by
  constructor
  rintro (_ | x) U hu hx
  · exact ⟨U, hu, hx, Subset.rfl, injectively_open h hu hx⟩
  obtain ⟨W, hw, hmem, hs, hi⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x _ hu.1 hx
  exact ⟨base '' W, openEmbedding.isOpenMap W hw, mem_image_of_mem base hmem,
    image_subset_iff.mpr hs,
    (Homeomorph.injectivelyPathConnectedSpace_iff
      (openEmbedding.isEmbedding.homeomorphImage W)).mp hi⟩

end Local

private theorem no_embedding {f : I → CofinitePoint X} (hp : f 0 = point)
    (he : IsEmbedding f) : False := by
  obtain ⟨U, V, hu, hv, h0, h1, hd⟩ := t2_separation (zero_ne_one : (0 : I) ≠ 1)
  obtain ⟨W, hw, rfl⟩ := he.isInducing.isOpen_iff.mp hu
  have hf : V.Finite := ((hw.2 (hp ▸ (show f 0 ∈ W from h0))).preimage
    he.injective.injOn).subset fun _ ht hw' ↦ disjoint_left.mp hd hw' ht
  have hc : IsClopen ({1} : Set I) :=
    ⟨isClosed_singleton, isOpen_singleton_of_finite_mem_nhds _ (hv.mem_nhds h1) hf⟩
  exact zero_ne_one (mem_singleton_iff.mp
    (show (0 : I) ∈ ({1} : Set I) by rw [hc.eq_univ (singleton_nonempty _)]; trivial))

/-- No embedded arc joins the cofinite point to any other point. -/
theorem not_arcConnected [Nonempty X] : ¬ArcConnectedSpace (CofinitePoint X) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨p, hp⟩ := h.exists_arc point (base x) (by intro e; cases e)
  exact no_embedding p.source hp

/-- Over an infinite space, no open neighbourhood of the new point is arc connected. -/
theorem not_locallyArcConnected [Infinite X] :
    ¬LocallyArcConnectedSpace (CofinitePoint X) := by
  intro h
  obtain ⟨U, hu, hx, _, ha⟩ := h.exists_open point univ isOpen_univ trivial
  obtain ⟨x, hmem⟩ := trace_nonempty hu ⟨point, hx⟩
  obtain ⟨p, hp⟩ := ha.exists_arc ⟨point, hx⟩ ⟨base x, hmem⟩
    (fun e ↦ by cases (show point = base x from congrArg Subtype.val e))
  exact no_embedding (congrArg Subtype.val p.source) (IsEmbedding.subtypeVal.comp hp)

end TopologyByExample.CofinitePoint
