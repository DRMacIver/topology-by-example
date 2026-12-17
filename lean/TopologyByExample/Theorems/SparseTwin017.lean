/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Connected.LocallyConnected
public import TopologyByExample.Theorems.TinyBundle043

/-!
# `TopologyByExample.Theorems.SparseTwin017`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.SimpleClosedCurves
section _Consolidated_001

/-!
# Simple closed curves and hereditary unicoherence

A simple closed curve is the image of a continuous injective map from the
circle. Hereditary unicoherence excludes such a curve: the images of its two
semicircles would have a disconnected two-point intersection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample

/-- The space contains no simple closed curve. -/
def NoSimpleClosedCurve (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ f : C(Circle, X), ¬ Function.Injective f

/-- Hereditary unicoherence excludes simple closed curves in Hausdorff spaces. -/
theorem HereditarilyUnicoherentSpace.noSimpleClosedCurve {X : Type*}
    [TopologicalSpace X] [T2Space X] (hX : HereditarilyUnicoherentSpace X) :
    NoSimpleClosedCurve X := by
  intro f hf
  let a : Circle := 1
  let b : Circle := -1
  have hab : a ≠ b := (Circle.neg_ne_self 1).symm
  let A := range (Circle.path a b)
  let B := range (Circle.path b a)
  have hAc : IsCompact A := isCompact_range (Circle.path a b).continuous
  have hBc : IsCompact B := isCompact_range (Circle.path b a).continuous
  have hA : IsPreconnected A := isPreconnected_range (Circle.path a b).continuous
  have hB : IsPreconnected B := isPreconnected_range (Circle.path b a).continuous
  have hi := hX (f '' A) (f '' B) (hAc.image f.continuous)
    (hA.image _ f.continuous.continuousOn) (hBc.image f.continuous)
    (hB.image _ f.continuous.continuousOn)
  have he : f '' A ∩ f '' B = {f a, f b} := by
    rw [← Set.image_inter hf]
    change f '' (range (Circle.path a b) ∩ range (Circle.path b a)) = _
    rw [Circle.range_path_inter_range_path hab]
    simp
  rw [he] at hi
  have hsub := hi.isDiscrete_iff_subsingleton.mp (Set.toFinite {f a, f b}).isDiscrete
  exact hab (hf (hsub (by simp) (by simp)))

end TopologyByExample

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.ArcCircleGluing
section _Consolidated_002

/-!
# Gluing two arcs to obtain a simple closed curve

Two injective paths with the same distinct endpoints and with no other common
point give a continuous injection of the circle. The construction uses the
quotient of a closed interval identifying its endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample

/-- A continuous closed loop injective on a half-open period parametrizes a simple closed curve. -/
theorem exists_circle_injection_of_period {X : Type*} [TopologicalSpace X]
    {T : ℝ} (hT : 0 < T) (F : ℝ → X) (hF : ContinuousOn F (Icc 0 T))
    (hends : F 0 = F T) (hinj : InjOn F (Ico 0 T)) :
    ∃ f : C(Circle, X), Function.Injective f := by
  let : Fact (0 < T) := ⟨hT⟩
  let g : C(AddCircle T, X) :=
    ⟨AddCircle.liftIco T 0 F, AddCircle.liftIco_zero_continuous hends hF⟩
  have hg : Function.Injective g := by
    intro x y hxy
    apply (AddCircle.equivIco T 0).injective
    apply Subtype.ext
    apply hinj
    · simpa only [zero_add] using (AddCircle.equivIco T 0 x).property
    · simpa only [zero_add] using (AddCircle.equivIco T 0 y).property
    · exact hxy
  let e := AddCircle.homeomorphCircle (ne_of_gt hT)
  exact ⟨g.comp e.symm.toContinuousMap, hg.comp e.symm.injective⟩

/-- Follow the first arc, then the reverse of the second, with period two. -/
def twoArcLoop {X : Type*} [TopologicalSpace X] {a b : X}
    (p q : Path a b) (t : ℝ) : X :=
  if t ≤ 1 then p.extend t else q.extend (2 - t)

/-- The two arc parametrizations agree at their common endpoint. -/
theorem continuous_twoArcLoop {X : Type*} [TopologicalSpace X] {a b : X}
    (p q : Path a b) : Continuous (twoArcLoop p q) := by
  apply continuous_if_le continuous_id continuous_const p.continuous_extend.continuousOn
    (q.continuous_extend.comp (continuous_const.sub continuous_id)).continuousOn
  intro t ht
  change t = 1 at ht
  subst t
  norm_num

/-- The two-arc loop has equal endpoint values. -/
theorem twoArcLoop_ends {X : Type*} [TopologicalSpace X] {a b : X}
    (p q : Path a b) : twoArcLoop p q 0 = twoArcLoop p q 2 := by
  simp [twoArcLoop]

/-- Away from the common endpoints, the two injective arcs do not meet. -/
theorem twoArcLoop_cross_ne {X : Type*} [TopologicalSpace X] {a b : X}
    (p q : Path a b) (hq : Function.Injective q)
    (hinter : range p ∩ range q ⊆ {a, b}) {s t : ℝ}
    (hs : s ∈ Icc 0 1) (ht : t ∈ Ioo 1 2) : p.extend s ≠ q.extend (2 - t) := by
  intro he
  have hqt : 2 - t ∈ Icc (0 : ℝ) 1 := ⟨by linarith [ht.2], by linarith [ht.1]⟩
  rw [p.extend_apply hs, q.extend_apply hqt] at he
  have hmem := hinter ⟨mem_range_self ⟨s, hs⟩, ⟨⟨2 - t, hqt⟩, he.symm⟩⟩
  rcases mem_insert_iff.mp hmem with ha | hb
  · have hz : (⟨2 - t, hqt⟩ : I) = 0 := hq (he.symm.trans (ha.trans q.source.symm))
    have := congrArg Subtype.val hz
    change 2 - t = 0 at this
    linarith [ht.2]
  · have hb' : p ⟨s, hs⟩ = b := mem_singleton_iff.mp hb
    have hz : (⟨2 - t, hqt⟩ : I) = 1 := hq (he.symm.trans (hb'.trans q.target.symm))
    have := congrArg Subtype.val hz
    change 2 - t = 1 at this
    linarith [ht.1]

/-- Two arcs meeting only at their endpoints parametrize a circle. -/
theorem exists_circle_injection_of_two_arcs {X : Type*} [TopologicalSpace X] {a b : X}
    (p q : Path a b) (hp : Function.Injective p) (hq : Function.Injective q)
    (hinter : range p ∩ range q ⊆ {a, b}) :
    ∃ f : C(Circle, X), Function.Injective f := by
  apply exists_circle_injection_of_period (by norm_num : (0 : ℝ) < 2) (twoArcLoop p q)
    (continuous_twoArcLoop p q).continuousOn (twoArcLoop_ends p q)
  intro s hs t ht he
  by_cases hs1 : s ≤ 1 <;> by_cases ht1 : t ≤ 1
  · simp only [twoArcLoop, ite_eq_left hs1, ite_eq_left ht1] at he
    rw [p.extend_apply ⟨hs.1, hs1⟩, p.extend_apply ⟨ht.1, ht1⟩] at he
    exact congrArg Subtype.val (hp he)
  · exact False.elim (twoArcLoop_cross_ne p q hq hinter ⟨hs.1, hs1⟩
      ⟨lt_of_not_ge ht1, ht.2⟩ (by
        simpa only [twoArcLoop, ite_eq_left hs1, ite_eq_right ht1] using he))
  · exact False.elim (twoArcLoop_cross_ne p q hq hinter ⟨ht.1, ht1⟩
      ⟨lt_of_not_ge hs1, hs.2⟩ (by
        simpa only [twoArcLoop, ite_eq_right hs1, ite_eq_left ht1] using he.symm))
  · simp only [twoArcLoop, ite_eq_right hs1, ite_eq_right ht1] at he
    rw [q.extend_apply ⟨by linarith [hs.2], by linarith⟩,
      q.extend_apply ⟨by linarith [ht.2], by linarith⟩] at he
    have he' := congrArg Subtype.val (hq he)
    change 2 - s = 2 - t at he'
    linarith

end TopologyByExample

end
end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.MonotoneMapsAndLimits
section _Consolidated_003

/-!
# Connected fibers and monotone inverse limits

Closed maps with connected fibers pull connected subsets of their range back
to connected sets. This supplies the monotonicity of inverse-limit projections
and the local connectedness of onto monotone inverse sequences.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A map is monotone in the topological sense when all its fibers are connected. -/
def HasConnectedFibers {X Y : Type*} [TopologicalSpace X] (f : X → Y) : Prop :=
  ∀ y, IsPreconnected (f ⁻¹' {y})

/-- A closed map with connected fibers pulls connected subsets of its range
back to connected sets. -/
theorem isPreconnected_preimage_of_connectedFibers {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsClosedMap f)
    (hconn : HasConnectedFibers f) {S : Set Y} (hS : IsPreconnected S)
    (hSf : S ⊆ range f) : IsPreconnected (f ⁻¹' S) := by
  apply isPreconnected_closed_iff.mpr
  intro U V hU hV hcover hneU hneV
  have himage : f '' (f ⁻¹' S) = S := image_preimage_eq_of_subset hSf
  obtain ⟨y, hyS, ⟨a, haU, hay⟩, b, hbV, hby⟩ :=
    isPreconnected_closed_iff.mp hS (f '' U) (f '' V) (hf U hU) (hf V hV)
      (by simpa only [himage, image_union] using image_mono (f := f) hcover)
      (by simpa only [image_preimage_inter] using hneU.image f)
      (by simpa only [image_preimage_inter] using hneV.image f)
  obtain ⟨z, hz, hzU, hzV⟩ := isPreconnected_closed_iff.mp (hconn y) U V hU hV
    (fun z hz ↦ hcover (show f z ∈ S from (mem_singleton_iff.mp hz) ▸ hyS))
    ⟨a, hay, haU⟩ ⟨b, hby, hbV⟩
  exact ⟨z, (show f z ∈ S from (mem_singleton_iff.mp hz) ▸ hyS), hzU, hzV⟩

namespace SequentialInverseLimit

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable (f : ∀ n, C(X (n + 1), X n))

/-- Coordinate restrictions fixing a chosen initial segment and then pulling its last fiber back. -/
def fiberRestrictions (n : ℕ) (x : Limit f) : (m : ℕ) → Set (X m)
  | 0 => {projection f 0 x}
  | m + 1 => if m < n then {projection f (m + 1) x}
      else f m ⁻¹' fiberRestrictions n x m

/-- Each restriction through the selected coordinate is a singleton. -/
theorem fiberRestrictions_eq_singleton (n : ℕ) (x : Limit f) (m : ℕ) (hm : m ≤ n) :
    fiberRestrictions f n x m = {projection f m x} := by
  cases m with
  | zero => rfl
  | succ m => simp [fiberRestrictions, show m < n by omega]

/-- The fiber restrictions are compatible with the bonding maps. -/
theorem mapsTo_fiberRestrictions (n : ℕ) (x : Limit f) (m : ℕ) :
    MapsTo (f m) (fiberRestrictions f n x (m + 1)) (fiberRestrictions f n x m) := by
  by_cases hm : m < n
  · rw [fiberRestrictions, ite_eq_left hm, fiberRestrictions_eq_singleton f n x m (by omega)]
    rintro y rfl
    exact bonding_projection f m x
  · rw [fiberRestrictions, ite_eq_right hm]
    exact fun _ h ↦ h

/-- All coordinate fiber restrictions recover exactly the specified projection fiber. -/
theorem coordinate_conditions_fiberRestrictions (n : ℕ) (x : Limit f) :
    {y : Limit f | ∀ m, projection f m y ∈ fiberRestrictions f n x m} =
      (projection f n) ⁻¹' {projection f n x} := by
  ext y
  constructor
  · intro hy
    simpa only [fiberRestrictions_eq_singleton f n x n le_rfl, mem_preimage] using hy n
  · intro hy m
    change projection f n y = projection f n x at hy
    induction m with
    | zero => exact projection_eq_of_le f (Nat.zero_le n) hy
    | succ m ih =>
      by_cases hm : m < n
      · simp only [fiberRestrictions, ite_eq_left hm, mem_singleton_iff]
        exact projection_eq_of_le f (by omega) hy
      · simpa only [fiberRestrictions, ite_eq_right hm, mem_preimage, bonding_projection] using ih

variable [∀ n, CompactSpace (X n)] [∀ n, T2Space (X n)]

/-- Onto monotone bonding maps have connected inverse-limit projection fibers. -/
theorem hasConnectedFibers_projection (hsurj : ∀ n, Function.Surjective (f n))
    (hconn : ∀ n, HasConnectedFibers (f n)) (n : ℕ) :
    HasConnectedFibers (projection f n) := by
  intro z
  by_cases hne : ((projection f n) ⁻¹' {z}).Nonempty
  · obtain ⟨x, hx⟩ := hne
    have hxz : projection f n x = z := hx
    rw [← hxz, ← coordinate_conditions_fiberRestrictions f n x]
    apply isPreconnected_coordinate_conditions f (fiberRestrictions f n x)
      (mapsTo_fiberRestrictions f n x)
    · intro m
      induction m with
      | zero => exact isCompact_singleton
      | succ m ih =>
        by_cases hm : m < n
        · simp only [fiberRestrictions, ite_eq_left hm]
          exact isCompact_singleton
        · simp only [fiberRestrictions, ite_eq_right hm]
          exact (ih.isClosed.preimage (f m).continuous).isCompact
    · intro m
      induction m with
      | zero => exact isPreconnected_singleton
      | succ m ih =>
        by_cases hm : m < n
        · simp only [fiberRestrictions, ite_eq_left hm]
          exact isPreconnected_singleton
        · simp only [fiberRestrictions, ite_eq_right hm]
          exact isPreconnected_preimage_of_connectedFibers (f m).continuous.isClosedMap
            (hconn m) ih (by simp [Set.range_eq_univ.mpr (hsurj m)])
  · rw [not_nonempty_iff_eq_empty.mp hne]
    exact isPreconnected_empty

/-- Every neighborhood in a compact inverse limit contains a single open coordinate cylinder. -/
theorem exists_coordinate_neighborhood (x : Limit f) {U : Set (Limit f)} (hU : U ∈ 𝓝 x) :
    ∃ (n : ℕ) (V : Set (X n)), IsOpen V ∧ projection f n x ∈ V ∧ projection f n ⁻¹' V ⊆ U := by
  have hK : IsCompact (interior U)ᶜ := isOpen_interior.isClosed_compl.isCompact
  have hx : x ∉ (interior U)ᶜ := not_not.mpr (mem_interior_iff_mem_nhds.mpr hU)
  rw [mem_compact_iff_projections f hK x] at hx
  push Not at hx
  obtain ⟨n, hn⟩ := hx
  refine ⟨n, (projection f n '' (interior U)ᶜ)ᶜ,
    (hK.image (projection f n).continuous).isClosed.isOpen_compl, hn, ?_⟩
  intro y hy
  apply interior_subset
  by_contra h
  exact hy (mem_image_of_mem _ h)

/-- Onto monotone inverse sequences of locally connected compact Hausdorff spaces
are locally connected. -/
theorem locallyConnectedSpace_of_monotone [∀ n, LocallyConnectedSpace (X n)]
    (hsurj : ∀ n, Function.Surjective (f n)) (hconn : ∀ n, HasConnectedFibers (f n)) :
    LocallyConnectedSpace (Limit f) := by
  apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
  intro x U hU
  let : ∀ n, Nonempty (X n) := fun n ↦ ⟨projection f n x⟩
  obtain ⟨n, V, hV, hxV, hVU⟩ := exists_coordinate_neighborhood f x hU
  obtain ⟨W, hWV, hW, hxW, hWconn⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      (inferInstance : LocallyConnectedSpace (X n))
      (projection f n x) V (hV.mem_nhds hxV)
  refine ⟨projection f n ⁻¹' W, (preimage_mono hWV).trans hVU,
    hW.preimage (projection f n).continuous, hxW, ⟨⟨x, hxW⟩, ?_⟩⟩
  exact isPreconnected_preimage_of_connectedFibers (projection f n).continuous.isClosedMap
    (hasConnectedFibers_projection f hsurj hconn n) hWconn.isPreconnected
    (by simp [Set.range_eq_univ.mpr (surjective_projection f hsurj n)])

end SequentialInverseLimit
end TopologyByExample

end
end
end _Consolidated_003
