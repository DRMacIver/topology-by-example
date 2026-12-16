/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.NonseparableRigidCW
public import TopologyByExample.Theorems.ArcSubspaceTools
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.InjectivePathConcat
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Sober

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
theorem injectivelyPathConnectedSpace_of_open (hne : (shadow ⁻¹' U).Nonempty) :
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

/-- The shadow space of a connected, locally injectively path connected Hausdorff space with at
least continuum many points is locally injectively path connected. -/
theorem locallyArcConnectedSpace [T2Space R] [LocallyArcConnectedSpace R] [PreconnectedSpace R]
    [Nontrivial R] [Infinite R] (hR : 𝔠 ≤ #R) : LocallyInjectivelyPathConnectedSpace (Space R) := by
  refine ⟨fun z U hU hz ↦ ?_⟩
  cases z with
  | base r =>
    exact LocallyInjectivelyPathConnectedSpace.exists_open_image isOpenEmbedding_base r hU hz
  | shadow s => exact ⟨U, hU, hz, subset_rfl, injectivelyPathConnectedSpace_of_open hR hU ⟨s, hz⟩⟩

end TopologyByExample.ShadowCopy
