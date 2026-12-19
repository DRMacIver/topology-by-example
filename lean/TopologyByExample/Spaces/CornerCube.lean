/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.WithTopology
public import TopologyByExample.Theorems.FixedMore
public import TopologyByExample.Theorems.PathToArc
import Mathlib.Tactic.TypeStar

/-!
# A cube with restricted neighbourhoods at a corner

Restrict complements of open neighbourhoods of the origin to countable unions
of coordinate lines and require them to be countable near the opposite corner.
Countable closed sets still test continuity of self-maps, so the fixed-point
property survives. Axis-parallel paths give local arcs, but no arc embeds
between the two corners.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.CornerCube

/-- The ordinary cube. -/
abbrev Cube := Fin 3 → I

/-- A set covered by countably many lines parallel to the coordinate axes. -/
def Thin (s : Set Cube) : Prop :=
  ∃ D : Set I, D.Countable ∧
    ∀ x ∈ s, ∀ i j : Fin 3, i ≠ j → x i ∈ D ∨ x j ∈ D

/-- Allowed omissions at the origin must also be countable near the opposite corner. -/
def Small (s : Set Cube) : Prop :=
  Thin s ∧ ∃ U : Set Cube, IsOpen U ∧ 1 ∈ U ∧ (s ∩ U).Countable

variable {s t : Set Cube}

/-- Every subset of a thin set is thin. -/
theorem Thin.mono (ht : Thin t) (h : s ⊆ t) : Thin s := by
  obtain ⟨D, hD, hd⟩ := ht
  exact ⟨D, hD, fun x hx ↦ hd x (h hx)⟩

/-- The union of two thin sets is thin. -/
theorem Thin.union (hs : Thin s) (ht : Thin t) : Thin (s ∪ t) := by
  obtain ⟨D, hD, hd⟩ := hs
  obtain ⟨E, hE, he⟩ := ht
  refine ⟨D ∪ E, hD.union hE, ?_⟩
  rintro x (hx | hx) i j hij
  · exact (hd x hx i j hij).imp Or.inl Or.inl
  · exact (he x hx i j hij).imp Or.inr Or.inr

/-- Allowed omissions are hereditary. -/
theorem Small.mono (ht : Small t) (h : s ⊆ t) : Small s := by
  obtain ⟨ht, U, hU, h1, hc⟩ := ht
  refine ⟨ht.mono h, U, hU, h1, hc.mono ?_⟩
  exact fun _ hx ↦ ⟨h hx.1, hx.2⟩

/-- Allowed omissions are closed under binary unions. -/
theorem Small.union (hs : Small s) (ht : Small t) : Small (s ∪ t) := by
  obtain ⟨hs, U, hU, h1, hc⟩ := hs
  obtain ⟨ht, V, hV, h2, hd⟩ := ht
  refine ⟨hs.union ht, U ∩ V, hU.inter hV, ⟨h1, h2⟩, (hc.union hd).mono ?_⟩
  rintro x ⟨h | h, hu, hv⟩
  · exact Or.inl ⟨h, hu⟩
  · exact Or.inr ⟨h, hv⟩

/-- Every countable set is an allowed omission. -/
theorem small_of_countable (hs : s.Countable) : Small s := by
  refine ⟨⟨⋃ i, (fun x : Cube ↦ x i) '' s, countable_iUnion fun _ ↦ hs.image _, ?_⟩,
    univ, isOpen_univ, mem_univ _, hs.mono inter_subset_left⟩
  intro x hx i j _
  exact Or.inl (mem_iUnion.mpr ⟨i, x, hx, rfl⟩)

/-- Coarsen the ordinary topology at the origin only. -/
@[instance_reducible] def topology : TopologicalSpace Cube where
  IsOpen s := IsOpen s ∧ (0 ∈ s → Small sᶜ)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ small_of_countable (by simp)⟩
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, fun h ↦ ?_⟩
    rw [compl_inter]
    exact (hs.2 h.1).union (ht.2 h.2)
  isOpen_sUnion S hS := by
    refine ⟨isOpen_sUnion (fun t ht ↦ (hS t ht).1), fun h ↦ ?_⟩
    obtain ⟨s, hs, h0⟩ := mem_sUnion.mp h
    exact ((hS s hs).2 h0).mono (compl_subset_compl.mpr (subset_sUnion_of_mem hs))

/-- The cube with restricted neighbourhoods at one corner. -/
abbrev Space := WithTopology Cube topology

private abbrev up : Cube → Space := WithTopology.toTopology topology
private abbrev down : Space → Cube := WithTopology.ofTopology

/-- Characterisation of open sets by their ordinary inverse images. -/
theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ IsOpen (WithTopology.toTopology topology ⁻¹' U) ∧
      (WithTopology.toTopology topology 0 ∈ U →
        Small (WithTopology.toTopology topology ⁻¹' U)ᶜ) := Iff.rfl

private theorem continuous_up : Continuous up := ⟨fun _ h ↦ (isOpen_iff.mp h).1⟩

private theorem open_down (hs : IsOpen s) (h : 0 ∈ s → Small sᶜ) :
    IsOpen (down ⁻¹' s) := ⟨hs, h⟩

private theorem closed_down (hs : IsClosed s) (h : Small s) :
    IsClosed (down ⁻¹' s) := by
  rw [← isOpen_compl_iff, ← preimage_compl]
  exact open_down hs.isOpen_compl (fun _ ↦ by simpa using h)

/-- The ordinary and modified cubes receive the same continuous maps from sequential
spaces. Countable closed subsets of the ordinary cube suffice to check this. -/
theorem continuous_of_sequential {X : Type*} [TopologicalSpace X] [SequentialSpace X]
    {f : X → Space} (hf : Continuous f) : Continuous (WithTopology.ofTopology ∘ f) := by
  rw [continuous_iff_isClosed]
  intro S hS
  apply IsSeqClosed.isClosed
  intro x p hx hxp
  obtain ⟨y, φ, hφ, hy⟩ := SeqCompactSpace.tendsto_subseq (down ∘ f ∘ x)
  have hsub : insert y (range ((down ∘ f ∘ x) ∘ φ)) ⊆ S := by
    refine insert_subset (hS.mem_of_tendsto hy (Eventually.of_forall fun n ↦ hx (φ n))) ?_
    exact range_subset_iff.mpr (fun n ↦ hx (φ n))
  have hc := closed_down hy.isCompact_insert_range.isClosed
    (small_of_countable ((countable_range _).insert _))
  exact hsub ((hc.preimage hf).mem_of_tendsto (hxp.comp hφ.tendsto_atTop)
    (Eventually.of_forall fun n ↦ Or.inr (mem_range_self n)))

/-- Every continuous self-map of the modified cube has a fixed point. -/
theorem fixedPointProperty : FixedPointProperty Space := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨x, hx⟩ := (fixedPoint_cube (Fin 3)).out _
    (continuous_of_sequential (hf.comp continuous_up))
  exact ⟨up x, WithTopology.ofTopology_injective topology hx⟩

private theorem open_uncountable {U : Set I} (ho : IsOpen U) (hu : U.Nonempty) :
    ¬U.Countable := by
  intro hc
  obtain ⟨a, b, hab, hsub⟩ := ho.exists_Ioo_subset hu
  have h : (Ioo (a : ℝ) (b : ℝ)).Countable := by
    refine (hc.image Subtype.val).mono ?_
    intro x hx
    have hx' : x ∈ I := ⟨a.property.1.trans hx.1.le, hx.2.le.trans b.property.2⟩
    exact ⟨⟨x, hx'⟩, hsub ⟨hx.1, hx.2⟩, rfl⟩
  have hcard := Cardinal.mk_le_aleph0_iff.mpr h.to_subtype
  rw [Cardinal.mk_Ioo_real (show (a : ℝ) < b from hab)] at hcard
  exact Cardinal.aleph0_lt_continuum.not_ge hcard

/-- No embedded arc joins the two opposite corners. -/
theorem not_arcConnectedSpace : ¬ArcConnectedSpace Space := by
  intro h
  have h01 : up 0 ≠ up 1 := (WithTopology.toTopology_injective topology).ne zero_ne_one
  obtain ⟨p, hp⟩ := h.exists_arc _ _ h01
  obtain ⟨U, V, hu, hv, h0, h1, hd⟩ := t2_separation (zero_ne_one : (0 : I) ≠ 1)
  obtain ⟨W, hw, rfl⟩ := hp.isInducing.isOpen_iff.mp hu
  have h0' : up 0 ∈ W := p.source ▸ h0
  obtain ⟨-, A, ha, h1a, hc⟩ := (isOpen_iff.mp hw).2 h0'
  let q := down ∘ p
  have hq : Continuous q := continuous_of_sequential p.continuous
  have hq1 : q 1 ∈ A := by simpa only [q, Function.comp_apply, p.target] using h1a
  have hi : Function.Injective q := (WithTopology.ofTopology_injective topology).comp hp.injective
  apply open_uncountable (hv.inter (ha.preimage hq)) ⟨1, h1, hq1⟩
  refine (hc.preimage hi).mono ?_
  exact fun t ht ↦ ⟨fun hu ↦ disjoint_left.mp hd hu ht.1, ht.2⟩

open Function

private def Reach (U : Set Cube) (x y : Cube) : Prop :=
  ∃ s : Set Cube, Thin s ∧ s ⊆ U ∧ JoinedIn s x y

variable {U : Set Cube} {x y z : Cube} {D : Set I}

private theorem Reach.target (h : Reach U x y) : y ∈ U := by
  obtain ⟨_, _, hs, hj⟩ := h
  exact hs hj.target_mem

private theorem Reach.symm (h : Reach U x y) : Reach U y x := by
  obtain ⟨s, ht, hs, hj⟩ := h
  exact ⟨s, ht, hs, hj.symm⟩

private theorem Reach.trans (h : Reach U x y) (g : Reach U y z) : Reach U x z := by
  obtain ⟨s, ht, hs, hj⟩ := h
  obtain ⟨t, ht', hs', hj'⟩ := g
  exact ⟨s ∪ t, ht.union ht', union_subset hs hs',
    (hj.mono subset_union_left).trans (hj'.mono subset_union_right)⟩

private theorem reach_axis (i : Fin 3) (a : I)
    (h : JoinedIn (update x i ⁻¹' U) (x i) a) : Reach U x (update x i a) := by
  have hu : Continuous (update x i) :=
    (continuous_const (y := x)).update i (continuous_id (X := I))
  have hj := h.map hu.continuousOn
  rw [update_eq_self] at hj
  refine ⟨_, ?_, image_preimage_subset _ _, hj⟩
  refine ⟨range x, countable_range _, ?_⟩
  rintro _ ⟨v, -, rfl⟩ j k hjk
  by_cases hji : j = i
  · right
    rw [update_of_ne (hji ▸ hjk.symm : k ≠ i)]
    exact mem_range_self _
  · left
    rw [update_of_ne hji]
    exact mem_range_self _

local instance : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
local instance : PathConnectedSpace I := PathConnectedSpace.of_locallyPathConnectedSpace

private theorem reach_fresh (hU : IsOpen U) (hx : x ∈ U) (hD : D.Countable) (i : Fin 3) :
    ∃ a ∉ D, Reach U x (update x i a) := by
  have hu : Continuous (update x i) :=
    (continuous_const (y := x)).update i (continuous_id (X := I))
  have hs := (hU.preimage hu).pathComponentIn (x i)
  have hz : x i ∈ update x i ⁻¹' U := by rwa [mem_preimage, update_eq_self]
  have hns := open_uncountable hs ⟨_, mem_pathComponentIn_self hz⟩
  obtain ⟨a, ha, had⟩ := not_subset.mp (fun h ↦ hns (hD.mono h))
  exact ⟨a, had, reach_axis i a ha⟩

private theorem reach_free_axis (hd : ∀ w ∈ Uᶜ, ∀ i j : Fin 3, i ≠ j → w i ∈ D ∨ w j ∈ D)
    (i j k : Fin 3) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (hj : x j ∉ D) (hk : x k ∉ D) (a : I) : Reach U x (update x i a) := by
  apply reach_axis
  apply (isPathConnected_univ.joinedIn (x i) (mem_univ _) a (mem_univ _)).mono
  intro t _
  by_contra h
  have h' := hd (update x i t) h j k hjk
  rw [update_of_ne hij.symm, update_of_ne hik.symm] at h'
  exact h'.elim hj hk

private theorem reach_pair (hU : IsOpen U) (h : Thin Uᶜ) (hx : x ∈ U) (hy : y ∈ U) :
    Reach U x y := by
  obtain ⟨D, hD, hd⟩ := h
  obtain ⟨c, _, hc⟩ := not_subset.mp
    (fun h ↦ open_uncountable isOpen_univ univ_nonempty (hD.mono h))
  suffices H : ∀ z ∈ U, Reach U z (fun _ ↦ c) from (H x hx).trans (H y hy).symm
  intro z hz
  obtain ⟨a, ha, h₁⟩ := reach_fresh hU hz hD 0
  obtain ⟨b, hb, h₂⟩ := reach_fresh hU h₁.target hD 1
  have h₃ := reach_free_axis (x := update (update z 0 a) 1 b) hd 2 0 1
    (by decide) (by decide) (by decide) (by simpa using ha) (by simpa using hb) c
  have h₄ := reach_free_axis (x := update (update (update z 0 a) 1 b) 2 c) hd 1 0 2
    (by decide) (by decide) (by decide) (by simpa using ha) (by simpa using hc) c
  have h₅ := reach_free_axis (x := update (update (update (update z 0 a) 1 b) 2 c) 1 c)
    hd 0 1 2 (by decide) (by decide) (by decide) (by simpa using hc) (by simpa using hc) c
  convert h₁.trans (h₂.trans (h₃.trans (h₄.trans h₅))) using 1
  funext i
  fin_cases i <;> simp

private theorem embed_up {p : I → Cube} (hp : Continuous p) (hi : Injective p)
    (hs : 0 ∉ range p ∨ Small (range p)) : IsEmbedding (up ∘ p) := by
  refine ⟨⟨TopologicalSpace.ext_iff.mpr fun V ↦ ?_⟩,
    (WithTopology.toTopology_injective topology).comp hi⟩
  change IsOpen V ↔ ∃ T : Set Space, IsOpen T ∧ (up ∘ p) ⁻¹' T = V
  refine ⟨fun hv ↦ ?_, ?_⟩
  · have hc := (hv.isClosed_compl.isCompact.image hp).isClosed
    rcases hs with h | h
    · refine ⟨down ⁻¹' (insert (0 : Cube) (p '' Vᶜ))ᶜ,
        open_down (isClosed_singleton.union hc).isOpen_compl
          (fun ha ↦ (ha (mem_insert _ _)).elim), ?_⟩
      change p ⁻¹' (insert (0 : Cube) (p '' Vᶜ))ᶜ = V
      ext t
      have ht : p t ≠ 0 := fun e ↦ h ⟨t, e⟩
      have he : p t ∈ p '' Vᶜ ↔ t ∈ Vᶜ := by
        change t ∈ p ⁻¹' (p '' Vᶜ) ↔ _
        rw [preimage_image_eq _ hi]
      simp [ht, he]
    · refine ⟨down ⁻¹' (p '' Vᶜ)ᶜ, open_down hc.isOpen_compl (fun _ ↦ ?_), ?_⟩
      · rw [compl_compl]
        exact h.mono (image_subset_range _ _)
      · change p ⁻¹' (p '' Vᶜ)ᶜ = V
        rw [preimage_compl, preimage_image_eq _ hi, compl_compl]
  · rintro ⟨W, hw, rfl⟩
    exact hw.preimage (continuous_up.comp hp)

private theorem arc_of_paths (h : ∀ x ∈ U, ∀ y ∈ U, ∃ s : Set Cube,
    s ⊆ U ∧ JoinedIn s x y ∧ (0 ∉ s ∨ Thin s ∧ 1 ∉ s)) :
    ArcConnectedSpace (down ⁻¹' U) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hne : down x.val ≠ down y.val :=
    (WithTopology.ofTopology_injective topology).ne (Subtype.val_injective.ne hxy)
  obtain ⟨s, hs, ⟨p, hp⟩, hgood⟩ := h (down x.val) x.property (down y.val) y.property
  obtain ⟨r, hr, hsub⟩ := PathLoopErasure.path_contains_injective p hne
  have hrs : range r ⊆ s := hsub.trans (range_subset_iff.mpr hp)
  have hmem (t : I) : up (r t) ∈ down ⁻¹' U := hs (hrs (mem_range_self t))
  let q : Path x y := {
    toFun := fun t ↦ ⟨up (r t), hmem t⟩
    continuous_toFun := (continuous_up.comp r.continuous).subtype_mk hmem
    source' := Subtype.ext (congrArg up r.source)
    target' := Subtype.ext (congrArg up r.target) }
  refine ⟨q, IsEmbedding.subtypeVal.of_comp_iff.mp ?_⟩
  apply embed_up r.continuous hr
  rcases hgood with h0 | ⟨ht, h1⟩
  · exact Or.inl (fun he ↦ h0 (hrs he))
  · exact Or.inr ⟨ht.mono hrs, (range r)ᶜ,
      (isCompact_range r.continuous).isClosed.isOpen_compl, fun he ↦ h1 (hrs he), by simp⟩

/-- The modified cube has a basis of open arc-connected neighbourhoods. -/
theorem locallyArcConnectedSpace : LocallyArcConnectedSpace Space := by
  refine ⟨fun x W hw hx ↦ ?_⟩
  let V := up ⁻¹' W
  have hv : IsOpen V := hw.preimage continuous_up
  have hxv : down x ∈ V := hx
  by_cases h : down x = 0
  · have h0 : 0 ∈ V := h ▸ hxv
    have hs : Small (V ∩ {(1 : Cube)}ᶜ)ᶜ := by
      rw [compl_inter, compl_compl]
      exact ((isOpen_iff.mp hw).2 h0).union (small_of_countable (countable_singleton _))
    have ho := hv.inter (isClosed_singleton (X := Cube) (x := 1)).isOpen_compl
    refine ⟨_, open_down ho (fun _ ↦ hs), ⟨hxv, ?_⟩, fun _ hz ↦ hz.1, arc_of_paths ?_⟩
    · change down x ≠ 1
      rw [h]
      exact zero_ne_one
    intro u hu v hv'
    obtain ⟨s, ht, hsub, hj⟩ := reach_pair ho hs.1 hu hv'
    exact ⟨s, hsub, hj, Or.inr ⟨ht, fun he ↦ (hsub he).2 rfl⟩⟩
  · let A := V ∩ {(0 : Cube)}ᶜ
    have hA : IsOpen A := hv.inter isClosed_singleton.isOpen_compl
    have hz : down x ∈ A := ⟨hxv, h⟩
    have hn : 0 ∉ pathComponentIn A (down x) := fun he ↦ (pathComponentIn_subset he).2 rfl
    refine ⟨_, open_down (hA.pathComponentIn (down x)) (fun he ↦ (hn he).elim),
      mem_pathComponentIn_self hz, fun _ he ↦ (pathComponentIn_subset he).1, arc_of_paths ?_⟩
    intro u hu v hv'
    exact ⟨_, Subset.rfl, (isPathConnected_pathComponentIn hz).joinedIn u hu v hv', Or.inl hn⟩

end TopologyByExample.CornerCube
