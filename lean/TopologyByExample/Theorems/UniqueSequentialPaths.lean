/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.ClosedImageNormality
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Extracting arcs using uniqueness of sequential limits

Quotient the unit interval by equality of path values. Sequential compactness shows
that the quotient map is closed, so the quotient is Hausdorff. An arc there maps to
an injective path in the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster. The section on KC spaces, where injective paths are arcs, was added by Claude Opus
5.5 (Anthropic's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [UniqueSequentialLimitsSpace X]

/-- For a continuous map from a compact first-countable Hausdorff space to a space with
unique sequential limits, the quotient by equality of values is Hausdorff. -/
theorem t2Space_quotient_ker_of_uniqueSequentialLimitsSpace
    [CompactSpace Y] [FirstCountableTopology Y] [T2Space Y] {f : Y → X} (hf : Continuous f) :
    T2Space (Quotient (Setoid.ker f)) := by
  let q := Quotient.mk (Setoid.ker f)
  have hq : IsClosedMap q := by
    intro C hC
    apply isQuotientMap_quotient_mk'.isClosed_preimage.mp
    apply IsSeqClosed.isClosed
    intro u t hu ht
    change ∀ n, ∃ c ∈ C, q c = q (u n) at hu
    choose c hc he using hu
    obtain ⟨a, ha, φ, hφ, hlim⟩ := hC.isCompact.tendsto_subseq hc
    have h₁ := (hf.tendsto a).comp hlim
    have h₂ := (hf.tendsto t).comp (ht.comp hφ.tendsto_atTop)
    have he' : f ∘ c ∘ φ = f ∘ u ∘ φ := funext fun n ↦ Quotient.exact (he (φ n))
    rw [he'] at h₁
    exact ⟨a, ha, Quotient.sound (UniqueSequentialLimitsSpace.eq_of_tendsto h₁ h₂)⟩
  have hs : Function.Surjective q := Quotient.mk_surjective
  have : NormalSpace (Quotient (Setoid.ker f)) :=
    normalSpace_of_closed_continuous_surjective continuous_quotient_mk' hq hs
  have : T1Space (Quotient (Setoid.ker f)) := by
    refine ⟨fun a ↦ ?_⟩
    obtain ⟨y, rfl⟩ := hs a
    simpa only [image_singleton] using hq {y} isClosed_singleton
  infer_instance

/-- In a space with unique sequential limits, each path between distinct points contains
an injective path between the same points. -/
theorem path_contains_injective_of_uniqueSequentialLimitsSpace {x y : X} (p : Path x y)
    (hxy : x ≠ y) : ∃ r : Path x y, Function.Injective r ∧ range r ⊆ range p := by
  let Q := Quotient (Setoid.ker p)
  let q : I → Q := Quotient.mk (Setoid.ker p)
  let g : Q → X := Quotient.lift p fun _ _ h ↦ h
  have hg : Continuous g := Continuous.quotient_lift p.continuous _
  have hi : Function.Injective g := by
    intro a b
    exact Quotient.inductionOn₂ a b fun _ _ he ↦ Quotient.sound he
  have : T2Space Q := t2Space_quotient_ker_of_uniqueSequentialLimitsSpace p.continuous
  let v : Path (q 0) (q 1) := ⟨⟨q, continuous_quotient_mk'⟩, rfl, rfl⟩
  have hne : q 0 ≠ q 1 :=
    fun he ↦ hxy (p.source.symm.trans ((congrArg g he).trans p.target))
  obtain ⟨r, hr, hrange⟩ := PathLoopErasure.path_contains_injective v hne
  refine ⟨(r.map hg).cast p.source.symm p.target.symm, hi.comp hr, ?_⟩
  rintro _ ⟨t, rfl⟩
  obtain ⟨s, hs⟩ := hrange (mem_range_self t)
  exact ⟨s, congrArg g hs⟩

/-- A path-preconnected space with unique sequential limits is injectively path connected. -/
theorem injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace [PathPreconnectedSpace X] :
    InjectivelyPathConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
  obtain ⟨r, hr, _⟩ := path_contains_injective_of_uniqueSequentialLimitsSpace p hxy
  exact ⟨r, hr⟩

/-- A locally path-connected space with unique sequential limits is locally injectively path
connected. -/
theorem locallyInjectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace
    [LocallyPathConnectedSpace X] :
    LocallyInjectivelyPathConnectedSpace X := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  let V := pathComponentIn U x
  have : PathConnectedSpace V :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponentIn hx)
  have : UniqueSequentialLimitsSpace V := by
    refine ⟨fun {u a b} ha hb ↦ Subtype.ext ?_⟩
    exact UniqueSequentialLimitsSpace.eq_of_tendsto
      ((continuous_subtypeVal.tendsto a).comp ha) ((continuous_subtypeVal.tendsto b).comp hb)
  exact ⟨V, hU.pathComponentIn x, mem_pathComponentIn_self hx,
    pathComponentIn_subset, injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace⟩

open Cardinal in
/-- Below the continuum, uniqueness of sequential limits forces total path disconnectedness. -/
theorem totallyPathDisconnectedSpace_of_uniqueSequentialLimitsSpace_of_mk_lt_continuum
    (h : #X < 𝔠) : TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  by_contra hxy
  obtain ⟨r, hr, _⟩ := path_contains_injective_of_uniqueSequentialLimitsSpace p hxy
  apply h.not_ge
  simpa only [mk_unitInterval, lift_continuum, lift_uzero] using
    lift_mk_le_lift_mk_of_injective hr

/-! ### KC spaces -/

omit [UniqueSequentialLimitsSpace X] in
/-- In a KC space, an injective path is a closed map, hence an arc. -/
theorem ArcConnectedSpace.of_kcSpace [KCSpace X] (h : InjectivelyPathConnectedSpace X) :
    ArcConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp⟩ := h.exists_injective_path x y hxy
  refine ⟨p, (IsClosedEmbedding.of_continuous_injective_isClosedMap p.continuous hp
    fun C hC ↦ ?_).isEmbedding⟩
  exact KCSpace.isClosed_of_isCompact _ (hC.isCompact.image p.continuous)

omit [UniqueSequentialLimitsSpace X] in
/-- Subspaces of KC spaces are KC. -/
theorem kcSpace_subtype [KCSpace X] (V : Set X) : KCSpace V := by
  refine ⟨fun s hs ↦ ?_⟩
  have h := KCSpace.isClosed_of_isCompact _ (hs.image continuous_subtypeVal)
  have h2 : IsClosed ((Subtype.val : V → X) ⁻¹' (Subtype.val '' s)) :=
    h.preimage continuous_subtypeVal
  rwa [Subtype.val_injective.preimage_image] at h2

omit [UniqueSequentialLimitsSpace X] in
/-- In a KC space, local injective path connectedness is local arc connectedness. -/
theorem LocallyArcConnectedSpace.of_kcSpace [KCSpace X]
    (h : LocallyInjectivelyPathConnectedSpace X) : LocallyArcConnectedSpace X := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨V, hv, hxv, hs, hc⟩ := h.exists_open x U hU hx
  have := kcSpace_subtype V
  exact ⟨V, hv, hxv, hs, .of_kcSpace hc⟩

end TopologyByExample
