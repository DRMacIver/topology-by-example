/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Sober
public import TopologyByExample.Spaces.CWComplexes.Bundle03
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.GroupsAndActions.Bundle07
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle02
public import TopologyByExample.Theorems.Connectedness.Bundle07

/-!
# `TopologyByExample.Spaces.General.Bundle27`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.ShadowCopy
section _Consolidated_001

/-!
# A shadow copy of a space

Let `R` be a connected Hausdorff space with at least continuum many points. Give every point
`r` a shadow `r'`. A set is open when its trace on `R` is open, its trace on the shadows is
cofinite or empty, and with each shadow `r'` it contains `r`. The copy of `R` is open, the
shadows form a closed set carrying the cofinite topology, which is irreducible without a generic
point, so the space is not sober. The closed points are precisely the shadows, and the shadow of
`r` lies in the closure of `r`, so every self-homeomorphism restricts to a self-homeomorphism of
`R` and then fixes the shadows: rigidity passes from `R`. Any injection of the unit interval into
the shadows is continuous, and a path in `R` ending at `r` may jump to `r'` at its end, so an
open set containing a shadow is arc connected; local arc connectedness passes from `R`.

Applied to the component of a vertex of the rigid CW-complex, this gives a locally arc connected
rigid space that is not sober.

The declarations are in the namespace `TopologyByExample.ShadowCopy`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.ShadowCopy

/-- The space `R` together with a shadow of each of its points. -/
inductive Space (R : Type) : Type
  | base (r : R) : Space R
  | shadow (r : R) : Space R

open Space

variable {R : Type}

/-- The copy of `R` is embedded injectively. -/
theorem base_injective : Function.Injective (base : R → Space R) := fun _ _ h ↦ Space.base.inj h

/-- The shadows are pairwise distinct. -/
theorem shadow_injective : Function.Injective (shadow : R → Space R) :=
  fun _ _ h ↦ Space.shadow.inj h

variable [TopologicalSpace R]

/-- The conditions for a set to be open. -/
structure OpenCond (U : Set (Space R)) : Prop where
  /-- The trace on `R` is open. -/
  baseOpen : IsOpen (base ⁻¹' U)
  /-- The trace on the shadows is cofinite if nonempty. -/
  cofinite : (shadow ⁻¹' U).Nonempty → (shadow ⁻¹' U)ᶜ.Finite
  /-- With each shadow the set contains the point. -/
  sub : shadow ⁻¹' U ⊆ base ⁻¹' U

/-- The topology of the shadow space. -/
instance instTopologicalSpace : TopologicalSpace (Space R) where
  IsOpen U := OpenCond U
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ by simp, subset_univ _⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.baseOpen.inter hV.baseOpen, fun ⟨r, hrU, hrV⟩ ↦ ?_,
      inter_subset_inter hU.sub hV.sub⟩
    rw [preimage_inter, compl_inter]
    exact (hU.cofinite ⟨r, hrU⟩).union (hV.cofinite ⟨r, hrV⟩)
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ⟨r, hr⟩ ↦ ?_, fun r hr ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).baseOpen
    · obtain ⟨U, hU, hrU⟩ := mem_sUnion.mp hr
      exact ((hS U hU).cofinite ⟨r, hrU⟩).subset
        (compl_subset_compl.mpr (preimage_mono (subset_sUnion_of_mem hU)))
    · obtain ⟨U, hU, hrU⟩ := mem_sUnion.mp hr
      exact ⟨U, hU, (hS U hU).sub hrU⟩

/-- Openness in the shadow space, unfolded. -/
theorem isOpen_iff {U : Set (Space R)} : IsOpen U ↔ OpenCond U := Iff.rfl

/-- The inclusion of `R` is continuous. -/
theorem continuous_base : Continuous (base : R → Space R) :=
  continuous_def.mpr fun _ hU ↦ (isOpen_iff.mp hU).baseOpen

/-- The inclusion of `R` is an open map. -/
theorem isOpenMap_base : IsOpenMap (base : R → Space R) := by
  intro V hV
  have hs : shadow ⁻¹' (base '' V : Set (Space R)) = ∅ := by
    ext r
    simp
  refine isOpen_iff.mpr ⟨by rwa [preimage_image_eq _ base_injective], fun h ↦ ?_, ?_⟩
  · rw [hs] at h
    exact (not_nonempty_empty h).elim
  · rw [hs]
    exact empty_subset _

/-- The inclusion of `R` is an open embedding. -/
theorem isOpenEmbedding_base : IsOpenEmbedding (base : R → Space R) :=
  .of_continuous_injective_isOpenMap continuous_base base_injective isOpenMap_base

/-- The shadow of a point lies in the closure of the point. -/
theorem mem_closure_base (r : R) : shadow r ∈ closure {(base r : Space R)} := by
  rw [_root_.mem_closure_iff]
  intro U hU hr
  exact ⟨base r, (isOpen_iff.mp hU).sub hr, rfl⟩

/-- The points of the copy of `R` are not closed. -/
theorem not_isClosed_base (r : R) : ¬ IsClosed {(base r : Space R)} := by
  intro h
  have := mem_closure_base r
  rw [h.closure_eq] at this
  simp at this

/-- Shadows are closed points. -/
theorem isClosed_shadow (r : R) : IsClosed {(shadow r : Space R)} := by
  rw [← isOpen_compl_iff]
  refine isOpen_iff.mpr ⟨?_, fun _ ↦ ?_, ?_⟩
  · have : base ⁻¹' ({shadow r}ᶜ : Set (Space R)) = Set.univ := by
      ext x
      simp
    rw [this]
    exact isOpen_univ
  · have : (shadow ⁻¹' ({shadow r}ᶜ : Set (Space R)))ᶜ = {r} := by
      ext x
      simp
    rw [this]
    exact finite_singleton r
  · intro x _
    simp

/-- The set of shadows is closed. -/
theorem isClosed_range_shadow : IsClosed (range (shadow : R → Space R)) := by
  have : (range (shadow : R → Space R))ᶜ = base '' Set.univ := by
    ext z
    cases z <;> simp
  rw [← isOpen_compl_iff, this]
  exact isOpenMap_base _ isOpen_univ

/-- In a `T₁` base, a shadow lies only in the closure of its own point. -/
theorem eq_of_mem_closure_base [T1Space R] {r t : R}
    (h : shadow t ∈ closure {(base r : Space R)}) : t = r := by
  by_contra htr
  let N : Set (Space R) := {base r, shadow r}ᶜ
  have hN : IsOpen N := by
    refine isOpen_iff.mpr ⟨?_, fun _ ↦ ?_, ?_⟩
    · have : base ⁻¹' N = {r}ᶜ := by
        ext x
        simp [N]
      rw [this]
      exact isOpen_compl_singleton
    · have : (shadow ⁻¹' N)ᶜ = {r} := by
        ext x
        simp [N]
      rw [this]
      exact finite_singleton r
    · intro x hx
      simpa [N] using hx
  obtain ⟨z, hzN, hz⟩ := _root_.mem_closure_iff.mp h N hN (by simp [N, htr])
  rw [mem_singleton_iff] at hz
  subst hz
  exact hzN (Or.inl rfl)

/-- An infinite base gives a shadow space that is not quasi-sober. -/
theorem not_quasiSober [Infinite R] : ¬ QuasiSober (Space R) := by
  intro h
  have hirr : IsIrreducible (range (shadow : R → Space R)) := by
    refine ⟨range_nonempty _, fun u v hu hv ⟨_, ⟨a, rfl⟩, ha⟩ ⟨_, ⟨b, rfl⟩, hb⟩ ↦ ?_⟩
    have hfu := (isOpen_iff.mp hu).cofinite ⟨a, ha⟩
    have hfv := (isOpen_iff.mp hv).cofinite ⟨b, hb⟩
    obtain ⟨c, hc⟩ := (hfu.union hfv).infinite_compl.nonempty
    simp only [compl_union, compl_compl, mem_inter_iff, mem_preimage] at hc
    exact ⟨shadow c, ⟨c, rfl⟩, hc⟩
  obtain ⟨x, hx⟩ := h.sober hirr isClosed_range_shadow
  have hxS : x ∈ range (shadow : R → Space R) := hx.def ▸ subset_closure rfl
  obtain ⟨r, rfl⟩ := hxS
  have h1 := hx.def
  rw [(isClosed_shadow r).closure_eq] at h1
  obtain ⟨t, ht⟩ := exists_ne r
  have : shadow t ∈ ({shadow r} : Set (Space R)) := h1 ▸ mem_range_self t
  exact ht (shadow_injective this)

/-- Rigidity passes from a `T₁` base to its shadow space. -/
theorem rigidSpace [T1Space R] [RigidSpace R] : RigidSpace (Space R) := by
  have hclosed : ∀ (h : Space R ≃ₜ Space R) z, IsClosed {h z} ↔ IsClosed {z} := by
    intro h z
    rw [← image_singleton, h.isClosed_image]
  have hbase : ∀ (h : Space R ≃ₜ Space R) r, ∃ t, h (base r) = base t := by
    intro h r
    cases hh : h (base r) with
    | base t => exact ⟨t, rfl⟩
    | shadow t =>
      have := (hclosed h (base r)).mp (hh ▸ isClosed_shadow t)
      exact (not_isClosed_base r this).elim
  refine ⟨fun h ↦ ?_⟩
  choose g hg using hbase h
  choose g' hg' using hbase h.symm
  have hgc : Continuous g := by
    rw [isOpenEmbedding_base.isInducing.continuous_iff]
    have : (base ∘ g) = h ∘ base := funext fun r ↦ (hg r).symm
    rw [this]
    exact h.continuous.comp continuous_base
  have hgc' : Continuous g' := by
    rw [isOpenEmbedding_base.isInducing.continuous_iff]
    have : (base ∘ g') = h.symm ∘ base := funext fun r ↦ (hg' r).symm
    rw [this]
    exact h.symm.continuous.comp continuous_base
  let e : R ≃ₜ R :=
    { toFun := g
      invFun := g'
      left_inv := fun r ↦ base_injective (by rw [← hg', ← hg, h.symm_apply_apply])
      right_inv := fun r ↦ base_injective (by rw [← hg, ← hg', h.apply_symm_apply])
      continuous_toFun := hgc
      continuous_invFun := hgc' }
  have he : e = Homeomorph.refl R := RigidSpace.out e
  have hb : ∀ r, h (base r) = base r := fun r ↦ by
    rw [hg r]
    exact congrArg base (congrArg (fun f : R ≃ₜ R ↦ f r) he)
  ext z
  cases z with
  | base r => exact hb r
  | shadow r =>
    obtain ⟨t, ht⟩ : ∃ t, h (shadow r) = shadow t := by
      cases hh : h (shadow r) with
      | shadow t => exact ⟨t, rfl⟩
      | base t =>
        have := (hclosed h (shadow r)).mpr (isClosed_shadow r)
        rw [hh] at this
        exact (not_isClosed_base t this).elim
    have hmem : h (shadow r) ∈ closure {(base r : Space R)} := by
      have := mem_image_of_mem h (mem_closure_base r)
      rw [h.image_closure, image_singleton, hb r] at this
      exact this
    rw [ht] at hmem ⊢
    rw [eq_of_mem_closure_base hmem]
    rfl

/-! ### Paths -/

/-- An injective map of the unit interval into `R`, composed with the shadow map, is
continuous. -/
theorem continuous_shadow_comp {φ : unitInterval → R} (hφ : Function.Injective φ) :
    Continuous fun t ↦ (shadow (φ t) : Space R) := by
  rw [continuous_def]
  intro N hN
  by_cases hne : (shadow ⁻¹' N).Nonempty
  · have hfin := (isOpen_iff.mp hN).cofinite hne
    rw [← isClosed_compl_iff]
    exact (hfin.preimage hφ.injOn).isClosed
  · rw [not_nonempty_iff_eq_empty] at hne
    have : (fun t ↦ (shadow (φ t) : Space R)) ⁻¹' N = φ ⁻¹' (shadow ⁻¹' N) := rfl
    rw [this, hne, preimage_empty]
    exact isOpen_empty

/-- The path along shadows given by an injective map with prescribed endpoints. -/
def shadowPath {s t : R} (φ : unitInterval → R) (hφ : Function.Injective φ) (h0 : φ 0 = s)
    (h1 : φ 1 = t) : Path (shadow s : Space R) (shadow t) where
  toFun u := shadow (φ u)
  continuous_toFun := continuous_shadow_comp hφ
  source' := by simp [h0]
  target' := by simp [h1]

/-- The endpoints of the unit interval are distinct. -/
theorem zero_ne_one' : (0 : unitInterval) ≠ 1 := fun h ↦ by
  simpa using congrArg Subtype.val h

open scoped Classical in
/-- A path in `R` which jumps at its end to the shadow of its endpoint. -/
noncomputable def jump {r s : R} (α : Path r s) : Path (base r : Space R) (shadow s) where
  toFun u := if u = 1 then shadow s else base (α u)
  continuous_toFun := by
    refine continuous_iff_continuousAt.mpr fun u ↦ ?_
    by_cases hu : u = 1
    · subst hu
      rw [ContinuousAt, tendsto_nhds]
      intro N hN hsN
      simp only [↓reduceIte] at hsN
      have hb : base ⁻¹' N ∈ 𝓝 s :=
        (isOpen_iff.mp hN).baseOpen.mem_nhds ((isOpen_iff.mp hN).sub hsN)
      have := α.continuous.continuousAt (x := 1) |>.preimage_mem_nhds (by rwa [α.target])
      filter_upwards [this] with v hv
      by_cases hv1 : v = 1
      · simp only [mem_preimage, hv1, ↓reduceIte]
        exact hsN
      · simp only [mem_preimage, hv1, ↓reduceIte]
        exact hv
    · have hev : (fun v : unitInterval ↦ (base (α v) : Space R)) =ᶠ[𝓝 u]
          fun v ↦ if v = 1 then shadow s else base (α v) := by
        filter_upwards [isOpen_compl_singleton.mem_nhds hu] with v hv
        have hv' : v ≠ 1 := hv
        simp only [hv', ↓reduceIte]
      exact (continuous_base.comp α.continuous).continuousAt.congr hev
  source' := by simp only [zero_ne_one', ↓reduceIte, α.source]
  target' := by simp only [↓reduceIte]

/-- Before its end, the jump path follows the original path. -/
theorem jump_apply_of_ne {r s : R} (α : Path r s) {u : unitInterval} (hu : u ≠ 1) :
    jump α u = base (α u) := by
  classical
  change (if u = 1 then shadow s else base (α u)) = _
  simp only [hu, ↓reduceIte]

/-- Each value of the jump path is the final shadow or a point of the original path. -/
theorem jump_eq {r s : R} (α : Path r s) (u : unitInterval) :
    jump α u = shadow s ∨ (u ≠ 1 ∧ jump α u = base (α u)) := by
  by_cases hu : u = 1
  · left
    rw [hu]
    exact (jump α).target
  · exact Or.inr ⟨hu, jump_apply_of_ne α hu⟩

/-- The jump path of an injective path is injective. -/
theorem jump_injective {r s : R} {α : Path r s} (hα : Function.Injective α) :
    Function.Injective (jump α) := by
  intro u v huv
  rcases jump_eq α u with hu | ⟨hu1, hu⟩ <;> rcases jump_eq α v with hv | ⟨hv1, hv⟩
  · by_contra hne
    rcases jump_eq α u with h | ⟨hu1, _⟩
    · rcases jump_eq α v with h' | ⟨hv1, h'⟩
      · by_cases hu1 : u = 1
        · by_cases hv1 : v = 1
          · exact hne (hu1.trans hv1.symm)
          · rw [jump_apply_of_ne α hv1] at hv
            exact nomatch hv
        · rw [jump_apply_of_ne α hu1] at hu
          exact nomatch hu
      · rw [h'] at hv
        exact nomatch hv
    · rw [jump_apply_of_ne α hu1] at hu
      exact nomatch hu
  · rw [hu, hv] at huv
    exact nomatch huv
  · rw [hu, hv] at huv
    exact nomatch huv
  · rw [hu, hv] at huv
    exact hα (base_injective huv)

/-- Concatenating injective paths whose ranges meet only at the junction. -/
theorem injective_trans' {X : Type*} [TopologicalSpace X] {x y z : X} (γ : Path x y)
    (δ : Path y z) (hγ : Function.Injective γ) (hδ : Function.Injective δ)
    (h : ∀ s t, γ s = δ t → γ s = y) : Function.Injective (γ.trans δ) := by
  refine InjectivePathConcat.injective_trans γ δ hγ hδ fun s t hst ↦ ⟨?_, ?_⟩
  · exact hγ ((h s t hst).trans γ.target.symm)
  · exact hδ ((hst.symm.trans (h s t hst)).trans δ.source.symm)

omit [TopologicalSpace R] in
/-- Distinct points of a cofinite set of shadows are joined by an injective map of the unit
interval into that set. -/
theorem exists_injective_map [Infinite R] (hR : 𝔠 ≤ #R) {T : Set R} (hT : Tᶜ.Finite) {s t : R}
    (hs : s ∈ T) (ht : t ∈ T) (hst : s ≠ t) :
    ∃ φ : unitInterval → R, Function.Injective φ ∧ φ 0 = s ∧ φ 1 = t ∧ ∀ u, φ u ∈ T := by
  classical
  let T₀ : Set R := T \ {s, t}
  have hT₀ : #T₀ = #R := by
    have hfin : (T₀ᶜ).Finite := by
      have : T₀ᶜ = Tᶜ ∪ {s, t} := by
        ext x
        simp only [T₀, mem_compl_iff, Set.mem_sdiff, mem_insert_iff, mem_singleton_iff, mem_union]
        tauto
      rw [this]
      exact hT.union (toFinite _)
    rw [← compl_compl T₀]
    exact mk_compl_of_infinite _ (hfin.lt_aleph0.trans_le (aleph0_le_mk R))
  have hI : #unitInterval = 𝔠 := mk_Icc_real zero_lt_one
  obtain ⟨e⟩ : Nonempty (unitInterval ↪ T₀) := by
    rw [← Cardinal.le_def, hI, hT₀]
    exact hR
  refine ⟨fun u ↦ if u = 0 then s else if u = 1 then t else (e u : R), ?_, by simp, ?_, ?_⟩
  · intro u v huv
    have he : ∀ w : unitInterval, (e w : R) ≠ s ∧ (e w : R) ≠ t := fun w ↦ by
      have := (e w).property
      simp only [T₀, Set.mem_sdiff, mem_insert_iff, mem_singleton_iff, not_or] at this
      exact this.right
    simp only at huv
    split_ifs at huv
    all_goals first
      | (subst_vars; rfl)
      | exact (hst huv).elim
      | exact (hst huv.symm).elim
      | exact ((he _).left huv.symm).elim
      | exact ((he _).left huv).elim
      | exact ((he _).right huv.symm).elim
      | exact ((he _).right huv).elim
      | exact e.injective (Subtype.ext huv)
  · simp [zero_ne_one'.symm]
  · intro u
    dsimp only
    split_ifs
    · exact hs
    · exact ht
    · exact (e u).property.left

/-- In a connected `T₁` space with two points, nonempty open sets are infinite. -/
theorem infinite_of_isOpen [T1Space R] [PreconnectedSpace R] [Nontrivial R] {C : Set R}
    (hC : IsOpen C) (hne : C.Nonempty) : C.Infinite := by
  intro hfin
  obtain ⟨x, hx⟩ := hne
  have hxo : IsOpen ({x} : Set R) := by
    have : ({x} : Set R) = C \ (C \ {x}) := by
      ext y
      simp only [mem_singleton_iff, Set.mem_sdiff, not_and, not_not]
      constructor
      · rintro rfl
        exact ⟨hx, fun _ ↦ rfl⟩
      · rintro ⟨hy, h⟩
        exact h hy
    rw [this]
    exact hC.sdiff (hfin.subset sdiff_subset).isClosed
  rcases isClopen_iff.mp ⟨isClosed_singleton, hxo⟩ with h | h
  · exact (singleton_nonempty x).ne_empty h
  · obtain ⟨y, hy⟩ := exists_ne x
    have : y ∈ ({x} : Set R) := h ▸ mem_univ y
    exact hy this

/-- Distinct points of a path-connected set in a Hausdorff space are joined by an injective path
inside it. -/
theorem exists_arc [T2Space R] {C : Set R} (hC : IsPathConnected C) {r s : R} (hr : r ∈ C)
    (hs : s ∈ C) (hrs : r ≠ s) : ∃ α : Path r s, Function.Injective α ∧ ∀ u, α u ∈ C := by
  have : PathConnectedSpace C := isPathConnected_iff_pathConnectedSpace.mp hC
  have : InjectivelyPathConnectedSpace C := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path (⟨r, hr⟩ : C) ⟨s, hs⟩
    fun h ↦ hrs (congrArg Subtype.val h)
  exact ⟨p.map continuous_subtypeVal, Subtype.val_injective.comp hp, fun u ↦ (p u).property⟩

section Arcs

variable [T2Space R] [LocallyArcConnectedSpace R] [PreconnectedSpace R] [Nontrivial R]
  [Infinite R] (hR : 𝔠 ≤ #R) {U : Set (Space R)} (hU : IsOpen U)
include hR hU

omit [Infinite R] hR in
/-- From a point of the copy of `R` in an open set containing shadows, an injective path inside
the set reaches a shadow avoiding a given point, through the path component of the point. -/
theorem exists_jump (hne : (shadow ⁻¹' U).Nonempty) {r : R} (hr : base r ∈ U) (b : R) :
    ∃ s, s ∈ shadow ⁻¹' U ∧ s ≠ b ∧ ∃ γ : Path (base r : Space R) (shadow s),
      Function.Injective γ ∧ ∀ u, (γ u ∈ U ∧
        (γ u = shadow s ∨ ∃ x ∈ pathComponentIn (base ⁻¹' U) r, γ u = base x)) := by
  have hO := (isOpen_iff.mp hU).baseOpen
  have hT := (isOpen_iff.mp hU).cofinite hne
  let C := pathComponentIn (base ⁻¹' U) r
  have hCo : IsOpen C := hO.pathComponentIn r
  have hrC : r ∈ C := mem_pathComponentIn_self hr
  have hCinf : C.Infinite := infinite_of_isOpen hCo ⟨r, hrC⟩
  obtain ⟨s, hs⟩ := (hCinf.sdiff (hT.union (toFinite {r, b}))).nonempty
  simp only [Set.mem_sdiff, mem_union, mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or,
    not_not] at hs
  obtain ⟨hsC, hsT, hsr, hsb⟩ := hs
  obtain ⟨α, hα, hαC⟩ :=
    exists_arc (isPathConnected_pathComponentIn (show r ∈ base ⁻¹' U from hr)) hrC hsC
      fun h ↦ hsr h.symm
  refine ⟨s, hsT, hsb, jump α, jump_injective hα, fun u ↦ ?_⟩
  rcases jump_eq α u with h | ⟨_, h⟩
  · rw [h]
    exact ⟨hsT, Or.inl rfl⟩
  · rw [h]
    exact ⟨mem_preimage.mp (pathComponentIn_subset (hαC u)), Or.inr ⟨α u, hαC u, rfl⟩⟩

/-- An open set containing a shadow is injectively path connected. -/
theorem arcConnectedSpace_of_open (hne : (shadow ⁻¹' U).Nonempty) :
    InjectivelyPathConnectedSpace U := by
  have hT := (isOpen_iff.mp hU).cofinite hne
  refine ⟨fun x y hxy ↦ ?_⟩
  suffices h : ∃ γ : Path (x : Space R) y, Function.Injective γ ∧ ∀ u, γ u ∈ U by
    obtain ⟨γ, hγ, hγU⟩ := h
    exact ⟨InjectivePathConcat.toSub γ hγU, InjectivePathConcat.toSub_injective hγU hγ⟩
  have hxy' : (x : Space R) ≠ y := fun h ↦ hxy (Subtype.ext h)
  obtain ⟨x, hx⟩ := x
  obtain ⟨y, hy⟩ := y
  simp only at hxy' ⊢
  -- shadows to shadows
  have hsh : ∀ a b, a ∈ shadow ⁻¹' U → b ∈ shadow ⁻¹' U → a ≠ b →
      ∃ γ : Path (shadow a : Space R) (shadow b), Function.Injective γ ∧
        ∀ u, γ u ∈ U ∧ ∃ c, γ u = shadow c := by
    intro a b ha hb hab
    obtain ⟨φ, hφ, h0, h1, hφT⟩ := exists_injective_map hR hT ha hb hab
    exact ⟨shadowPath φ hφ h0 h1, fun u v h ↦ hφ (shadow_injective h),
      fun u ↦ ⟨hφT u, φ u, rfl⟩⟩
  -- a base point to a shadow
  have hbs : ∀ r b, base r ∈ U → b ∈ shadow ⁻¹' U →
      ∃ γ : Path (base r : Space R) (shadow b), Function.Injective γ ∧ ∀ u, γ u ∈ U ∧
        (∀ c, γ u = shadow c → c ∈ shadow ⁻¹' U) ∧
        (∀ c, γ u = base c → c ∈ pathComponentIn (base ⁻¹' U) r) := by
    intro r b hr hb
    obtain ⟨s, hsT, hsb, γ, hγ, hγU⟩ := exists_jump hU hne hr b
    obtain ⟨δ, hδ, hδU⟩ := hsh s b hsT hb hsb
    refine ⟨γ.trans δ, injective_trans' γ δ hγ hδ fun u v h ↦ ?_, fun u ↦ ?_⟩
    · rcases (hγU u).right with h' | ⟨z, _, h'⟩
      · exact h'
      · obtain ⟨c, hc⟩ := (hδU v).right
        rw [h', hc] at h
        exact nomatch h
    · rw [Path.trans_apply]
      split_ifs
      · refine ⟨(hγU _).left, fun c hc ↦ ?_, fun c hc ↦ ?_⟩
        · rcases (hγU _).right with h' | ⟨z, _, h'⟩
          · rw [h'] at hc
            rw [← shadow_injective hc]
            exact hsT
          · rw [h'] at hc
            exact nomatch hc
        · rcases (hγU _).right with h' | ⟨z, hz, h'⟩
          · rw [h'] at hc
            exact nomatch hc
          · rw [h'] at hc
            rw [← base_injective hc]
            exact hz
      · refine ⟨(hδU _).left, fun c hc ↦ ?_, fun c hc ↦ ?_⟩
        · change shadow c ∈ U
          rw [← hc]
          exact (hδU _).left
        · obtain ⟨c', hc'⟩ := (hδU _).right
          rw [hc'] at hc
          exact nomatch hc
  cases x with
  | shadow a =>
    cases y with
    | shadow b =>
      obtain ⟨γ, hγ, hγU⟩ := hsh a b hx hy fun h ↦ hxy' (h ▸ rfl)
      exact ⟨γ, hγ, fun u ↦ (hγU u).left⟩
    | base r =>
      obtain ⟨γ, hγ, hγU⟩ := hbs r a hy hx
      refine ⟨γ.symm, hγ.comp unitInterval.symm_bijective.injective, fun u ↦ (hγU _).left⟩
  | base r =>
    cases y with
    | shadow b =>
      obtain ⟨γ, hγ, hγU⟩ := hbs r b hx hy
      exact ⟨γ, hγ, fun u ↦ (hγU u).left⟩
    | base t =>
      have hrt : r ≠ t := fun h ↦ hxy' (h ▸ rfl)
      by_cases hC : t ∈ pathComponentIn (base ⁻¹' U) r
      · obtain ⟨α, hα, hαC⟩ := exists_arc
          (isPathConnected_pathComponentIn (show r ∈ base ⁻¹' U from hx))
          (mem_pathComponentIn_self (show r ∈ base ⁻¹' U from hx)) hC hrt
        exact ⟨α.map continuous_base, base_injective.comp hα,
          fun u ↦ mem_preimage.mp (pathComponentIn_subset (F := base ⁻¹' U) (hαC u))⟩
      · obtain ⟨s₁, hs₁T, -, γ₁, hγ₁, hγ₁U⟩ := exists_jump hU hne hx r
        obtain ⟨s₂, hs₂T, hs₂, γ₂, hγ₂, hγ₂U⟩ := exists_jump hU hne hy s₁
        obtain ⟨δ, hδ, hδU⟩ := hsh s₁ s₂ hs₁T hs₂T (Ne.symm hs₂)
        have hγ₂s : ∀ v c, γ₂ v = shadow c → c = s₂ := by
          intro v c h
          rcases (hγ₂U v).right with h' | ⟨z, _, h'⟩
          · rw [h'] at h
            exact (shadow_injective h).symm
          · rw [h'] at h
            exact nomatch h
        let ρ := δ.trans γ₂.symm
        have hρ : Function.Injective ρ := by
          refine injective_trans' δ γ₂.symm hδ (hγ₂.comp unitInterval.symm_bijective.injective)
            fun u v h ↦ ?_
          obtain ⟨c, hc⟩ := (hδU u).right
          rw [hc] at h ⊢
          rw [hγ₂s _ c h.symm]
        have hρv : ∀ u, ρ u ∈ U ∧ ((∃ c, ρ u = shadow c) ∨
            ∃ c ∈ pathComponentIn (base ⁻¹' U) t, ρ u = base c) := by
          intro u
          simp only [ρ, Path.trans_apply]
          split_ifs
          · exact ⟨(hδU _).left, Or.inl (hδU _).right⟩
          · refine ⟨(hγ₂U _).left, ?_⟩
            rcases (hγ₂U _).right with h' | ⟨z, hz, h'⟩
            · exact Or.inl ⟨s₂, h'⟩
            · exact Or.inr ⟨z, hz, h'⟩
        refine ⟨γ₁.trans ρ, injective_trans' γ₁ ρ hγ₁ hρ fun u v h ↦ ?_, fun u ↦ ?_⟩
        · rcases (hγ₁U u).right with h' | ⟨c, hc₁, h'⟩
          · exact h'
          · exfalso
            rw [h'] at h
            rcases (hρv v).right with ⟨c', hc'⟩ | ⟨c', hc₂, hc'⟩
            · rw [hc'] at h
              exact nomatch h
            · rw [hc'] at h
              obtain rfl := base_injective h
              apply hC
              rw [← pathComponentIn_congr hc₁, pathComponentIn_congr hc₂]
              exact mem_pathComponentIn_self hy
        · rw [Path.trans_apply]
          split_ifs
          · exact (hγ₁U _).left
          · exact (hρv _).left

end Arcs

/-- The shadow space of a connected, locally arc connected Hausdorff space with at least
continuum many points is locally arc connected. -/
theorem locallyArcConnectedSpace [T2Space R] [LocallyArcConnectedSpace R] [PreconnectedSpace R]
    [Nontrivial R] [Infinite R] (hR : 𝔠 ≤ #R) : LocallyInjectivelyPathConnectedSpace (Space R) := by
  refine ⟨fun z U hU hz ↦ ?_⟩
  cases z with
  | base r =>
    exact LocallyInjectivelyPathConnectedSpace.exists_open_image isOpenEmbedding_base r hU hz
  | shadow s => exact ⟨U, hU, hz, subset_rfl, arcConnectedSpace_of_open hR hU ⟨s, hz⟩⟩

end TopologyByExample.ShadowCopy

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.StarMetrization
section _Consolidated_002

/-!
# Convergence and local compactness in CW-complexes

A first-countable CW-complex is locally compact. The infinite stars and
bouquets, though not first countable, are Fréchet–Urysohn.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X]

private theorem finite_at_nhds [FirstCountableTopology X] {ι : Type*} (A : ι → Set X)
    (hc : ∀ K : Set X, IsCompact K → {i | (K ∩ A i).Nonempty}.Finite) (x : X) :
    ∃ U ∈ 𝓝 x, {i | (U ∩ A i).Nonempty}.Finite := by
  classical
  by_contra! h
  obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
  let P (z : ℕ × ι) := (U z.1 ∩ A z.2).Nonempty
  let R (w z : ℕ × ι) := w.1 < z.1 ∧ w.2 ≠ z.2
  have hs (s : Finset (ℕ × ι)) (_ : ∀ w ∈ s, P w) : ∃ z, P z ∧ ∀ w ∈ s, R w z := by
    let n := s.sup Prod.fst + 1
    obtain ⟨i, hi, he⟩ := (h (U n) (hu.mem n)).exists_notMem_finite
      (s.finite_toSet.image Prod.snd)
    exact ⟨(n,i), hi, fun w hw ↦ ⟨Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hw),
      fun e ↦ he ⟨w, hw, e⟩⟩⟩
  obtain ⟨f, hf, hr⟩ := exists_seq_of_forall_finset_exists P R hs
  choose y hy using (show ∀ n, (U (f n).1 ∩ A (f n).2).Nonempty from hf)
  have hm : StrictMono (fun n ↦ (f n).1) := fun m n hmn ↦ (hr m n hmn).1
  have ht : Tendsto y atTop (𝓝 x) := by
    refine hu.toHasBasis.tendsto_right_iff.mpr fun n _ ↦ ?_
    filter_upwards [eventually_ge_atTop n] with k hk
    exact hu.antitone (hk.trans (hm.id_le k)) (hy k).1
  have hinj : Function.Injective (fun n ↦ (f n).2) := by
    intro m n e
    exact le_antisymm (not_lt.mp fun hnm ↦ (hr n m hnm).2 e.symm)
      (not_lt.mp fun hmn ↦ (hr m n hmn).2 e)
  exact (infinite_range_of_injective hinj)
    ((hc _ ht.isCompact_insert_range).subset (by
      rintro _ ⟨n, rfl⟩
      exact ⟨y n, Or.inr (mem_range_self n), (hy n).2⟩))

/-- A countable local base forces a neighbourhood meeting only finitely many cells. -/
theorem cw_firstCountable_locallyCompact [h : CWComplexSpace X] [FirstCountableTopology X] :
    LocallyCompactSpace X := by
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  have : WeaklyLocallyCompactSpace X := by
    constructor
    intro x
    obtain ⟨U, hu, hf⟩ := finite_at_nhds (fun c : Σ n, cw.cell n ↦ cwOpenCell c.1 c.2)
      (fun _ ↦ cw_isCompact_finite_openCells) x
    refine ⟨_, hf.isCompact_biUnion (fun c _ ↦
      (show IsCompact (cwClosedCell c.1 c.2) from Topology.RelCWComplex.isCompact_closedCell)),
      mem_of_superset hu ?_⟩
    intro y hy
    have hcov : (⋃ n, ⋃ i : cw.cell n, cwOpenCell n i) = (univ : Set X) :=
      Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ y :
      y ∈ ⋃ n, ⋃ i : cw.cell n, cwOpenCell n i)
    exact mem_biUnion (x := ⟨n,i⟩) ⟨y, hy, hi⟩
      (Topology.RelCWComplex.openCell_subset_closedCell (C := (univ : Set X))
        (D := ∅) n i hi)
  infer_instance

/-- Closedness of a sequentially closed set can be tested on the characteristic balls. -/
theorem cw_sequential [h : CWComplexSpace X] : SequentialSpace X := by
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  refine ⟨fun s hs ↦ cw.closed' s (subset_univ _) fun n i ↦ ?_⟩
  let f : Metric.closedBall (0 : Fin n → ℝ) 1 → X :=
    (Metric.closedBall 0 1).domRestrict (cw.map n i)
  have hf : Continuous f := (cw.continuousOn n i).domRestrict
  have he : f '' (f ⁻¹' s) = s ∩ cw.map n i '' Metric.closedBall 0 1 := by
    rw [image_preimage_eq_inter_range]
    exact congrArg (s ∩ ·) (range_domRestrict _ _)
  rw [← he]
  exact hf.isClosedMap _ (hs.preimage hf.seqContinuous).isClosed

private theorem frechet_of_intervals [T2Space X] {ι : Type*} (p : X) (f : ι → I → X)
    (hf : ∀ i, Continuous (f i))
    (hc : ∀ s, IsClosed s ↔ ∀ i, IsClosed (f i ⁻¹' s))
    (hd : ∀ i j a b, f i a = f j b → f i a ≠ p → i = j) : FrechetUrysohnSpace X := by
  refine ⟨fun s x hx ↦ ?_⟩
  let A (i : ι) := f i '' closure (f i ⁻¹' s)
  let B := s ∪ ⋃ i, A i
  have hB : IsClosed B := by
    refine (hc B).mpr fun i ↦ ?_
    have he : f i ⁻¹' B = f i ⁻¹' (A i ∪ ({p} ∩ B)) := by
      ext t
      constructor
      · intro ht
        by_cases h : f i t = p
        · exact Or.inr ⟨h, ht⟩
        left
        rcases ht with hs | hu
        · exact ⟨t, subset_closure hs, rfl⟩
        obtain ⟨j, a, ha, e⟩ := mem_iUnion.mp hu
        obtain rfl := hd i j t a e.symm h
        exact ⟨a, ha, e⟩
      · rintro (ha | hb)
        · exact Or.inr (mem_iUnion.mpr ⟨i, ha⟩)
        · exact hb.2
    rw [he]
    exact (((hf i).isClosedMap _ isClosed_closure).union
      (finite_singleton p |>.inter_of_left B |>.isClosed)).preimage (hf i)
  rcases closure_minimal (show s ⊆ B from subset_union_left) hB hx with hs | ha
  · exact subset_seqClosure hs
  obtain ⟨i, t, ht, rfl⟩ := mem_iUnion.mp ha
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp ht
  exact ⟨f i ∘ u, hu, ((hf i).tendsto t).comp ht⟩

variable {ι : Type*}

/-- The weak wedge of intervals is Fréchet–Urysohn, regardless of the number of spokes. -/
theorem star_frechet : FrechetUrysohnSpace (CWStar ι) := by
  apply frechet_of_intervals CWStar.center CWStar.spoke CWStar.continuous_spoke CWStar.isClosed_iff
  intro i j a b he hn
  unfold CWStar.spoke at he hn
  split at he <;> split at he <;> simp_all

/-- The weak wedge of circles is Fréchet–Urysohn, regardless of the number of petals. -/
theorem bouquet_frechet : FrechetUrysohnSpace (Bouquet ι) := by
  apply frechet_of_intervals Bouquet.center Bouquet.petal Bouquet.continuous_petal
    Bouquet.isClosed_iff
  intro i j a b he hn
  unfold Bouquet.petal at he hn
  split at he <;> split at he <;> simp_all

theorem countableBouquet_frechet : FrechetUrysohnSpace CountableBouquet := by
  have := bouquet_frechet (ι := ℤ)
  exact countableBouquetHomeomorph.isInducing.frechetUrysohnSpace

/-- One point from each cell gives a closed discrete set. -/
private theorem countable_cells [T2Space X] [cw : Topology.CWComplex (univ : Set X)]
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : Countable (Σ n, cw.cell n) := by
  let f (c : Σ n, cw.cell n) := cw.map c.1 c.2 0
  have hf (c : Σ n, cw.cell n) : f c ∈ cwOpenCell c.1 c.2 :=
    Topology.RelCWComplex.map_zero_mem_openCell _ _
  have unique (c d : Σ n, cw.cell n) (h : f c ∈ cwOpenCell d.1 d.2) : c = d := by
    by_contra hne
    exact disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ c) (mem_univ d) hne) (hf c) h
  have hinj : Function.Injective f := fun c d h ↦ unique c d (h.symm ▸ hf d)
  suffices (range f).Countable by
    have := this.to_subtype
    exact (rangeFactorization_injective.mpr hinj).countable
  by_contra hn
  obtain ⟨x, hx⟩ := he _ hn
  have hcl : IsClosed (range f \ {x}) := by
    refine cw_isClosed_of_subsingleton_inter_openCell fun n i ↦ ?_
    rintro _ ⟨⟨⟨c, rfl⟩, -⟩, hc⟩ _ ⟨⟨⟨d, rfl⟩, -⟩, hd⟩
    exact congrArg f ((unique c ⟨n,i⟩ hc).trans (unique d ⟨n,i⟩ hd).symm)
  have hx' : x ∈ closure (range f \ {x}) :=
    mem_closure_iff_nhdsWithin_neBot.mpr (accPt_principal_iff_nhdsWithin.mp hx)
  rw [hcl.closure_eq] at hx'
  exact hx'.2 rfl

/-- A CW-complex of countable extent is separable. -/
theorem cw_countableExtent_separable [h : CWComplexSpace X]
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : SeparableSpace X := by
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  have : Countable (Σ n, cw.cell n) := countable_cells he
  have hcov : (⋃ c : Σ n, cw.cell n, cwClosedCell c.1 c.2) = univ := by
    rw [iUnion_sigma]
    exact cw.union'
  apply isSeparable_univ_iff.mp
  rw [← hcov]
  refine isSeparable_iUnion.mpr ?_
  rintro ⟨n,i⟩
  have hsep := isSeparable_range (cw.continuousOn n i).domRestrict
  rw [range_domRestrict] at hsep
  exact hsep

/-- A countable dense set generates a countable subcomplex, necessarily the entire space. -/
theorem cw_separable_sigmaCompact [h : CWComplexSpace X] [SeparableSpace X] :
    SigmaCompactSpace X := by
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  let cells (s : Set X) := {c : Σ n, cw.cell n | (s ∩ cwOpenCell c.1 c.2).Nonempty}
  let fill (s : Set X) := ⋃ c : cells s, cwClosedCell c.val.1 c.val.2
  have hfill (s : Set X) (hs : IsSigmaCompact s) : IsSigmaCompact (fill s) := by
    obtain ⟨K, hk, rfl⟩ := hs
    have hc : (cells (⋃ n, K n)).Countable := by
      refine (countable_iUnion (fun n ↦ (cw_isCompact_finite_openCells (hk n)).countable)).mono ?_
      rintro c ⟨x, hx, hxc⟩
      obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨n, x, hn, hxc⟩
    have := hc.to_subtype
    exact isSigmaCompact_iUnion_of_isCompact _ fun _ ↦ Topology.RelCWComplex.isCompact_closedCell
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense X
  let A (k : ℕ) := fill^[k] D
  have ha (k : ℕ) : IsSigmaCompact (A k) := by
    induction k with
    | zero =>
      change IsSigmaCompact D
      have := hd.to_subtype
      simpa using isSigmaCompact_iUnion_of_isCompact (fun x : D ↦ ({x.val} : Set X))
        (fun _ ↦ isCompact_singleton)
    | succ k ih =>
      unfold A
      rw [Function.iterate_succ_apply']
      exact hfill _ ih
  have hcl : IsClosed (⋃ k, A k) := by
    apply Topology.CWComplex.isClosed_of_disjoint_openCell_or_isClosed_inter_closedCell
      (C := (univ : Set X)) (subset_univ _)
    intro n _ i
    by_cases hd : Disjoint (⋃ k, A k) (cwOpenCell n i)
    · exact Or.inl hd
    obtain ⟨x, hx, hxi⟩ := not_disjoint_iff.mp hd
    obtain ⟨k, hk⟩ := mem_iUnion.mp hx
    have hsub : cwClosedCell n i ⊆ ⋃ k, A k := by
      intro y hy
      apply mem_iUnion.mpr
      refine ⟨k + 1, ?_⟩
      unfold A
      rw [Function.iterate_succ_apply']
      exact mem_iUnion.mpr ⟨⟨⟨n,i⟩, x, hk, hxi⟩, hy⟩
    exact Or.inr ((inter_eq_right.mpr hsub).symm ▸
      (show IsClosed (cwClosedCell n i) from Topology.RelCWComplex.isClosed_closedCell))
  have he : (⋃ k, A k) = univ := eq_univ_of_forall fun x ↦
    closure_minimal (show D ⊆ ⋃ k, A k from subset_iUnion A 0) hcl (hdense x)
  exact isSigmaCompact_univ_iff.mp (he ▸ isSigmaCompact_iUnion A ha)

private theorem open_inter_of_max [T2Space X] [cw : Topology.CWComplex (univ : Set X)]
    {U : Set X} (hu : IsOpen U) {n : ℕ} (i : cw.cell n)
    (hmax : ∀ m, ∀ j : cw.cell m, (U ∩ cwOpenCell m j).Nonempty → m ≤ n) :
    IsOpen (U ∩ cwOpenCell n i) := by
  apply isClosed_compl_iff.mp
  refine cw.closed' _ (subset_univ _) fun m j ↦ ?_
  by_cases hle : m ≤ n
  · let F := Topology.CWComplex.cellFrontier (C := (univ : Set X)) m j
    have hdis : Disjoint F (cwOpenCell n i) :=
      (Topology.CWComplex.disjoint_skeletonLT_openCell (C := (univ : Set X)) (j := i)
        (show (m : ℕ∞) ≤ n by exact_mod_cast hle)).mono_left
        (Topology.CWComplex.cellFrontier_subset_skeletonLT (C := (univ : Set X)) m j)
    have hcl : IsClosed (cwClosedCell m j) := Topology.CWComplex.isClosed_closedCell
    change IsClosed (_ ∩ cwClosedCell m j)
    have he : cwClosedCell m j = F ∪ cwOpenCell m j :=
      (Topology.CWComplex.cellFrontier_union_openCell_eq_closedCell (C := (univ : Set X)) m j).symm
    by_cases h : (⟨m,j⟩ : Σ k, cw.cell k) = ⟨n,i⟩
    · have heq : cwOpenCell m j = cwOpenCell n i := congrArg
        (fun c : Σ k, cw.cell k ↦ cwOpenCell c.1 c.2) h
      rw [show (U ∩ cwOpenCell n i)ᶜ ∩ cwClosedCell m j =
          (Uᶜ ∩ cwClosedCell m j) ∪ F from by
            rw [he, heq]
            ext x
            have hne : x ∈ F → x ∈ cwOpenCell n i → False := fun hx hy ↦
              disjoint_left.mp hdis hx hy
            simp only [mem_inter_iff, mem_union, mem_compl_iff]
            tauto]
      exact (hu.isClosed_compl.inter hcl).union Topology.CWComplex.isClosed_cellFrontier
    have hd : Disjoint (cwClosedCell m j) (cwOpenCell n i) := by
      rw [he, disjoint_union_left]
      exact ⟨hdis, cw.pairwiseDisjoint' (mem_univ _) (mem_univ _) h⟩
    rw [inter_eq_right.mpr (show cwClosedCell m j ⊆ (U ∩ cwOpenCell n i)ᶜ from
      fun _ hx hy ↦ disjoint_left.mp hd hx hy.2)]
    exact hcl
  have hsub : cwClosedCell m j ⊆ Uᶜ := by
    rw [cwClosedCell, ← Topology.RelCWComplex.closure_openCell_eq_closedCell]
    exact closure_minimal (fun x hx hxU ↦ hle (hmax m j ⟨x,hxU,hx⟩)) hu.isClosed_compl
  change IsClosed (_ ∩ cwClosedCell m j)
  rw [inter_eq_right.mpr (hsub.trans (compl_subset_compl.mpr inter_subset_left))]
  exact Topology.CWComplex.isClosed_closedCell

/-- Every nonempty open set in a finite-dimensional CW-complex has a nonempty
open part inside a compact closed cell. -/
theorem cw_finiteDimensional_baire [h : CWComplexSpace X] [hdim : FiniteDimensionalSpace X] :
    BaireSpace X := by
  classical
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  obtain ⟨D, hD⟩ := hdim.out
  refine ⟨fun f ho hd ↦ dense_iff_inter_open.mpr fun U hu ⟨x,hx⟩ ↦ ?_⟩
  let dims := {m : ℕ | ∃ j : cw.cell m, (U ∩ cwOpenCell m j).Nonempty}
  have hb : BddAbove dims :=
    ⟨D, fun m ⟨j,_⟩ ↦ not_lt.mp fun hgt ↦ (cw_coveringDimLe_isEmpty_cell_gt hD hgt).false j⟩
  have hne : dims.Nonempty := by
    have hcov : (⋃ n, ⋃ i : cw.cell n, cwOpenCell n i) = (univ : Set X) :=
      Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ x :
      x ∈ ⋃ n, ⋃ i : cw.cell n, cwOpenCell n i)
    exact ⟨n, i, x, hx, hi⟩
  obtain ⟨i,hi⟩ := Nat.sSup_mem hne hb
  let V := U ∩ cwOpenCell (sSup dims) i
  have hv : IsOpen V := open_inter_of_max hu i fun m j hj ↦ le_csSup hb ⟨j,hj⟩
  have hs : V ⊆ cwClosedCell (sSup dims) i := inter_subset_right.trans
    (Topology.CWComplex.openCell_subset_closedCell _ _)
  have : CompactSpace (cwClosedCell (sSup dims) i) :=
    isCompact_iff_compactSpace.mp Topology.CWComplex.isCompact_closedCell
  have : LocallyCompactSpace V :=
    (IsOpenEmbedding.inclusion hs (hv.preimage continuous_subtypeVal)).locallyCompactSpace
  have : Nonempty V := hi.to_subtype
  obtain ⟨y, hy⟩ := (dense_iInter_of_isOpen (fun n ↦ (ho n).preimage
    (continuous_subtypeVal (p := (· ∈ V)))) (fun n ↦
      (hd n).preimage hv.isOpenMap_subtypeVal)).nonempty
  exact ⟨y.val, y.property.1, mem_iInter.mpr (fun n ↦ mem_iInter.mp hy n)⟩

private theorem not_ccc_of_petals {ι : Type*} [Uncountable ι] (U : ι → Set X)
    (ho : ∀ i, IsOpen (U i)) (hn : ∀ i, (U i).Nonempty)
    (hd : ∀ i j x, x ∈ U i → x ∈ U j → i = j) :
    ¬∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro h
  have hi : Function.Injective U := by
    intro i j he
    obtain ⟨x, hx⟩ := hn i
    exact hd i j x hx (he ▸ hx)
  have hc : (range U).Countable := by
    apply h
    · rintro _ ⟨i,rfl⟩
      exact ⟨ho i, hn i⟩
    · rintro _ ⟨i,rfl⟩ _ ⟨j,rfl⟩ hne
      exact disjoint_left.mpr fun _ hx hy ↦ hne (congrArg U (hd i j _ hx hy))
  exact not_countable_univ (α := ι) (by simpa using hc.preimage hi)

open CWStar in
theorem uncountableStar_not_ccc :
    ¬∀ S : Set (Set UncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  refine not_ccc_of_petals (ι := OmegaOne) _ isOpen_openSpoke
    (fun i ↦ ⟨_, ⟨1, zero_lt_one, le_rfl⟩, rfl⟩) ?_
  rintro i j _ ⟨r,rfl⟩ ⟨s,h⟩
  exact (pt.inj h).1

open Bouquet in
theorem uncountableBouquet_not_ccc :
    ¬∀ S : Set (Set UncountableBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  refine not_ccc_of_petals openPetal isOpen_openPetal
    (fun i ↦ ⟨_, ⟨1/2, by norm_num, by norm_num⟩, rfl⟩) ?_
  rintro i j _ ⟨r,rfl⟩ ⟨s,h⟩
  exact (pt.inj h).1

end TopologyByExample.CWComplexes

end

end _Consolidated_002
