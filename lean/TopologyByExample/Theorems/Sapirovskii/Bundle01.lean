/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Complex.Tietze
public import Mathlib.Order.Zorn
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
public import Mathlib.Topology.TietzeExtension
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorff.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Theorems.Sapirovskii.Bundle01`

Consolidated from 6 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.Sapirovskii.Basic
section _Consolidated_001

/-!
# Šapirovskiĭ's theorems: basic notions

This file sets up the vocabulary used for Šapirovskiĭ's theorems on compact Hausdorff spaces.

* `TopologyByExample.Sapirovskii.IsLocalPiBase x 𝒱`: `𝒱` is a local `π`-base at `x`, i.e. a family
  of nonempty open sets such that every open neighbourhood of `x` contains a member of `𝒱`.
  Its relation with the library's `π`-character at a point (`topPiCharacterAt`, and
  `Cardinals.localPiCharacter`, which is the same cardinal) is recorded in
  `topPiCharacterAt_le_iff`, `le_topPiCharacterAt_iff` and `topPiCharacterAt_le_aleph0_iff`.
* `TopologyByExample.Sapirovskii.IsDyadicSystem A B`: an independent family of pairs of disjoint
  closed sets indexed by `ι` (a *dyadic system* in the terminology of Aleksandrov–Ponomarev and
  Šapirovskiĭ): each `A i`, `B i` is closed, `A i ∩ B i = ∅`, and every finite intersection
  `A i₁ ∩ ⋯ ∩ A iₘ ∩ B j₁ ∩ ⋯ ∩ B jₙ` with the `i`'s distinct from the `j`'s is nonempty.
* `TopologyByExample.Sapirovskii.IsRegularIndex ι`: a linear order which, together with
  `WellFoundedLT ι` (assumed separately), has order type a regular uncountable cardinal, expressed
  by cardinalities: `ℵ₀ < #ι`, proper initial segments have fewer than `#ι` elements, and every
  subset of fewer than `#ι` elements is strictly bounded.
  Instances: `isRegularIndex_omegaOne` (`ω₁`) and `isRegularIndex_stage` (the successor `κ⁺` of an
  infinite cardinal `κ`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal Order Topology

namespace TopologyByExample.Sapirovskii

universe u v

section PiBase

variable {X : Type u} [TopologicalSpace X]

/-- A family `𝒱` of subsets of `X` is a *local `π`-base* at `x` if its members are nonempty open
sets and every open neighbourhood of `x` contains one of them. -/
def IsLocalPiBase (x : X) (𝒱 : Set (Set X)) : Prop :=
  (∀ V ∈ 𝒱, IsOpen V ∧ V.Nonempty) ∧ ∀ U : Set X, IsOpen U → x ∈ U → ∃ V ∈ 𝒱, V ⊆ U

/-- The family of all nonempty open sets is a local `π`-base at every point. -/
theorem isLocalPiBase_nonempty_open (x : X) :
    IsLocalPiBase x {V : Set X | IsOpen V ∧ V.Nonempty} :=
  ⟨fun _ hV ↦ hV, fun U hU hxU ↦ ⟨U, ⟨hU, x, hxU⟩, Subset.rfl⟩⟩

/-- The library's `topPiCharacterAt` is at most the size of any local `π`-base. -/
theorem topPiCharacterAt_le_mk {x : X} {𝒱 : Set (Set X)} (h : IsLocalPiBase x 𝒱) :
    OpenProblems.topPiCharacterAt X x ≤ #𝒱 :=
  csInf_le (OrderBot.bddBelow _) ⟨𝒱, h.1, h.2, rfl⟩

/-- Some local `π`-base has exactly `topPiCharacterAt X x` members. -/
theorem exists_isLocalPiBase_mk_eq (x : X) :
    ∃ 𝒱 : Set (Set X), IsLocalPiBase x 𝒱 ∧ #𝒱 = OpenProblems.topPiCharacterAt X x := by
  obtain ⟨𝒱, h1, h2, h3⟩ := csInf_mem (s := {κ : Cardinal.{u} | ∃ P : Set (Set X),
    (∀ U ∈ P, IsOpen U ∧ U.Nonempty) ∧ (∀ V, IsOpen V → x ∈ V → ∃ U ∈ P, U ⊆ V) ∧ #P = κ})
    ⟨_, _, (isLocalPiBase_nonempty_open x).1, (isLocalPiBase_nonempty_open x).2, rfl⟩
  exact ⟨𝒱, ⟨h1, h2⟩, h3⟩

/-- `topPiCharacterAt X x ≤ κ` iff some local `π`-base at `x` has at most `κ` members. -/
theorem topPiCharacterAt_le_iff {x : X} {κ : Cardinal.{u}} :
    OpenProblems.topPiCharacterAt X x ≤ κ ↔ ∃ 𝒱 : Set (Set X), IsLocalPiBase x 𝒱 ∧ #𝒱 ≤ κ := by
  constructor
  · intro h
    obtain ⟨𝒱, h𝒱, hc⟩ := exists_isLocalPiBase_mk_eq x
    exact ⟨𝒱, h𝒱, hc ▸ h⟩
  · rintro ⟨𝒱, h𝒱, hc⟩
    exact (topPiCharacterAt_le_mk h𝒱).trans hc

/-- `κ ≤ topPiCharacterAt X x` iff every local `π`-base at `x` has at least `κ` members. -/
theorem le_topPiCharacterAt_iff {x : X} {κ : Cardinal.{u}} :
    κ ≤ OpenProblems.topPiCharacterAt X x ↔ ∀ 𝒱 : Set (Set X), IsLocalPiBase x 𝒱 → κ ≤ #𝒱 := by
  constructor
  · intro h 𝒱 h𝒱
    exact h.trans (topPiCharacterAt_le_mk h𝒱)
  · intro h
    obtain ⟨𝒱, h𝒱, hc⟩ := exists_isLocalPiBase_mk_eq x
    exact hc ▸ h 𝒱 h𝒱

/-- `x` has countable `π`-character iff it has a countable local `π`-base. -/
theorem topPiCharacterAt_le_aleph0_iff {x : X} :
    OpenProblems.topPiCharacterAt X x ≤ ℵ₀ ↔
      ∃ 𝒱 : Set (Set X), IsLocalPiBase x 𝒱 ∧ 𝒱.Countable := by
  simp only [topPiCharacterAt_le_iff, Cardinal.le_aleph0_iff_set_countable]

/-- The library's two definitions of the `π`-character at a point agree. -/
theorem localPiCharacter_eq_topPiCharacterAt (x : X) :
    Cardinals.localPiCharacter X x = OpenProblems.topPiCharacterAt X x :=
  rfl

/-- The floored tightness of `Cardinals` is the maximum of `ℵ₀` and `topTightness`. -/
theorem tightness_eq_max_topTightness :
    Cardinals.tightness X = max ℵ₀ (OpenProblems.topTightness X) :=
  rfl

/-- If `𝒱` is not a local `π`-base at `x` but consists of nonempty open sets, some open
neighbourhood of `x` contains no member of `𝒱`. -/
theorem exists_open_not_subset_of_not_isLocalPiBase {x : X} {𝒱 : Set (Set X)}
    (h𝒱 : ∀ V ∈ 𝒱, IsOpen V ∧ V.Nonempty) (h : ¬ IsLocalPiBase x 𝒱) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ V ∈ 𝒱, ¬ V ⊆ U := by
  by_contra hno
  push Not at hno
  exact h ⟨h𝒱, hno⟩

end PiBase

section Dyadic

variable {X : Type u} [TopologicalSpace X] {ι : Type v}

/-- A *dyadic system* indexed by `ι` in `X`: pairs `(A i, B i)` of disjoint closed sets which are
independent, i.e. every finite intersection of sets `A i` (`i ∈ F`) and `B j` (`j ∈ G`) with
`F ∩ G = ∅` is nonempty. -/
structure IsDyadicSystem (A B : ι → Set X) : Prop where
  /-- Each `A i` is closed. -/
  isClosed_left : ∀ i, IsClosed (A i)
  /-- Each `B i` is closed. -/
  isClosed_right : ∀ i, IsClosed (B i)
  /-- `A i` and `B i` are disjoint. -/
  disjoint : ∀ i, Disjoint (A i) (B i)
  /-- Independence: finite Boolean combinations are nonempty. -/
  nonempty : ∀ F G : Finset ι, Disjoint F G → ((⋂ i ∈ F, A i) ∩ ⋂ i ∈ G, B i).Nonempty

/-- A dyadic system can be reindexed along an injection. -/
theorem IsDyadicSystem.comp {A B : ι → Set X} (h : IsDyadicSystem A B) {κ : Type*} {e : κ → ι}
    (he : Function.Injective e) : IsDyadicSystem (A ∘ e) (B ∘ e) := by
  classical
  refine ⟨fun i ↦ h.isClosed_left (e i), fun i ↦ h.isClosed_right (e i),
    fun i ↦ h.disjoint (e i), fun F G hFG ↦ ?_⟩
  have hd : Disjoint (F.image e) (G.image e) := by
    rw [Finset.disjoint_left]
    intro a ha hb
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 ha
    obtain ⟨j, hj, hji⟩ := Finset.mem_image.1 hb
    exact Finset.disjoint_left.1 hFG hi (he hji ▸ hj)
  obtain ⟨y, hyA, hyB⟩ := h.nonempty _ _ hd
  refine ⟨y, mem_iInter₂.2 fun i hi ↦ ?_, mem_iInter₂.2 fun i hi ↦ ?_⟩
  · exact mem_iInter₂.1 hyA (e i) (Finset.mem_image_of_mem e hi)
  · exact mem_iInter₂.1 hyB (e i) (Finset.mem_image_of_mem e hi)

end Dyadic

section RegularIndex

/-- A linearly ordered type `ι` is a *regular index* if its order type is a regular uncountable
cardinal: `ι` is uncountable, every proper initial segment has fewer than `#ι` elements, and every
set of fewer than `#ι` elements has a strict upper bound. (Well-foundedness is a separate
assumption, `WellFoundedLT ι`.) -/
structure IsRegularIndex (ι : Type u) [LinearOrder ι] : Prop where
  /-- `ι` is uncountable. -/
  aleph0_lt : ℵ₀ < #ι
  /-- Proper initial segments are small. -/
  mk_Iio_lt : ∀ a : ι, #(Iio a) < #ι
  /-- Small sets are strictly bounded. -/
  exists_gt : ∀ s : Set ι, #s < #ι → ∃ b, ∀ a ∈ s, a < b

variable {ι : Type u} [LinearOrder ι]

namespace IsRegularIndex

variable (hι : IsRegularIndex ι)
include hι

/-- The range of a function on a small type is strictly bounded. -/
theorem exists_gt_range {α : Type u} (hα : #α < #ι) (f : α → ι) : ∃ b, ∀ i, f i < b := by
  obtain ⟨b, hb⟩ := hι.exists_gt (range f) (mk_range_le.trans_lt hα)
  exact ⟨b, fun i ↦ hb _ ⟨i, rfl⟩⟩

/-- A regular index is infinite. -/
theorem infinite : Infinite ι :=
  Cardinal.infinite_iff.2 hι.aleph0_lt.le

/-- A regular index is nonempty. -/
theorem nonempty : Nonempty ι := by
  obtain ⟨b, -⟩ := hι.exists_gt ∅ (by simpa using aleph0_pos.trans hι.aleph0_lt)
  exact ⟨b⟩

/-- Every element of a regular index has a strictly larger one. -/
theorem exists_lt (a : ι) : ∃ b, a < b := by
  obtain ⟨b, hb⟩ := hι.exists_gt {a}
    (by rw [mk_singleton]; exact one_lt_aleph0.trans hι.aleph0_lt)
  exact ⟨b, hb a rfl⟩

/-- Every finite set of indices has a strict upper bound. -/
theorem exists_gt_finset (s : Finset ι) : ∃ b, ∀ a ∈ s, a < b :=
  hι.exists_gt _ ((mk_le_aleph0 (α := (s : Set ι))).trans_lt hι.aleph0_lt)

/-- Finite subsets of a small type form a small type. -/
theorem mk_finset_lt {α : Type u} (hα : #α < #ι) : #(Finset α) < #ι := by
  classical
  calc #(Finset α) ≤ #(List α) := mk_le_of_surjective List.toFinset_surjective
    _ ≤ max ℵ₀ #α := mk_list_le_max α
    _ < #ι := max_lt hι.aleph0_lt hα

/-- `ℕ` is small. -/
theorem mk_ulift_nat_lt : #(ULift.{u} ℕ) < #ι := by
  simpa using hι.aleph0_lt

end IsRegularIndex

/-- `ω₁` is a regular index. -/
theorem isRegularIndex_omegaOne : IsRegularIndex OmegaOne := by
  have hmk : #OmegaOne = aleph 1 := by
    change #(Ordinal.omega 1).ToType = _
    rw [mk_toType, Ordinal.card_omega]
  refine ⟨hmk ▸ aleph0_lt_aleph_one, fun a ↦ ?_, fun s hs ↦ ?_⟩
  · rw [hmk, lt_aleph_one_iff]
    exact le_aleph0_iff_set_countable.2 (OmegaOne.countable_Iio a)
  · rw [hmk] at hs
    have hc : s.Countable := le_aleph0_iff_set_countable.1 (lt_aleph_one_iff.1 hs)
    obtain ⟨m, hm⟩ := OmegaOne.bddAbove_of_countable hc
    obtain ⟨b, hb⟩ := exists_gt m
    exact ⟨b, fun a ha ↦ (hm ha).trans_lt hb⟩

open CardinalFunctions.SuccessorStages in
/-- The initial ordinal of `κ⁺`, for an infinite cardinal `κ`, is a regular index. -/
theorem isRegularIndex_stage {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) : IsRegularIndex (Stage κ) := by
  refine ⟨?_, fun a ↦ ?_, fun s hs ↦ ?_⟩
  · rw [cardinal_stage]; exact hκ.trans_lt (lt_succ κ)
  · rw [cardinal_stage]; exact (cardinal_Iio_le a).trans_lt (lt_succ κ)
  · rw [cardinal_stage, lt_succ_iff] at hs
    obtain ⟨b, hb⟩ := exists_strict_upper_bound hκ hs (fun a : s ↦ a.val)
    exact ⟨b, fun a ha ↦ hb ⟨a, ha⟩⟩

end RegularIndex

end TopologyByExample.Sapirovskii

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.Sapirovskii.Dyadic
section _Consolidated_002

/-!
# Dyadic systems, Cantor cubes and Tychonoff cubes

This file relates dyadic systems (`IsDyadicSystem`) in a compact Hausdorff space `X` to continuous
maps onto Cantor cubes `ι → Bool` and Tychonoff cubes `ι → unitInterval` (the first half of
Šapirovskiĭ's Assertion 1°, after Aleksandrov–Ponomarev and Efimov), and to copies of `βℕ`.

## Main results

* `IsDyadicSystem.exists_isClosed_surjective`: a dyadic system indexed by `ι` in a compact space
  gives a closed `Y ⊆ X` and a continuous surjection `Y → (ι → Bool)`.
* `exists_continuous_surjective_cube_of_isClosedEmbedding`: if a closed subspace of a compact
  Hausdorff space maps continuously onto `ι → Bool` (`ι` infinite), the whole space maps
  continuously onto `ι → unitInterval`.
* `IsDyadicSystem.exists_continuous_surjective_cube`: the composite.
* `exists_isClosed_surjective_of_surjective_cube`: conversely, a continuous surjection onto
  `ι → unitInterval` restricts to a closed set mapping onto `ι → Bool`.
* `IsDyadicSystem.exists_isClosedEmbedding_ultrafilter`: a dyadic system indexed by `Set ℕ` (or by
  any type into which `Set ℕ` injects) gives a closed copy of `βℕ = Ultrafilter ℕ`, hence also of
  `ℕ* = BetaNatRemainder` (`IsDyadicSystem.exists_isEmbedding_betaNatRemainder`).

## References

* B. E. Šapirovskiĭ, *Maps onto Tikhonov cubes*, Russian Math. Surveys 35:3 (1980), 145–156.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function Cardinal

namespace TopologyByExample.Sapirovskii

universe u v w

variable {X : Type u} [TopologicalSpace X] {ι : Type v}

/-- A dyadic system indexed by `ι` in a compact space yields a closed set `Y` and a continuous
surjection from `Y` onto the Cantor cube `ι → Bool`: `Y` is the intersection of the sets
`A i ∪ B i`, and a point of `Y` is sent to the indicator of the indices `i` with `y ∈ B i`. -/
theorem IsDyadicSystem.exists_isClosed_surjective [CompactSpace X] {A B : ι → Set X}
    (h : IsDyadicSystem A B) :
    ∃ Y : Set X, IsClosed Y ∧ ∃ φ : Y → ι → Bool, Continuous φ ∧ Surjective φ := by
  classical
  let Y : Set X := ⋂ i, (A i ∪ B i)
  have hY : IsClosed Y := isClosed_iInter fun i ↦ (h.isClosed_left i).union (h.isClosed_right i)
  let φ : Y → ι → Bool := fun y i ↦ decide (y.val ∈ B i)
  refine ⟨Y, hY, φ, continuous_pi fun i ↦ ?_, fun g ↦ ?_⟩
  · rw [continuous_discrete_rng]
    intro b
    have hpre : (fun y : Y ↦ φ y i) ⁻¹' {b} =
        Subtype.val ⁻¹' (if b then (A i)ᶜ else (B i)ᶜ) := by
      ext ⟨y, hy⟩
      have hyAB : y ∈ A i ∪ B i := mem_iInter.1 hy i
      cases b
      · simp [φ]
      · simp only [φ, mem_preimage, mem_singleton_iff, decide_eq_true_eq, ↓reduceIte,
          mem_compl_iff]
        exact ⟨fun hB hA ↦ disjoint_left.1 (h.disjoint i) hA hB,
          fun hA ↦ hyAB.resolve_left hA⟩
    rw [hpre]
    split_ifs
    · exact (h.isClosed_left i).isOpen_compl.preimage continuous_subtypeVal
    · exact (h.isClosed_right i).isOpen_compl.preimage continuous_subtypeVal
  · let C : ι → Set X := fun i ↦ if g i then B i else A i
    have hCc : ∀ i, IsClosed (C i) := fun i ↦ by
      simp only [C]; split_ifs
      · exact h.isClosed_right i
      · exact h.isClosed_left i
    let K : Finset ι → Set X := fun t ↦ ⋂ i ∈ t, C i
    have hKne : ∀ t, (K t).Nonempty := fun t ↦ by
      obtain ⟨z, hzA, hzB⟩ := h.nonempty (t.filter fun i ↦ g i = false)
        (t.filter fun i ↦ g i = true) (Finset.disjoint_filter.2 fun i _ h1 h2 ↦ by simp_all)
      refine ⟨z, mem_iInter₂.2 fun i hi ↦ ?_⟩
      simp only [C]
      split_ifs with hg
      · exact mem_iInter₂.1 hzB i (Finset.mem_filter.2 ⟨hi, hg⟩)
      · exact mem_iInter₂.1 hzA i (Finset.mem_filter.2 ⟨hi, by simpa using hg⟩)
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K
      (fun t₁ t₂ ↦ ⟨t₁ ∪ t₂,
        fun z hz ↦ mem_iInter₂.2 fun i hi ↦ mem_iInter₂.1 hz i (Finset.mem_union_left _ hi),
        fun z hz ↦ mem_iInter₂.2 fun i hi ↦ mem_iInter₂.1 hz i (Finset.mem_union_right _ hi)⟩)
      hKne (fun t ↦ (isClosed_biInter fun i _ ↦ hCc i).isCompact)
      (fun t ↦ isClosed_biInter fun i _ ↦ hCc i)
    have hyC : ∀ i, y ∈ C i := fun i ↦
      mem_iInter₂.1 (mem_iInter.1 hy {i}) i (Finset.mem_singleton_self i)
    have hyY : y ∈ Y := mem_iInter.2 fun i ↦ by
      have := hyC i
      simp only [C] at this
      split_ifs at this
      · exact Or.inr this
      · exact Or.inl this
    refine ⟨⟨y, hyY⟩, funext fun i ↦ ?_⟩
    have := hyC i
    simp only [C] at this
    simp only [φ]
    cases hg : g i
    · rw [hg] at this
      simpa using fun hB ↦ disjoint_left.1 (h.disjoint i) this hB
    · rw [hg] at this
      simpa using this

/-- The Cantor cube `ι → Bool` maps continuously onto the Tychonoff cube `ι → unitInterval` when
`ι` is infinite: identify `ι` with `ι × ℕ` and apply the binary expansion map in each coordinate. -/
theorem exists_continuous_surjective_bool_cube [Infinite ι] :
    ∃ c : (ι → Bool) → ι → unitInterval, Continuous c ∧ Surjective c := by
  have hmk : #(ι × ℕ) = #ι := by
    rw [mk_prod, lift_uzero, mk_nat, lift_aleph0, mul_aleph0_eq (aleph0_le_mk ι)]
  obtain ⟨e⟩ : Nonempty (ι ≃ ι × ℕ) := Cardinal.eq.1 hmk.symm
  refine ⟨fun x i ↦ Real.fromBinary fun n ↦ x (e.symm (i, n)),
    continuous_pi fun i ↦ Real.fromBinary_continuous.comp
      (continuous_pi fun n ↦ continuous_apply _), fun g ↦ ?_⟩
  choose b hb using fun i ↦ Real.fromBinary_surjective (g i)
  refine ⟨fun j ↦ b (e j).1 (e j).2, funext fun i ↦ ?_⟩
  simp only [Equiv.apply_symm_apply]
  exact hb i

/-- **Tietze for Tychonoff cubes.** If a closed subspace (given by a closed embedding
`e : Z → X`) of a compact Hausdorff space `X` maps continuously onto the Cantor cube `ι → Bool`,
`ι` infinite, then `X` maps continuously onto the Tychonoff cube `ι → unitInterval`. -/
theorem exists_continuous_surjective_cube_of_isClosedEmbedding [CompactSpace X] [T2Space X]
    [Infinite ι] {Z : Type w} [TopologicalSpace Z] {e : Z → X} (he : IsClosedEmbedding e)
    {φ : Z → ι → Bool} (hφ : Continuous φ) (hsurj : Surjective φ) :
    ∃ f : X → ι → unitInterval, Continuous f ∧ Surjective f := by
  obtain ⟨c, hc, hcs⟩ := exists_continuous_surjective_bool_cube (ι := ι)
  obtain ⟨g, hg⟩ := ContinuousMap.exists_extension he ⟨c ∘ φ, hc.comp hφ⟩
  refine ⟨g, g.continuous, fun z ↦ ?_⟩
  obtain ⟨b, rfl⟩ := hcs z
  obtain ⟨w, rfl⟩ := hsurj b
  exact ⟨e w, congrArg (fun k : C(Z, ι → unitInterval) ↦ k w) hg⟩

/-- **Šapirovskiĭ's Assertion 1° (sufficiency).** A compact Hausdorff space with a dyadic system
indexed by an infinite type `ι` maps continuously onto the Tychonoff cube `ι → unitInterval`. -/
theorem IsDyadicSystem.exists_continuous_surjective_cube [CompactSpace X] [T2Space X]
    [Infinite ι] {A B : ι → Set X} (h : IsDyadicSystem A B) :
    ∃ f : X → ι → unitInterval, Continuous f ∧ Surjective f := by
  obtain ⟨Y, hY, φ, hφ, hs⟩ := h.exists_isClosed_surjective
  exact exists_continuous_surjective_cube_of_isClosedEmbedding hY.isClosedEmbedding_subtypeVal hφ hs

/-- A continuous surjection onto the Tychonoff cube `ι → unitInterval` restricts to a closed set
mapping continuously onto the Cantor cube `ι → Bool` (the preimage of the vertices `{0, 1}^ι`). -/
theorem exists_isClosed_surjective_of_surjective_cube {f : X → ι → unitInterval}
    (hf : Continuous f) (hs : Surjective f) :
    ∃ Y : Set X, IsClosed Y ∧ ∃ φ : Y → ι → Bool, Continuous φ ∧ Surjective φ := by
  classical
  let Y : Set X := ⋂ i, {x | f x i = 0 ∨ f x i = 1}
  have hY : IsClosed Y :=
    isClosed_iInter fun i ↦
      (isClosed_eq ((continuous_apply i).comp hf) continuous_const).union
        (isClosed_eq ((continuous_apply i).comp hf) continuous_const)
  refine ⟨Y, hY, fun y i ↦ decide (f y.val i = 1), continuous_pi fun i ↦ ?_, fun b ↦ ?_⟩
  · rw [continuous_discrete_rng]
    have hfi : Continuous fun y : Y ↦ f y.val i :=
      (continuous_apply i).comp (hf.comp continuous_subtypeVal)
    intro c
    cases c
    · have : (fun y : Y ↦ decide (f y.val i = 1)) ⁻¹' {false} =
          (fun y : Y ↦ f y.val i) ⁻¹' {1}ᶜ := by
        ext y; simp
      rw [this]; exact isOpen_compl_singleton.preimage hfi
    · have : (fun y : Y ↦ decide (f y.val i = 1)) ⁻¹' {true} =
          (fun y : Y ↦ f y.val i) ⁻¹' {0}ᶜ := by
        ext ⟨y, hy⟩
        rcases mem_iInter.1 hy i with h0 | h1
        · simp [h0]
        · simp [h1]
      rw [this]; exact isOpen_compl_singleton.preimage hfi
  · obtain ⟨x, hx⟩ := hs fun i ↦ if b i then 1 else 0
    have hxY : x ∈ Y := mem_iInter.2 fun i ↦ by
      cases hb : b i <;> simp [hx, hb]
    refine ⟨⟨x, hxY⟩, funext fun i ↦ ?_⟩
    simp only [hx]
    cases b i <;> simp

/-- If no closed subset of a space `X` maps continuously onto `ι → Bool`, then
`X` does not map continuously onto `ι → unitInterval`. -/
theorem not_surjective_cube_of_not_isClosed_surjective_cantorCube
    (hX : ¬ ∃ Y : Set X, IsClosed Y ∧ ∃ φ : Y → ι → Bool, Continuous φ ∧ Surjective φ) :
    ¬ ∃ f : X → ι → unitInterval, Continuous f ∧ Surjective f :=
  fun ⟨_, hf, hs⟩ ↦ hX (exists_isClosed_surjective_of_surjective_cube hf hs)

/-- An independent family of disjoint closed pairs indexed by `Set ℕ` in a compact Hausdorff space
gives a closed embedding of `βℕ = Ultrafilter ℕ`: send `n` to a point of
`⋂_S (if n ∈ S then A S else B S)` and extend to ultrafilters. -/
theorem IsDyadicSystem.exists_isClosedEmbedding_ultrafilter_of_setNat [CompactSpace X]
    [T2Space X] {A B : Set ℕ → Set X} (h : IsDyadicSystem A B) :
    ∃ g : Ultrafilter ℕ → X, IsClosedEmbedding g := by
  classical
  have hx_ex : ∀ n : ℕ, ∃ x : X, ∀ S : Set ℕ, x ∈ (if n ∈ S then A S else B S) := by
    intro n
    let C : Set ℕ → Set X := fun S ↦ if n ∈ S then A S else B S
    have hCc : ∀ S, IsClosed (C S) := fun S ↦ by
      dsimp only [C]; split_ifs
      · exact h.isClosed_left S
      · exact h.isClosed_right S
    let Kfin : Finset (Set ℕ) → Set X := fun t ↦ ⋂ S ∈ t, C S
    have hKfin_cl : ∀ t, IsClosed (Kfin t) := fun t ↦ isClosed_biInter fun S _ ↦ hCc S
    have hKfin_ne : ∀ t : Finset (Set ℕ), (Kfin t).Nonempty := by
      intro t
      let F : Finset (Set ℕ) := t.filter (fun S ↦ n ∈ S)
      let G : Finset (Set ℕ) := t.filter (fun S ↦ n ∉ S)
      have hFG : Disjoint F G := Finset.disjoint_left.2 fun S hSF hSG ↦
        (Finset.mem_filter.1 hSG).2 (Finset.mem_filter.1 hSF).2
      obtain ⟨z, hzF, hzG⟩ := h.nonempty F G hFG
      refine ⟨z, mem_iInter₂.2 fun S hSt ↦ ?_⟩
      dsimp only [C]
      split_ifs with hnS
      · exact mem_iInter₂.1 hzF S (Finset.mem_filter.2 ⟨hSt, hnS⟩)
      · exact mem_iInter₂.1 hzG S (Finset.mem_filter.2 ⟨hSt, hnS⟩)
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed Kfin
      (fun t₁ t₂ ↦ ⟨t₁ ∪ t₂,
        fun z hz ↦ mem_iInter₂.2 fun S hS ↦ mem_iInter₂.1 hz S (Finset.mem_union_left _ hS),
        fun z hz ↦ mem_iInter₂.2 fun S hS ↦ mem_iInter₂.1 hz S (Finset.mem_union_right _ hS)⟩)
      hKfin_ne (fun t ↦ (hKfin_cl t).isCompact) hKfin_cl
    exact ⟨x, fun S ↦ mem_iInter₂.1 (mem_iInter.1 hx {S}) S (Finset.mem_singleton_self S)⟩
  choose x hx using hx_ex
  let g : Ultrafilter ℕ → X := Ultrafilter.extend x
  have hg_cont : Continuous g := continuous_ultrafilter_extend x
  have hmem_closure_pure : ∀ (w : Ultrafilter ℕ) (T : Set ℕ),
      T ∈ w → w ∈ closure ((pure : ℕ → Ultrafilter ℕ) '' T) := by
    intro w T hTw
    rw [mem_closure_iff]
    intro O hOo hwO
    obtain ⟨U, ⟨s, rfl⟩, hws, hsO⟩ := ultrafilterBasis_is_basis.isOpen_iff.1 hOo w hwO
    obtain ⟨n, hns, hnT⟩ := w.nonempty_of_mem (Filter.inter_mem hws hTw)
    exact ⟨pure n, hsO (by simpa [ultrafilterBasis] using hns), ⟨n, hnT, rfl⟩⟩
  have hg_inj : Injective g := by
    intro u v huv
    by_contra hne
    have hex : ∃ S : Set ℕ, S ∈ u ∧ S ∉ v := by
      by_contra hall
      push Not at hall
      exact hne (Ultrafilter.ext fun S ↦ ⟨fun h ↦ hall S h, fun h ↦ by
        by_contra hnot
        exact Ultrafilter.compl_notMem_iff.2 h
          (hall Sᶜ (Ultrafilter.compl_mem_iff_notMem.2 hnot))⟩)
    obtain ⟨S, hSu, hSv⟩ := hex
    have hgu : g u ∈ A S := by
      have h1 : g u ∈ closure (g '' ((pure : ℕ → Ultrafilter ℕ) '' S)) :=
        image_closure_subset_closure_image hg_cont ⟨u, hmem_closure_pure u S hSu, rfl⟩
      refine closure_minimal ?_ (h.isClosed_left S) h1
      rintro _ ⟨_, ⟨n, hnS, rfl⟩, rfl⟩
      have hext : g (pure n) = x n := congrFun (ultrafilter_extend_extends x) n
      rw [hext]
      simpa only [hnS, ↓reduceIte] using hx n S
    have hgv : g v ∈ B S := by
      have h1 : g v ∈ closure (g '' ((pure : ℕ → Ultrafilter ℕ) '' Sᶜ)) :=
        image_closure_subset_closure_image hg_cont
          ⟨v, hmem_closure_pure v Sᶜ (Ultrafilter.compl_mem_iff_notMem.2 hSv), rfl⟩
      refine closure_minimal ?_ (h.isClosed_right S) h1
      rintro _ ⟨_, ⟨n, hnSc, rfl⟩, rfl⟩
      have hext : g (pure n) = x n := congrFun (ultrafilter_extend_extends x) n
      rw [hext]
      have hnot : n ∉ S := hnSc
      simpa only [hnot, ↓reduceIte] using hx n S
    exact (disjoint_left.1 (h.disjoint S)) hgu (huv ▸ hgv)
  exact ⟨g, hg_cont.isClosedEmbedding hg_inj⟩

/-- A dyadic system indexed by a type into which `Set ℕ` injects gives a closed embedding of
`βℕ = Ultrafilter ℕ`. -/
theorem IsDyadicSystem.exists_isClosedEmbedding_ultrafilter [CompactSpace X] [T2Space X]
    {A B : ι → Set X} (h : IsDyadicSystem A B) {e : Set ℕ → ι} (he : Injective e) :
    ∃ g : Ultrafilter ℕ → X, IsClosedEmbedding g :=
  (h.comp he).exists_isClosedEmbedding_ultrafilter_of_setNat

/-- A dyadic system indexed by a type of cardinality at least `𝔠` gives a closed embedding of
`βℕ = Ultrafilter ℕ`. -/
theorem IsDyadicSystem.exists_isClosedEmbedding_ultrafilter_of_continuum_le [CompactSpace X]
    [T2Space X] {ι : Type v} {A B : ι → Set X} (h : IsDyadicSystem A B) (hc : 𝔠 ≤ #ι) :
    ∃ g : Ultrafilter ℕ → X, IsClosedEmbedding g := by
  have : lift.{v} #(Set ℕ) ≤ lift.{0} #ι := by
    rw [mk_set, mk_nat, two_power_aleph0, lift_continuum, lift_uzero]; exact hc
  obtain ⟨e⟩ := lift_mk_le'.1 this
  exact h.exists_isClosedEmbedding_ultrafilter e.injective

/-- A dyadic system indexed by a type of cardinality at least `𝔠` gives an embedding of the
Stone–Čech remainder `ℕ* = BetaNatRemainder`. -/
theorem IsDyadicSystem.exists_isEmbedding_betaNatRemainder [CompactSpace X] [T2Space X]
    {ι : Type v} {A B : ι → Set X} (h : IsDyadicSystem A B) (hc : 𝔠 ≤ #ι) :
    ∃ e : OpenProblems.BetaNatRemainder → X, IsEmbedding e := by
  obtain ⟨g, hg⟩ := h.exists_isClosedEmbedding_ultrafilter_of_continuum_le hc
  exact ⟨g ∘ Subtype.val, hg.isEmbedding.comp IsEmbedding.subtypeVal⟩

end TopologyByExample.Sapirovskii

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.Sapirovskii.Splitting
section _Consolidated_003

/-!
# Šapirovskiĭ's splitting theorem: dyadic systems from large `π`-character

Let `ι` be a regular index (a well order whose order type is a regular uncountable cardinal
`κ = #ι`, see `IsRegularIndex`). This file proves that a nonempty compact Hausdorff space in which
no point has a local `π`-base of fewer than `κ` sets carries a dyadic system indexed by `ι`, that
is, `κ` independent pairs of disjoint closed sets. Combined with `Sapirovskii/Dyadic.lean` this
gives Šapirovskiĭ's theorem that such a space maps onto the Tychonoff cube `[0,1]^κ`.

The proof is a direct construction for regular `κ`, not Šapirovskiĭ's passage through finite-adic
and `n`-adic systems (which also covers singular cardinals of uncountable cofinality):

* by recursion on `α ∈ ι`, using the failure of every small local `π`-base and compactness, choose a
  finite open cover `U α 0, …, U α (n_α - 1)` of `X` with open partners `W α i`, `cl U α i` disjoint
  from `cl W α i`, such that every `W α i` meets every nonempty finite Boolean combination of the
  earlier sets (`stage_sequence`);
* by regularity some `n` equals `n_α` for cofinally many `α`; an induction on the number of indices
  `i < n` still in play, splitting into a "blocked" case (pass to a smaller nonempty piece) and an
  "unblocked" case, finds a nonempty open `V₀` and a fixed `i` for which the pairs `(U α i, W α i)`
  restricted to `V₀` can be thinned out to an independent family of length `κ`
  (`build_independent_sel`, `dyadic_of_unblocked`).

The construction is not taken from a published source: it generalizes, from `κ = 𝔠⁺` to an
arbitrary regular index, the argument proved in
`TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems` (where it serves to show that a
compact Hausdorff space not containing `βℕ` has a point of `π`-character at most `𝔠`). The lemmas
there are private and stated for `Stage 𝔠` only, so the argument is re-proved here rather than
imported; `exists_finite_cover_of_forall_not_subset`, `stage_sequence`, `build_independent_sel`
and `dyadic_of_unblocked` are the counterparts of `shapirovskii_finite_cover_step`,
`shapirovskii_stage_sequence`, `shapirovskii_build_independent_sel` and
`shapirovskii_independent_of_unblocked` in that file.

## Main results

* `exists_finite_cover_of_forall_not_subset`: the single step of the recursion.
* `exists_isDyadicSystem_of_forall_not_subset`: the splitting theorem.

## References

* B. E. Šapirovskiĭ, *Maps onto Tikhonov cubes*, Russian Math. Surveys 35:3 (1980), 145–156.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Function

namespace TopologyByExample.Sapirovskii

universe u

section Splitting

variable {X : Type u} [TopologicalSpace X]

/-- Single step of Šapirovskiĭ's construction: if no point of a compact Hausdorff space `X` has
`𝒱` as a local `π`-base, then `X` has a finite open cover `U i` with open partners `W i` such that
`cl (U i)` and `cl (W i)` are disjoint and each `W i` meets every member of `𝒱`. -/
theorem exists_finite_cover_of_forall_not_subset [CompactSpace X] [T2Space X]
    {𝒱 : Set (Set X)}
    (hno : ∀ x : X, ∃ O : Set X, IsOpen O ∧ x ∈ O ∧ ∀ V ∈ 𝒱, ¬ V ⊆ O) :
    ∃ (n : ℕ) (U W : Fin n → Set X),
      (∀ i, IsOpen (U i)) ∧ (∀ i, IsOpen (W i)) ∧
      (∀ i, Disjoint (closure (U i)) (closure (W i))) ∧
      (⋃ i : Fin n, U i = Set.univ) ∧
      (∀ V ∈ 𝒱, ∀ i : Fin n, (V ∩ W i).Nonempty) := by
  classical
  have hpoint : ∀ x : X, ∃ U W : Set X, IsOpen U ∧ IsOpen W ∧ x ∈ U ∧
      Disjoint (closure U) (closure W) ∧ ∀ V ∈ 𝒱, (V ∩ W).Nonempty := by
    intro x
    obtain ⟨O, hOo, hxO, hOmiss⟩ := hno x
    obtain ⟨K₁, hK₁nhds, hK₁c, hK₁O⟩ := exists_mem_nhds_isClosed_subset (hOo.mem_nhds hxO)
    obtain ⟨G, hGK₁, hGo, hxG⟩ := mem_nhds_iff.1 hK₁nhds
    have hclG : closure G ⊆ O := (closure_minimal hGK₁ hK₁c).trans hK₁O
    obtain ⟨K₂, hK₂nhds, hK₂c, hK₂G⟩ := exists_mem_nhds_isClosed_subset (hGo.mem_nhds hxG)
    obtain ⟨U, hUK₂, hUo, hxU⟩ := mem_nhds_iff.1 hK₂nhds
    have hclU : closure U ⊆ G := (closure_minimal hUK₂ hK₂c).trans hK₂G
    let W : Set X := (closure G)ᶜ
    have hWo : IsOpen W := isClosed_closure.isOpen_compl
    have hclW : closure W ⊆ Gᶜ :=
      closure_minimal (fun y hy hyG ↦ hy (subset_closure hyG)) hGo.isClosed_compl
    refine ⟨U, W, hUo, hWo, hxU, disjoint_left.2 fun y hyU hyW ↦ hclW hyW (hclU hyU),
      fun V hV𝒱 ↦ ?_⟩
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    have hVsub : V ⊆ O := fun y hyV ↦ by
      apply hclG
      by_contra hnot
      have : y ∈ V ∩ W := ⟨hyV, hnot⟩
      rw [hemp] at this
      exact this
    exact hOmiss V hV𝒱 hVsub
  choose Ux Wx hUxo hWxo hxUx hUWdisj hWxmeet using hpoint
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover Ux hUxo (fun x _ ↦ mem_iUnion.2 ⟨x, hxUx x⟩)
  let e : Fin t.card ≃ t := (t.equivFin).symm
  refine ⟨t.card, fun i ↦ Ux (e i).val, fun i ↦ Wx (e i).val,
    fun i ↦ hUxo _, fun i ↦ hWxo _, fun i ↦ hUWdisj _, ?_, fun V hV i ↦ hWxmeet _ V hV⟩
  ext y
  simp only [mem_iUnion, mem_univ, iff_true]
  rcases mem_iUnion₂.1 (ht (mem_univ y)) with ⟨x, hxt, hyx⟩
  refine ⟨e.symm ⟨x, hxt⟩, ?_⟩
  simpa only [Equiv.apply_symm_apply] using hyx

variable {ι : Type u} [LinearOrder ι] [WellFoundedLT ι]

/-- Auxiliary recursion for Šapirovskiĭ's splitting theorem: builds a `ι`-indexed sequence of
finite open covers `(UOf α, WOf α)` whose `WOf α i` meet every finite intersection of earlier
sets. -/
private theorem stage_sequence [CompactSpace X] [T2Space X] (hι : IsRegularIndex ι)
    (hno_all : ∀ (x : X) (ℬ : Set (Set X)), #ℬ < #ι → (∀ P ∈ ℬ, IsOpen P ∧ P.Nonempty) →
      ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ P ∈ ℬ, ¬ P ⊆ U) :
    ∃ (nOf : ι → ℕ)
      (UOf : (α : ι) → Fin (nOf α) → Set X)
      (WOf : (α : ι) → Fin (nOf α) → Set X),
      ∀ α : ι,
        (∀ i : Fin (nOf α), IsOpen (UOf α i)) ∧
        (∀ i : Fin (nOf α), IsOpen (WOf α i)) ∧
        (∀ i : Fin (nOf α), Disjoint (closure (UOf α i)) (closure (WOf α i))) ∧
        (⋃ i : Fin (nOf α), UOf α i = Set.univ) ∧
        ∀ (F : Finset (Σ β : Iio α, ULift.{u} (Fin (nOf β.val) × Bool))),
          let V := ⋂ a ∈ F, if a.2.down.2 then UOf a.1.val a.2.down.1 else WOf a.1.val a.2.down.1
          V.Nonempty → ∀ i : Fin (nOf α), (V ∩ WOf α i).Nonempty := by
  classical
  let Idx := ι
  let RecData := Σ n : ℕ, (Fin n → Set X) × (Fin n → Set X)
  let AtomOf : (α : Idx) → (∀ β < α, RecData) → Type u := fun α prev ↦
    Σ β : Iio α, ULift.{u} (Fin (prev β.val β.property).1 × Bool)
  let evalAtomOf {α : Idx} (prev : ∀ β < α, RecData) (a : AtomOf α prev) : Set X :=
    if a.2.down.2 then (prev a.1.val a.1.property).2.1 a.2.down.1
    else (prev a.1.val a.1.property).2.2 a.2.down.1
  let stepRec : (α : Idx) → (∀ β < α, RecData) → RecData := fun α prev ↦
    let 𝒱 : Set (Set X) :=
      {V : Set X | V.Nonempty ∧ ∃ F : Finset (AtomOf α prev), V = ⋂ a ∈ F, evalAtomOf prev a}
    if h : #𝒱 < #ι ∧ ∀ V ∈ 𝒱, IsOpen V ∧ V.Nonempty then
      let hex := exists_finite_cover_of_forall_not_subset (X := X) (𝒱 := 𝒱)
        (fun x ↦ hno_all x 𝒱 h.1 h.2)
      let n := Classical.choose hex
      let h1 := Classical.choose_spec hex
      let U := Classical.choose h1
      let h2 := Classical.choose_spec h1
      let W := Classical.choose h2
      ⟨n, U, W⟩
    else ⟨0, Fin.elim0, Fin.elim0⟩
  let recArr : Idx → RecData := wellFounded_lt.fix stepRec
  let nOf : Idx → ℕ := fun α ↦ (recArr α).1
  let UOf : (α : Idx) → Fin (nOf α) → Set X := fun α ↦ (recArr α).2.1
  let WOf : (α : Idx) → Fin (nOf α) → Set X := fun α ↦ (recArr α).2.2
  let Atom (α : Idx) : Type u := Σ β : Iio α, ULift.{u} (Fin (nOf β.val) × Bool)
  let evalAtom {α : Idx} (a : Atom α) : Set X :=
    if a.2.down.2 then UOf a.1.val a.2.down.1 else WOf a.1.val a.2.down.1
  let 𝒱 (α : Idx) : Set (Set X) :=
    {V : Set X | V.Nonempty ∧ ∃ F : Finset (Atom α), V = ⋂ a ∈ F, evalAtom a}
  refine ⟨nOf, UOf, WOf, fun α ↦ ?_⟩
  have hrec_props : ∀ α : Idx,
      (∀ i : Fin (nOf α), IsOpen (UOf α i)) ∧
      (∀ i : Fin (nOf α), IsOpen (WOf α i)) ∧
      (∀ i : Fin (nOf α), Disjoint (closure (UOf α i)) (closure (WOf α i))) ∧
      (⋃ i : Fin (nOf α), UOf α i = Set.univ) ∧
      (∀ V ∈ 𝒱 α, ∀ i : Fin (nOf α), (V ∩ WOf α i).Nonempty) := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      have hAtomCard : #(Atom α) < #ι := by
        calc
          #(Atom α) = Cardinal.sum (fun β : Iio α ↦
              #(ULift.{u} (Fin (nOf β.val) × Bool))) := Cardinal.mk_sigma _
          _ ≤ Cardinal.sum (fun _ : Iio α ↦ (ℵ₀ : Cardinal.{u})) := by
            refine Cardinal.sum_le_sum _ _ fun β ↦ ?_
            rw [Cardinal.mk_uLift]
            have hfin : #(Fin (nOf β.val) × Bool) ≤ (ℵ₀ : Cardinal.{0}) := Cardinal.mk_le_aleph0
            simpa only [Cardinal.lift_aleph0] using Cardinal.lift_le.{u, 0}.2 hfin
          _ = #(Iio α) * ℵ₀ := by simp
          _ < #ι := Cardinal.mul_lt_of_lt hι.aleph0_lt.le (hι.mk_Iio_lt α) hι.aleph0_lt
      have h𝒱card : #(𝒱 α) < #ι := by
        let fF : Finset (Atom α) → Set X := fun F ↦ ⋂ a ∈ F, evalAtom a
        have hsub : 𝒱 α ⊆ range fF := fun V ⟨_, F, hF⟩ ↦ ⟨F, hF.symm⟩
        exact (Cardinal.mk_le_mk_of_subset hsub).trans_lt
          (Cardinal.mk_range_le.trans_lt (hι.mk_finset_lt hAtomCard))
      have h𝒱open : ∀ V ∈ 𝒱 α, IsOpen V ∧ V.Nonempty := by
        rintro V ⟨hVne, F, rfl⟩
        refine ⟨isOpen_biInter_finset fun a _ ↦ ?_, hVne⟩
        dsimp only [evalAtom]
        split_ifs
        · exact (ih a.1.val a.1.property).1 a.2.down.1
        · exact (ih a.1.val a.1.property).2.1 a.2.down.1
      have hrec_eq : recArr α = stepRec α (fun β _ ↦ recArr β) := by
        dsimp only [recArr]; rw [WellFounded.fix_eq]
      have hcond : #(𝒱 α) < #ι ∧ ∀ V ∈ 𝒱 α, IsOpen V ∧ V.Nonempty := ⟨h𝒱card, h𝒱open⟩
      have hex := exists_finite_cover_of_forall_not_subset (X := X) (𝒱 := 𝒱 α)
        (fun x ↦ hno_all x (𝒱 α) hcond.1 hcond.2)
      have hstep_eq : stepRec α (fun β _ ↦ recArr β) =
          ⟨Classical.choose hex, Classical.choose (Classical.choose_spec hex),
            Classical.choose (Classical.choose_spec (Classical.choose_spec hex))⟩ := by
        dsimp only [stepRec]
        exact dite_eq_left_of_eq_true (eq_true hcond)
      have hspec := Classical.choose_spec (Classical.choose_spec (Classical.choose_spec hex))
      have hAll : recArr α =
          ⟨Classical.choose hex, Classical.choose (Classical.choose_spec hex),
            Classical.choose (Classical.choose_spec (Classical.choose_spec hex))⟩ :=
        hrec_eq.trans hstep_eq
      dsimp only [nOf, UOf, WOf]
      rw [hAll]
      exact hspec
  have hα := hrec_props α
  exact ⟨hα.1, hα.2.1, hα.2.2.1, hα.2.2.2.1, fun F hVne i ↦ hα.2.2.2.2 _ ⟨hVne, F, rfl⟩ i⟩

omit [TopologicalSpace X] in
/-- Given a cofinal subset `J ⊆ ι` and an unblocked pair `(U', W')` over `V₀`, transfinitely
select a strictly increasing independent subfamily indexed by `ι`. -/
private theorem build_independent_sel (hι : IsRegularIndex ι)
    {J : Set (ι)}
    (hJcof : ∀ α : ι, ∃ β ∈ J, α < β)
    {V₀ : Set X} (hV₀ne : V₀.Nonempty)
    {U' W' : ι → Set X}
    (hnext : ∀ (F G : Finset (ι)),
      Disjoint F G → (∀ β ∈ F, β ∈ J) → (∀ β ∈ G, β ∈ J) →
      (V₀ ∩ (⋂ β ∈ F, U' β) ∩ (⋂ β ∈ G, W' β)).Nonempty →
      ∃ γ : ι, ∀ β ∈ J, γ < β →
        ((V₀ ∩ (⋂ β ∈ F, U' β) ∩ (⋂ β ∈ G, W' β)) ∩ U' β).Nonempty ∧
        ((V₀ ∩ (⋂ β ∈ F, U' β) ∩ (⋂ β ∈ G, W' β)) ∩ W' β).Nonempty) :
    ∃ sel : ι → {β : ι // β ∈ J},
      ∀ ξ : ι,
        (∀ η < ξ, (sel η).val < (sel ξ).val) ∧
        ∀ (F G : Finset (Iio ξ)), Disjoint F G →
          ((V₀ ∩ (⋂ β ∈ F.image fun η ↦ (sel η.val).val, U' β) ∩
              (⋂ β ∈ G.image fun η ↦ (sel η.val).val, W' β)) ∩ U' (sel ξ).val).Nonempty ∧
          ((V₀ ∩ (⋂ β ∈ F.image fun η ↦ (sel η.val).val, U' β) ∩
              (⋂ β ∈ G.image fun η ↦ (sel η.val).val, W' β)) ∩ W' (sel ξ).val).Nonempty := by
  classical
  let Idx := ι
  obtain ⟨α₀⟩ := hι.nonempty
  let Piece (F G : Finset Idx) : Set X := V₀ ∩ (⋂ β ∈ F, U' β) ∩ (⋂ β ∈ G, W' β)
  let PickData := {β : Idx // β ∈ J}
  let stepPick : (ξ : Idx) → (∀ η < ξ, PickData) → PickData := fun ξ prev ↦
    let Pair := {p : Finset (Iio ξ) × Finset (Iio ξ) // Disjoint p.1 p.2}
    let boundOf : Pair → Idx := fun p ↦
      let F := p.val.1.image fun η ↦ (prev η.val η.property).val
      let G := p.val.2.image fun η ↦ (prev η.val η.property).val
      if h : Disjoint F G ∧ (∀ β ∈ F, β ∈ J) ∧ (∀ β ∈ G, β ∈ J) ∧ (Piece F G).Nonempty then
        Classical.choose (hnext F G h.1 h.2.1 h.2.2.1 h.2.2.2)
      else α₀
    let sumIdx : Sum (Iio ξ) Pair → Idx := fun s ↦
      match s with
      | Sum.inl η => (prev η.val η.property).val
      | Sum.inr p => boundOf p
    if hbd : ∃ b : Idx, ∀ s, sumIdx s < b then
      let b := Classical.choose hbd
      let hJ := hJcof b
      ⟨Classical.choose hJ, (Classical.choose_spec hJ).1⟩
    else
      let hJ := hJcof α₀
      ⟨Classical.choose hJ, (Classical.choose_spec hJ).1⟩
  let sel : Idx → PickData := wellFounded_lt.fix stepPick
  refine ⟨sel, fun ξ ↦ ?_⟩
  induction ξ using WellFoundedLT.induction with
  | ind ξ ih =>
    have hsel_mono_prev : ∀ {η₁ η₂ : Iio ξ}, η₁ < η₂ → (sel η₁.val).val < (sel η₂.val).val :=
      fun {η₁ η₂} hlt ↦ (ih η₂.val η₂.property).1 η₁.val hlt
    have hsel_inj_prev : Injective (fun η : Iio ξ ↦ (sel η.val).val) := by
      intro η₁ η₂ hEq
      dsimp only at hEq
      rcases lt_trichotomy η₁ η₂ with hlt | rfl | hgt
      · exact False.elim ((lt_irrefl _) (hEq ▸ hsel_mono_prev hlt))
      · rfl
      · exact False.elim ((lt_irrefl _) (hEq ▸ hsel_mono_prev hgt))
    have hprev_ne : ∀ (F G : Finset (Iio ξ)), Disjoint F G →
        (Piece (F.image fun η ↦ (sel η.val).val) (G.image fun η ↦ (sel η.val).val)).Nonempty := by
      intro F G
      generalize hm : (F ∪ G).card = m
      induction m generalizing F G with
      | zero =>
        intro _
        have hFe : F = ∅ := Finset.subset_empty.1
          (Finset.subset_union_left.trans (Finset.card_eq_zero.1 hm).subset)
        have hGe : G = ∅ := Finset.subset_empty.1
          (Finset.subset_union_right.trans (Finset.card_eq_zero.1 hm).subset)
        subst hFe; subst hGe
        simpa only [Piece, Finset.image_empty, Finset.notMem_empty, iInter_of_empty,
          iInter_univ, inter_univ] using hV₀ne
      | succ m _ =>
        intro hFG
        have hne : (F ∪ G).Nonempty := Finset.card_pos.1 (by omega)
        let top : Iio ξ := (F ∪ G).max' hne
        have htop_mem : top ∈ F ∪ G := Finset.max'_mem (F ∪ G) hne
        let F' : Finset (Iio top.val) :=
          (F.erase top).attach.image fun (η : (F.erase top : Finset (Iio ξ))) ↦
            have hle : (η.val : Iio ξ) ≤ top := Finset.le_max' (F ∪ G) η.val
              (Finset.mem_union_left _ (Finset.mem_of_mem_erase η.property))
            have hlt : (η.val : Iio ξ) < top := lt_of_le_of_ne hle (Finset.mem_erase.1 η.property).1
            ⟨η.val.val, hlt⟩
        let G' : Finset (Iio top.val) :=
          (G.erase top).attach.image fun (η : (G.erase top : Finset (Iio ξ))) ↦
            have hle : (η.val : Iio ξ) ≤ top := Finset.le_max' (F ∪ G) η.val
              (Finset.mem_union_right _ (Finset.mem_of_mem_erase η.property))
            have hlt : (η.val : Iio ξ) < top := lt_of_le_of_ne hle (Finset.mem_erase.1 η.property).1
            ⟨η.val.val, hlt⟩
        have hF'G' : Disjoint F' G' := Finset.disjoint_left.2 fun a haF haG ↦ by
          rcases Finset.mem_image.1 haF with ⟨⟨η₁, hη₁⟩, _, h1⟩
          rcases Finset.mem_image.1 haG with ⟨⟨η₂, hη₂⟩, _, h2⟩
          have hEq : η₁ = η₂ :=
            Subtype.ext (congrArg (Subtype.val : Iio top.val → Idx) (h1.trans h2.symm))
          exact Finset.disjoint_left.1 hFG (Finset.mem_of_mem_erase hη₁)
            (hEq ▸ Finset.mem_of_mem_erase hη₂)
        have hF'img : F'.image (fun η ↦ (sel η.val).val) =
            (F.erase top).image (fun η ↦ (sel η.val).val) := by
          ext β; simp only [Finset.mem_image]
          constructor
          · rintro ⟨a, haF', rfl⟩
            rcases Finset.mem_image.1 haF' with ⟨⟨η, hη⟩, _, rfl⟩
            exact ⟨η, hη, rfl⟩
          · rintro ⟨η, hη, rfl⟩
            have hlt : η < top := lt_of_le_of_ne
              (Finset.le_max' (F ∪ G) η
                (Finset.mem_union_left _ (Finset.mem_of_mem_erase hη)))
              (Finset.mem_erase.1 hη).1
            exact ⟨⟨η.val, hlt⟩, Finset.mem_image.2 ⟨⟨η, hη⟩, Finset.mem_attach _ _, rfl⟩, rfl⟩
        have hG'img : G'.image (fun η ↦ (sel η.val).val) =
            (G.erase top).image (fun η ↦ (sel η.val).val) := by
          ext β; simp only [Finset.mem_image]
          constructor
          · rintro ⟨a, haG', rfl⟩
            rcases Finset.mem_image.1 haG' with ⟨⟨η, hη⟩, _, rfl⟩
            exact ⟨η, hη, rfl⟩
          · rintro ⟨η, hη, rfl⟩
            have hlt : η < top := lt_of_le_of_ne
              (Finset.le_max' (F ∪ G) η
                (Finset.mem_union_right _ (Finset.mem_of_mem_erase hη)))
              (Finset.mem_erase.1 hη).1
            exact ⟨⟨η.val, hlt⟩, Finset.mem_image.2 ⟨⟨η, hη⟩, Finset.mem_attach _ _, rfl⟩, rfl⟩
        have htop_step := (ih top.val top.property).2 F' G' hF'G'
        rw [hF'img, hG'img] at htop_step
        rcases Finset.mem_union.1 htop_mem with htopF | htopG
        · rw [Finset.erase_eq_of_notMem (Finset.disjoint_left.1 hFG htopF)] at htop_step
          obtain ⟨x, hx⟩ := htop_step.1
          refine ⟨x, ⟨hx.1.1.1, mem_iInter₂.2 fun β hβ ↦ ?_⟩, hx.1.2⟩
          rcases Finset.mem_image.1 hβ with ⟨η, hηF, rfl⟩
          by_cases hη : η = top
          · exact hη ▸ hx.2
          · exact mem_iInter₂.1 hx.1.1.2 _
              (Finset.mem_image.2 ⟨η, Finset.mem_erase.2 ⟨hη, hηF⟩, rfl⟩)
        · rw [Finset.erase_eq_of_notMem (Finset.disjoint_right.1 hFG htopG)] at htop_step
          obtain ⟨x, hx⟩ := htop_step.2
          refine ⟨x, hx.1.1, mem_iInter₂.2 fun β hβ ↦ ?_⟩
          rcases Finset.mem_image.1 hβ with ⟨η, hηG, rfl⟩
          by_cases hη : η = top
          · exact hη ▸ hx.2
          · exact mem_iInter₂.1 hx.1.2 _
              (Finset.mem_image.2 ⟨η, Finset.mem_erase.2 ⟨hη, hηG⟩, rfl⟩)
    let Pair := {p : Finset (Iio ξ) × Finset (Iio ξ) // Disjoint p.1 p.2}
    let boundOf : Pair → Idx := fun p ↦
      let F := p.val.1.image fun η ↦ (sel η.val).val
      let G := p.val.2.image fun η ↦ (sel η.val).val
      if h : Disjoint F G ∧ (∀ β ∈ F, β ∈ J) ∧ (∀ β ∈ G, β ∈ J) ∧ (Piece F G).Nonempty then
        Classical.choose (hnext F G h.1 h.2.1 h.2.2.1 h.2.2.2)
      else α₀
    let sumIdx : Sum (Iio ξ) Pair → Idx := fun s ↦
      match s with
      | Sum.inl η => (sel η.val).val
      | Sum.inr p => boundOf p
    have hIio_c : #(Iio ξ) < #ι := hι.mk_Iio_lt ξ
    have hPair_c : #Pair < #ι := by
      calc
        #Pair ≤ #(Finset (Iio ξ) × Finset (Iio ξ)) := Cardinal.mk_subtype_le _
        _ = #(Finset (Iio ξ)) * #(Finset (Iio ξ)) := by simp [Cardinal.mk_prod]
        _ < #ι := Cardinal.mul_lt_of_lt hι.aleph0_lt.le (hι.mk_finset_lt hIio_c)
          (hι.mk_finset_lt hIio_c)
    have hSum_c : #(Sum (Iio ξ) Pair) < #ι := by
      rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id]
      exact Cardinal.add_lt_of_lt hι.aleph0_lt.le hIio_c hPair_c
    have hbd : ∃ b : Idx, ∀ s, sumIdx s < b := hι.exists_gt_range hSum_c sumIdx
    have hsel_eq : sel ξ =
        ⟨Classical.choose (hJcof (Classical.choose hbd)),
          (Classical.choose_spec (hJcof (Classical.choose hbd))).1⟩ := by
      have hfix : sel ξ = stepPick ξ (fun η _ ↦ sel η) := by
        dsimp only [sel]; rw [WellFounded.fix_eq]
      rw [hfix]; dsimp only [stepPick]; exact dite_eq_left_of_eq_true (eq_true hbd)
    have hsel_gt : Classical.choose hbd < (sel ξ).val := by
      rw [hsel_eq]; exact (Classical.choose_spec (hJcof (Classical.choose hbd))).2
    have hbd_spec : ∀ s, sumIdx s < Classical.choose hbd := Classical.choose_spec hbd
    refine ⟨fun η hη ↦ (hbd_spec (Sum.inl ⟨η, hη⟩)).trans hsel_gt, fun F G hFG ↦ ?_⟩
    let p : Pair := ⟨(F, G), hFG⟩
    let Fimg := F.image fun η ↦ (sel η.val).val
    let Gimg := G.image fun η ↦ (sel η.val).val
    have hFGimg : Disjoint Fimg Gimg := Finset.disjoint_left.2 fun β hβF hβG ↦ by
      rcases Finset.mem_image.1 hβF with ⟨η₁, hη₁, rfl⟩
      rcases Finset.mem_image.1 hβG with ⟨η₂, hη₂, hEq⟩
      exact Finset.disjoint_left.1 hFG hη₁ ((hsel_inj_prev hEq.symm) ▸ hη₂)
    have hFJimg : ∀ β ∈ Fimg, β ∈ J := fun β hβ ↦ by
      rcases Finset.mem_image.1 hβ with ⟨η, _, rfl⟩; exact (sel η.val).property
    have hGJimg : ∀ β ∈ Gimg, β ∈ J := fun β hβ ↦ by
      rcases Finset.mem_image.1 hβ with ⟨η, _, rfl⟩; exact (sel η.val).property
    have hPimg : (Piece Fimg Gimg).Nonempty := hprev_ne F G hFG
    have hok : Disjoint Fimg Gimg ∧ (∀ β ∈ Fimg, β ∈ J) ∧ (∀ β ∈ Gimg, β ∈ J) ∧
        (Piece Fimg Gimg).Nonempty := ⟨hFGimg, hFJimg, hGJimg, hPimg⟩
    have hbound_eq : boundOf p =
        Classical.choose (hnext Fimg Gimg hFGimg hFJimg hGJimg hPimg) := by
      dsimp only [boundOf]; exact dite_eq_left_of_eq_true (eq_true hok)
    have hlt : Classical.choose (hnext Fimg Gimg hFGimg hFJimg hGJimg hPimg) < (sel ξ).val := by
      rw [← hbound_eq]; exact (hbd_spec (Sum.inr p)).trans hsel_gt
    exact (Classical.choose_spec (hnext Fimg Gimg hFGimg hFJimg hGJimg hPimg))
      (sel ξ).val (sel ξ).property hlt

/-- An unblocked cofinal family of open pairs with disjoint closures, over a nonempty set `V₀`,
yields a dyadic system indexed by `ι`. -/
private theorem dyadic_of_unblocked (hι : IsRegularIndex ι)
    {J : Set ι} (hJcof : ∀ α : ι, ∃ β ∈ J, α < β)
    {V₀ : Set X} (hV₀ne : V₀.Nonempty) {U' W' : ι → Set X}
    (hdisj : ∀ β ∈ J, Disjoint (closure (U' β)) (closure (W' β)))
    (hnext : ∀ (F G : Finset ι),
      Disjoint F G → (∀ β ∈ F, β ∈ J) → (∀ β ∈ G, β ∈ J) →
      (V₀ ∩ (⋂ β ∈ F, U' β) ∩ (⋂ β ∈ G, W' β)).Nonempty →
      ∃ γ : ι, ∀ β ∈ J, γ < β →
        ((V₀ ∩ (⋂ β ∈ F, U' β) ∩ (⋂ β ∈ G, W' β)) ∩ U' β).Nonempty ∧
        ((V₀ ∩ (⋂ β ∈ F, U' β) ∩ (⋂ β ∈ G, W' β)) ∩ W' β).Nonempty) :
    ∃ A B : ι → Set X, IsDyadicSystem A B := by
  classical
  obtain ⟨sel, hsel_props⟩ := build_independent_sel hι hJcof hV₀ne hnext
  refine ⟨fun ξ ↦ closure (U' (sel ξ).val), fun ξ ↦ closure (W' (sel ξ).val),
    ⟨fun _ ↦ isClosed_closure, fun _ ↦ isClosed_closure,
      fun ξ ↦ hdisj (sel ξ).val (sel ξ).property, fun F G hFG ↦ ?_⟩⟩
  obtain ⟨top, htop⟩ := hι.exists_gt_finset (F ∪ G)
  let F' : Finset (Iio top) := F.attach.image fun ξ ↦
    ⟨ξ.val, htop _ (Finset.mem_union_left _ ξ.property)⟩
  let G' : Finset (Iio top) := G.attach.image fun ξ ↦
    ⟨ξ.val, htop _ (Finset.mem_union_right _ ξ.property)⟩
  have hF'G' : Disjoint F' G' := Finset.disjoint_left.2 fun a haF haG ↦ by
    rcases Finset.mem_image.1 haF with ⟨⟨ξ₁, hξ₁⟩, _, h1⟩
    rcases Finset.mem_image.1 haG with ⟨⟨ξ₂, hξ₂⟩, _, h2⟩
    have hEq : ξ₁ = ξ₂ := congrArg Subtype.val (h1.trans h2.symm)
    exact Finset.disjoint_left.1 hFG hξ₁ (hEq ▸ hξ₂)
  obtain ⟨x, hx⟩ := ((hsel_props top).2 F' G' hF'G').1
  refine ⟨x, mem_iInter₂.2 fun ξ hξ ↦ ?_, mem_iInter₂.2 fun ξ hξ ↦ ?_⟩
  · apply subset_closure
    have hmem : (⟨ξ, htop _ (Finset.mem_union_left _ hξ)⟩ : Iio top) ∈ F' :=
      Finset.mem_image.2 ⟨⟨ξ, hξ⟩, Finset.mem_attach _ _, rfl⟩
    exact mem_iInter₂.1 hx.1.1.2 _ (Finset.mem_image.2 ⟨_, hmem, rfl⟩)
  · apply subset_closure
    have hmem : (⟨ξ, htop _ (Finset.mem_union_right _ hξ)⟩ : Iio top) ∈ G' :=
      Finset.mem_image.2 ⟨⟨ξ, hξ⟩, Finset.mem_attach _ _, rfl⟩
    exact mem_iInter₂.1 hx.1.2 _ (Finset.mem_image.2 ⟨_, hmem, rfl⟩)

/-- **Šapirovskiĭ's splitting theorem, regular case.** Let `ι` be a regular index. If at no point
of a nonempty compact Hausdorff space `X` is a family of fewer than `#ι` nonempty open sets a local
`π`-base, then `X` has a dyadic system indexed by `ι`. -/
theorem exists_isDyadicSystem_of_forall_not_subset [CompactSpace X] [T2Space X] [Nonempty X]
    (hι : IsRegularIndex ι)
    (hno_all : ∀ (x : X) (ℬ : Set (Set X)), #ℬ < #ι → (∀ P ∈ ℬ, IsOpen P ∧ P.Nonempty) →
      ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ P ∈ ℬ, ¬ P ⊆ U) :
    ∃ A B : ι → Set X, IsDyadicSystem A B := by
  classical
  let Idx := ι
  obtain ⟨nOf, UOf, WOf, hrec_props⟩ := stage_sequence (X := X) hι hno_all
  let Atom (α : Idx) : Type u := Σ β : Iio α, ULift.{u} (Fin (nOf β.val) × Bool)
  let evalAtom {α : Idx} (a : Atom α) : Set X :=
    if a.2.down.2 then UOf a.1.val a.2.down.1 else WOf a.1.val a.2.down.1
  let 𝒱 (α : Idx) : Set (Set X) :=
    {V : Set X | V.Nonempty ∧ ∃ F : Finset (Atom α), V = ⋂ a ∈ F, evalAtom a}
  have hcof_n : ∃ n : ℕ, ∀ α : Idx, ∃ β : Idx, α < β ∧ nOf β = n := by
    by_contra hnone
    push Not at hnone
    choose b hb using hnone
    obtain ⟨m, hm⟩ := hι.exists_gt_range hι.mk_ulift_nat_lt (fun k : ULift.{u} ℕ ↦ b k.down)
    exact hb (nOf m) m (hm (ULift.up (nOf m))) rfl
  obtain ⟨n, hn_cof⟩ := hcof_n
  let Ueq (β : Idx) (i : Fin n) : Set X :=
    if h : nOf β = n then UOf β (i.cast h.symm) else ∅
  let Weq (β : Idx) (i : Fin n) : Set X :=
    if h : nOf β = n then WOf β (i.cast h.symm) else ∅
  have h𝒱_mono : ∀ {α₁ α₂ : Idx}, α₁ ≤ α₂ → 𝒱 α₁ ⊆ 𝒱 α₂ := by
    intro α₁ α₂ hle
    rintro V ⟨hVne, F, rfl⟩
    let emb : Atom α₁ → Atom α₂ := fun a ↦ ⟨⟨a.1.val, lt_of_lt_of_le a.1.property hle⟩, a.2⟩
    refine ⟨hVne, F.image emb, ?_⟩
    ext x
    simp only [mem_iInter, Finset.mem_image]
    exact ⟨by rintro h _ ⟨a, haF, rfl⟩; exact h a haF, fun h a haF ↦ h (emb a) ⟨a, haF, rfl⟩⟩
  have h𝒱_piece : ∀ {α₀ γ : Idx} {V₀ : Set X} (hV₀ : V₀ ∈ 𝒱 α₀) (hα₀γ : α₀ ≤ γ)
      {i₀ : Fin n} {F G : Finset Idx} (hFG : Disjoint F G)
      (hFn : ∀ β ∈ F, nOf β = n) (hGn : ∀ β ∈ G, nOf β = n)
      (hFγ : ∀ β ∈ F, β < γ) (hGγ : ∀ β ∈ G, β < γ),
      (V₀ ∩ (⋂ β ∈ F, Ueq β i₀) ∩ (⋂ β ∈ G, Weq β i₀)).Nonempty →
      V₀ ∩ (⋂ β ∈ F, Ueq β i₀) ∩ (⋂ β ∈ G, Weq β i₀) ∈ 𝒱 γ := by
    intro α₀ γ V₀ hV₀ hα₀γ i₀ F G hFG hFn hGn hFγ hGγ hPne
    rcases h𝒱_mono hα₀γ hV₀ with ⟨_, F₀, hF₀⟩
    let FU : Finset (Atom γ) := F.attach.image fun β ↦
      ⟨⟨β.val, hFγ β.val β.property⟩, ULift.up (i₀.cast (hFn β.val β.property).symm, true)⟩
    let GW : Finset (Atom γ) := G.attach.image fun β ↦
      ⟨⟨β.val, hGγ β.val β.property⟩, ULift.up (i₀.cast (hGn β.val β.property).symm, false)⟩
    refine ⟨hPne, F₀ ∪ (FU ∪ GW), ?_⟩
    ext x
    simp only [hF₀, FU, GW, mem_inter_iff, mem_iInter, Finset.mem_union, Finset.mem_image,
      Finset.mem_attach, true_and]
    constructor
    · rintro ⟨⟨h1, h2⟩, h3⟩ a (ha₀ | ⟨β, rfl⟩ | ⟨β, rfl⟩)
      · exact h1 a ha₀
      · have hmem := h2 β.val β.property
        simpa only [evalAtom, Ueq, ↓reduceIte,
          dite_eq_left_of_eq_true (eq_true (hFn β.val β.property))] using hmem
      · have hmem := h3 β.val β.property
        simpa only [evalAtom, Weq, Bool.false_eq_true, ↓reduceIte,
          dite_eq_left_of_eq_true (eq_true (hGn β.val β.property))] using hmem
    · intro h
      refine ⟨⟨fun a ha ↦ h a (Or.inl ha), fun β hβ ↦ ?_⟩, fun β hβ ↦ ?_⟩
      · have hmem := h _ (Or.inr (Or.inl ⟨⟨β, hβ⟩, rfl⟩))
        simpa only [evalAtom, Ueq, ↓reduceIte,
          dite_eq_left_of_eq_true (eq_true (hFn β hβ))] using hmem
      · have hmem := h _ (Or.inr (Or.inr ⟨⟨β, hβ⟩, rfl⟩))
        simpa only [evalAtom, Weq, Bool.false_eq_true, ↓reduceIte,
          dite_eq_left_of_eq_true (eq_true (hGn β hβ))] using hmem
  have hMain : ∀ (k : ℕ) (E : Finset (Fin n)), E.card = k →
      ∀ (α₀ : Idx) (V₀ : Set X), V₀ ∈ 𝒱 α₀ →
      ∀ (J : Set Idx), (∀ β ∈ J, nOf β = n) →
        (∀ α : Idx, ∃ β ∈ J, α < β) →
        (∀ β ∈ J, α₀ < β ∧ V₀ ⊆ ⋃ i ∈ E, Ueq β i) →
          ∃ A B : ι → Set X, IsDyadicSystem A B := by
    intro k
    induction k with
    | zero =>
      intro E hE α₀ V₀ hV₀ J _ hJcof hJcov
      obtain ⟨β, hβJ, _⟩ := hJcof α₀
      obtain ⟨x, hxV₀⟩ := hV₀.1
      have hmem := (hJcov β hβJ).2 hxV₀
      rw [Finset.card_eq_zero.1 hE] at hmem
      simp at hmem
    | succ k ih =>
      intro E hE α₀ V₀ hV₀ J hJn hJcof hJcov
      obtain ⟨i₀, hi₀E⟩ := Finset.card_pos.1 (show 0 < E.card by omega)
      let U' : Idx → Set X := fun β ↦ Ueq β i₀
      let W' : Idx → Set X := fun β ↦ Weq β i₀
      let Piece (F G : Finset Idx) : Set X := V₀ ∩ (⋂ β ∈ F, U' β) ∩ (⋂ β ∈ G, W' β)
      by_cases hblock : ∃ (F G : Finset Idx),
          Disjoint F G ∧ (∀ β ∈ F, β ∈ J) ∧ (∀ β ∈ G, β ∈ J) ∧ (Piece F G).Nonempty ∧
          ∀ α : Idx, ∃ β ∈ J, α < β ∧ Piece F G ∩ U' β = ∅
      · rcases hblock with ⟨F, G, hFG, hFJ, hGJ, hPne, hPcof⟩
        obtain ⟨α₁', hα₁'⟩ := hι.exists_gt_finset (F ∪ G)
        obtain ⟨α₁, hα₁⟩ := hι.exists_lt (max α₀ α₁')
        have hα₀_lt : α₀ < α₁ := lt_of_le_of_lt (le_max_left _ _) hα₁
        have hS_lt : ∀ β ∈ F ∪ G, β < α₁ := fun β hβ ↦
          lt_of_lt_of_le (hα₁' β hβ) ((le_max_right _ _).trans hα₁.le)
        have hP_in_𝒱 : Piece F G ∈ 𝒱 α₁ :=
          h𝒱_piece hV₀ hα₀_lt.le hFG (fun β hβ ↦ hJn β (hFJ β hβ)) (fun β hβ ↦ hJn β (hGJ β hβ))
            (fun β hβ ↦ hS_lt β (Finset.mem_union_left _ hβ))
            (fun β hβ ↦ hS_lt β (Finset.mem_union_right _ hβ)) hPne
        let J₁ : Set Idx := {β ∈ J | α₁ < β ∧ Piece F G ∩ U' β = ∅}
        have hJ₁cof : ∀ α : Idx, ∃ β ∈ J₁, α < β := fun α ↦ by
          obtain ⟨β, hβJ, hβgt, hβdisj⟩ := hPcof (max α α₁)
          exact ⟨β, ⟨hβJ, lt_of_le_of_lt (le_max_right _ _) hβgt, hβdisj⟩,
            lt_of_le_of_lt (le_max_left _ _) hβgt⟩
        have hJ₁cov : ∀ β ∈ J₁, α₁ < β ∧ Piece F G ⊆ ⋃ i ∈ E.erase i₀, Ueq β i := by
          intro β ⟨hβJ, hβgt, hβdisj⟩
          refine ⟨hβgt, fun x hxP ↦ ?_⟩
          rcases mem_iUnion₂.1 ((hJcov β hβJ).2 hxP.1.1) with ⟨i, hiE, hxi⟩
          have hine : i ≠ i₀ := by
            rintro rfl
            have : x ∈ Piece F G ∩ U' β := ⟨hxP, hxi⟩
            rw [hβdisj] at this; exact this
          exact mem_iUnion₂.2 ⟨i, Finset.mem_erase.2 ⟨hine, hiE⟩, hxi⟩
        exact ih (E.erase i₀) (by rw [Finset.card_erase_of_mem hi₀E, hE]; omega)
          α₁ (Piece F G) hP_in_𝒱 J₁ (fun β hβ ↦ hJn β hβ.1) hJ₁cof hJ₁cov
      · push Not at hblock
        have hdisjJ : ∀ β ∈ J, Disjoint (closure (U' β)) (closure (W' β)) := fun β hβ ↦ by
          have hβn := hJn β hβ
          simpa only [U', W', Ueq, Weq, dite_eq_left_of_eq_true (eq_true hβn)] using
            (hrec_props β).2.2.1 (i₀.cast hβn.symm)
        have hnext : ∀ (F G : Finset Idx), Disjoint F G → (∀ β ∈ F, β ∈ J) → (∀ β ∈ G, β ∈ J) →
            (Piece F G).Nonempty →
            ∃ γ : Idx, ∀ β ∈ J, γ < β →
              (Piece F G ∩ U' β).Nonempty ∧ (Piece F G ∩ W' β).Nonempty := by
          intro F G hFG hFJ hGJ hPne
          obtain ⟨γ₀, hγ₀⟩ := hblock F G hFG hFJ hGJ hPne
          obtain ⟨γ₁, hγ₁⟩ := hι.exists_gt_finset (F ∪ G)
          obtain ⟨γ, hγ⟩ := hι.exists_lt (max (max α₀ γ₀) γ₁)
          have hα₀γ : α₀ < γ := lt_of_le_of_lt ((le_max_left _ _).trans (le_max_left _ _)) hγ
          have hγ₀γ : γ₀ < γ := lt_of_le_of_lt ((le_max_right _ _).trans (le_max_left _ _)) hγ
          have hSγ : ∀ β ∈ F ∪ G, β < γ := fun β hβ ↦
            lt_of_lt_of_le (hγ₁ β hβ) ((le_max_right _ _).trans hγ.le)
          refine ⟨γ, fun β hβJ hγβ ↦ ⟨hγ₀ β hβJ (hγ₀γ.trans hγβ), ?_⟩⟩
          have hP_in := h𝒱_piece hV₀ (hα₀γ.trans hγβ).le hFG
            (fun δ hδ ↦ hJn δ (hFJ δ hδ)) (fun δ hδ ↦ hJn δ (hGJ δ hδ))
            (fun δ hδ ↦ (hSγ δ (Finset.mem_union_left _ hδ)).trans hγβ)
            (fun δ hδ ↦ (hSγ δ (Finset.mem_union_right _ hδ)).trans hγβ) hPne
          rcases hP_in with ⟨hPne', Fatom, hFatom⟩
          have hβn := hJn β hβJ
          have hW : (Piece F G ∩ WOf β (i₀.cast hβn.symm)).Nonempty := by
            dsimp only [Piece, U', W']
            rw [hFatom]
            exact (hrec_props β).2.2.2.2 Fatom (hFatom ▸ hPne') (i₀.cast hβn.symm)
          simpa only [W', Weq, dite_eq_left_of_eq_true (eq_true hβn)] using hW
        exact dyadic_of_unblocked hι hJcof hV₀.1 hdisjJ hnext
  obtain ⟨α₀⟩ := hι.nonempty
  have huniv_in : (Set.univ : Set X) ∈ 𝒱 α₀ := ⟨univ_nonempty, ∅, by simp⟩
  let J₀ : Set Idx := {β | α₀ < β ∧ nOf β = n}
  have hJ₀cof : ∀ α : Idx, ∃ β ∈ J₀, α < β := fun α ↦ by
    obtain ⟨β, hβgt, hβn⟩ := hn_cof (max α α₀)
    exact ⟨β, ⟨lt_of_le_of_lt (le_max_right _ _) hβgt, hβn⟩,
      lt_of_le_of_lt (le_max_left _ _) hβgt⟩
  have hJ₀cov : ∀ β ∈ J₀, α₀ < β ∧
      (Set.univ : Set X) ⊆ ⋃ i ∈ (Finset.univ : Finset (Fin n)), Ueq β i := by
    intro β ⟨hβgt, hβn⟩
    refine ⟨hβgt, fun x _ ↦ ?_⟩
    have hx : x ∈ ⋃ i : Fin (nOf β), UOf β i := (hrec_props β).2.2.2.1.symm ▸ mem_univ x
    rcases mem_iUnion.1 hx with ⟨i, hi⟩
    refine mem_iUnion₂.2 ⟨i.cast hβn, Finset.mem_univ _, ?_⟩
    have hcast : (i.cast hβn).cast hβn.symm = i := Fin.ext rfl
    simpa only [Ueq, dite_eq_left_of_eq_true (eq_true hβn), hcast] using hi
  exact hMain n Finset.univ (Finset.card_fin n) α₀ Set.univ huniv_in J₀
    (fun _ hβ ↦ hβ.2) hJ₀cof hJ₀cov

end Splitting

end TopologyByExample.Sapirovskii

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.Sapirovskii.Mapping
section _Consolidated_004

/-!
# Šapirovskiĭ's mapping theorem

**Theorem (Šapirovskiĭ, 1980).** If every point of a nonempty compact Hausdorff space `X` has
`π`-character at least `κ`, then `X` maps continuously onto the Tychonoff cube `[0,1]^κ`.

Here it is proved for regular uncountable `κ`, presented by a regular index `ι` (a well order of
order type `κ`, see `IsRegularIndex`); the cases used most are `κ = ω₁` (`ι = OmegaOne`) and
successor cardinals `κ = λ⁺` (`ι = Stage λ`). The hypothesis is the one of Šapirovskiĭ's
Theorem 1°: the `π`-character of `X` at each of its points (not a hereditary condition).

## Main results

General regular index `ι`:
* `exists_isDyadicSystem_of_le_topPiCharacterAt`: a dyadic system indexed by `ι`.
* `exists_continuous_surjective_cube_of_le_topPiCharacterAt`: `X` maps onto `ι → unitInterval`.
* `exists_isClosed_surjective_cantorCube_of_le_topPiCharacterAt`: a closed subset of `X` maps onto
  `ι → Bool`.
* `exists_continuous_surjective_cube_of_isClosed`: the same conclusion for `X` when some nonempty
  closed `F ⊆ X` has all its points of `π`-character at least `#ι` relative to `F`.
* `exists_isLocalPiBase_mk_lt_of_not_surjective_cube`: contrapositive: if `X` does not map onto
  `ι → unitInterval`, every nonempty closed `F ⊆ X` has a point with a local `π`-base in `F` of
  fewer than `#ι` sets.

The case `κ = ω₁` (`X : Type`), with countable `π`-character in the library's `topPiCharacterAt`
form and in plain form:
* `exists_isDyadicSystem_omegaOne`, `exists_continuous_surjective_cube_omegaOne`,
  `exists_isClosed_surjective_cantorCube_omegaOne`;
* `exists_countable_isLocalPiBase_of_not_surjective_cube_omegaOne`,
  `exists_topPiCharacterAt_le_aleph0_of_not_surjective_cube_omegaOne` and
  `exists_topPiCharacterAt_le_aleph0_of_not_isClosed_surjective_cantorCube_omegaOne`: a compact
  Hausdorff space that does not map onto `[0,1]^{ω₁}` (or no closed subset of which maps onto
  `2^{ω₁}`) has, in each nonempty closed subset `F`, a point of countable `π`-character relative to
  `F`.
* `exists_isEmbedding_betaNatRemainder_or_topPiCharacterAt_le_aleph0` (and the `βℕ` form
  `exists_isClosedEmbedding_ultrafilter_or_topPiCharacterAt_le_aleph0`): under CH, every nonempty
  compact Hausdorff space contains `ℕ*` (indeed `βℕ`) or a point of countable `π`-character
  (Šapirovskiĭ's Corollary 1′, the direction from CH).

## References

* B. E. Šapirovskiĭ, *Maps onto Tikhonov cubes*, Russian Math. Surveys 35:3 (1980), 145–156,
  Theorem 1° and Theorem 1.
* I. Juhász, *Cardinal functions in topology — ten years later*, Mathematical Centre Tracts 123
  (1980), 3.18–3.20.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology Function Cardinal

namespace TopologyByExample.Sapirovskii

universe u

section General

variable {X : Type u} [TopologicalSpace X] {ι : Type u} [LinearOrder ι] [WellFoundedLT ι]

/-- **Šapirovskiĭ's splitting theorem**, local `π`-base form: if every local `π`-base at every
point of a nonempty compact Hausdorff space `X` has at least `#ι` members (`ι` a regular index),
then `X` has a dyadic system indexed by `ι`. -/
theorem exists_isDyadicSystem_of_forall_isLocalPiBase [CompactSpace X] [T2Space X] [Nonempty X]
    (hι : IsRegularIndex ι) (h : ∀ (x : X) (𝒱 : Set (Set X)), IsLocalPiBase x 𝒱 → #ι ≤ #𝒱) :
    ∃ A B : ι → Set X, IsDyadicSystem A B :=
  exists_isDyadicSystem_of_forall_not_subset hι fun x ℬ hℬ hℬo ↦
    exists_open_not_subset_of_not_isLocalPiBase hℬo fun hb ↦ (h x ℬ hb).not_gt hℬ

/-- **Šapirovskiĭ's splitting theorem**: if every point of a nonempty compact Hausdorff space `X`
has `π`-character at least `#ι` (`ι` a regular index), then `X` has a dyadic system indexed by
`ι`. -/
theorem exists_isDyadicSystem_of_le_topPiCharacterAt [CompactSpace X] [T2Space X] [Nonempty X]
    (hι : IsRegularIndex ι) (h : ∀ x : X, #ι ≤ OpenProblems.topPiCharacterAt X x) :
    ∃ A B : ι → Set X, IsDyadicSystem A B :=
  exists_isDyadicSystem_of_forall_isLocalPiBase hι fun x _ h𝒱 ↦ le_topPiCharacterAt_iff.1 (h x) _ h𝒱

/-- **Šapirovskiĭ's mapping theorem** (regular case): if every point of a nonempty compact
Hausdorff space `X` has `π`-character at least `#ι`, `ι` a regular index, then `X` maps continuously
onto the Tychonoff cube `ι → unitInterval`. -/
theorem exists_continuous_surjective_cube_of_le_topPiCharacterAt [CompactSpace X] [T2Space X]
    [Nonempty X] (hι : IsRegularIndex ι) (h : ∀ x : X, #ι ≤ OpenProblems.topPiCharacterAt X x) :
    ∃ f : X → ι → unitInterval, Continuous f ∧ Surjective f := by
  have := hι.infinite
  obtain ⟨A, B, hAB⟩ := exists_isDyadicSystem_of_le_topPiCharacterAt hι h
  exact hAB.exists_continuous_surjective_cube

/-- **Šapirovskiĭ's mapping theorem**, Cantor cube form: under the same hypothesis some closed
subset of `X` maps continuously onto the Cantor cube `ι → Bool`. -/
theorem exists_isClosed_surjective_cantorCube_of_le_topPiCharacterAt [CompactSpace X] [T2Space X]
    [Nonempty X] (hι : IsRegularIndex ι) (h : ∀ x : X, #ι ≤ OpenProblems.topPiCharacterAt X x) :
    ∃ Y : Set X, IsClosed Y ∧ ∃ φ : Y → ι → Bool, Continuous φ ∧ Surjective φ := by
  obtain ⟨A, B, hAB⟩ := exists_isDyadicSystem_of_le_topPiCharacterAt hι h
  exact hAB.exists_isClosed_surjective

/-- **Šapirovskiĭ's mapping theorem**, closed subspace form: if a nonempty closed subset `F` of a
compact Hausdorff space `X` has all its points of `π`-character at least `#ι` relative to `F`,
then `X` maps continuously onto `ι → unitInterval`. -/
theorem exists_continuous_surjective_cube_of_isClosed [CompactSpace X] [T2Space X]
    (hι : IsRegularIndex ι) {F : Set X} (hF : IsClosed F) (hne : F.Nonempty)
    (h : ∀ x : F, #ι ≤ OpenProblems.topPiCharacterAt F x) :
    ∃ f : X → ι → unitInterval, Continuous f ∧ Surjective f := by
  have := hι.infinite
  have : CompactSpace F := isCompact_iff_compactSpace.1 hF.isCompact
  have : Nonempty F := hne.to_subtype
  obtain ⟨A, B, hAB⟩ := exists_isDyadicSystem_of_le_topPiCharacterAt hι h
  obtain ⟨Y, hY, φ, hφ, hs⟩ := hAB.exists_isClosed_surjective
  exact exists_continuous_surjective_cube_of_isClosedEmbedding
    (hF.isClosedEmbedding_subtypeVal.comp hY.isClosedEmbedding_subtypeVal) hφ hs

/-- **Šapirovskiĭ's theorem, contrapositive form**: if a compact Hausdorff space `X` does not map
continuously onto `ι → unitInterval` (`ι` a regular index), then every nonempty closed `F ⊆ X` has a
point with a local `π`-base in `F` of fewer than `#ι` sets. -/
theorem exists_isLocalPiBase_mk_lt_of_not_surjective_cube [CompactSpace X] [T2Space X]
    (hι : IsRegularIndex ι) (hX : ¬ ∃ f : X → ι → unitInterval, Continuous f ∧ Surjective f)
    {F : Set X} (hF : IsClosed F) (hne : F.Nonempty) :
    ∃ x : F, ∃ 𝒱 : Set (Set F), IsLocalPiBase x 𝒱 ∧ #𝒱 < #ι := by
  by_contra hno
  push Not at hno
  exact hX (exists_continuous_surjective_cube_of_isClosed hι hF hne fun x ↦
    le_topPiCharacterAt_iff.2 fun 𝒱 h𝒱 ↦ hno x 𝒱 h𝒱)

end General

section OmegaOne

variable {X : Type} [TopologicalSpace X]

/-- `ℵ₁ ≤ πχ(x, X)` iff the `π`-character at `x` is uncountable. -/
theorem mk_omegaOne_le_topPiCharacterAt_iff {x : X} :
    #OmegaOne ≤ OpenProblems.topPiCharacterAt X x ↔
      ¬ OpenProblems.topPiCharacterAt X x ≤ ℵ₀ := by
  have hmk : #OmegaOne = aleph 1 := by
    change #(Ordinal.omega 1).ToType = _
    rw [mk_toType, Ordinal.card_omega]
  rw [hmk, not_le, ← succ_aleph0, Order.succ_le_iff]

/-- **Šapirovskiĭ, `ω₁` case**: a nonempty compact Hausdorff space with no point of countable
`π`-character has a dyadic system indexed by `ω₁`. -/
theorem exists_isDyadicSystem_omegaOne [CompactSpace X] [T2Space X] [Nonempty X]
    (h : ∀ x : X, ¬ OpenProblems.topPiCharacterAt X x ≤ ℵ₀) :
    ∃ A B : OmegaOne → Set X, IsDyadicSystem A B :=
  exists_isDyadicSystem_of_le_topPiCharacterAt isRegularIndex_omegaOne fun x ↦
    mk_omegaOne_le_topPiCharacterAt_iff.2 (h x)

/-- **Šapirovskiĭ, `ω₁` case**: a nonempty compact Hausdorff space with no point of countable
`π`-character maps continuously onto the Tychonoff cube `[0,1]^{ω₁}`. -/
theorem exists_continuous_surjective_cube_omegaOne [CompactSpace X] [T2Space X] [Nonempty X]
    (h : ∀ x : X, ¬ OpenProblems.topPiCharacterAt X x ≤ ℵ₀) :
    ∃ f : X → OmegaOne → unitInterval, Continuous f ∧ Surjective f :=
  exists_continuous_surjective_cube_of_le_topPiCharacterAt isRegularIndex_omegaOne fun x ↦
    mk_omegaOne_le_topPiCharacterAt_iff.2 (h x)

/-- **Šapirovskiĭ, `ω₁` case**, Cantor cube form: a nonempty compact Hausdorff space with no point
of countable `π`-character has a closed subset mapping continuously onto `2^{ω₁}`. -/
theorem exists_isClosed_surjective_cantorCube_omegaOne [CompactSpace X] [T2Space X] [Nonempty X]
    (h : ∀ x : X, ¬ OpenProblems.topPiCharacterAt X x ≤ ℵ₀) :
    ∃ Y : Set X, IsClosed Y ∧ ∃ φ : Y → OmegaOne → Bool, Continuous φ ∧ Surjective φ :=
  exists_isClosed_surjective_cantorCube_of_le_topPiCharacterAt isRegularIndex_omegaOne fun x ↦
    mk_omegaOne_le_topPiCharacterAt_iff.2 (h x)

/-- **Šapirovskiĭ, `ω₁` case**, plain form: if a compact Hausdorff space `X` does not map
continuously onto `[0,1]^{ω₁}`, then every nonempty closed `F ⊆ X` contains a point with a countable
local `π`-base in `F`. -/
theorem exists_countable_isLocalPiBase_of_not_surjective_cube_omegaOne [CompactSpace X]
    [T2Space X] (hX : ¬ ∃ f : X → OmegaOne → unitInterval, Continuous f ∧ Surjective f)
    {F : Set X} (hF : IsClosed F) (hne : F.Nonempty) :
    ∃ x : F, ∃ 𝒱 : Set (Set F), IsLocalPiBase x 𝒱 ∧ 𝒱.Countable := by
  by_contra hno
  push Not at hno
  refine hX (exists_continuous_surjective_cube_of_isClosed isRegularIndex_omegaOne hF hne
    fun x ↦ mk_omegaOne_le_topPiCharacterAt_iff.2 fun hle ↦ ?_)
  obtain ⟨𝒱, h𝒱, hc⟩ := topPiCharacterAt_le_aleph0_iff.1 hle
  exact hno x 𝒱 h𝒱 hc

/-- **Šapirovskiĭ, `ω₁` case**, `topPiCharacterAt` form: if a compact Hausdorff space `X` does not
map continuously onto `[0,1]^{ω₁}`, then every nonempty closed `F ⊆ X` contains a point of countable
`π`-character relative to `F`. -/
theorem exists_topPiCharacterAt_le_aleph0_of_not_surjective_cube_omegaOne [CompactSpace X]
    [T2Space X] (hX : ¬ ∃ f : X → OmegaOne → unitInterval, Continuous f ∧ Surjective f)
    {F : Set X} (hF : IsClosed F) (hne : F.Nonempty) :
    ∃ x : F, OpenProblems.topPiCharacterAt F x ≤ ℵ₀ := by
  obtain ⟨x, 𝒱, h𝒱, hc⟩ := exists_countable_isLocalPiBase_of_not_surjective_cube_omegaOne hX hF hne
  exact ⟨x, topPiCharacterAt_le_aleph0_iff.2 ⟨𝒱, h𝒱, hc⟩⟩

/-- **Šapirovskiĭ, `ω₁` case**, Cantor cube form: if no closed subset of a
compact Hausdorff space `X` maps continuously onto `2^{ω₁}`, then every nonempty closed `F ⊆ X`
contains a point of countable `π`-character relative to `F`. -/
theorem exists_topPiCharacterAt_le_aleph0_of_not_isClosed_surjective_cantorCube_omegaOne
    [CompactSpace X] [T2Space X]
    (hX : ¬ ∃ Y : Set X, IsClosed Y ∧ ∃ φ : Y → OmegaOne → Bool, Continuous φ ∧ Surjective φ)
    {F : Set X} (hF : IsClosed F) (hne : F.Nonempty) :
    ∃ x : F, OpenProblems.topPiCharacterAt F x ≤ ℵ₀ :=
  exists_topPiCharacterAt_le_aleph0_of_not_surjective_cube_omegaOne
    (not_surjective_cube_of_not_isClosed_surjective_cantorCube hX) hF hne

/-- **Šapirovskiĭ, Corollary 1′ (the direction from CH), `βℕ` form.** Under the continuum
hypothesis `𝔠 = ℵ₁`, every nonempty compact Hausdorff space contains a closed copy of
`βℕ = Ultrafilter ℕ` or a point of countable `π`-character. -/
theorem exists_isClosedEmbedding_ultrafilter_or_topPiCharacterAt_le_aleph0
    (hCH : Cardinal.continuum.{0} = aleph 1) [CompactSpace X] [T2Space X] [Nonempty X] :
    (∃ g : Ultrafilter ℕ → X, IsClosedEmbedding g) ∨
      ∃ x : X, OpenProblems.topPiCharacterAt X x ≤ ℵ₀ := by
  by_cases h : ∃ x : X, OpenProblems.topPiCharacterAt X x ≤ ℵ₀
  · exact Or.inr h
  push Not at h
  obtain ⟨A, B, hAB⟩ := exists_isDyadicSystem_omegaOne fun x ↦ (h x).not_ge
  refine Or.inl (hAB.exists_isClosedEmbedding_ultrafilter_of_continuum_le ?_)
  rw [hCH]
  change aleph 1 ≤ #(Ordinal.omega 1).ToType
  rw [mk_toType, Ordinal.card_omega]

/-- **Šapirovskiĭ, Corollary 1′ (the direction from CH).** Under the continuum hypothesis
`𝔠 = ℵ₁`, every nonempty compact Hausdorff space contains a copy of the Stone–Čech remainder
`ℕ* = BetaNatRemainder` or a point of countable `π`-character. -/
theorem exists_isEmbedding_betaNatRemainder_or_topPiCharacterAt_le_aleph0
    (hCH : Cardinal.continuum.{0} = aleph 1) [CompactSpace X] [T2Space X] [Nonempty X] :
    (∃ e : OpenProblems.BetaNatRemainder → X, IsEmbedding e) ∨
      ∃ x : X, OpenProblems.topPiCharacterAt X x ≤ ℵ₀ :=
  (exists_isClosedEmbedding_ultrafilter_or_topPiCharacterAt_le_aleph0 hCH).imp
    (fun ⟨g, hg⟩ ↦ ⟨g ∘ Subtype.val, hg.isEmbedding.comp IsEmbedding.subtypeVal⟩) id

end OmegaOne

end TopologyByExample.Sapirovskii

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.Sapirovskii.Converse
section _Consolidated_005

/-!
# Maps onto Tychonoff cubes: the characterization

**Theorem (Šapirovskiĭ, 1980, Theorem 1).** For a compact Hausdorff space `X` and a regular
uncountable cardinal `κ` the following are equivalent:
1. `X` maps continuously onto `[0,1]^κ`;
2. some closed subset of `X` maps continuously onto `2^κ`;
3. some nonempty closed `F ⊆ X` has `πχ(x, F) ≥ κ` for every `x ∈ F`.

(Šapirovskiĭ proves this for every infinite `κ`; only regular uncountable `κ` is treated here,
presented by a regular index `ι`.) The implication 3 ⇒ 1 is the mapping theorem of
`Sapirovskii/Mapping.lean`, and 1 ⇒ 2 is `exists_isClosed_surjective_of_surjective_cube`. For
2 ⇒ 3 restrict the map to a minimal closed set still mapping onto `2^κ` (Zorn); the restriction is
irreducible, irreducible maps do not raise `π`-character at a point, and every point of `2^κ` has
`π`-character at least `κ`.

## Main results

* `exists_minimal_isClosed_image_eq_univ`: minimal closed sets mapping onto the target.
* `le_topPiCharacterAt_of_minimal`: an irreducible map from a compact space onto a Hausdorff space
  does not raise the `π`-character at a point.
* `le_topPiCharacterAt_cantorCube`: every point of `ι → Bool` (`ι` uncountable) has `π`-character
  at least `#ι`.
* `exists_isClosed_le_topPiCharacterAt_of_isClosed_surjective`: 2 ⇒ 3.
* `exists_surjective_cube_iff_exists_isClosed_surjective_cantorCube`,
  `exists_surjective_cube_iff_exists_isClosed_le_topPiCharacterAt`: the characterization.
* `exists_surjective_cube_omegaOne_iff_exists_isClosed_surjective_cantorCube`,
  `exists_surjective_cube_omegaOne_iff_exists_isClosed_not_le_aleph0`: the case `κ = ω₁`.

## References

* B. E. Šapirovskiĭ, *Maps onto Tikhonov cubes*, Russian Math. Surveys 35:3 (1980), 145–156.
* I. Juhász, *Cardinal functions in topology — ten years later*, Mathematical Centre Tracts 123
  (1980), 3.18.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology Function Cardinal

namespace TopologyByExample.Sapirovskii

universe u v

/-- Every continuous surjection from a compact space onto a `T₁` space is surjective already on
some closed set `K` which is minimal among the closed sets with this property. -/
theorem exists_minimal_isClosed_image_eq_univ {Z : Type u} {T : Type v} [TopologicalSpace Z]
    [TopologicalSpace T] [CompactSpace Z] [T1Space T] {f : Z → T} (hf : Continuous f)
    (hs : Surjective f) :
    ∃ K : Set Z, IsClosed K ∧ f '' K = Set.univ ∧
      ∀ K' : Set Z, IsClosed K' → K' ⊆ K → f '' K' = Set.univ → K' = K := by
  classical
  let Fam : Set (Set Z) := {K | IsClosed K ∧ f '' K = Set.univ}
  have hchain : ∀ C ⊆ Fam, IsChain (· ⊆ ·) C → ∃ lb ∈ Fam, ∀ K ∈ C, lb ⊆ K := by
    intro C hCF hCch
    rcases C.eq_empty_or_nonempty with rfl | hCne
    · exact ⟨Set.univ, ⟨isClosed_univ, by rw [image_univ, hs.range_eq]⟩, by simp⟩
    refine ⟨⋂₀ C, ⟨isClosed_sInter fun K hK ↦ (hCF hK).1, eq_univ_iff_forall.2 fun y ↦ ?_⟩,
      fun K hK ↦ sInter_subset_of_mem hK⟩
    have : Nonempty C := hCne.to_subtype
    have hcl : ∀ K : C, IsClosed (K.val ∩ f ⁻¹' {y}) := fun K ↦
      (hCF K.property).1.inter (isClosed_singleton.preimage hf)
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (fun K : C ↦ K.val ∩ f ⁻¹' {y})
      (fun K₁ K₂ ↦ by
        rcases hCch.total K₁.property K₂.property with h | h
        · exact ⟨K₁, Subset.rfl, inter_subset_inter_left _ h⟩
        · exact ⟨K₂, inter_subset_inter_left _ h, Subset.rfl⟩)
      (fun K ↦ by
        obtain ⟨x, hxK, hfx⟩ := ((hCF K.property).2.symm ▸ mem_univ y : y ∈ f '' K.val)
        exact ⟨x, hxK, hfx⟩)
      (fun K ↦ (hcl K).isCompact) hcl
    obtain ⟨K₀, hK₀⟩ := hCne
    exact ⟨x, fun K hK ↦ (mem_iInter.1 hx ⟨K, hK⟩).1, (mem_iInter.1 hx ⟨K₀, hK₀⟩).2⟩
  obtain ⟨K, hKF, hKmin⟩ := zorn_superset Fam hchain
  exact ⟨K, hKF.1, hKF.2, fun K' hK' hsub hsurj ↦
    Subset.antisymm hsub (hKmin ⟨hK', hsurj⟩ hsub)⟩

/-- **Irreducible maps do not raise `π`-character.** Let `g : Z → T` be a continuous surjection
from a compact space onto a Hausdorff space such that no proper closed subset of `Z` maps onto `T`.
Then every local `π`-base at `z` has at least `πχ(g z, T)` members. -/
theorem le_topPiCharacterAt_of_minimal {Z T : Type u} [TopologicalSpace Z] [TopologicalSpace T]
    [CompactSpace Z] [T2Space T] {g : Z → T} (hg : Continuous g) (hs : Surjective g)
    (hmin : ∀ K : Set Z, IsClosed K → g '' K = Set.univ → K = Set.univ) (z : Z) :
    OpenProblems.topPiCharacterAt T (g z) ≤ OpenProblems.topPiCharacterAt Z z := by
  classical
  obtain ⟨𝒱, h𝒱, hc⟩ := exists_isLocalPiBase_mk_eq z
  rw [← hc]
  let sharp : Set Z → Set T := fun V ↦ (g '' Vᶜ)ᶜ
  have hsharp : ∀ V ∈ 𝒱, IsOpen (sharp V) ∧ (sharp V).Nonempty := fun V hV ↦ by
    refine ⟨(hg.isClosedMap _ (h𝒱.1 V hV).1.isClosed_compl).isOpen_compl, ?_⟩
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hemp
    have := hmin _ (h𝒱.1 V hV).1.isClosed_compl hemp
    obtain ⟨w, hw⟩ := (h𝒱.1 V hV).2
    exact (this ▸ mem_univ w : w ∈ Vᶜ) hw
  have hbase : IsLocalPiBase (g z) (sharp '' 𝒱) := by
    refine ⟨fun W ⟨V, hV, hVW⟩ ↦ hVW ▸ hsharp V hV, fun U hU hzU ↦ ?_⟩
    obtain ⟨V, hV, hVU⟩ := h𝒱.2 _ (hU.preimage hg) hzU
    refine ⟨sharp V, mem_image_of_mem _ hV, fun t ht ↦ ?_⟩
    obtain ⟨w, rfl⟩ := hs t
    by_contra htU
    exact ht ⟨w, fun hwV ↦ htU (hVU hwV), rfl⟩
  exact (topPiCharacterAt_le_mk hbase).trans mk_image_le

/-- Every point of the Cantor cube `ι → Bool` with `ι` uncountable has `π`-character at least
`#ι`: fewer than `#ι` basic open sets depend on fewer than `#ι` coordinates, and fixing one other
coordinate gives a neighbourhood containing none of them. -/
theorem le_topPiCharacterAt_cantorCube {ι : Type u} (hι : ℵ₀ < #ι) (y : ι → Bool) :
    #ι ≤ OpenProblems.topPiCharacterAt (ι → Bool) y := by
  classical
  refine le_topPiCharacterAt_iff.2 fun 𝒱 h𝒱 ↦ ?_
  by_contra hlt
  push Not at hlt
  have hex : ∀ V : 𝒱, ∃ v : ι → Bool, ∃ I : Finset ι, ∃ u : ι → Set Bool,
      (∀ a ∈ I, IsOpen (u a) ∧ v a ∈ u a) ∧ (I : Set ι).pi u ⊆ V.val := fun V ↦ by
    obtain ⟨v, hv⟩ := (h𝒱.1 V.val V.property).2
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 (h𝒱.1 V.val V.property).1 v hv
    exact ⟨v, I, u, hu, hsub⟩
  choose v I u hu hsub using hex
  have hS : #(⋃ V : 𝒱, (I V : Set ι)) < #ι := by
    calc #(⋃ V : 𝒱, (I V : Set ι)) ≤ #𝒱 * ⨆ V : 𝒱, #(I V : Set ι) := mk_iUnion_le _
      _ ≤ #𝒱 * ℵ₀ := mul_le_mul_right (ciSup_le' fun V ↦ (I V).finite_toSet.lt_aleph0.le) _
      _ < #ι := mul_lt_of_lt hι.le hlt hι
  obtain ⟨i, hi⟩ : ∃ i, i ∉ ⋃ V : 𝒱, (I V : Set ι) := by
    by_contra hall
    push Not at hall
    have : (⋃ V : 𝒱, (I V : Set ι)) = Set.univ := eq_univ_of_forall hall
    rw [this, mk_univ] at hS
    exact lt_irrefl _ hS
  have hUo : IsOpen ((fun p : ι → Bool ↦ p i) ⁻¹' {y i}) :=
    (isOpen_discrete _).preimage (continuous_apply i)
  obtain ⟨V, hV, hVU⟩ := h𝒱.2 _ hUo rfl
  let w : ι → Bool := Function.update (v ⟨V, hV⟩) i (!y i)
  have hw : w ∈ V := hsub ⟨V, hV⟩ fun a ha ↦ by
    have hai : a ≠ i := fun h ↦ hi (mem_iUnion.2 ⟨⟨V, hV⟩, h ▸ ha⟩)
    simp only [w, Function.update_of_ne hai]
    exact (hu ⟨V, hV⟩ a ha).2
  have := hVU hw
  simp [w] at this

/-- If `π`-character at least `κ` holds at `a`, it holds at the image of `a` under a
homeomorphism. -/
theorem le_topPiCharacterAt_homeomorph {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]
    (e : A ≃ₜ B) {a : A} {κ : Cardinal.{u}} (h : κ ≤ OpenProblems.topPiCharacterAt A a) :
    κ ≤ OpenProblems.topPiCharacterAt B (e a) := by
  refine le_topPiCharacterAt_iff.2 fun 𝒱 h𝒱 ↦ ?_
  have hbase : IsLocalPiBase a ((e ⁻¹' ·) '' 𝒱) := by
    refine ⟨fun W ⟨V, hV, hVW⟩ ↦ hVW ▸ ⟨(h𝒱.1 V hV).1.preimage e.continuous, ?_⟩,
      fun U hU haU ↦ ?_⟩
    · obtain ⟨b, hb⟩ := (h𝒱.1 V hV).2
      exact ⟨e.symm b, by simpa using hb⟩
    · obtain ⟨V, hV, hVU⟩ := h𝒱.2 (e.symm ⁻¹' U) (hU.preimage e.symm.continuous) (by simpa)
      exact ⟨e ⁻¹' V, mem_image_of_mem _ hV, fun x hx ↦ by simpa using hVU hx⟩
  exact (le_topPiCharacterAt_iff.1 h _ hbase).trans mk_image_le

variable {X : Type u} [TopologicalSpace X]

/-- **Šapirovskiĭ, Theorem 1 (2 ⇒ 3).** If a closed subset of a compact space `X` maps
continuously onto `ι → Bool`, `ι` uncountable, then some nonempty closed `F ⊆ X` has all its
points of `π`-character at least `#ι` relative to `F`. -/
theorem exists_isClosed_le_topPiCharacterAt_of_isClosed_surjective [CompactSpace X]
    {ι : Type u} (hι : ℵ₀ < #ι) {Y : Set X} (hY : IsClosed Y) {φ : Y → ι → Bool}
    (hφ : Continuous φ) (hs : Surjective φ) :
    ∃ F : Set X, IsClosed F ∧ F.Nonempty ∧
      ∀ x : F, #ι ≤ OpenProblems.topPiCharacterAt F x := by
  have : CompactSpace Y := isCompact_iff_compactSpace.1 hY.isCompact
  obtain ⟨K, hK, hKs, hKmin⟩ := exists_minimal_isClosed_image_eq_univ hφ hs
  have hcK : CompactSpace K := isCompact_iff_compactSpace.1 hK.isCompact
  let g : K → ι → Bool := fun k ↦ φ k.val
  have hg : Continuous g := hφ.comp continuous_subtypeVal
  have hgs : Surjective g := fun b ↦ by
    obtain ⟨y, hy, rfl⟩ := (hKs.symm ▸ mem_univ b : b ∈ φ '' K)
    exact ⟨⟨y, hy⟩, rfl⟩
  have hgmin : ∀ L : Set K, IsClosed L → g '' L = Set.univ → L = Set.univ := fun L hL hLs ↦ by
    have hL' : IsClosed (Subtype.val '' L : Set Y) :=
      hK.isClosedEmbedding_subtypeVal.isClosedMap _ hL
    have heq := hKmin _ hL' (image_subset_iff.2 fun (k : K) _ ↦ k.property)
      (by rw [image_image]; exact hLs)
    exact eq_univ_of_forall fun k ↦ by
      obtain ⟨k', hk', hkk⟩ := (heq.symm ▸ k.property : k.val ∈ Subtype.val '' L)
      exact Subtype.val_injective hkk ▸ hk'
  have hKle : ∀ k : K, #ι ≤ OpenProblems.topPiCharacterAt K k := fun k ↦
    (le_topPiCharacterAt_cantorCube hι (g k)).trans (le_topPiCharacterAt_of_minimal hg hgs hgmin k)
  let e : K → X := Subtype.val ∘ Subtype.val
  have he : IsClosedEmbedding e :=
    hY.isClosedEmbedding_subtypeVal.comp hK.isClosedEmbedding_subtypeVal
  have hKne : (K : Set Y).Nonempty := by
    obtain ⟨b⟩ : Nonempty (ι → Bool) := inferInstance
    obtain ⟨y, hy, -⟩ := (hKs.symm ▸ mem_univ b : b ∈ φ '' K)
    exact ⟨y, hy⟩
  refine ⟨range e, he.isClosed_range, range_nonempty_iff_nonempty.2 hKne.to_subtype, fun x ↦ ?_⟩
  let h : K ≃ₜ range e := he.isEmbedding.toHomeomorph
  have hx : h (h.symm x) = x := h.apply_symm_apply x
  rw [← hx]
  exact le_topPiCharacterAt_homeomorph h (hKle _)

section Characterization

variable [CompactSpace X] [T2Space X] {ι : Type u} [LinearOrder ι] [WellFoundedLT ι]

omit [WellFoundedLT ι] in
/-- **Šapirovskiĭ, Theorem 1.** For a regular index `ι`, a compact Hausdorff space maps
continuously onto `ι → unitInterval` iff some closed subset maps continuously onto `ι → Bool`. -/
theorem exists_surjective_cube_iff_exists_isClosed_surjective_cantorCube
    (hι : IsRegularIndex ι) :
    (∃ f : X → ι → unitInterval, Continuous f ∧ Surjective f) ↔
      ∃ Y : Set X, IsClosed Y ∧ ∃ φ : Y → ι → Bool, Continuous φ ∧ Surjective φ := by
  refine ⟨fun ⟨f, hf, hs⟩ ↦ exists_isClosed_surjective_of_surjective_cube hf hs, ?_⟩
  rintro ⟨Y, hY, φ, hφ, hs⟩
  have := hι.infinite
  exact exists_continuous_surjective_cube_of_isClosedEmbedding hY.isClosedEmbedding_subtypeVal hφ hs

/-- **Šapirovskiĭ, Theorem 1.** For a regular index `ι`, a compact Hausdorff space maps
continuously onto `ι → unitInterval` iff some nonempty closed subset `F` has all its points of
`π`-character at least `#ι` relative to `F`. -/
theorem exists_surjective_cube_iff_exists_isClosed_le_topPiCharacterAt
    (hι : IsRegularIndex ι) :
    (∃ f : X → ι → unitInterval, Continuous f ∧ Surjective f) ↔
      ∃ F : Set X, IsClosed F ∧ F.Nonempty ∧
        ∀ x : F, #ι ≤ OpenProblems.topPiCharacterAt F x := by
  refine ⟨fun ⟨f, hf, hs⟩ ↦ ?_, fun ⟨F, hF, hne, h⟩ ↦
    exists_continuous_surjective_cube_of_isClosed hι hF hne h⟩
  obtain ⟨Y, hY, φ, hφ, hφs⟩ := exists_isClosed_surjective_of_surjective_cube hf hs
  exact exists_isClosed_le_topPiCharacterAt_of_isClosed_surjective hι.aleph0_lt hY hφ hφs

end Characterization

section OmegaOne

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- **Šapirovskiĭ, `ω₁` case.** A compact Hausdorff space maps continuously onto `[0,1]^{ω₁}` iff
some closed subset maps continuously onto `2^{ω₁}`. -/
theorem exists_surjective_cube_omegaOne_iff_exists_isClosed_surjective_cantorCube :
    (∃ f : X → OmegaOne → unitInterval, Continuous f ∧ Surjective f) ↔
      ∃ Y : Set X, IsClosed Y ∧ ∃ φ : Y → OmegaOne → Bool, Continuous φ ∧ Surjective φ :=
  exists_surjective_cube_iff_exists_isClosed_surjective_cantorCube isRegularIndex_omegaOne

/-- **Šapirovskiĭ, `ω₁` case.** A compact Hausdorff space maps continuously onto `[0,1]^{ω₁}` iff
some nonempty closed subset `F` has no point of countable `π`-character relative to `F`. -/
theorem exists_surjective_cube_omegaOne_iff_exists_isClosed_not_le_aleph0 :
    (∃ f : X → OmegaOne → unitInterval, Continuous f ∧ Surjective f) ↔
      ∃ F : Set X, IsClosed F ∧ F.Nonempty ∧
        ∀ x : F, ¬ OpenProblems.topPiCharacterAt F x ≤ ℵ₀ := by
  rw [exists_surjective_cube_iff_exists_isClosed_le_topPiCharacterAt isRegularIndex_omegaOne]
  simp only [mk_omegaOne_le_topPiCharacterAt_iff]

end OmegaOne

end TopologyByExample.Sapirovskii

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.Sapirovskii.PiCharacterTightness
section _Consolidated_006

/-!
# `π`-character is bounded by tightness in compact Hausdorff spaces

**Theorem (Šapirovskiĭ, 1975).** If `X` is compact Hausdorff, then `πχ(x, X) ≤ t(X)` for every
`x ∈ X`. (Šapirovskiĭ's Theorem 1 states more: the tightness of a compact Hausdorff space equals
its hereditary `π`-character, the supremum of `πχ(y, Y)` over subspaces `Y` and points `y ∈ Y`.
Only the inequality above is proved here.)

The proof follows Juhász (*Cardinal functions in topology — ten years later*, 3.18–3.21), with
the mapping theorem of `Sapirovskii/Mapping.lean` in place of Juhász's 3.18. Let `κ ≥ t(X)` be
infinite.

* The Cantor cube `2^{κ⁺}` has tightness `> κ` (`not_isTightnessLE_cantorCube`): the constant
  function `1` is in the closure of the indicators of the initial segments, but not in the closure
  of any `κ` of them.
* Tightness `≤ κ` passes to subspaces and to images under closed continuous surjections.
* Hence no closed subset of `X` maps onto `2^{κ⁺}`, and by the mapping theorem (with the regular
  index `κ⁺`) every nonempty closed `F ⊆ X` has a point with a local `π`-base in `F` of at most `κ`
  sets (`exists_isLocalPiBase_mk_le_of_isClosed`).
* Applied to the closures of open sets, this shows that the points of `π`-character `≤ κ` are
  dense in `X`; and a point in the closure of at most `κ` of them has a local `π`-base of at most
  `κ · κ = κ` sets.

## Main results

* `IsTightnessLE X κ`: every point in the closure of a set is in the closure of at most `κ` of
  its points.
* `exists_isLocalPiBase_mk_le_of_isTightnessLE`: `t(X) ≤ κ`, `κ` infinite, gives a local `π`-base of
  at most `κ` sets at each point.
* `topPiCharacterAt_le_topTightness`, `topPiCharacter_le_topTightness`: the library forms
  `πχ(x, X) ≤ t(X)` and `πχ(X) ≤ t(X)`; `localPiCharacter_le_tightness` and
  `piCharacter_le_tightness`: the same for the floored invariants of `TopologyByExample.Cardinals`.
* `exists_countable_isLocalPiBase_of_countablyTightSpace`,
  `topPiCharacterAt_le_aleph0_of_countablyTightSpace`: countably tight compact Hausdorff spaces have
  countable `π`-character at every point.
* `exists_countable_isLocalPiBase_of_isClosed_of_countablyTightSpace`: and every nonempty closed
  subset has a point of countable `π`-character relative to it.

## References

* B. E. Šapirovskiĭ, *On the `π`-character and `π`-weight of compact Hausdorff spaces*, Dokl.
  Akad. Nauk SSSR 223:4 (1975) (in Russian; English translation in Soviet Math. Dokl. 16 (1975)),
  Theorem 1.
* I. Juhász, *Cardinal functions in topology — ten years later*, Mathematical Centre Tracts 123
  (1980), 3.20–3.21.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology Function Cardinal Order

namespace TopologyByExample.Sapirovskii

universe u

/-- A space has *tightness at most `κ`* if every point in the closure of a set `A` is in the
closure of a subset of `A` of at most `κ` points. -/
def IsTightnessLE (X : Type u) [TopologicalSpace X] (κ : Cardinal.{u}) : Prop :=
  ∀ (A : Set X) (x : X), x ∈ closure A → ∃ B ⊆ A, #B ≤ κ ∧ x ∈ closure B

variable {X : Type u} [TopologicalSpace X]

/-- Every space has tightness at most `topTightness X`. -/
theorem isTightnessLE_topTightness : IsTightnessLE X (OpenProblems.topTightness X) :=
  csInf_mem (s := {κ : Cardinal.{u} | ∀ (A : Set X) (x : X), x ∈ closure A →
    ∃ B ⊆ A, #B ≤ κ ∧ x ∈ closure B}) ⟨#X, fun A _ hx ↦ ⟨A, Subset.rfl, mk_set_le A, hx⟩⟩

/-- A countably tight space has tightness at most `ℵ₀`. -/
theorem isTightnessLE_aleph0 [CountablyTightSpace X] : IsTightnessLE X ℵ₀ := fun A x hx ↦ by
  obtain ⟨C, hCA, hC, hxC⟩ := CountablyTightSpace.out A x hx
  exact ⟨C, hCA, le_aleph0_iff_set_countable.2 hC, hxC⟩

/-- Tightness at most `κ` passes to subspaces. -/
theorem IsTightnessLE.subtype {κ : Cardinal.{u}} (h : IsTightnessLE X κ) (s : Set X) :
    IsTightnessLE s κ := by
  intro A x hx
  have hxX : x.val ∈ closure (Subtype.val '' A) :=
    image_closure_subset_closure_image continuous_subtypeVal ⟨x, hx, rfl⟩
  obtain ⟨B, hBA, hB, hxB⟩ := h _ _ hxX
  refine ⟨A ∩ Subtype.val ⁻¹' B, inter_subset_left, ?_, ?_⟩
  · exact (mk_le_mk_of_subset inter_subset_right).trans
      ((mk_preimage_of_injective _ _ Subtype.val_injective).trans hB)
  · have himg : Subtype.val '' (A ∩ Subtype.val ⁻¹' B) = B := by
      ext y
      constructor
      · rintro ⟨z, ⟨-, hz⟩, rfl⟩; exact hz
      · intro hy
        obtain ⟨z, hz, rfl⟩ := hBA hy
        exact ⟨z, ⟨hz, hy⟩, rfl⟩
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, himg]
    exact hxB

/-- Tightness at most `κ` passes to images under closed continuous surjections. -/
theorem IsTightnessLE.of_isClosedMap {Y : Type u} [TopologicalSpace Y] {κ : Cardinal.{u}}
    (h : IsTightnessLE X κ) {f : X → Y} (hf : Continuous f) (hc : IsClosedMap f)
    (hs : Surjective f) : IsTightnessLE Y κ := by
  intro A y hy
  have hsub : A ⊆ f '' closure (f ⁻¹' A) := fun a ha ↦ by
    obtain ⟨x, rfl⟩ := hs a
    exact ⟨x, subset_closure ha, rfl⟩
  obtain ⟨x, hx, rfl⟩ := closure_minimal hsub (hc _ isClosed_closure) hy
  obtain ⟨B, hBA, hB, hxB⟩ := h _ _ hx
  refine ⟨f '' B, fun _ ⟨b, hb, hbe⟩ ↦ hbe ▸ hBA hb, mk_image_le.trans hB, ?_⟩
  exact image_closure_subset_closure_image hf ⟨x, hxB, rfl⟩

/-- The Cantor cube `ι → Bool` over a regular index `ι` has tightness greater than every
`κ < #ι`: the constant function `true` lies in the closure of the indicators of the initial
segments `Iio α`, but not in the closure of any fewer than `#ι` of them. -/
theorem not_isTightnessLE_cantorCube {ι : Type u} [LinearOrder ι] (hι : IsRegularIndex ι)
    {κ : Cardinal.{u}} (hκ : κ < #ι) : ¬ IsTightnessLE (ι → Bool) κ := by
  classical
  intro h
  let x : ι → ι → Bool := fun α β ↦ decide (β < α)
  have hcl : (fun _ ↦ true) ∈ closure (range x) := by
    rw [mem_closure_iff]
    intro U hU hpU
    obtain ⟨I, u, hu, hIU⟩ := isOpen_pi_iff.1 hU _ hpU
    obtain ⟨α, hα⟩ := hι.exists_gt_finset I
    refine ⟨x α, hIU fun β hβ ↦ ?_, α, rfl⟩
    simpa [x, hα β hβ] using (hu β hβ).2
  obtain ⟨B, hBx, hB, hpB⟩ := h _ _ hcl
  have hidx : ∀ b : B, ∃ α, x α = b.val := fun b ↦ hBx b.property
  choose idx hidx using hidx
  obtain ⟨γ, hγ⟩ := hι.exists_gt_range (hB.trans_lt hκ) idx
  have hclosed : IsClosed {f : ι → Bool | f γ = false} :=
    isClosed_eq (continuous_apply γ) continuous_const
  have hBsub : B ⊆ {f : ι → Bool | f γ = false} := fun b hb ↦ by
    have e : x (idx ⟨b, hb⟩) = b := hidx ⟨b, hb⟩
    have : x (idx ⟨b, hb⟩) γ = false := by simpa [x] using (hγ ⟨b, hb⟩).le
    rw [e] at this
    exact this
  have := closure_minimal hBsub hclosed hpB
  simp at this

variable [CompactSpace X] [T2Space X]

/-- **Šapirovskiĭ.** In a compact Hausdorff space of tightness at most `κ` (`κ` infinite), every
nonempty closed set `F` contains a point with a local `π`-base in `F` of at most `κ` sets. -/
theorem exists_isLocalPiBase_mk_le_of_isClosed {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ)
    (ht : IsTightnessLE X κ) {F : Set X} (hF : IsClosed F) (hne : F.Nonempty) :
    ∃ x : F, ∃ 𝒱 : Set (Set F), IsLocalPiBase x 𝒱 ∧ #𝒱 ≤ κ := by
  by_contra hno
  push Not at hno
  have hι := isRegularIndex_stage hκ
  have : CompactSpace F := isCompact_iff_compactSpace.1 hF.isCompact
  have : Nonempty F := hne.to_subtype
  obtain ⟨A, B, hAB⟩ := exists_isDyadicSystem_of_forall_isLocalPiBase hι fun x 𝒱 h𝒱 ↦ by
    rw [CardinalFunctions.SuccessorStages.cardinal_stage]
    exact succ_le_of_lt (hno x 𝒱 h𝒱)
  obtain ⟨Y, hY, φ, hφ, hs⟩ := hAB.exists_isClosed_surjective
  have : CompactSpace Y := isCompact_iff_compactSpace.1 hY.isCompact
  refine not_isTightnessLE_cantorCube hι
    (by rw [CardinalFunctions.SuccessorStages.cardinal_stage]; exact lt_succ κ)
    (((ht.subtype F).subtype Y).of_isClosedMap hφ hφ.isClosedMap hs)

/-- In a compact Hausdorff space of tightness at most `κ` (`κ` infinite), every nonempty open set
contains a point with a local `π`-base of at most `κ` sets. -/
theorem exists_mem_isLocalPiBase_mk_le_of_isOpen {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ)
    (ht : IsTightnessLE X κ) {U : Set X} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ x ∈ U, ∃ 𝒱 : Set (Set X), IsLocalPiBase x 𝒱 ∧ #𝒱 ≤ κ := by
  obtain ⟨x₀, hx₀U⟩ := hne
  obtain ⟨K, hKnhds, hKc, hKU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx₀U)
  obtain ⟨V, hVK, hVo, hx₀V⟩ := mem_nhds_iff.1 hKnhds
  have hFU : closure V ⊆ U := (closure_minimal hVK hKc).trans hKU
  obtain ⟨p, 𝒱F, h𝒱F, hcard⟩ :=
    exists_isLocalPiBase_mk_le_of_isClosed hκ ht isClosed_closure ⟨x₀, subset_closure hx₀V⟩
  have hopenF : ∀ P : 𝒱F, ∃ O : Set X, IsOpen O ∧ Subtype.val ⁻¹' O = P.val := fun P ↦
    isOpen_induced_iff.1 (h𝒱F.1 P.val P.property).1
  choose O hO hPO using hopenF
  refine ⟨p.val, hFU p.property, range fun P : 𝒱F ↦ O P ∩ V, ⟨?_, ?_⟩,
    mk_range_le.trans hcard⟩
  · rintro _ ⟨P, rfl⟩
    refine ⟨(hO P).inter hVo, ?_⟩
    obtain ⟨⟨z, hzF⟩, hzP⟩ := (h𝒱F.1 P.val P.property).2
    have hzO : z ∈ O P := by
      have : (⟨z, hzF⟩ : closure V) ∈ Subtype.val ⁻¹' O P := (hPO P).symm ▸ hzP
      exact this
    exact mem_closure_iff.1 hzF (O P) (hO P) hzO
  · intro W hW hpW
    obtain ⟨P, hP, hPW⟩ := h𝒱F.2 (Subtype.val ⁻¹' W) (hW.preimage continuous_subtypeVal) hpW
    refine ⟨O ⟨P, hP⟩ ∩ V, ⟨⟨P, hP⟩, rfl⟩, fun z ⟨hzO, hzV⟩ ↦ ?_⟩
    have hzP : (⟨z, subset_closure hzV⟩ : closure V) ∈ P := by
      change (⟨z, subset_closure hzV⟩ : closure V) ∈ (⟨P, hP⟩ : 𝒱F).val
      rw [← hPO ⟨P, hP⟩]
      exact hzO
    exact hPW hzP

/-- **Šapirovskiĭ's theorem, `πχ ≤ t`.** In a compact Hausdorff space of tightness at most `κ`
(`κ` infinite), every point has a local `π`-base of at most `κ` sets. -/
theorem exists_isLocalPiBase_mk_le_of_isTightnessLE {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ)
    (ht : IsTightnessLE X κ) (p : X) :
    ∃ 𝒱 : Set (Set X), IsLocalPiBase p 𝒱 ∧ #𝒱 ≤ κ := by
  classical
  let D : Set X := {q | ∃ 𝒱 : Set (Set X), IsLocalPiBase q 𝒱 ∧ #𝒱 ≤ κ}
  have hD : Dense D := by
    rw [dense_iff_inter_open]
    intro U hU hne
    obtain ⟨x, hxU, h⟩ := exists_mem_isLocalPiBase_mk_le_of_isOpen hκ ht hU hne
    exact ⟨x, hxU, h⟩
  obtain ⟨B, hBD, hB, hpB⟩ := ht D p (hD.closure_eq ▸ mem_univ p)
  choose 𝒱 h𝒱 hc using fun q : B ↦ hBD q.property
  refine ⟨⋃ q : B, 𝒱 q, ⟨fun V hV ↦ ?_, fun U hU hpU ↦ ?_⟩, ?_⟩
  · obtain ⟨q, hq⟩ := mem_iUnion.1 hV
    exact (h𝒱 q).1 V hq
  · obtain ⟨q, hqU, hqB⟩ := mem_closure_iff.1 hpB U hU hpU
    obtain ⟨V, hV, hVU⟩ := (h𝒱 ⟨q, hqB⟩).2 U hU hqU
    exact ⟨V, mem_iUnion.2 ⟨_, hV⟩, hVU⟩
  · calc #(⋃ q : B, 𝒱 q) ≤ #B * ⨆ q : B, #(𝒱 q) := mk_iUnion_le _
      _ ≤ κ * κ := mul_le_mul' hB (ciSup_le' hc)
      _ = κ := mul_eq_self hκ

/-- **Šapirovskiĭ's theorem**: in a compact Hausdorff space, `πχ(x, X) ≤ t(X)` for every point
(library forms `topPiCharacterAt` and `topTightness`, neither floored at `ℵ₀`). -/
theorem topPiCharacterAt_le_topTightness (x : X) :
    OpenProblems.topPiCharacterAt X x ≤ OpenProblems.topTightness X := by
  set κ := OpenProblems.topTightness X
  have ht : IsTightnessLE X κ := isTightnessLE_topTightness
  rcases le_or_gt ℵ₀ κ with hκ | hκ
  · obtain ⟨𝒱, h𝒱, hc⟩ := exists_isLocalPiBase_mk_le_of_isTightnessLE hκ ht x
    exact (topPiCharacterAt_le_mk h𝒱).trans hc
  · by_cases hx : IsOpen ({x} : Set X)
    · have h1 : IsLocalPiBase x {({x} : Set X)} :=
        ⟨fun V hV ↦ by rw [mem_singleton_iff.1 hV]; exact ⟨hx, singleton_nonempty x⟩,
          fun U _ hxU ↦ ⟨{x}, mem_singleton _, singleton_subset_iff.2 hxU⟩⟩
      refine (topPiCharacterAt_le_mk h1).trans ?_
      rw [mk_singleton]
      obtain ⟨B, hB, hBc, hxB⟩ := ht {x} x (subset_closure rfl)
      have hBne : B.Nonempty := by
        by_contra hBe
        rw [not_nonempty_iff_eq_empty.1 hBe, closure_empty] at hxB
        exact hxB
      exact (Cardinal.one_le_iff_ne_zero.2 (mk_ne_zero_iff.2 hBne.to_subtype)).trans hBc
    · exfalso
      have hxcl : x ∈ closure ({x}ᶜ : Set X) := by
        by_contra hncl
        apply hx
        have : closure ({x}ᶜ : Set X) = {x}ᶜ :=
          (subset_closure).antisymm' fun y hy hyx ↦ hncl (mem_singleton_iff.1 hyx ▸ hy)
        rw [← isClosed_compl_iff, ← this]
        exact isClosed_closure
      obtain ⟨B, hB, hBc, hxB⟩ := ht _ x hxcl
      have hfin : B.Finite := lt_aleph0_iff_set_finite.1 (hBc.trans_lt hκ)
      rw [hfin.isClosed.closure_eq] at hxB
      exact hB hxB rfl

/-- **Šapirovskiĭ's theorem**: in a compact Hausdorff space, `πχ(X) ≤ t(X)`. -/
theorem topPiCharacter_le_topTightness :
    OpenProblems.topPiCharacter X ≤ OpenProblems.topTightness X :=
  ciSup_le' topPiCharacterAt_le_topTightness

/-- **Šapirovskiĭ's theorem** for the floored invariants of `TopologyByExample.Cardinals`:
`πχ(x, X) ≤ t(X)`. -/
theorem localPiCharacter_le_tightness (x : X) :
    Cardinals.localPiCharacter X x ≤ Cardinals.tightness X :=
  (topPiCharacterAt_le_topTightness x).trans (le_max_right _ _)

/-- **Šapirovskiĭ's theorem** for the floored invariants of `TopologyByExample.Cardinals`:
`πχ(X) ≤ t(X)`. -/
theorem piCharacter_le_tightness : Cardinals.piCharacter X ≤ Cardinals.tightness X :=
  max_le (le_max_left _ _) (ciSup_le' localPiCharacter_le_tightness)

/-- **Šapirovskiĭ**: every point of a countably tight compact Hausdorff space has a countable
local `π`-base. -/
theorem exists_countable_isLocalPiBase_of_countablyTightSpace [CountablyTightSpace X] (x : X) :
    ∃ 𝒱 : Set (Set X), IsLocalPiBase x 𝒱 ∧ 𝒱.Countable := by
  obtain ⟨𝒱, h𝒱, hc⟩ := exists_isLocalPiBase_mk_le_of_isTightnessLE le_rfl isTightnessLE_aleph0 x
  exact ⟨𝒱, h𝒱, le_aleph0_iff_set_countable.1 hc⟩

/-- **Šapirovskiĭ**: every point of a countably tight compact Hausdorff space has countable
`π`-character. -/
theorem topPiCharacterAt_le_aleph0_of_countablyTightSpace [CountablyTightSpace X] (x : X) :
    OpenProblems.topPiCharacterAt X x ≤ ℵ₀ :=
  topPiCharacterAt_le_aleph0_iff.2 (exists_countable_isLocalPiBase_of_countablyTightSpace x)

/-- **Šapirovskiĭ**: every nonempty closed subset of a countably tight compact Hausdorff space has
a point with a countable local `π`-base relative to it. (Closed subspaces are again countably tight
compact Hausdorff spaces.) -/
theorem exists_countable_isLocalPiBase_of_isClosed_of_countablyTightSpace [CountablyTightSpace X]
    {F : Set X} (hF : IsClosed F) (hne : F.Nonempty) :
    ∃ x : F, ∃ 𝒱 : Set (Set F), IsLocalPiBase x 𝒱 ∧ 𝒱.Countable := by
  obtain ⟨x, 𝒱, h𝒱, hc⟩ := exists_isLocalPiBase_mk_le_of_isClosed le_rfl isTightnessLE_aleph0 hF hne
  exact ⟨x, 𝒱, h𝒱, le_aleph0_iff_set_countable.1 hc⟩

end TopologyByExample.Sapirovskii

end

end _Consolidated_006
