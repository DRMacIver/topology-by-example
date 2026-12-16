/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ConstructionsSuspension
public import TopologyByExample.Slices.FiniteT0.MapSearchCode
public import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01

/-!
# `TopologyByExample.Slices.FiniteT0.FixedPointModelsPart01`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Wip.FiniteT0FullFPPModelsCircle
section _Consolidated_001

/-!
# An eleven-point finite space with the fixed-point property that is not simply connected

The space `Pi1Cert.Examples.fppCircleElevenCode` has eleven points: an eight-point circle
(minimal points `0`–`3`, and points `4`–`7` each above two of them, forming a crown) and three
maximal points `8`, `9`, `10`, each above three of the four points `4`–`7`. Its fundamental
group is presented by `free1`, a free group of rank one
(`Pi1Cert.Examples.fppCircleElevenPi1`, `Wip/FiniteT0FullFPPModelsCirclePi1.lean`), so it is a
finite model of the circle.

This file proves that it has the fixed-point property, by a search-tree certificate produced by
`tools/finite_t0_certificates.py` and checked by `decide +kernel`. With the census of
`tools/finite_t0_fpp_models.py` (every finite T₀ space with the fixed-point property and at most
ten points is simply connected; computed, not formalised), it is a smallest finite model of the
circle with the fixed-point property.

## Main statements

* `fppCircleEleven_fixedPointProperty`: every continuous self-map has a fixed point.
* `fppCircleEleven_not_simplyConnected`: the space is not simply connected.
* `exists_card_eleven_fixedPointProperty_not_simplyConnected`: the summary.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.MapSearch.FPPModels

open Pi1Cert Pi1Cert.Examples

/-- The search problem for the fixed-point property of `fppCircleElevenCode`. -/
def fppCircleElevenMaps : Problem where
  n := 11
  downs := 1619144243387830634358412817761046529
  ups := 1329552593818292582925772072417105713
  edges := [(0, 4), (2, 4), (0, 5), (3, 5), (1, 6), (2, 6), (1, 7), (3, 7), (4, 8), (5, 8),
    (6, 8), (4, 9), (5, 9), (7, 9), (4, 10), (6, 10), (7, 10)]
  strict := false
  accepted := []
  fuel := 64

theorem fppCircleElevenMaps_matches : fppCircleElevenMaps.Matches fppCircleElevenCode = true := by
  decide +kernel

/-- The certificate of `fppCircleElevenMaps`. -/
def fppCircleElevenMapsTokens : List ℕ := [2, 8, 7, 0, 2, 8, 9, 0, 0]

/-- Every order-preserving self-map of `fppCircleElevenCode` has a fixed point. -/
theorem fppCircleEleven_orderFixedPointProperty :
    OrderFixedPointProperty fppCircleElevenCode.Space :=
  Code.orderFixedPointProperty_of_run fppCircleElevenMaps_matches
    (tokens := fppCircleElevenMapsTokens) (by decide +kernel) rfl rfl

/-- Every continuous self-map of `fppCircleElevenCode` has a fixed point. -/
theorem fppCircleEleven_fixedPointProperty : FixedPointProperty fppCircleElevenCode.Space :=
  fixedPointProperty_iff.mpr fppCircleEleven_orderFixedPointProperty

/-- `fppCircleElevenCode` is not simply connected. -/
theorem fppCircleEleven_not_simplyConnected : ¬SimplyConnectedSpace fppCircleElevenCode.Space :=
  fun h ↦ Bool.false_ne_true (fppCircleEleven_pi1Values.simplyConnected.mp h)

/-- There is an eleven-point finite T₀ space with the fixed-point property whose fundamental
group is infinite and abelian (free of rank one, `fppCircleElevenPi1`). -/
theorem exists_card_eleven_fixedPointProperty_not_simplyConnected :
    ∃ (X : Type) (_ : TopologicalSpace X) (_ : Fintype X), T0Space X ∧ Fintype.card X = 11 ∧
      FixedPointProperty X ∧ PathConnectedSpace X ∧ ¬SimplyConnectedSpace X ∧
      AbelianFundamentalGroupSpace X ∧ ¬FiniteFundamentalGroupSpace X :=
  ⟨fppCircleElevenCode.Space, inferInstance, inferInstance, inferInstance,
    by rw [FinitePoset.Code.card_space]; decide +kernel, fppCircleEleven_fixedPointProperty,
    fppCircleEleven_pathConnectedSpace, fppCircleEleven_not_simplyConnected,
    fppCircleEleven_pi1Values.abelianFundamentalGroup.mpr rfl,
    fun h ↦ Bool.false_ne_true (fppCircleEleven_pi1Values.finiteFundamentalGroup.mp h)⟩

end TopologyByExample.FinitePoset.MapSearch.FPPModels

end

end _Consolidated_001

-- Source: TopologyByExample.Wip.FiniteT0FullFixedPoint
section _Consolidated_002

/-!
# Retracts, one-point unions and suspensions with the fixed-point property

For partial orders with the topology of upper sets, the fixed-point property is the statement that
every monotone self-map fixes a point (`fixedPointProperty_iff`).

* A retract of a partial order with the fixed-point property has the fixed-point property.
* A one-point union has the fixed-point property exactly when both pieces do. The union is
  described internally: two subsets cover the order, meet in one point `p`, and every comparison
  between the two pieces passes through `p`. The common point is arbitrary: it need not be
  maximal or minimal in either piece.
* The non-Hausdorff suspension of a partial order that is empty or disconnected does not have the
  fixed-point property: exchange the two new points and send each side of a separation of `V`
  to a point of the other side.
* In a finite partial order, let `m ≠ n` be minimal points such that no point above both lies
  above a third minimal point (this holds in covering dimension at most one). If the points above
  both `m` and `n` split into two nonempty pieces with no comparison between them, the order does
  not have the fixed-point property.

## Main results

* `TopologyByExample.FinitePoset.OrderFixedPointProperty.of_retract`
* `TopologyByExample.FinitePoset.orderFixedPointProperty_wedge_iff`,
  `TopologyByExample.FinitePoset.fixedPointProperty_wedge_iff`
* `TopologyByExample.FinitePoset.Suspension.connectedSpace_of_fixedPointProperty`
* `TopologyByExample.FinitePoset.not_orderFixedPointProperty_of_split_overlap`,
  `TopologyByExample.FinitePoset.not_fixedPointProperty_of_split_overlap`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set Topology

section Retract

variable {α β : Type*} [Preorder α] [Preorder β]

/-- A retract of a preorder with the fixed-point property has the fixed-point property. -/
theorem OrderFixedPointProperty.of_retract (h : OrderFixedPointProperty α) (r : α → β)
    (s : β → α) (hr : Monotone r) (hs : Monotone s) (hrs : ∀ b, r (s b) = b) :
    OrderFixedPointProperty β := by
  intro g hg
  obtain ⟨a, ha⟩ := h (s ∘ g ∘ r) fun x y hxy ↦ hs (hg _ _ (hr hxy))
  refine ⟨r a, ?_⟩
  have ha' : s (g (r a)) = a := ha
  rw [← hrs (g (r a)), ha']

/-- A monotone self-map without fixed points rules out the fixed-point property. -/
theorem not_orderFixedPointProperty_of_map (f : α → α) (hf : Monotone f) (hfix : ∀ a, f a ≠ a) :
    ¬ OrderFixedPointProperty α := fun h ↦ by
  obtain ⟨a, ha⟩ := h f fun _ _ hab ↦ hf hab
  exact hfix a ha

end Retract

section Wedge

variable {P : Type*} [Preorder P]

/-- The retraction of a preorder onto a subset that sends every other point to `p`. -/
noncomputable def collapseTo (S : Set P) {p : P} (hp : p ∈ S) (x : P) : S := by
  classical
  exact if hx : x ∈ S then ⟨x, hx⟩ else ⟨p, hp⟩

omit [Preorder P] in
theorem collapseTo_of_mem {S : Set P} {p : P} (hp : p ∈ S) {x : P} (hx : x ∈ S) :
    collapseTo S hp x = ⟨x, hx⟩ := by
  simp [collapseTo, hx]

omit [Preorder P] in
theorem collapseTo_of_notMem {S : Set P} {p : P} (hp : p ∈ S) {x : P} (hx : x ∉ S) :
    collapseTo S hp x = ⟨p, hp⟩ := by
  simp [collapseTo, hx]

/-- Collapsing everything outside `S` to `p` is monotone when every comparison between a point
of `S` and a point outside `S` passes through `p`. -/
theorem monotone_collapseTo {S : Set P} {p : P} (hp : p ∈ S)
    (hout : ∀ x ∈ S, ∀ y ∉ S, x ≤ y → x ≤ p) (hin : ∀ x ∉ S, ∀ y ∈ S, x ≤ y → p ≤ y) :
    Monotone (collapseTo S hp) := by
  intro x y hxy
  by_cases hx : x ∈ S <;> by_cases hy : y ∈ S
  · rw [collapseTo_of_mem hp hx, collapseTo_of_mem hp hy]
    exact hxy
  · rw [collapseTo_of_mem hp hx, collapseTo_of_notMem hp hy]
    exact hout x hx y hy hxy
  · rw [collapseTo_of_notMem hp hx, collapseTo_of_mem hp hy]
    exact hin x hx y hy hxy
  · rw [collapseTo_of_notMem hp hx, collapseTo_of_notMem hp hy]

/-- One side of the one-point union argument: either the map has a fixed point, or it moves the
common point out of `S`. -/
theorem exists_fixed_or_notMem {S : Set P} {p : P} (hp : p ∈ S)
    (hout : ∀ x ∈ S, ∀ y ∉ S, x ≤ y → x ≤ p) (hin : ∀ x ∉ S, ∀ y ∈ S, x ≤ y → p ≤ y)
    (hS : OrderFixedPointProperty S) (f : P → P) (hf : ∀ a b, a ≤ b → f a ≤ f b) :
    (∃ a, f a = a) ∨ f p ∉ S := by
  have hr := monotone_collapseTo hp hout hin
  obtain ⟨a, ha⟩ := hS (fun a ↦ collapseTo S hp (f a)) fun a b hab ↦ hr (hf _ _ hab)
  by_cases hfa : f a ∈ S
  · rw [collapseTo_of_mem hp hfa] at ha
    exact Or.inl ⟨a, congrArg Subtype.val ha⟩
  · rw [collapseTo_of_notMem hp hfa] at ha
    right
    rw [← ha] at hfa
    exact hfa

/-- **One-point unions.** Let `A` and `B` cover a preorder and meet exactly in `p`, and suppose
that every comparison between a point of `A` and a point of `B` passes through `p`. If `A` and
`B` have the fixed-point property, so does the whole order. -/
theorem orderFixedPointProperty_of_wedge {A B : Set P} {p : P} (hpA : p ∈ A) (hpB : p ∈ B)
    (hcover : ∀ x, x ∈ A ∨ x ∈ B)
    (hAB : ∀ x ∈ A, ∀ y ∈ B, x ≤ y → x ≤ p ∧ p ≤ y)
    (hBA : ∀ x ∈ B, ∀ y ∈ A, x ≤ y → x ≤ p ∧ p ≤ y)
    (hA : OrderFixedPointProperty A) (hB : OrderFixedPointProperty B) :
    OrderFixedPointProperty P := by
  have hnotA {y : P} (hy : y ∉ A) : y ∈ B := (hcover y).resolve_left hy
  have hnotB {y : P} (hy : y ∉ B) : y ∈ A := (hcover y).resolve_right hy
  intro f hf
  rcases exists_fixed_or_notMem hpA (fun x hx y hy hxy ↦ (hAB x hx y (hnotA hy) hxy).1)
      (fun x hx y hy hxy ↦ (hBA x (hnotA hx) y hy hxy).2) hA f hf with h | hA'
  · exact h
  rcases exists_fixed_or_notMem hpB (fun x hx y hy hxy ↦ (hBA x hx y (hnotB hy) hxy).1)
      (fun x hx y hy hxy ↦ (hAB x (hnotB hx) y hy hxy).2) hB f hf with h | hB'
  · exact h
  exact absurd (hnotA hA') hB'

/-- Each piece of a one-point union is a retract of the union. -/
theorem orderFixedPointProperty_of_wedge_left {A B : Set P} {p : P} (hpA : p ∈ A)
    (hcover : ∀ x, x ∈ A ∨ x ∈ B)
    (hAB : ∀ x ∈ A, ∀ y ∈ B, x ≤ y → x ≤ p ∧ p ≤ y)
    (hBA : ∀ x ∈ B, ∀ y ∈ A, x ≤ y → x ≤ p ∧ p ≤ y)
    (h : OrderFixedPointProperty P) : OrderFixedPointProperty A := by
  have hnotA {y : P} (hy : y ∉ A) : y ∈ B := (hcover y).resolve_left hy
  refine h.of_retract (collapseTo A hpA) Subtype.val
    (monotone_collapseTo hpA (fun x hx y hy hxy ↦ (hAB x hx y (hnotA hy) hxy).1)
      (fun x hx y hy hxy ↦ (hBA x (hnotA hx) y hy hxy).2))
    (fun _ _ h ↦ h) fun b ↦ collapseTo_of_mem hpA b.property

/-- A one-point union has the fixed-point property exactly when both pieces do. -/
theorem orderFixedPointProperty_wedge_iff {A B : Set P} {p : P} (hpA : p ∈ A) (hpB : p ∈ B)
    (hcover : ∀ x, x ∈ A ∨ x ∈ B)
    (hAB : ∀ x ∈ A, ∀ y ∈ B, x ≤ y → x ≤ p ∧ p ≤ y)
    (hBA : ∀ x ∈ B, ∀ y ∈ A, x ≤ y → x ≤ p ∧ p ≤ y) :
    OrderFixedPointProperty P ↔ OrderFixedPointProperty A ∧ OrderFixedPointProperty B :=
  ⟨fun h ↦ ⟨orderFixedPointProperty_of_wedge_left hpA hcover hAB hBA h,
      orderFixedPointProperty_of_wedge_left hpB (fun x ↦ (hcover x).symm) hBA hAB h⟩,
    fun h ↦ orderFixedPointProperty_of_wedge hpA hpB hcover hAB hBA h.1 h.2⟩

/-- The topological form of `orderFixedPointProperty_wedge_iff`, for the topology of upper
sets on the union and the induced orders on the pieces. -/
theorem fixedPointProperty_wedge_iff [TopologicalSpace P] [Topology.IsUpperSet P] {A B : Set P}
    {p : P} (hpA : p ∈ A) (hpB : p ∈ B) (hcover : ∀ x, x ∈ A ∨ x ∈ B)
    (hAB : ∀ x ∈ A, ∀ y ∈ B, x ≤ y → x ≤ p ∧ p ≤ y)
    (hBA : ∀ x ∈ B, ∀ y ∈ A, x ≤ y → x ≤ p ∧ p ≤ y) :
    FixedPointProperty P ↔ OrderFixedPointProperty A ∧ OrderFixedPointProperty B := by
  rw [fixedPointProperty_iff]
  exact orderFixedPointProperty_wedge_iff hpA hpB hcover hAB hBA

end Wedge

namespace Suspension

variable {V : Type*} [PartialOrder V]

/-- The suspension of the empty order is a two-point discrete space, which has a fixed-point-free
swap. -/
theorem not_orderFixedPointProperty_of_isEmpty [IsEmpty V] :
    ¬ OrderFixedPointProperty (Suspension V) := by
  refine not_orderFixedPointProperty_of_map (fun x ↦ match x with
    | bot b => bot (!b)
    | of v => isEmptyElim v) (fun x y hxy ↦ ?_) fun x ↦ ?_
  · cases x with
    | of v => exact isEmptyElim v
    | bot a =>
      cases y with
      | of v => exact isEmptyElim v
      | bot b =>
        rw [bot_le_bot] at hxy
        simp [hxy]
  · cases x with
    | of v => exact isEmptyElim v
    | bot b => cases b <;> simp

/-- If `U` is a nonempty proper subset of `V` that is both an upper and a lower set, then the
suspension of `V` has a fixed-point-free monotone self-map: exchange the two new points, send
`U` to a point outside `U` and the rest of `V` to a point of `U`. -/
theorem not_orderFixedPointProperty_of_split {U : Set V} (hup : IsUpperSet U)
    (hlow : IsLowerSet U) {u v : V} (hu : u ∈ U) (hv : v ∉ U) :
    ¬ OrderFixedPointProperty (Suspension V) := by
  classical
  let g : V → V := fun x ↦ if x ∈ U then v else u
  have hg (x : V) : g x ∈ U ↔ x ∉ U := by
    by_cases hx : x ∈ U <;> simp [g, hx, hu, hv]
  refine not_orderFixedPointProperty_of_map (fun x ↦ match x with
    | bot b => bot (!b)
    | of x => of (g x)) (fun x y hxy ↦ ?_) fun x ↦ ?_
  · cases x with
    | bot a =>
      cases y with
      | bot b =>
        rw [bot_le_bot] at hxy
        simp [hxy]
      | of y => exact bot_le_of _ _
    | of x =>
      cases y with
      | bot b => exact absurd hxy (not_of_le_bot x b)
      | of y =>
        rw [of_le_of] at hxy
        have hiff : x ∈ U ↔ y ∈ U := ⟨fun hx ↦ hup hxy hx, fun hy ↦ hlow hxy hy⟩
        change (of (g x) : Suspension V) ≤ of (g y)
        rw [of_le_of]
        by_cases hx : x ∈ U
        · simp [g, hx, hiff.1 hx]
        · simp [g, hx, mt hiff.2 hx]
  · cases x with
    | bot b => cases b <;> simp
    | of x =>
      intro h
      have hx : g x = x := of.inj h
      have := hg x
      rw [hx] at this
      by_cases hxU : x ∈ U
      · exact this.mp hxU hxU
      · exact hxU (this.mpr hxU)

variable [TopologicalSpace V] [Topology.IsUpperSet V]

/-- **The suspension of a disconnected space.** If the non-Hausdorff suspension of `V` has the
fixed-point property, then `V` is nonempty and connected. -/
theorem connectedSpace_of_fixedPointProperty (h : FixedPointProperty (Suspension V)) :
    ConnectedSpace V := by
  rw [fixedPointProperty_iff] at h
  rw [connectedSpace_iff_clopen]
  refine ⟨?_, fun s hs ↦ ?_⟩
  · by_contra hne
    rw [not_nonempty_iff] at hne
    exact not_orderFixedPointProperty_of_isEmpty h
  · by_contra hs'
    push Not at hs'
    obtain ⟨u, hu⟩ := hs'.1
    obtain ⟨v, hv⟩ := (ne_univ_iff_exists_notMem s).mp hs'.2
    exact not_orderFixedPointProperty_of_split
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hs.isOpen)
      (Topology.IsUpperSet.isClosed_iff_isLower.mp hs.isClosed) hu hv h

/-- The suspension of an empty or disconnected space does not have the fixed-point property. -/
theorem not_fixedPointProperty_of_not_connectedSpace (h : ¬ ConnectedSpace V) :
    ¬ FixedPointProperty (Suspension V) :=
  fun h' ↦ h (connectedSpace_of_fixedPointProperty h')

end Suspension

section SplitOverlap

variable {P : Type*} [PartialOrder P] [Finite P]

private theorem exists_isMin_le (x : P) : ∃ k, IsMin k ∧ k ≤ x := by
  obtain ⟨k, hkx, hk⟩ := exists_minimal_le_of_wellFoundedLT (fun _ : P ↦ True) x trivial
  exact ⟨k, fun _ hle ↦ hk.2 trivial hle, hkx⟩

/-- **A split double overlap.** Let `m ≠ n` be minimal points and suppose that no point above both
lies above a third minimal point. Let `C` be a set of points above both `m` and `n` that is closed
under comparison among such points, containing `a`, and let `b ∉ C` lie above both. Then the
order has a monotone self-map without fixed points: it is the composite of a retraction onto the
four-point circle `{m, n, a, b}` with the map exchanging `m` with `n` and `a` with `b`. -/
theorem not_orderFixedPointProperty_of_split_overlap {m n a b : P} (hm : IsMin m)
    (hn : IsMin n) (hmn : m ≠ n) {C : Set P} (hC : ∀ x ∈ C, m ≤ x ∧ n ≤ x)
    (hCup : ∀ x ∈ C, ∀ y, x ≤ y → y ∈ C)
    (hCdown : ∀ x y, y ∈ C → x ≤ y → m ≤ x → n ≤ x → x ∈ C)
    (ha : a ∈ C) (hmb : m ≤ b) (hnb : n ≤ b) (hb : b ∉ C)
    (hdim : ∀ x k, IsMin k → k ≤ x → m ≤ x → n ≤ x → k = m ∨ k = n) :
    ¬ OrderFixedPointProperty P := by
  classical
  -- `M x`: every minimal point below `x` is `m`; `N x`: likewise for `n`.
  let M : P → Prop := fun x ↦ ∀ k, IsMin k → k ≤ x → k = m
  let N : P → Prop := fun x ↦ ∀ k, IsMin k → k ≤ x → k = n
  let f : P → P := fun x ↦ if x ∈ C then b else if M x then n else if N x then m else a
  have hma := (hC a ha).1
  have hna := (hC a ha).2
  have hM_anti {x y : P} (hxy : x ≤ y) (hy : M y) : M x := fun k hk hkx ↦ hy k hk (hkx.trans hxy)
  have hN_anti {x y : P} (hxy : x ≤ y) (hy : N y) : N x := fun k hk hkx ↦ hy k hk (hkx.trans hxy)
  have hC_notM {x : P} (hx : x ∈ C) : ¬ M x := fun h ↦ hmn (h n hn (hC x hx).2).symm
  have hC_notN {x : P} (hx : x ∈ C) : ¬ N x := fun h ↦ hmn (h m hm (hC x hx).1)
  -- A point whose minimal points are not all `m` and not all `n` lies below no point of `C`
  -- unless it lies in `C`.
  have hbelowC {x y : P} (hxy : x ≤ y) (hy : y ∈ C) (hxM : ¬ M x) (hxN : ¬ N x) : x ∈ C := by
    simp only [M, N, not_forall] at hxM hxN
    obtain ⟨k, hk, hkx, hkm⟩ := hxM
    obtain ⟨l, hl, hlx, hln⟩ := hxN
    have hk' := hdim y k hk (hkx.trans hxy) (hC y hy).1 (hC y hy).2
    have hl' := hdim y l hl (hlx.trans hxy) (hC y hy).1 (hC y hy).2
    have hkn : k = n := hk'.resolve_left hkm
    have hlm : l = m := hl'.resolve_right hln
    exact hCdown x y hy hxy (hlm ▸ hlx) (hkn ▸ hkx)
  refine not_orderFixedPointProperty_of_map f (fun x y hxy ↦ ?_) fun x hx ↦ ?_
  · by_cases hy : y ∈ C
    · simp only [f, hy, ite_true]
      by_cases hxC : x ∈ C
      · simp [hxC]
      by_cases hxM : M x
      · simp [hxC, hxM, hnb]
      by_cases hxN : N x
      · simp [hxC, hxM, hxN, hmb]
      · exact absurd (hbelowC hxy hy hxM hxN) hxC
    have hxC : x ∉ C := fun hx ↦ hy (hCup x hx y hxy)
    by_cases hyM : M y
    · have hxM := hM_anti hxy hyM
      simp [f, hy, hyM, hxC, hxM]
    by_cases hyN : N y
    · have hxN := hN_anti hxy hyN
      by_cases hxM : M x
      · -- `x` has a minimal point below it, which is both `m` and `n`.
        obtain ⟨k, hk, hkx⟩ := exists_isMin_le x
        exact absurd ((hxM k hk hkx).symm.trans (hxN k hk hkx)) hmn
      · simp [f, hy, hyM, hyN, hxC, hxM, hxN]
    · simp only [f, hy, hyM, hyN, hxC, ite_false]
      split_ifs
      · exact hna
      · exact hma
      · exact le_rfl
  · simp only [f] at hx
    split_ifs at hx with h1 h2 h3
    · exact hb (hx ▸ h1)
    · exact hmn (h2 n hn (hx ▸ le_rfl)).symm
    · exact hmn (h3 m hm (hx ▸ le_rfl))
    · exact h1 (hx ▸ ha)

end SplitOverlap

end TopologyByExample.FinitePoset

end

end _Consolidated_002
