/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactComplement
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.CofiniteTopology

/-!
# Connectedness by embedded arcs

An injective path need not be an embedding outside a Hausdorff space.
We study the stronger arc convention and its local form.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open scoped OnePoint

namespace TopologyByExample.EmbeddedArcs

/-- Each pair of distinct points can be joined by a copy of the unit interval. -/
class Connected (X : Type*) [TopologicalSpace X] : Prop where
  /-- The path is a homeomorphism onto its range. -/
  arc : ∀ x y : X, x ≠ y → ∃ p : Path x y, IsEmbedding p

/-- There is a basis of open sets connected by embedded arcs. -/
class Local (X : Type*) [TopologicalSpace X] : Prop where
  /-- An open neighbourhood with the required property inside any given one. -/
  out : ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U →
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ Connected V

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem transport (e : X ≃ₜ Y) (h : Connected X) : Connected Y := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp⟩ := h.arc (e.symm x) (e.symm y) (e.symm.injective.ne hxy)
  simpa using (show ∃ q : Path (e (e.symm x)) (e (e.symm y)), IsEmbedding q from
    ⟨p.map e.continuous, e.isEmbedding.comp hp⟩)

/-- Connectedness by embedded arcs is invariant under a homeomorphism. -/
theorem connected_iff (e : X ≃ₜ Y) : Connected X ↔ Connected Y :=
  ⟨transport e, transport e.symm⟩

private theorem local_transport (e : X ≃ₜ Y) (h : Local X) : Local Y := by
  refine ⟨fun y U hu hy ↦ ?_⟩
  obtain ⟨V, hv, hx, hs, hc⟩ :=
    h.out (e.symm y) _ (hu.preimage e.continuous) (by simpa using hy)
  exact ⟨e '' V, e.isOpenMap _ hv, ⟨_, hx, e.apply_symm_apply y⟩, image_subset_iff.mpr hs,
    transport (e.image V) hc⟩

/-- The local property is invariant under a homeomorphism. -/
theorem local_iff (e : X ≃ₜ Y) : Local X ↔ Local Y :=
  ⟨local_transport e, local_transport e.symm⟩

/-- An embedded path is injective. -/
theorem arc [Connected X] : ArcConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp⟩ := Connected.arc x y hxy
  exact ⟨p, hp.injective⟩

/-- A compact domain and a Hausdorff target make injective paths embeddings. -/
theorem of_arc [ArcConnectedSpace X] [T2Space X] : Connected X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp⟩ := ArcConnectedSpace.exists_injective_path x y hxy
  exact ⟨p, (p.continuous.isClosedEmbedding hp).isEmbedding⟩

/-- The same open neighbourhoods work with injective paths. -/
theorem local_arc [Local X] : LocallyArcConnectedSpace X := by
  refine ⟨fun x U hu hx ↦ ?_⟩
  obtain ⟨V, hv, hxv, hs, hc⟩ := Local.out x U hu hx
  exact ⟨V, hv, hxv, hs, arc⟩

/-- Hausdorff subspaces also turn injective paths into embeddings. -/
theorem of_local_arc [LocallyArcConnectedSpace X] [T2Space X] : Local X := by
  refine ⟨fun x U hu hx ↦ ?_⟩
  obtain ⟨V, hv, hxv, hs, hc⟩ := LocallyArcConnectedSpace.exists_open x U hu hx
  exact ⟨V, hv, hxv, hs, of_arc⟩

/-- Open sets around the endpoints of an embedding can meet only off its image. -/
theorem endpoint_opens {f : unitInterval → X} (hf : IsEmbedding f) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ f 0 ∈ U ∧ f 1 ∈ V ∧
      ∀ t, f t ∈ U → f t ∉ V := by
  obtain ⟨u, v, hu, hv, h0, h1, hd⟩ :=
    t2_separation (zero_ne_one : (0 : unitInterval) ≠ 1)
  obtain ⟨U, hU, rfl⟩ := hf.isInducing.isOpen_iff.mp hu
  obtain ⟨V, hV, rfl⟩ := hf.isInducing.isOpen_iff.mp hv
  exact ⟨U, V, hU, hV, h0, h1, fun t h ↦ disjoint_left.mp hd (show t ∈ f ⁻¹' U from h)⟩

/-- The two endpoints are separated in the subspace topology on an embedded arc. -/
theorem t1 [Connected X] : T1Space X := by
  apply t1Space_iff_exists_open.mpr
  intro x y hxy
  obtain ⟨p, hp⟩ := Connected.arc x y hxy
  obtain ⟨U, V, hu, -, hx, hy, hd⟩ := endpoint_opens hp
  exact ⟨U, hu, p.source ▸ hx, p.target ▸ (fun h ↦ hd 1 h hy : p 1 ∉ U)⟩

/-- The local property also separates distinct points. -/
theorem local_t1 [Local X] : T1Space X := by
  apply t1Space_iff_exists_open.mpr
  intro x y hxy
  obtain ⟨V, hv, hx, -, hc⟩ := Local.out x _ isOpen_univ (mem_univ _)
  by_cases hy : y ∈ V
  · have : T1Space V := t1
    obtain ⟨W, hw, ha, hb⟩ := t1Space_iff_exists_open.mp this
      (show (⟨x, hx⟩ : V) ≠ ⟨y, hy⟩ from fun he ↦ hxy (congrArg Subtype.val he))
    refine ⟨_, hv.isOpenMap_subtypeVal _ hw, ⟨_, ha, rfl⟩, ?_⟩
    rintro ⟨z, hz, rfl⟩
    exact hb hz
  · exact ⟨V, hv, hx, hy⟩

section Cofinite

variable {Z : Type*}

/-- The two finite complements would cover the image of the whole interval. -/
theorem no_cofinite_embedding {f : unitInterval → _root_.CofiniteTopology Z} :
    ¬IsEmbedding f := by
  intro hf
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := endpoint_opens hf
  have h := (_root_.CofiniteTopology.isOpen_iff.mp hu ⟨_, hx⟩).union
    (_root_.CofiniteTopology.isOpen_iff.mp hv ⟨_, hy⟩)
  have : Infinite unitInterval := infinite_coe_iff.mpr (Icc_infinite zero_lt_one)
  apply (infinite_univ (α := unitInterval))
  apply (h.preimage hf.injective.injOn).subset
  exact fun t _ ↦ or_iff_not_imp_left.mpr fun ht ↦ hd t (not_not.mp ht)

/-- An infinite cofinite space admits no embedded arc between distinct points. -/
theorem cofinite [Infinite Z] : ¬Connected (_root_.CofiniteTopology Z) := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne Z
  obtain ⟨_, hp⟩ := h.arc _ _ (_root_.CofiniteTopology.of.injective.ne hxy)
  exact no_cofinite_embedding hp

/-- Nonempty opens of an infinite cofinite space still contain two distinct points. -/
theorem cofinite_local [Infinite Z] : ¬Local (_root_.CofiniteTopology Z) := by
  intro h
  let e := _root_.CofiniteTopology.of (X := Z)
  have : Infinite (_root_.CofiniteTopology Z) := Infinite.of_injective e e.injective
  obtain ⟨x⟩ := (inferInstance : Nonempty (_root_.CofiniteTopology Z))
  obtain ⟨V, hv, hx, -, hc⟩ := h.out x _ isOpen_univ (mem_univ _)
  have hi : V.Infinite := fun hf ↦ infinite_univ (by
    simpa using hf.union (_root_.CofiniteTopology.isOpen_iff.mp hv ⟨_, hx⟩))
  have := infinite_coe_iff.mpr hi
  obtain ⟨y, z, hyz⟩ := exists_pair_ne V
  obtain ⟨_, hp⟩ := hc.arc y z hyz
  exact no_cofinite_embedding (IsEmbedding.subtypeVal.comp hp)

end Cofinite

section CompactComplement

open CompactComplement

/-- Ordinary simple paths into the line are still closed embeddings in this topology. -/
theorem compactComplement : Connected CompactComplement := by
  have : ArcConnectedSpace ℝ := arcConnectedSpace_of_real_vector_space
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp⟩ := ArcConnectedSpace.exists_injective_path _ _ (toReal.injective.ne hxy)
  have hi : Function.Injective ofReal := toReal.symm.injective
  refine ⟨p.map continuous_ofReal, IsClosedEmbedding.isEmbedding ?_⟩
  apply IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
  refine ⟨continuous_ofReal.comp p.continuous, hi.comp hp, ?_⟩
  intro C hc
  apply CompactComplement.isClosed_iff.mpr
  right
  change IsCompact (ofReal ⁻¹' (ofReal ∘ p) '' C)
  rw [image_comp, preimage_image_eq _ hi]
  exact hc.isCompact.image p.continuous

/-- The range of an embedded path lies in the union of two ordinary compact sets. -/
theorem continuous_toReal {f : unitInterval → CompactComplement} (hf : IsEmbedding f) :
    Continuous (toReal ∘ f) := by
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := endpoint_opens hf
  let K := ofReal ⁻¹' Uᶜ ∪ ofReal ⁻¹' Vᶜ
  have hk : IsCompact K := (isCompact_compl_of_isOpen hu ⟨_, hx⟩).union
    (isCompact_compl_of_isOpen hv ⟨_, hy⟩)
  have hmem (t) : toReal (f t) ∈ K :=
    or_iff_not_imp_left.mpr fun ht ↦ hd t (not_not.mp ht)
  apply continuous_iff_isClosed.mpr
  intro C hc
  have hs : IsClosed (toReal ⁻¹' (K ∩ C)) := by
    apply CompactComplement.isClosed_iff.mpr
    right
    rw [← preimage_comp, show toReal ∘ ofReal = id from rfl, preimage_id]
    exact hk.inter_right hc
  have he : (toReal ∘ f) ⁻¹' C = f ⁻¹' (toReal ⁻¹' (K ∩ C)) := by
    ext t
    exact ⟨fun h ↦ ⟨hmem t, h⟩, fun h ↦ h.2⟩
  rw [he]
  exact hs.preimage hf.continuous

/-- Every nonempty open set contains points of both signs. In an open set missing
zero they cannot be joined by an embedded arc. -/
theorem compactComplement_local : ¬Local CompactComplement := by
  intro h
  obtain ⟨V, hv, hx, hs, hc⟩ := h.out (ofReal 1) _
    (isOpen_compl_singleton (x := ofReal 0))
    (show ofReal 1 ≠ ofReal 0 from toReal.symm.injective.ne one_ne_zero)
  have hk := isCompact_compl_of_isOpen hv ⟨_, hx⟩
  obtain ⟨a, ha⟩ := hk.bddBelow
  have hneg : ofReal (min a 0 - 1) ∈ V := by
    by_contra he
    exact (show min a 0 - 1 < a by linarith [min_le_left a 0]).not_ge (ha he)
  let x : V := ⟨ofReal (min a 0 - 1), hneg⟩
  let y : V := ⟨ofReal 1, hx⟩
  have hxy : x ≠ y := fun he ↦ by
    have ht : min a 0 - 1 = 1 := congrArg (fun z : V ↦ toReal z.val) he
    linarith [min_le_right a 0]
  obtain ⟨p, hp⟩ := hc.arc x y hxy
  have hg := continuous_toReal (IsEmbedding.subtypeVal.comp hp)
  obtain ⟨t, ht⟩ := intermediate_value_univ 0 1 hg (show (0 : ℝ) ∈
      Icc (toReal (p 0).val) (toReal (p 1).val) by
    rw [p.source, p.target]
    change min a 0 - 1 ≤ 0 ∧ 0 ≤ (1 : ℝ)
    constructor <;> linarith [min_le_right a 0])
  exact hs (p t).property (toReal.injective ht)

end CompactComplement

/-- A real loop taking a different value between its endpoints repeats some
value other than its initial value. -/
private theorem loop {f : unitInterval → ℝ} (hf : Continuous f) (he : f 0 = f 1)
    {t : unitInterval} (ht : f t ≠ f 0) :
    ∃ x y, f x = f y ∧ f x ≠ f 0 ∧ x ≠ y := by
  have h : ∃ r ∈ uIcc (f 0) (f t), r ≠ f 0 ∧ r ≠ f t := by
    rcases ht.lt_or_gt with h | h
    · obtain ⟨r, ha, hb⟩ := exists_between h
      exact ⟨r, mem_uIcc_of_ge ha.le hb.le, hb.ne, ha.ne'⟩
    · obtain ⟨r, ha, hb⟩ := exists_between h
      exact ⟨r, mem_uIcc_of_le ha.le hb.le, ha.ne', hb.ne⟩
  obtain ⟨r, hr, h0, h1⟩ := h
  obtain ⟨x, hx, hxr⟩ := intermediate_value_uIcc hf.continuousOn hr
  rw [he, uIcc_comm] at hr
  obtain ⟨y, hy, hyr⟩ := intermediate_value_uIcc hf.continuousOn hr
  rw [uIcc_of_le unitInterval.nonneg'] at hx
  rw [uIcc_of_le unitInterval.le_one'] at hy
  refine ⟨x, y, hxr.trans hyr.symm, hxr ▸ h0, ?_⟩
  rintro rfl
  exact h1 (hxr.symm.trans (congrArg f (le_antisymm hx.2 hy.1)))

open WithOrigins

private theorem proj_inj {x y : CircleTwoOrigins} (h : proj x = proj y)
    (hx : proj x ≠ 1) : x = y := by
  obtain ⟨a, i, rfl⟩ := exists_mk x
  obtain ⟨b, j, rfl⟩ := exists_mk y
  exact mk_eq_mk_iff.mpr ⟨h, fun he ↦ (hx he).elim⟩

private theorem ne_one {q : CircleTwoOrigins} (h : q ≠ origin false)
    (h' : q ≠ origin true) : proj q ≠ 1 := by
  obtain ⟨a, i, rfl⟩ := exists_mk q
  intro he
  change a = 1 at he
  subst a
  cases i
  · exact h rfl
  · exact h' rfl

/-- Move the missing point to infinity to give the image a real coordinate. -/
private theorem lift_punctured {f : unitInterval → Circle} (hf : Continuous f)
    (a : Circle) (ha : ∀ t, f t ≠ a) :
    ∃ g : unitInterval → ℝ, Continuous g ∧ ∀ s t, g s = g t ↔ f s = f t := by
  obtain ⟨e⟩ := Circle.nonempty_onePoint_real_homeomorph
  let r := e.trans (_root_.Homeomorph.mulLeft (a * (e ∞)⁻¹))
  have hr : r ∞ = a := by simp [r]
  have h (t) : r.symm (f t) ≠ ∞ := by
    intro he
    apply ha t
    rw [← hr, ← he, r.apply_symm_apply]
  choose g hg using fun t ↦ OnePoint.ne_infty_iff_exists.mp (h t)
  refine ⟨g, ?_, ?_⟩
  · apply OnePoint.isOpenEmbedding_coe.isInducing.continuous_iff.mpr
    rw [show ((↑) : ℝ → OnePoint ℝ) ∘ g = r.symm ∘ f from funext hg]
    exact r.symm.continuous.comp hf
  · intro s t
    rw [← OnePoint.isOpenEmbedding_coe.injective.eq_iff, hg s, hg t, r.symm.injective.eq_iff]

/-- An embedded arc between the origins would project onto the circle and hence
fill the whole space. Its endpoints could not then have disjoint relative neighbourhoods. -/
theorem circle : ¬Connected CircleTwoOrigins := by
  intro h
  obtain ⟨p, hp⟩ := h.arc (origin false) (origin true) (origin_injective.ne Bool.false_ne_true)
  obtain ⟨U, V, hu, hv, h0, h1, hd⟩ := endpoint_opens hp
  have h0' := p.source ▸ h0
  have h1' := p.target ▸ h1
  obtain ⟨q, hqu, hqv⟩ := CircleTwoOrigins.inter_nonempty_of_mem_nhds
    (hu.mem_nhds h0') (hv.mem_nhds h1')
  have hq (t) : q ≠ p t := fun he ↦ hd t (he ▸ hqu) (he ▸ hqv)
  have hne := ne_one (fun he ↦ hq 0 (he.trans p.source.symm))
    (fun he ↦ hq 1 (he.trans p.target.symm))
  obtain ⟨g, hg, he⟩ := lift_punctured (continuous_proj.comp p.continuous) (proj q)
    fun t ht ↦ hq t (proj_inj ht.symm hne)
  have hproj : proj (p 0) = 1 := by rw [p.source]; rfl
  have heq : g 0 = g 1 := (he 0 1).mpr (by simp only [Function.comp_apply, hproj, p.target]; rfl)
  obtain ⟨t, ht, ht'⟩ := exists_between (show (0 : unitInterval) < 1 from zero_lt_one)
  have ht0 : g t ≠ g 0 := by
    intro h
    exact ne_one (hp.injective.ne ht.ne' |>.trans_eq p.source)
      (hp.injective.ne ht'.ne |>.trans_eq p.target) (((he t 0).mp h).trans hproj)
  obtain ⟨x, y, hxy, hn, hne⟩ := loop hg heq ht0
  apply hne
  apply hp.injective
  exact proj_inj ((he x y).mp hxy) fun hx ↦ hn ((he x 0).mpr (hx.trans hproj.symm))

end TopologyByExample.EmbeddedArcs
