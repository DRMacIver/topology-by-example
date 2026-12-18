/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.HomologyCertificatesPart01
public import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01
import TopologyByExample.Theorems.CWCompactTheorems
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Slices.FiniteT0.BundlePart11`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Slices.FiniteT0.FixedPointModelsPart01
section _Consolidated_001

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
  simp only [collapseTo, hx, ↓reduceDIte]

omit [Preorder P] in
theorem collapseTo_of_notMem {S : Set P} {p : P} (hp : p ∈ S) {x : P} (hx : x ∉ S) :
    collapseTo S hp x = ⟨p, hp⟩ := by
  simp only [collapseTo, hx, ↓reduceDIte]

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
        simp only [hxy, Std.le_refl]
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
        simp only [hxy, Std.le_refl]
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
        · simp only [hx, ↓reduceIte, hiff.1 hx, Std.le_refl, g]
        · simp only [hx, ↓reduceIte, mt hiff.2 hx, Std.le_refl, g]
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
      · simp only [hxC, ↓reduceIte, Std.le_refl]
      by_cases hxM : M x
      · simp only [hxC, ↓reduceIte, hxM, hnb]
      by_cases hxN : N x
      · simp only [hxC, ↓reduceIte, hxM, hxN, hmb]
      · exact absurd (hbelowC hxy hy hxM hxN) hxC
    have hxC : x ∉ C := fun hx ↦ hy (hCup x hx y hxy)
    by_cases hyM : M y
    · have hxM := hM_anti hxy hyM
      simp only [hxC, ↓reduceIte, hxM, hy, hyM, Std.le_refl, f]
    by_cases hyN : N y
    · have hxN := hN_anti hxy hyN
      by_cases hxM : M x
      · -- `x` has a minimal point below it, which is both `m` and `n`.
        obtain ⟨k, hk, hkx⟩ := exists_isMin_le x
        exact absurd ((hxM k hk hkx).symm.trans (hxN k hk hkx)) hmn
      · simp only [hxC, ↓reduceIte, hxM, hxN, hy, hyM, hyN, Std.le_refl, f]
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

end _Consolidated_001

-- Source: TopologyByExample.Slices.FiniteT0.HomologyCertificatesPart02
section _Consolidated_002

/-!
# `TopologyByExample.Slices.FiniteT0.HomologyCertificatesPart02`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Wip.FiniteT0FullHomologyRBridge
section _Consolidated_001

/-!
# Homology of finite T₀ spaces from the order complex, with any coefficients

A finite T₀ space `X` carries the upper-set topology of its specialization order, so by
`TopologyByExample.OrderHomologyR.quasiIso_comparison` its singular homology with coefficients in
a commutative ring `R` is the homology of the order complex of that order
(`FiniteT0.ringOrderComplexHomologyIso`). Vanishing of a homology group in positive degree is
therefore a statement about the boundary maps of the order complex
(`OrderHomologyR.subsingleton_singularHomology_succ_iff`), and, for a nontrivial ring, `X` is
`R`-acyclic (path connected with vanishing homology in positive degrees) exactly when the
augmented chain complex of the order complex with coefficients in `R` is exact
(`FiniteT0.acyclicOver_iff_specializationOrderComplexAcyclicOver`). With `R = ℤ` this
characterises the project's integral acyclicity (`FiniteT0.acyclicSpace_iff_int`); with `R = ℚ` it
recovers the rational statement of `TopologyByExample.Slices.FiniteT0.HomologyBridge`
(`FiniteT0.rationallyAcyclicSpace_iff_rat`).

In degree `0` the comparison is made directly: a connected partial order has a connected order
complex (`OrderHomologyR.ker_boundary_zero_le_range`), and conversely over a nontrivial ring.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Set Topology

universe u

namespace TopologyByExample.OrderHomologyR

open TopologyByExample.FiniteT0.Lefschetz (Chain)
open OrderHomology (pointChain eq_pointChain)

variable (R : Type) [CommRing R] {P : Type u} [PartialOrder P]

/-- The difference of the vertices at the two ends of an edge is a boundary. -/
theorem single_sub_single_mem_range {x y : P} (hxy : x ≤ y) :
    Finsupp.single (pointChain y) 1 - Finsupp.single (pointChain x) 1 ∈
      LinearMap.range (boundary R P 1) := by
  classical
  rcases eq_or_lt_of_le hxy with rfl | hlt
  · rw [sub_self]
    exact zero_mem _
  have hne : x ≠ y := hlt.ne
  let e : Chain P 2 := ⟨{x, y}, by
    rw [Finset.coe_pair]
    exact IsChain.pair hxy, Finset.card_pair hne⟩
  refine ⟨Finsupp.single e 1, ?_⟩
  rw [boundary_single]
  change ∑ z ∈ ({x, y} : Finset P), sign R {x, y} z • vec R 1 (({x, y} : Finset P).erase z) = _
  rw [Finset.sum_pair hne, Finset.erase_insert (by simpa using hne),
    Finset.pair_comm, Finset.erase_insert (by simpa using hne.symm), Finset.pair_comm]
  have hx : sign R ({x, y} : Finset P) x = 1 := by
    unfold sign
    rw [Finset.card_eq_zero.mpr, pow_zero]
    refine Finset.filter_eq_empty_iff.mpr fun z hz hzx ↦ ?_
    rcases Finset.mem_insert.mp hz with rfl | hz
    · exact lt_irrefl _ hzx
    · rw [Finset.mem_singleton] at hz
      subst hz
      exact lt_asymm hlt hzx
  have hy : sign R ({x, y} : Finset P) y = -1 := by
    unfold sign
    rw [Finset.card_eq_one.mpr ⟨x, ?_⟩, pow_one]
    ext z
    simp only [Finset.mem_filter, Finset.mem_insert, Finset.mem_singleton]
    constructor
    · rintro ⟨rfl | rfl, h⟩
      · rfl
      · exact absurd h (lt_irrefl _)
    · rintro rfl
      exact ⟨Or.inl rfl, hlt⟩
  rw [hx, hy, one_smul, neg_one_smul, ← sub_eq_add_neg,
    show ({y} : Finset P) = (pointChain y).carrier from rfl, vec_eq_single,
    show ({x} : Finset P) = (pointChain x).carrier from rfl, vec_eq_single]

theorem boundary_one_single (e : Chain P 2) :
    boundary R P 1 (Finsupp.single e 1) =
      Finsupp.single (e.face 0) 1 - Finsupp.single (e.face 1) 1 := by
  classical
  rw [boundary_single, Chain.sum_carrier, Fin.sum_univ_two, sign_eq_rankIn, sign_eq_rankIn,
    Chain.rank_vertex, Chain.rank_vertex, show e.carrier.erase (e.vertex 0) = (e.face 0).carrier
    from rfl, show e.carrier.erase (e.vertex 1) = (e.face 1).carrier from rfl, vec_eq_single,
    vec_eq_single]
  simp only [Nat.reduceAdd, Fin.isValue, Fin.coe_ofNat_eq_mod, Nat.zero_mod, pow_zero, one_smul,
      Nat.mod_succ, pow_one, neg_smul, sub_eq_add_neg]

variable [TopologicalSpace P] [Topology.IsUpperSet P]

/-- **The order complex of a connected partial order is connected**: every reduced `0`-cycle of
the order complex is a boundary, over any ring. -/
theorem ker_boundary_zero_le_range [PreconnectedSpace P] :
    LinearMap.ker (boundary R P 0) ≤ LinearMap.range (boundary R P 1) := by
  intro z hz
  rcases isEmpty_or_nonempty P with hP | ⟨⟨x₀⟩⟩
  · have : z = 0 := Finsupp.ext fun s ↦ isEmptyElim (s.vertex 0)
    rw [this]
    exact zero_mem _
  let B := LinearMap.range (boundary R P 1)
  let S : Set P := {y | Finsupp.single (pointChain y) 1 - Finsupp.single (pointChain x₀) 1 ∈ B}
  have hS : IsClopen S := by
    constructor
    · rw [Topology.IsUpperSet.isClosed_iff_isLower]
      intro y z hzy hy
      have := B.sub_mem hy (single_sub_single_mem_range R hzy)
      rwa [sub_sub_sub_cancel_left] at this
    · rw [Topology.IsUpperSet.isOpen_iff_isUpperSet]
      intro y z hyz hy
      have := B.add_mem (single_sub_single_mem_range R hyz) hy
      rwa [sub_add_sub_cancel] at this
  have hS' : S = univ :=
    (isClopen_iff.mp hS).resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨x₀, by simp [S]⟩)
  have key (w : ChainSpace R P 1) :
      w - augmentation R _ w • Finsupp.single (pointChain x₀) 1 ∈ B := by
    induction w using Finsupp.induction_linear with
    | zero => simp only [map_zero, zero_smul, sub_self, zero_mem]
    | add w w' hw hw' =>
      rw [map_add, add_smul, add_sub_add_comm]
      exact B.add_mem hw hw'
    | single s r =>
      obtain ⟨y, rfl⟩ := eq_pointChain s
      have hy : y ∈ S := hS' ▸ mem_univ y
      have := B.smul_mem r hy
      rw [augmentation_single]
      simpa only [smul_sub, Finsupp.smul_single_one] using this
  have haug : augmentation R _ z = 0 := (boundary_zero_eq_zero_iff R z).mp hz
  have := key z
  rwa [haug, zero_smul, sub_zero] at this

/-- **A partial order with connected order complex is connected**: over a nontrivial ring, if
every reduced `0`-cycle of the order complex is a boundary, the upper-set topology is
preconnected. -/
theorem preconnectedSpace_of_ker_boundary_zero_le_range [Nontrivial R]
    (h : LinearMap.ker (boundary R P 0) ≤ LinearMap.range (boundary R P 1)) :
    PreconnectedSpace P := by
  classical
  refine preconnectedSpace_iff_clopen.mpr fun A hA ↦ ?_
  by_contra hne
  push Not at hne
  obtain ⟨x₀, hx₀⟩ := hne.1
  obtain ⟨x₁, hx₁⟩ := (Set.ne_univ_iff_exists_notMem A).mp hne.2
  have hup : IsUpperSet A := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hA.2
  have hlow : IsLowerSet A := Topology.IsUpperSet.isClosed_iff_isLower.mp hA.1
  let augA : ChainSpace R P 1 →ₗ[R] R :=
    Finsupp.linearCombination R fun t ↦ if t.vertex 0 ∈ A then 1 else 0
  have hvertex (x : P) : (pointChain x).vertex 0 = x :=
    Finset.mem_singleton.mp ((pointChain x).vertex_mem 0)
  have hzero : augA ∘ₗ boundary R P 1 = 0 := by
    refine Finsupp.lhom_ext' fun e ↦ LinearMap.ext_ring ?_
    simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, LinearMap.zero_apply,
      boundary_one_single, map_sub, augA, Finsupp.linearCombination_single, one_smul,
      Chain.vertex_face, Function.comp_apply]
    have h01 : e.vertex ((0 : Fin 2).succAbove 0) = e.vertex 1 := rfl
    have h10 : e.vertex ((1 : Fin 2).succAbove 0) = e.vertex 0 := rfl
    rw [h01, h10, sub_eq_zero]
    have hle : e.vertex 0 ≤ e.vertex 1 := (e.vertex_strictMono (by decide)).le
    by_cases h0 : e.vertex 0 ∈ A
    · rw [ite_eq_left h0, ite_eq_left (hup hle h0)]
    · rw [ite_eq_right h0, ite_eq_right fun h1 ↦ h0 (hlow hle h1)]
  have hker : Finsupp.single (pointChain x₀) 1 - Finsupp.single (pointChain x₁) 1 ∈
      LinearMap.ker (boundary R P 0) := by
    rw [LinearMap.mem_ker, map_sub, boundary_zero_single, boundary_zero_single, sub_self]
  obtain ⟨w, hw⟩ := h hker
  have := congr($hzero w)
  rw [LinearMap.comp_apply, hw, LinearMap.zero_apply, map_sub] at this
  simp only [augA, Finsupp.linearCombination_single, hvertex, smul_eq_mul, mul_one, mul_zero,
    ite_eq_left hx₀, ite_eq_right hx₁, sub_zero] at this
  exact one_ne_zero this

theorem subsingleton_singularHomology_of_exactAt {X : Type u} [TopologicalSpace X] {n : ℕ}
    (h : (concreteSingularChainComplex R X).ExactAt n) :
    Subsingleton (SingularHomology R X n) := by
  rw [HomologicalComplex.exactAt_iff_isZero_homology] at h
  exact ModuleCat.subsingleton_of_isZero (h.of_iso (singularHomologyIsoConcrete R X n))

variable [Finite P]

/-- **Vanishing of a homology group of a finite space in positive degree** is exactness of the
order complex there: `H_{m+1}(P; R) = 0` exactly when every `(m + 1)`-cycle of the order complex
is a boundary. -/
theorem subsingleton_singularHomology_succ_iff (m : ℕ) :
    Subsingleton (SingularHomology R P (m + 1)) ↔
      LinearMap.ker (boundary R P (m + 1)) ≤ LinearMap.range (boundary R P (m + 2)) := by
  have := quasiIso_comparison R P
  constructor
  · intro h
    exact ker_le_range_of_exactAt R ((quasiIsoAt_iff_exactAt' (comparison R P) (m + 1)
      (exactAt_concreteSingularChainComplex R (m + 1) h)).mp inferInstance)
  · intro h
    have hex : (orderChainComplex R P).ExactAt (m + 1) := by
      rw [HomologicalComplex.exactAt_iff' _ (m + 2) (m + 1) m (by simp) (by simp),
        ShortComplex.moduleCat_exact_iff_ker_sub_range]
      change LinearMap.ker ((orderChainComplex R P).d (m + 1) m).hom ≤
        LinearMap.range ((orderChainComplex R P).d (m + 2) (m + 1)).hom
      rwa [orderChainComplex_d, orderChainComplex_d, ModuleCat.hom_ofHom, ModuleCat.hom_ofHom]
    exact subsingleton_singularHomology_of_exactAt R
      ((quasiIsoAt_iff_exactAt (comparison R P) (m + 1) hex).mp inferInstance)

/-- **Acyclicity of a finite space over a nontrivial ring is acyclicity of its order complex.**
A finite partial order with the upper-set topology is path connected with vanishing homology with
coefficients in `R` in positive degrees exactly when the augmented chain complex of its order
complex with coefficients in `R` is exact. -/
theorem acyclicOver_iff_orderComplexAcyclic [Nontrivial R] :
    (PathConnectedSpace P ∧ ∀ n, 1 ≤ n → Subsingleton (SingularHomology R P n)) ↔
      OrderComplexAcyclic R P := by
  constructor
  · rintro ⟨hpc, hvan⟩
    refine ⟨fun y ↦ ?_, ?_⟩
    · obtain ⟨x⟩ := PathConnectedSpace.nonempty (X := P)
      refine ⟨y default • Finsupp.single (pointChain x) 1, ?_⟩
      rw [map_smul, boundary_zero_single]
      refine Finsupp.ext fun s ↦ ?_
      rw [Subsingleton.elim s default]
      simp only [Finsupp.smul_single, smul_eq_mul, mul_one, Finsupp.single_eq_same]
    · rintro (_ | m)
      · exact ker_boundary_zero_le_range R
      · exact (subsingleton_singularHomology_succ_iff R m).mp (hvan (m + 1) (by omega))
  · intro h
    have : Nonempty P := by
      by_contra hP
      rw [not_nonempty_iff] at hP
      obtain ⟨w, hw⟩ := h.surjective_boundary_zero (Finsupp.single default 1)
      rw [show w = 0 from Finsupp.ext fun s ↦ isEmptyElim (s.vertex 0), map_zero] at hw
      have := congr($hw default)
      simp only [Finsupp.coe_zero, Pi.zero_apply, Finsupp.single_eq_same, zero_ne_one] at this
    have : PreconnectedSpace P :=
      preconnectedSpace_of_ker_boundary_zero_le_range R (h.ker_le_range 0)
    have : PathPreconnectedSpace P := pathPreconnectedSpace_iff_preconnectedSpace.mpr inferInstance
    refine ⟨PathPreconnectedSpace.pathConnectedSpace, fun n hn ↦ ?_⟩
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
    exact (subsingleton_singularHomology_succ_iff R m).mpr (h.ker_le_range (m + 1))

end TopologyByExample.OrderHomologyR

namespace TopologyByExample.FiniteT0

open OrderHomologyR

variable (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X]

/-- The order complex of the specialization order of a T₀ space is acyclic over `R`: its
augmented chain complex with coefficients in `R` is exact. -/
def SpecializationOrderComplexAcyclicOver : Prop :=
  @OrderComplexAcyclic R _ X (specializationOrder X)

/-- The homology of the order complex of the specialization order of a finite T₀ space with
coefficients in `R` is its singular homology with coefficients in `R`. -/
def ringOrderComplexHomologyIso (n : ℕ) :
    (@orderChainComplex R _ X (specializationOrder X)).homology n ≅ SingularHomology R X n :=
  letI := specializationOrder X
  haveI := isUpperSet_specializationOrder X
  homologyIsoSingularHomology R X n

/-- The integral homology of the order complex of the specialization order of a finite T₀ space
is its integral singular homology. -/
def intOrderComplexHomologyIso (n : ℕ) :
    (@orderChainComplex ℤ _ X (specializationOrder X)).homology n ≅ SingularHomology ℤ X n :=
  ringOrderComplexHomologyIso ℤ X n

/-- For a finite T₀ space, `H_{m+1}(X; R) = 0` exactly when every `(m + 1)`-cycle of the order
complex of the specialization order is a boundary. -/
theorem subsingleton_singularHomology_succ_iff (m : ℕ) :
    Subsingleton (SingularHomology R X (m + 1)) ↔
      LinearMap.ker (@boundary R _ X (specializationOrder X) (m + 1)) ≤
        LinearMap.range (@boundary R _ X (specializationOrder X) (m + 2)) :=
  letI := specializationOrder X
  haveI := isUpperSet_specializationOrder X
  OrderHomologyR.subsingleton_singularHomology_succ_iff R m

/-- **A finite T₀ space is acyclic over a nontrivial ring `R` exactly when the order complex of
its specialization order is.** -/
theorem acyclicOver_iff_specializationOrderComplexAcyclicOver [Nontrivial R] :
    (PathConnectedSpace X ∧ ∀ n, 1 ≤ n → Subsingleton (SingularHomology R X n)) ↔
      SpecializationOrderComplexAcyclicOver R X :=
  letI := specializationOrder X
  haveI := isUpperSet_specializationOrder X
  acyclicOver_iff_orderComplexAcyclic R

/-- **A finite T₀ space is (integrally) acyclic exactly when the order complex of its
specialization order is acyclic over `ℤ`.** -/
theorem acyclicSpace_iff_int :
    AcyclicSpace X ↔ SpecializationOrderComplexAcyclicOver ℤ X := by
  rw [← acyclicOver_iff_specializationOrderComplexAcyclicOver]
  exact ⟨fun h ↦ ⟨h.pathConnected, h.vanish⟩, fun h ↦ ⟨h.1, h.2⟩⟩

omit [Finite X] in
/-- Over `ℚ`, acyclicity of the order complex is the rational acyclicity of
`TopologyByExample.Slices.FiniteT0.LefschetzSpace`. -/
theorem specializationOrderComplexAcyclicOver_rat_iff :
    SpecializationOrderComplexAcyclicOver ℚ X ↔ SpecializationOrderComplexAcyclic X :=
  @orderComplexAcyclic_rat_iff X (specializationOrder X)

/-- The rational statement `rationallyAcyclicSpace_iff_specializationOrderComplexAcyclic`,
recovered as a special case. -/
theorem rationallyAcyclicSpace_iff_rat :
    RationallyAcyclicSpace X ↔ SpecializationOrderComplexAcyclic X := by
  rw [← specializationOrderComplexAcyclicOver_rat_iff,
    ← acyclicOver_iff_specializationOrderComplexAcyclicOver]
  exact ⟨fun h ↦ ⟨h.pathConnected, h.vanish⟩, fun h ↦ ⟨h.1, h.2⟩⟩

assert_standard_axioms TopologyByExample.OrderHomologyR.quasiIso_comparison
assert_standard_axioms TopologyByExample.OrderHomologyR.homologyIsoSingularHomology
assert_standard_axioms ringOrderComplexHomologyIso
assert_standard_axioms acyclicOver_iff_specializationOrderComplexAcyclicOver
assert_standard_axioms acyclicSpace_iff_int
assert_standard_axioms rationallyAcyclicSpace_iff_rat

end TopologyByExample.FiniteT0

end

end _Consolidated_001

-- Source: TopologyByExample.Wip.FiniteT0FullHomologyCertClass
section _Consolidated_002

/-!
# Homology from certificates

The consequences of a sound certificate `C` (`Cert.Sound c C T`, which `Cert.ok` establishes)
for the augmented chain complex of the
order complex of a poset code `c`, over a domain `R` of characteristic zero. Write "level `L`" for
the chains with `L` points (degree `L - 1` of reduced homology).

* `mem_range_succ`, `mem_range_zero`: a cycle at a level is a boundary when every free cell at
  that level vanishes on it and the coefficient `v` of every pair `∂ b = v a` with `a` at that
  level is a unit of `R`.
* `exact_succ`, `surjective_zero`, `orderComplexAcyclic`: with no free cell at a level and unit
  coefficients there, the complex is exact at that level; at every level, it is acyclic.
* `mem_range_of_smul_mem_range`: with unit coefficients at a level (free cells allowed), a cycle
  some nonzero multiple of which is a boundary is a boundary: the homology there is torsion-free.
* `not_exact_of_free`, `not_mem_range_of_pair`: a free cell gives a cycle that is not a boundary
  (over any nontrivial `R`); a pair with a coefficient that is not a unit of `R` gives a cycle that
  is not a boundary while `v` times it is.
* `acyclicSpace_iff`, `rationallyAcyclicSpace_iff`, `trivialFirstHomology_iff`: the properties
  of the finite T₀ space `c.Space`, read off the blocks of a certificate.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HomologyCert

open Code OrderHomologyR
open TopologyByExample.FiniteT0.Lefschetz (Chain)

variable {c : Code} {R : Type} [CommRing R]

/-! ### The relations of a block -/

theorem validSum_of_chainSound {z w : List (List ℕ × ℤ)} {v : ℤ} {L : ℕ}
    (h : ChainSound c z v w L) : validSum c L z = true :=
  h.1

theorem cochain_cycle_eq_one {φ : ℕ → ℤ} {z : List (List ℕ × ℤ)} {L : ℕ}
    (hz : validSum c L z = true) (h : pairing φ (masks z) = 1) :
    cochain R φ L (cycle (c := c) R L z) = 1 := by
  rw [cochain_cycle φ hz, h, Int.cast_one]

theorem Block.sound_free {L : ℕ} {a : Cell} (h : Block.Sound c (.free L a)) :
    ChainSound c a.z 0 [] L ∧ CochainSound c a.φ 0 (fun _ ↦ 0) L ∧ pairing a.φ (masks a.z) = 1 :=
  h

theorem Block.sound_pair {L : ℕ} {v : ℤ} {a b : Cell} (h : Block.Sound c (.pair L v a b)) :
    v ≠ 0 ∧ ChainSound c a.z 0 [] L ∧ ChainSound c b.z v a.z (L + 1) ∧
      CochainSound c a.φ v b.φ L ∧ CochainSound c b.φ 0 (fun _ ↦ 0) (L + 1) ∧
      pairing a.φ (masks a.z) = 1 :=
  h

theorem cochain_boundary_zero {φ : ℕ → ℤ} {M : ℕ} (h : CochainSound c φ 0 (fun _ ↦ 0) M)
    (y : ChainSpace R c.Space (M + 1)) : cochain R φ M (boundary R c.Space M y) = 0 := by
  have := congr($(cochain_comp_boundary (R := R) h) y)
  simpa only [LinearMap.coe_comp, Function.comp_apply, Int.cast_zero, zero_smul,
      LinearMap.zero_apply] using this

/-! ### Cycles that are boundaries -/

section Domain

variable [IsDomain R] [CharZero R]

omit [IsDomain R] [CharZero R] in
theorem cellTerm_mem_range {C : Cert} (hb : ∀ B ∈ C.blocks, Block.Sound c B) {L : ℕ}
    {a : Cell} (ha : a ∈ cls C L) (x : ChainSpace R c.Space L)
    (hfree : ∀ a, Block.free L a ∈ C.blocks → cochain R a.φ L x = 0)
    (hunit : ∀ v a b, Block.pair L v a b ∈ C.blocks → IsUnit (v : R))
    (hlow : ∀ M v a b, Block.pair M v a b ∈ C.blocks → M + 1 = L → cochain R b.φ L x = 0) :
    cellTerm R L a x ∈ LinearMap.range (boundary R c.Space L) := by
  simp only [cls, lbind_eq, List.mem_flatMap] at ha
  obtain ⟨B, hB, ha⟩ := ha
  rw [cellTerm, LinearMap.smulRight_apply]
  cases B with
  | free M a' =>
    simp only [Block.cellsAt] at ha
    cases hML : Nat.beq M L
    · simp only [hML, cond_eq_ite, Bool.false_eq_true, ↓reduceIte, List.not_mem_nil] at ha
    · simp only [hML, Bool.cond_true, List.mem_singleton] at ha
      subst ha
      rw [Nat.eq_of_beq_eq_true hML] at hB
      rw [hfree _ hB, zero_smul]
      exact Submodule.zero_mem _
  | pair M v a' b' =>
    have hok := Block.sound_pair (hb _ hB)
    simp only [Block.cellsAt] at ha
    cases hML : Nat.beq M L
    · cases hML' : Nat.beq (M + 1) L
      · simp only [hML, hML', cond_eq_ite, Bool.false_eq_true, ↓reduceIte, List.not_mem_nil] at ha
      · simp only [hML, hML', Bool.cond_false, Bool.cond_true, List.mem_singleton] at ha
        subst ha
        rw [hlow M v a' a hB (Nat.eq_of_beq_eq_true hML'), zero_smul]
        exact Submodule.zero_mem _
    · simp only [hML, Bool.cond_true, List.mem_singleton] at ha
      subst ha
      have hML := Nat.eq_of_beq_eq_true hML
      subst hML
      obtain ⟨u, hu⟩ := hunit v a b' hB
      refine Submodule.smul_mem _ _ ⟨(↑u⁻¹ : R) • cycle R (M + 1) b'.z, ?_⟩
      rw [map_smul, boundary_cycle hok.2.2.1, ← hu, smul_smul, Units.inv_mul, one_smul]

theorem cochain_eq_zero_of_low {C : Cert} (hb : ∀ B ∈ C.blocks, Block.Sound c B) {M : ℕ}
    {v : ℤ} {a b : Cell} (hB : Block.pair M v a b ∈ C.blocks) (x : ChainSpace R c.Space (M + 1))
    (hx : boundary R c.Space M x = 0) : cochain R b.φ (M + 1) x = 0 := by
  have hok := Block.sound_pair (hb _ hB)
  have := congr($(cochain_comp_boundary (R := R) hok.2.2.2.1) x)
  simp only [LinearMap.coe_comp, Function.comp_apply, hx, map_zero, LinearMap.smul_apply,
    smul_eq_mul] at this
  exact (mul_eq_zero.mp this.symm).resolve_left (by exact_mod_cast hok.1)

theorem isEmpty_chain {C : Cert} {T : ℕ} (h : C.Sound c T) {L : ℕ} (hL : T ≤ L) :
    IsEmpty (Chain c.Space L) := by
  refine ⟨fun σ ↦ ?_⟩
  obtain ⟨t, ht, htl, -⟩ := exists_levelTuple σ
  have := h.top t (mem_levelTuples.mp htl).1
  rw [ht.length] at this
  omega

omit [IsDomain R] [CharZero R] in
theorem eq_zero_of_isEmpty {L : ℕ} [IsEmpty (Chain c.Space L)] (x : ChainSpace R c.Space L) :
    x = 0 :=
  Finsupp.ext fun σ ↦ isEmptyElim σ

/-- A cycle at level `k + 1` on which the free cells vanish is a boundary, when the
coefficients of the pairs at that level are units. -/
theorem mem_range_succ {C : Cert} {T : ℕ} (h : C.Sound c T) {k : ℕ}
    (x : ChainSpace R c.Space (k + 1)) (hx : boundary R c.Space k x = 0)
    (hfree : ∀ a, Block.free (k + 1) a ∈ C.blocks → cochain R a.φ (k + 1) x = 0)
    (hunit : ∀ v a b, Block.pair (k + 1) v a b ∈ C.blocks → IsUnit (v : R)) :
    x ∈ LinearMap.range (boundary R c.Space (k + 1)) := by
  by_cases hT : k + 1 < T
  · have hid := congr($(identity_succ (R := R) C (h.rows _ hT)) x)
    simp only [LinearMap.add_apply, LinearMap.coe_comp, Function.comp_apply, hx, map_zero,
      add_zero, LinearMap.id_coe, id_eq, list_sum_apply] at hid
    rw [← hid]
    refine Submodule.add_mem _ ⟨_, rfl⟩ (list_sum_mem fun y hy ↦ ?_)
    obtain ⟨f, hf, rfl⟩ := List.mem_map.mp hy
    obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hf
    exact cellTerm_mem_range h.blocks ha x hfree hunit fun M v a b hB hM ↦ by
      obtain rfl : M = k := by omega
      exact cochain_eq_zero_of_low h.blocks hB x hx
  · have := isEmpty_chain h (L := k + 1) (by omega)
    rw [eq_zero_of_isEmpty x]
    exact Submodule.zero_mem _

omit [IsDomain R] [CharZero R] in
/-- At level `0`, every vector is a boundary when the free cells there vanish on it and the
coefficients of the pairs there are units. -/
theorem mem_range_zero {C : Cert} {T : ℕ} (h : C.Sound c T)
    (x : ChainSpace R c.Space 0)
    (hfree : ∀ a, Block.free 0 a ∈ C.blocks → cochain R a.φ 0 x = 0)
    (hunit : ∀ v a b, Block.pair 0 v a b ∈ C.blocks → IsUnit (v : R)) :
    x ∈ LinearMap.range (boundary R c.Space 0) := by
  have hT : 0 < T := by
    by_contra hT
    have := isEmpty_chain h (L := 0) (by omega)
    exact isEmptyElim (⟨∅, by simp only [Finset.coe_empty, IsChain.empty], rfl⟩ : Chain c.Space 0)
  have hid := congr($(identity_zero (R := R) C (h.rows _ hT)) x)
  simp only [LinearMap.add_apply, LinearMap.coe_comp, Function.comp_apply, LinearMap.id_coe,
    id_eq, list_sum_apply] at hid
  rw [← hid]
  refine Submodule.add_mem _ ⟨_, rfl⟩ (list_sum_mem fun y hy ↦ ?_)
  obtain ⟨f, hf, rfl⟩ := List.mem_map.mp hy
  obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hf
  exact cellTerm_mem_range h.blocks ha x hfree hunit fun M _ _ _ _ hM ↦ by omega

/-- **Exactness at level `k + 1`**: no free cells there, and unit coefficients. -/
theorem exact_succ {C : Cert} {T : ℕ} (h : C.Sound c T) {k : ℕ}
    (hfree : ∀ a, Block.free (k + 1) a ∉ C.blocks)
    (hunit : ∀ v a b, Block.pair (k + 1) v a b ∈ C.blocks → IsUnit (v : R)) :
    LinearMap.ker (boundary R c.Space k) ≤ LinearMap.range (boundary R c.Space (k + 1)) :=
  fun x hx ↦ mem_range_succ h x hx (fun a ha ↦ absurd ha (hfree a)) hunit

omit [IsDomain R] [CharZero R] in
/-- **Exactness at level `0`**. -/
theorem surjective_zero {C : Cert} {T : ℕ} (h : C.Sound c T)
    (hfree : ∀ a, Block.free 0 a ∉ C.blocks)
    (hunit : ∀ v a b, Block.pair 0 v a b ∈ C.blocks → IsUnit (v : R)) :
    Function.Surjective (boundary R c.Space 0) := fun x ↦
  mem_range_zero h x (fun a ha ↦ absurd ha (hfree a)) hunit

/-- Whether a block is free. -/
def Block.isFree : Block → Bool
  | .free _ _ => true
  | .pair .. => false

/-- **Acyclicity**: no free cells and unit coefficients. -/
theorem orderComplexAcyclic {C : Cert} {T : ℕ} (h : C.Sound c T)
    (hfree : ∀ L a, Block.free L a ∉ C.blocks)
    (hunit : ∀ L v a b, Block.pair L v a b ∈ C.blocks → IsUnit (v : R)) :
    OrderComplexAcyclic R c.Space where
  surjective_boundary_zero := surjective_zero h (hfree 0) (hunit 0)
  ker_le_range k := exact_succ h (hfree (k + 1)) (hunit (k + 1))

/-- **Torsion-freeness at level `k + 1`**: with unit coefficients there, a cycle a nonzero
multiple of which is a boundary is a boundary. -/
theorem mem_range_of_smul_mem_range {C : Cert} {T : ℕ} (h : C.Sound c T) {k : ℕ}
    (hunit : ∀ v a b, Block.pair (k + 1) v a b ∈ C.blocks → IsUnit (v : R))
    (x : ChainSpace R c.Space (k + 1)) (hx : boundary R c.Space k x = 0) {n : ℤ} (hn : n ≠ 0)
    (hnx : n • x ∈ LinearMap.range (boundary R c.Space (k + 1))) :
    x ∈ LinearMap.range (boundary R c.Space (k + 1)) := by
  refine mem_range_succ h x hx (fun a ha ↦ ?_) hunit
  have hb := h.blocks
  obtain ⟨y, hy⟩ := hnx
  have := cochain_boundary_zero (R := R) (Block.sound_free (hb _ ha)).2.1 y
  rw [hy, map_zsmul, zsmul_eq_mul] at this
  exact (mul_eq_zero.mp this).resolve_left (by exact_mod_cast hn)

end Domain

/-! ### Cycles that are not boundaries -/

/-- **A free cell at level `k + 1` gives a cycle that is not a boundary.** -/
theorem not_exact_of_free [Nontrivial R] {C : Cert} {T : ℕ} (h : C.Sound c T) {k : ℕ}
    {a : Cell} (ha : Block.free (k + 1) a ∈ C.blocks) :
    boundary R c.Space k (cycle R (k + 1) a.z) = 0 ∧
      cycle R (k + 1) a.z ∉ LinearMap.range (boundary R c.Space (k + 1)) := by
  have hb := h.blocks
  obtain ⟨hz, hφ, h1⟩ := Block.sound_free (hb _ ha)
  refine ⟨by simpa using boundary_cycle (R := R) hz, fun ⟨y, hy⟩ ↦ ?_⟩
  have := cochain_boundary_zero (R := R) hφ y
  rw [hy, cochain_cycle_eq_one (validSum_of_chainSound hz) h1] at this
  exact one_ne_zero this

/-- **A free cell at level `0` shows that `∂₀` is not surjective.** -/
theorem not_surjective_of_free [Nontrivial R] {C : Cert} {T : ℕ} (h : C.Sound c T)
    {a : Cell} (ha : Block.free 0 a ∈ C.blocks) :
    ¬Function.Surjective (boundary R c.Space 0) := fun hs ↦ by
  have hb := h.blocks
  obtain ⟨hz, hφ, h1⟩ := Block.sound_free (hb _ ha)
  obtain ⟨y, hy⟩ := hs (cycle R 0 a.z)
  have := cochain_boundary_zero (R := R) hφ y
  rw [hy, cochain_cycle_eq_one (validSum_of_chainSound hz) h1] at this
  exact one_ne_zero this

/-- **A pair `∂ b = v a` at level `k + 1`** gives a cycle `z_a` with `v z_a` a boundary; `z_a`
itself is a boundary only if `v` is a unit of `R`. -/
theorem not_mem_range_of_pair {C : Cert} {T : ℕ} (h : C.Sound c T) {k : ℕ} {v : ℤ}
    {a b : Cell} (hB : Block.pair (k + 1) v a b ∈ C.blocks) :
    boundary R c.Space k (cycle R (k + 1) a.z) = 0 ∧
      boundary R c.Space (k + 1) (cycle R (k + 2) b.z) = (v : R) • cycle R (k + 1) a.z ∧
      (cycle R (k + 1) a.z ∈ LinearMap.range (boundary R c.Space (k + 1)) →
        IsUnit (v : R)) := by
  have hb := h.blocks
  obtain ⟨-, hza, hzb, hφa, -, h1⟩ := Block.sound_pair (hb _ hB)
  refine ⟨by simpa using boundary_cycle (R := R) hza, boundary_cycle hzb, fun ⟨y, hy⟩ ↦ ?_⟩
  have := congr($(cochain_comp_boundary (R := R) hφa) y)
  simp only [LinearMap.coe_comp, Function.comp_apply, hy,
    cochain_cycle_eq_one (validSum_of_chainSound hza) h1,
    LinearMap.smul_apply, smul_eq_mul] at this
  exact (Units.mkOfMulEqOne _ _ this.symm).isUnit

/-! ### The properties of the space -/

/-- **Integral acyclicity from a certificate**: no free cells, and every coefficient `±1`. -/
theorem acyclicSpace_of_cert {C : Cert} {T : ℕ} (h : C.Sound c T)
    (hfree : ∀ L a, Block.free L a ∉ C.blocks)
    (hunit : ∀ L v a b, Block.pair L v a b ∈ C.blocks → v = 1 ∨ v = -1) :
    AcyclicSpace c.Space := by
  have := (acyclicOver_iff_orderComplexAcyclic ℤ (P := c.Space)).mpr
    (orderComplexAcyclic h hfree fun L v a b hB ↦ by
      rcases hunit L v a b hB with rfl | rfl <;> simp)
  exact ⟨this.1, this.2⟩

/-- **Rational acyclicity from a certificate**: no free cells. -/
theorem rationallyAcyclicSpace_of_cert {C : Cert} {T : ℕ} (h : C.Sound c T)
    (hfree : ∀ L a, Block.free L a ∉ C.blocks) : RationallyAcyclicSpace c.Space := by
  have := (acyclicOver_iff_orderComplexAcyclic ℚ (P := c.Space)).mpr
    (orderComplexAcyclic h hfree fun L v a b hB ↦ by
      have hb := h.blocks
      exact isUnit_iff_ne_zero.mpr (by exact_mod_cast (Block.sound_pair (hb _ hB)).1))
  exact ⟨this.1, this.2⟩

/-- A free cell at some level shows that the space is not rationally acyclic (so not acyclic
either). -/
theorem not_rationallyAcyclicSpace_of_free {C : Cert} {T : ℕ} (h : C.Sound c T)
    {L : ℕ} {a : Cell} (ha : Block.free L a ∈ C.blocks) :
    ¬RationallyAcyclicSpace c.Space := fun hra ↦ by
  have hac := (acyclicOver_iff_orderComplexAcyclic ℚ (P := c.Space)).mp
    ⟨hra.pathConnected, hra.vanish⟩
  cases L with
  | zero => exact not_surjective_of_free h ha hac.surjective_boundary_zero
  | succ k =>
    obtain ⟨hz, hnot⟩ := not_exact_of_free (R := ℚ) h ha
    exact hnot (hac.ker_le_range k hz)

/-- A pair `∂ b = v a` with `v ≠ ±1` shows that the space is not acyclic. -/
theorem not_acyclicSpace_of_pair {C : Cert} {T : ℕ} (h : C.Sound c T) {L : ℕ} {v : ℤ}
    {a b : Cell} (hB : Block.pair L v a b ∈ C.blocks) (hv : ¬(v = 1 ∨ v = -1)) :
    ¬AcyclicSpace c.Space := fun hac ↦ by
  have hac := (acyclicOver_iff_orderComplexAcyclic ℤ (P := c.Space)).mp
    ⟨hac.pathConnected, hac.vanish⟩
  have hu : ¬IsUnit (v : ℤ) := by simpa only [Int.isUnit_iff, Int.reduceNeg, not_or] using hv
  cases L with
  | zero =>
    have hb := h.blocks
    obtain ⟨-, -, -, hφa, -, h1⟩ := Block.sound_pair (hb _ hB)
    obtain ⟨y, hy⟩ := hac.surjective_boundary_zero (cycle ℤ 0 a.z)
    have := congr($(cochain_comp_boundary (R := ℤ) hφa) y)
    simp only [LinearMap.coe_comp, Function.comp_apply, hy,
      cochain_cycle_eq_one (validSum_of_chainSound (Block.sound_pair (hb _ hB)).2.1) h1,
      LinearMap.smul_apply,
      smul_eq_mul, Int.cast_id] at this
    exact hu ((Units.mkOfMulEqOne _ _ this.symm).isUnit)
  | succ k =>
    obtain ⟨hz, -, hunit⟩ := not_mem_range_of_pair (R := ℤ) h hB
    exact hu (hunit (hac.ker_le_range k hz))

/-- **Trivial first homology from a certificate**: no free cells at level `2`, and the
coefficients of the pairs at level `2` are `±1`. -/
theorem subsingleton_singularHomology_one_of_cert {C : Cert} {T : ℕ} (h : C.Sound c T)
    (hfree : ∀ a, Block.free 2 a ∉ C.blocks)
    (hunit : ∀ v a b, Block.pair 2 v a b ∈ C.blocks → v = 1 ∨ v = -1) :
    Subsingleton (SingularHomology ℤ c.Space 1) :=
  (subsingleton_singularHomology_succ_iff ℤ (P := c.Space) 0).mpr
    (exact_succ h hfree fun v a b hB ↦ by rcases hunit v a b hB with rfl | rfl <;> simp)

/-- A free cell or a pair with coefficient other than `±1` at level `2` shows that the first
homology is not trivial. -/
theorem not_subsingleton_singularHomology_one {C : Cert} {T : ℕ} (h : C.Sound c T)
    (hbad : (∃ a, Block.free 2 a ∈ C.blocks) ∨
      ∃ v a b, Block.pair 2 v a b ∈ C.blocks ∧ ¬(v = 1 ∨ v = -1)) :
    ¬Subsingleton (SingularHomology ℤ c.Space 1) := fun hs ↦ by
  have hex := (subsingleton_singularHomology_succ_iff ℤ (P := c.Space) 0).mp hs
  rcases hbad with ⟨a, ha⟩ | ⟨v, a, b, hB, hv⟩
  · obtain ⟨hz, hnot⟩ := not_exact_of_free (R := ℤ) h ha
    exact hnot (hex hz)
  · obtain ⟨hz, -, hunit⟩ := not_mem_range_of_pair (R := ℤ) h hB
    exact (by simpa [Int.isUnit_iff] using hv : ¬IsUnit (v : ℤ)) (hunit (hex hz))

assert_standard_axioms acyclicSpace_of_cert
assert_standard_axioms rationallyAcyclicSpace_of_cert
assert_standard_axioms not_acyclicSpace_of_pair
assert_standard_axioms not_rationallyAcyclicSpace_of_free
assert_standard_axioms subsingleton_singularHomology_one_of_cert
assert_standard_axioms not_subsingleton_singularHomology_one
assert_standard_axioms mem_range_of_smul_mem_range

/-! ### Checkable conditions on the blocks -/

/-- Whether the coefficient of a pair is `±1` (free blocks pass). -/
def Block.unitZ : Block → Bool
  | .free .. => true
  | .pair _ v _ _ => isz (v - 1) || isz (v + 1)

/-- Whether a block is free or a pair with coefficient other than `±1`, at level `L`. -/
def Block.badAt (L : ℕ) : Block → Bool
  | .free M _ => Nat.beq M L
  | .pair M v a b => Nat.beq M L && !Block.unitZ (.pair M v a b)

theorem no_free {C : Cert} (h : lall (fun B ↦ !Block.isFree B) C.blocks = true) :
    ∀ L a, Block.free L a ∉ C.blocks := fun L a ha ↦ by
  simp only [lall_eq, List.all_eq_true] at h
  simpa only [Block.isFree, Bool.not_true, Bool.false_eq_true] using h _ ha

theorem units {C : Cert} (h : lall Block.unitZ C.blocks = true) :
    ∀ L v a b, Block.pair L v a b ∈ C.blocks → v = 1 ∨ v = -1 := fun L v a b hB ↦ by
  simp only [lall_eq, List.all_eq_true] at h
  have := h _ hB
  simp only [Block.unitZ, Bool.or_eq_true, isz_iff, sub_eq_zero] at this
  exact this.imp id fun h ↦ by omega

theorem exists_free {C : Cert} (h : C.blocks.any Block.isFree = true) :
    ∃ L a, Block.free L a ∈ C.blocks := by
  obtain ⟨B, hB, hf⟩ := List.any_eq_true.mp h
  cases B with
  | free L a => exact ⟨L, a, hB⟩
  | pair => simp only [Block.isFree, Bool.false_eq_true] at hf

theorem exists_bad {C : Cert} {L : ℕ} (h : C.blocks.any (Block.badAt L) = true) :
    (∃ a, Block.free L a ∈ C.blocks) ∨
      ∃ v a b, Block.pair L v a b ∈ C.blocks ∧ ¬(v = 1 ∨ v = -1) := by
  obtain ⟨B, hB, hf⟩ := List.any_eq_true.mp h
  cases B with
  | free M a =>
    rw [Block.badAt] at hf
    exact Or.inl ⟨a, Nat.eq_of_beq_eq_true hf ▸ hB⟩
  | pair M v a b =>
    simp only [Block.badAt, Block.unitZ, Bool.and_eq_true, Bool.not_eq_true',
      Bool.or_eq_false_iff] at hf
    refine Or.inr ⟨v, a, b, Nat.eq_of_beq_eq_true hf.1 ▸ hB, fun hv ↦ ?_⟩
    have h1 := hf.2.1
    have h2 := hf.2.2
    rcases hv with rfl | rfl
    · exact absurd h1 (by decide)
    · exact absurd h2 (by decide)

end TopologyByExample.FinitePoset.HomologyCert

end

end _Consolidated_002

-- Source: TopologyByExample.Wip.FiniteT0FullHomologyCertTorsion
section _Consolidated_003

/-!
# Torsion-free homology from certificates

`torsionFreeHomologySpace_of_chain`: if, at every level `m + 2`, a cycle a nonzero multiple of
which is a boundary is a boundary, then the integral singular homology of a poset code is
torsion-free in every degree (degree `0` always is). `torsionFreeHomologySpace_of_cert` reads the
hypothesis off a certificate whose pairs all have coefficient `±1`;
`not_torsionFreeHomologySpace_of_cert` gives the converse failure from a pair at a level `k + 2`
whose coefficient is not `±1`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HomologyCert

open CategoryTheory Code OrderHomologyR

variable {c : Code}

/-- The integral homology of a poset code in degree `m + 1` as cycles modulo boundaries. -/
noncomputable def homologyEquiv (m : ℕ) :
    SingularHomology ℤ c.Space (m + 1) ≃ₗ[ℤ]
      ((orderChainComplex ℤ c.Space).sc' (m + 2) (m + 1) m).moduleCatLeftHomologyData.H := by
  let K := orderChainComplex ℤ c.Space
  exact ((homologyIsoSingularHomology ℤ c.Space (m + 1)).symm ≪≫
    ShortComplex.homologyMapIso (K.isoSc' (m + 2) (m + 1) m (by simp) (by simp)) ≪≫
    (K.sc' (m + 2) (m + 1) m).moduleCatHomologyIso).toLinearEquiv

theorem sc'_g_hom (m : ℕ) :
    ((orderChainComplex ℤ c.Space).sc' (m + 2) (m + 1) m).g.hom = boundary ℤ c.Space (m + 1) := by
  change ((orderChainComplex ℤ c.Space).d (m + 1) m).hom = _
  rw [orderChainComplex_d]
  rfl

theorem toCycles_val (m : ℕ) (a : ChainSpace ℤ c.Space (m + 3)) :
    (((orderChainComplex ℤ c.Space).sc' (m + 2) (m + 1) m).moduleCatToCycles a).val =
      boundary ℤ c.Space (m + 2) a := by
  change ((orderChainComplex ℤ c.Space).d (m + 2) (m + 1)).hom a = _
  rw [orderChainComplex_d]
  rfl

theorem mem_ker_sc' {m : ℕ} {x : ChainSpace ℤ c.Space (m + 2)}
    (hx : boundary ℤ c.Space (m + 1) x = 0) :
    x ∈ LinearMap.ker ((orderChainComplex ℤ c.Space).sc' (m + 2) (m + 1) m).g.hom := by
  rw [LinearMap.mem_ker, sc'_g_hom]
  exact hx

/-- **Torsion-free homology from chains.** -/
theorem torsionFreeHomologySpace_of_chain
    (htf : ∀ m (x : ChainSpace ℤ c.Space (m + 2)), boundary ℤ _ (m + 1) x = 0 →
      ∀ k : ℕ, k ≠ 0 → (k : ℤ) • x ∈ LinearMap.range (boundary ℤ _ (m + 2)) →
        x ∈ LinearMap.range (boundary ℤ _ (m + 2))) :
    TorsionFreeHomologySpace c.Space := by
  refine ⟨fun n x k hk hkx ↦ ?_⟩
  cases n with
  | zero => exact CWComplexes.singularHomology_zero_torsionFree x k hk hkx
  | succ m =>
    let e := homologyEquiv (c := c) m
    apply e.injective
    rw [map_zero]
    have hkx' : k • e x = 0 := by rw [← map_nsmul, hkx, map_zero]
    generalize e x = y at hkx' ⊢
    obtain ⟨w, rfl⟩ := Submodule.Quotient.mk_surjective _ y
    rw [← Submodule.mkQ_apply, ← map_nsmul, Submodule.mkQ_apply,
      Submodule.Quotient.mk_eq_zero] at hkx'
    rw [Submodule.Quotient.mk_eq_zero]
    obtain ⟨a, ha⟩ := hkx'
    have hw : boundary ℤ c.Space (m + 1) w.val = 0 := by
      rw [← sc'_g_hom]
      exact w.property
    have ha' : boundary ℤ c.Space (m + 2) a = (k : ℤ) • w.val := by
      have := congrArg Subtype.val ha
      rw [toCycles_val, AddSubmonoidClass.coe_nsmul] at this
      rw [natCast_zsmul]
      exact this
    obtain ⟨b, hb⟩ := htf m w.val hw k hk ⟨a, ha'⟩
    exact ⟨b, Subtype.ext ((toCycles_val m b).trans hb)⟩

/-- **Torsion-free homology from a certificate**: every pair has coefficient `±1`. -/
theorem torsionFreeHomologySpace_of_cert {C : Cert} {T : ℕ} (h : C.Sound c T)
    (hunit : ∀ L v a b, Block.pair L v a b ∈ C.blocks → v = 1 ∨ v = -1) :
    TorsionFreeHomologySpace c.Space :=
  torsionFreeHomologySpace_of_chain fun m x hx k hk hkx ↦
    mem_range_of_smul_mem_range h (fun v a b hB ↦ by
      rcases hunit _ v a b hB with rfl | rfl <;> simp) x hx (by exact_mod_cast hk) hkx

/-- **Torsion from a certificate**: a pair `∂ b = v a` at a level `k + 2` with `v ≠ ±1`, `v ≠ 0`,
gives a nonzero torsion class in `H_{k+1}`. -/
theorem not_torsionFreeHomologySpace_of_cert {C : Cert} {T : ℕ} (h : C.Sound c T)
    {k : ℕ} {v : ℤ} {a b : Cell} (hB : Block.pair (k + 2) v a b ∈ C.blocks)
    (hv : ¬(v = 1 ∨ v = -1)) : ¬TorsionFreeHomologySpace c.Space := fun htf ↦ by
  obtain ⟨hz, hzb, hunit⟩ := not_mem_range_of_pair (R := ℤ) h hB
  have hzb' : boundary ℤ c.Space (k + 2) (cycle ℤ (k + 3) b.z) = v • cycle ℤ (k + 2) a.z := by
    simpa only [Int.cast_eq] using hzb
  let K := orderChainComplex ℤ c.Space
  let w : LinearMap.ker (K.sc' (k + 2) (k + 1) k).g.hom := ⟨cycle ℤ (k + 2) a.z, mem_ker_sc' hz⟩
  let x := (homologyEquiv (c := c) k).symm (Submodule.Quotient.mk w)
  have hx0 : x ≠ 0 := by
    intro hx
    have : Submodule.Quotient.mk
        (p := LinearMap.range (K.sc' (k + 2) (k + 1) k).moduleCatToCycles) w = 0 := by
      simpa [x] using congrArg (homologyEquiv (c := c) k) hx
    rw [Submodule.Quotient.mk_eq_zero] at this
    obtain ⟨y, hy⟩ := this
    have := hunit ⟨y, (toCycles_val k y).symm.trans (congrArg Subtype.val hy)⟩
    exact hv (by simpa only [Int.reduceNeg, Int.cast_eq, Int.isUnit_iff] using this)
  have hv0 : v ≠ 0 := (Block.sound_pair (h.blocks _ hB)).1
  refine hx0 (htf.out (k + 1) x v.natAbs (Int.natAbs_ne_zero.mpr hv0) ?_)
  have hmk : v.natAbs • w ∈ LinearMap.range (K.sc' (k + 2) (k + 1) k).moduleCatToCycles := by
    rcases Int.natAbs_eq v with hv' | hv'
    · refine ⟨cycle ℤ (k + 3) b.z, Subtype.ext ?_⟩
      rw [toCycles_val, AddSubmonoidClass.coe_nsmul, hzb', ← natCast_zsmul]
      congr 1
    · refine ⟨-cycle ℤ (k + 3) b.z, Subtype.ext ?_⟩
      rw [toCycles_val, AddSubmonoidClass.coe_nsmul, map_neg, hzb', ← natCast_zsmul, ← neg_smul]
      congr 1
      omega
  change v.natAbs • (homologyEquiv (c := c) k).symm (Submodule.Quotient.mk w) = 0
  rw [← map_nsmul, ← Submodule.mkQ_apply, ← map_nsmul, Submodule.mkQ_apply,
    (Submodule.Quotient.mk_eq_zero _).mpr hmk, map_zero]

assert_standard_axioms torsionFreeHomologySpace_of_cert
assert_standard_axioms not_torsionFreeHomologySpace_of_cert

end TopologyByExample.FinitePoset.HomologyCert

end

end _Consolidated_003

-- Source: TopologyByExample.Wip.FiniteT0FullHomologyCertExamples
section _Consolidated_004

/-!
# Worked examples of homology certificates

* The four-point circle (`pseudocircleCode`) is neither acyclic nor rationally acyclic: a free
  cell at level `2` gives a cycle that is not a boundary, so `H₁` is nontrivial. Its first
  homology is torsion-free (`circle_torsionFreeHomology`): every pair has coefficient `±1`.
* The face poset of the six-vertex projective plane is rationally acyclic but not acyclic: its
  reduced complex has no free cells, and one pair `∂ b = ±2 a` at level `2`. So `H₁` contains a
  cycle that is not a boundary while twice it is, and its homology is not torsion-free.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HomologyCert.Examples

open Code OrderHomologyR

/-! ### The four-point circle -/

theorem circle_code : Circle.code = pseudocircleCode := rfl

theorem circle_ok : Circle.cert.ok Circle.code Circle.top = true := by decide +kernel

theorem circle_sound : Circle.cert.Sound Circle.code Circle.top := Cert.sound_of_ok circle_ok

theorem circle_not_rationallyAcyclic : ¬RationallyAcyclicSpace Circle.code.Space := by
  obtain ⟨L, a, ha⟩ := exists_free (C := Circle.cert) (by decide +kernel)
  exact not_rationallyAcyclicSpace_of_free circle_sound ha

theorem circle_not_subsingleton_H₁ : ¬Subsingleton (SingularHomology ℤ Circle.code.Space 1) :=
  not_subsingleton_singularHomology_one circle_sound
    (exists_bad (C := Circle.cert) (L := 2) (by decide +kernel))

theorem circle_not_acyclic : ¬AcyclicSpace Circle.code.Space := fun h ↦
  circle_not_subsingleton_H₁ (h.vanish 1 le_rfl)

/-- The first homology of the circle is torsion-free, at the level of chains. -/
theorem circle_torsionFree_one (x : ChainSpace ℤ Circle.code.Space 2)
    (hx : boundary ℤ _ 1 x = 0) {n : ℤ} (hn : n ≠ 0)
    (hnx : n • x ∈ LinearMap.range (boundary ℤ _ 2)) :
    x ∈ LinearMap.range (boundary ℤ _ 2) :=
  mem_range_of_smul_mem_range circle_sound (fun v a b hB ↦ by
    rcases units (C := Circle.cert) (by decide +kernel) 2 v a b hB with rfl | rfl <;> simp)
    x hx hn hnx

theorem circle_torsionFreeHomology : TorsionFreeHomologySpace Circle.code.Space :=
  torsionFreeHomologySpace_of_cert circle_sound (units (by decide +kernel))

/-! ### The projective plane -/

theorem projectivePlane_ok :
    ProjectivePlane.cert.ok ProjectivePlane.code ProjectivePlane.top = true := by
  decide +kernel

theorem projectivePlane_sound :
    ProjectivePlane.cert.Sound ProjectivePlane.code ProjectivePlane.top :=
  Cert.sound_of_ok projectivePlane_ok

theorem projectivePlane_rationallyAcyclic :
    RationallyAcyclicSpace ProjectivePlane.code.Space :=
  rationallyAcyclicSpace_of_cert projectivePlane_sound (no_free (by decide +kernel))

theorem projectivePlane_not_subsingleton_H₁ :
    ¬Subsingleton (SingularHomology ℤ ProjectivePlane.code.Space 1) :=
  not_subsingleton_singularHomology_one projectivePlane_sound
    (exists_bad (C := ProjectivePlane.cert) (L := 2) (by decide +kernel))

theorem projectivePlane_not_acyclic : ¬AcyclicSpace ProjectivePlane.code.Space := fun h ↦
  projectivePlane_not_subsingleton_H₁ (h.vanish 1 le_rfl)

/-- Whether a block is a pair at level `L` with coefficient `±k`. -/
def pairWith (L : ℕ) (k : ℤ) : Block → Bool
  | .free .. => false
  | .pair M v _ _ => Nat.beq M L && (isz (v - k) || isz (v + k))

/-- **Two-torsion in the first homology of the projective plane**: a cycle that is not a
boundary, twice which is a boundary. -/
theorem projectivePlane_two_torsion :
    ∃ z : ChainSpace ℤ ProjectivePlane.code.Space 2, boundary ℤ _ 1 z = 0 ∧
      z ∉ LinearMap.range (boundary ℤ _ 2) ∧ (2 : ℤ) • z ∈ LinearMap.range (boundary ℤ _ 2) := by
  obtain ⟨B, hB, hf⟩ := List.any_eq_true.mp
    (show ProjectivePlane.cert.blocks.any (pairWith 2 2) = true by decide +kernel)
  cases B with
  | free => simp only [pairWith, Bool.false_eq_true] at hf
  | pair M v a b =>
    simp only [pairWith, Bool.and_eq_true, Bool.or_eq_true, isz_iff, sub_eq_zero] at hf
    obtain ⟨hM, hv⟩ := hf
    obtain rfl := Nat.eq_of_beq_eq_true hM
    obtain ⟨hz, hzb, hunit⟩ := not_mem_range_of_pair (R := ℤ) projectivePlane_sound hB
    refine ⟨cycle ℤ 2 a.z, hz, fun hm ↦ ?_, ?_⟩
    · have := hunit hm
      rcases hv with rfl | h <;> simp_all [Int.isUnit_iff]
      omega
    · rcases hv with rfl | h
      · exact ⟨_, hzb⟩
      · obtain rfl : v = -2 := by omega
        refine ⟨-cycle ℤ 3 b.z, ?_⟩
        rw [map_neg, hzb]
        simp only [Nat.reduceAdd, Int.reduceNeg, Int.cast_neg, Int.cast_ofNat, neg_smul, neg_neg]

theorem projectivePlane_not_torsionFreeHomology :
    ¬TorsionFreeHomologySpace ProjectivePlane.code.Space := by
  obtain ⟨B, hB, hf⟩ := List.any_eq_true.mp
    (show ProjectivePlane.cert.blocks.any (pairWith 2 2) = true by decide +kernel)
  cases B with
  | free => simp only [pairWith, Bool.false_eq_true] at hf
  | pair M v a b =>
    simp only [pairWith, Bool.and_eq_true, Bool.or_eq_true, isz_iff, sub_eq_zero] at hf
    obtain rfl := Nat.eq_of_beq_eq_true hf.1
    exact not_torsionFreeHomologySpace_of_cert (k := 0) projectivePlane_sound hB (by omega)

assert_standard_axioms circle_torsionFreeHomology
assert_standard_axioms projectivePlane_not_torsionFreeHomology
assert_standard_axioms circle_not_rationallyAcyclic
assert_standard_axioms circle_not_acyclic
assert_standard_axioms circle_torsionFree_one
assert_standard_axioms projectivePlane_rationallyAcyclic
assert_standard_axioms projectivePlane_not_acyclic
assert_standard_axioms projectivePlane_two_torsion

end TopologyByExample.FinitePoset.HomologyCert.Examples

end

end _Consolidated_004

-- Source: TopologyByExample.Wip.FiniteT0FullHomologyCertValues
section _Consolidated_005

/-!
# The homology values of a certificate

A sound homology certificate (`Cert.Sound`) determines the four homology coordinates of the
space of its code, by a computation on its blocks alone (`HomologyValues.ofCert`):

* acyclic: no free cell, and every pair `∂ b = v a` has `v = ±1`;
* rationally acyclic: no free cell;
* torsion-free homology: every pair has `v = ±1`;
* trivial first homology: no free cell and no pair with `v ≠ ±1` at level `2` (chains with two
  points, that is, edges).

`HomologyValues.agrees_ofCert` proves that these are the values of the space, given the check
`lowOK` that no pair with `v ≠ ±1` sits at level `0` or `1` (such a pair would be torsion in
`H̃₋₁` or `H̃₀`, which the space does not have, but the converse direction of the torsion-free
coordinate is only proved for pairs at levels `2` and above).

`HomotopyValues.ofParts` puts the four values of the fundamental group (`Pi1Cert.Pi1Values`),
asphericity and these four values together into the nine values of
`TopologyByExample.Wip.FiniteT0FullCode`, and `ComponentHomotopyData.ofCert` and
`ComponentHomotopyData.ofFast` build the data of a component from a sound certificate or from a
fast certificate that passes its checks.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open HomologyCert Pi1Cert

/-- The four homology coordinates. -/
structure HomologyValues where
  /-- Acyclic. -/
  acyclic : Bool
  /-- Rationally acyclic. -/
  rationallyAcyclic : Bool
  /-- Torsion-free integral homology. -/
  torsionFreeHomology : Bool
  /-- Trivial first integral homology. -/
  trivialFirstHomology : Bool
  deriving DecidableEq

/-- The values agree with the four homology coordinates of `Y`. -/
structure HomologyValues.Agrees (v : HomologyValues) (Y : Type*) [TopologicalSpace Y] :
    Prop where
  acyclic : AcyclicSpace Y ↔ v.acyclic = true
  rationallyAcyclic : RationallyAcyclicSpace Y ↔ v.rationallyAcyclic = true
  torsionFreeHomology : TorsionFreeHomologySpace Y ↔ v.torsionFreeHomology = true
  trivialFirstHomology : TrivialFirstHomologySpace Y ↔ v.trivialFirstHomology = true

namespace HomologyCert

/-- Whether a block is not a pair with coefficient other than `±1` at level `0` or `1`. -/
def Block.lowOK : Block → Bool
  | .free .. => true
  | .pair L v a b => Nat.blt 1 L || Block.unitZ (.pair L v a b)

theorem isz_eq_false {x : ℤ} (h : x ≠ 0) : isz x = false := by
  cases h' : isz x
  · rfl
  · exact absurd ((isz_iff x).mp h') h

theorem exists_free_of {C : Cert} (h : lall (fun B ↦ !B.isFree) C.blocks = false) :
    ∃ L a, Block.free L a ∈ C.blocks := by
  simp only [lall_eq, List.all_eq_false] at h
  obtain ⟨B, hB, hf⟩ := h
  exact exists_free (List.any_eq_true.mpr ⟨B, hB, by simpa using hf⟩)

theorem exists_nonunit_of {C : Cert} (h : lall Block.unitZ C.blocks = false) :
    ∃ L v a b, Block.pair L v a b ∈ C.blocks ∧ ¬(v = 1 ∨ v = -1) := by
  simp only [lall_eq, List.all_eq_false] at h
  obtain ⟨B, hB, hu⟩ := h
  cases B with
  | free => simp only [Block.unitZ, not_true_eq_false] at hu
  | pair L v a b =>
    refine ⟨L, v, a, b, hB, fun hv ↦ ?_⟩
    rcases hv with rfl | rfl <;> simp [Block.unitZ] at hu

end HomologyCert

/-- **The homology values of a certificate**, read off its blocks. -/
def HomologyValues.ofCert (C : Cert) : HomologyValues where
  acyclic := lall (fun B ↦ !B.isFree) C.blocks && lall Block.unitZ C.blocks
  rationallyAcyclic := lall (fun B ↦ !B.isFree) C.blocks
  torsionFreeHomology := lall Block.unitZ C.blocks
  trivialFirstHomology := !C.blocks.any (Block.badAt 2)

/-- **The homology values of a sound certificate are those of the space.** -/
theorem HomologyValues.agrees_ofCert {c : Code} {C : Cert} {T : ℕ} (h : C.Sound c T)
    (hlow : lall Block.lowOK C.blocks = true) : (ofCert C).Agrees c.Space where
  acyclic := by
    constructor
    · intro hac
      simp only [ofCert, Bool.and_eq_true]
      refine ⟨?_, ?_⟩
      · by_contra hf
        obtain ⟨L, a, ha⟩ := exists_free_of (by simpa using hf)
        exact not_rationallyAcyclicSpace_of_free h ha
          (CWComplexes.acyclic_rationallyAcyclic (h := hac))
      · by_contra hu
        obtain ⟨L, v, a, b, hB, hv⟩ := exists_nonunit_of (by simpa using hu)
        exact not_acyclicSpace_of_pair h hB hv hac
    · intro hv
      simp only [ofCert, Bool.and_eq_true] at hv
      exact acyclicSpace_of_cert h (no_free hv.1) (units hv.2)
  rationallyAcyclic := by
    constructor
    · intro hra
      by_contra hf
      obtain ⟨L, a, ha⟩ := exists_free_of (by simpa [ofCert] using hf)
      exact not_rationallyAcyclicSpace_of_free h ha hra
    · intro hv
      exact rationallyAcyclicSpace_of_cert h (no_free hv)
  torsionFreeHomology := by
    constructor
    · intro htf
      by_contra hu
      obtain ⟨L, v, a, b, hB, hv⟩ := exists_nonunit_of (by simpa [ofCert] using hu)
      rcases Nat.lt_or_ge L 2 with hL | hL
      · simp only [lall_eq, List.all_eq_true] at hlow
        have := hlow _ hB
        simp only [Block.lowOK, Block.unitZ, Bool.or_eq_true, Nat.blt_eq, isz_iff,
          sub_eq_zero] at this
        omega
      · obtain ⟨k, rfl⟩ : ∃ k, L = k + 2 := ⟨L - 2, by omega⟩
        exact not_torsionFreeHomologySpace_of_cert h hB hv htf
    · intro hv
      exact torsionFreeHomologySpace_of_cert h (units hv)
  trivialFirstHomology := by
    constructor
    · intro ht
      by_contra hb
      exact not_subsingleton_singularHomology_one h (exists_bad (by simpa [ofCert] using hb))
        ht.out
    · intro hv
      simp only [ofCert, Bool.not_eq_true', List.any_eq_false] at hv
      refine ⟨subsingleton_singularHomology_one_of_cert h (fun a ha ↦ ?_)
        fun v a b hB ↦ ?_⟩
      · exact hv _ ha (by simp only [Block.badAt, Nat.beq_refl])
      · by_contra hu
        refine hv _ hB ?_
        simp only [Block.badAt, Block.unitZ, Nat.beq_refl, Bool.true_and, Bool.not_eq_true',
          Bool.or_eq_false_iff]
        exact ⟨isz_eq_false (by omega), isz_eq_false (by omega)⟩

/-- The nine homotopy values from the values of the fundamental group, asphericity and the
homology values. -/
def HomotopyValues.ofParts (p : Pi1Values) (aspherical : Bool) (h : HomologyValues) :
    HomotopyValues where
  simplyConnected := p.simplyConnected
  aspherical := aspherical
  abelianFundamentalGroup := p.abelianFundamentalGroup
  finiteFundamentalGroup := p.finiteFundamentalGroup
  torsionFreeFundamentalGroup := p.torsionFreeFundamentalGroup
  acyclic := h.acyclic
  rationallyAcyclic := h.rationallyAcyclic
  torsionFreeHomology := h.torsionFreeHomology
  trivialFirstHomology := h.trivialFirstHomology

theorem HomotopyValues.agrees_ofParts {Y : Type*} [TopologicalSpace Y] {p : Pi1Values}
    {aspherical : Bool} {h : HomologyValues} (hp : p.Agrees Y)
    (ha : AsphericalSpace Y ↔ aspherical = true) (hh : h.Agrees Y) :
    (ofParts p aspherical h).Agrees Y :=
  ⟨hp.simplyConnected, ha, hp.abelianFundamentalGroup, hp.finiteFundamentalGroup,
    hp.torsionFreeFundamentalGroup, hh.acyclic, hh.rationallyAcyclic, hh.torsionFreeHomology,
    hh.trivialFirstHomology⟩

/-- The homotopy data of a component from the values of its fundamental group, its asphericity
and a sound homology certificate. -/
def ComponentHomotopyData.ofCert {k : Code} (p : Pi1Values) (aspherical : Bool)
    (hp : p.Agrees k.Space) (ha : AsphericalSpace k.Space ↔ aspherical = true) {C : Cert}
    {T : ℕ} (hC : C.Sound k T) (hlow : lall Block.lowOK C.blocks = true) :
    ComponentHomotopyData k :=
  ⟨.ofParts p aspherical (.ofCert C), HomotopyValues.agrees_ofParts hp ha
    (HomologyValues.agrees_ofCert hC hlow)⟩

/-- The homotopy data of a component from the values of its fundamental group, its asphericity
and a fast homology certificate that passes its checks. -/
def ComponentHomotopyData.ofFast {k : Code} (p : Pi1Values) (aspherical : Bool)
    (hp : p.Agrees k.Space) (ha : AsphericalSpace k.Space ↔ aspherical = true) {F : FCert}
    (hF : F.ok k = true) (hlow : lall Block.lowOK (F.toCert k).blocks = true) :
    ComponentHomotopyData k :=
  .ofCert p aspherical hp ha (F.sound hF) hlow

theorem ComponentHomotopyData.ofFast_values {k : Code} (p : Pi1Values) (aspherical : Bool)
    (hp : p.Agrees k.Space) (ha : AsphericalSpace k.Space ↔ aspherical = true) {F : FCert}
    (hF : F.ok k = true) (hlow : lall Block.lowOK (F.toCert k).blocks = true) :
    (ofFast p aspherical hp ha hF hlow).values =
      .ofParts p aspherical (.ofCert (F.toCert k)) :=
  rfl

end TopologyByExample.FinitePoset

end

end _Consolidated_005

-- Source: TopologyByExample.Wip.FiniteT0FullHomologyCertFastIcosahedral
section _Consolidated_006

/-!
# Fast homology certificate: binary-icosahedral/plain

Generated by `uv run tools/finite_t0_homology_certificates.py`; do not edit by hand.

A fast homology certificate (`TopologyByExample.Wip.FiniteT0FullHomologyCertFast`) for the beat core
of the space of `binary-icosahedral/plain`, checked by the kernel in chunks, and the four homology
values of its space (`agrees`).

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HomologyCert

open Code

-- The tables are generated data, long by nature (as in the other generated files).
set_option linter.longDeclaration false

namespace Icosahedral

/-- The beat core of the space of `binary-icosahedral/plain`. -/
def code : Code := ⟨[
  1,
  2,
  4,
  8,
  16,
  32,
  64,
  128,
  256,
  512,
  1024,
  2048,
  4096,
  8192,
  16384,
  32768,
  65536,
  131072,
  262144,
  524288,
  1048576,
  2097152,
  4194304,
  8388608,
  16777216,
  33554432,
  67108864,
  134217728,
  268435456,
  536870912,
  1073741824,
  2147483648,
  4294967296,
  8589934592,
  17179869187,
  34359738374,
  68719476748,
  137438953496,
  274877906992,
  549755813984,
  1099511627968,
  2199023255936,
  4398046511872,
  8796093022721,
  17592186047488,
  35184372094976,
  70368744189952,
  140737488379904,
  281474976759808,
  562949953519616,
  1125899907039232,
  2251799814078464,
  4503599628156928,
  9007199256313856,
  18014398512627712,
  36028797025255424,
  72057594050510848,
  144115188101021696,
  288230376202043392,
  576460752404086784,
  1152921504808173568,
  2305843009616347136,
  4611686019232694272,
  9223372038465388544,
  18446744076930777088,
  36893488153861554176,
  73786976307723108352,
  147573952598266348544,
  295147905188515414688,
  590295810360996309002,
  1180591620723137926485,
  2361183259009828783103,
  6276812053314004277237,
  11077884563399047075829,
  20699706467103461473631,
  39569495978381913488735,
  75853011613518670068736], by decide +kernel⟩

/-- Level 0: the chains with 0 points. -/
def lv0 : FLevel where
  nl := 1
  mt := 0
  ft := 0
  hoff := 0x100000000
  hent := 0x20046
  kh := 1
  kφ := 0
  frees := []
  pairs := []
  bcells := []

/-- Level 1: the chains with 1 point. -/
def lv1 : FLevel where
  nl := 0x4d
  mt := ofLimbs [
    0x40000000000000000001000000000000000000040000000000000000001,
    0x100000000000000000004000000000000000000100000000000000,
    0x400000000000000000010000000000000000000400000000,
    0x40000000000000000001000000000000000000040000000000000000001000,
    0x100000000000000000004000000000000000000100000000000000000,
    0x400000000000000000010000000000000000000400000000000,
    0x1000000000000000000040000000000000000001000000,
    0x100000000000000000004000000000000000000100000000000000000004,
    0x400000000000000000010000000000000000000400000000000000,
    0x1000000000000000000040000000000000000001000000000,
    0x100000000000000000004000000000000000000100000000000000000004000,
    0x400000000000000000010000000000000000000400000000000000000,
    0x1000000000000000000040000000000000000001000000000000,
    0x4000000000000000000100000000000000000004000000,
    0x400000000000000000010000000000000000000400000000000000000010,
    0x1000000000000000000040000000000000000001000000000000000,
    0x4000000000000000000100000000000000000004000000000,
    0x400000000000000000010000000000000000000400000000000000000010000,
    0x1000000000000000000040000000000000000001000000000000000000,
    0x4000000000000000000100000000000000000004000000000000,
    0x10000000000000000000400000000000000000010000000,
    0x1000000000000000000040000000000000000001000000000000000000040,
    0x4000000000000000000100000000000000000004000000000000000,
    0x10000000000]
  ft := 0
  hoff := ofLimbs [
    0xe0000000d0000000b0000000a00000006000000050000000100000000,
    0x26000000250000001f0000001e00000018000000170000001300000012,
    0x3a000000390000003700000036000000300000002f0000002d0000002c,
    0x4e0000004d0000004b0000004a00000044000000430000004100000040,
    0x6b00000067000000630000005f0000005b000000570000005500000054,
    0x8e00000088000000850000007f0000007b00000077000000730000006f,
    0xaa000000a8000000a20000009f0000009c0000009a0000009400000091,
    0xc6000000c4000000be000000bb000000b8000000b6000000b0000000ad,
    0xdf000000df000000d9000000d7000000d4000000d2000000cc000000c9,
    0xf3000000ec000000ea000000e5000000e3000000e2]
  hent := ofLimbs [
    0x2006b00010069000100560002009c0001007d0002006b0001006700010055,
    0x1006d0002006b000100580002009c0001007d000100570002009c0001007d,
    0x1005a0002009c0001007d0001006f0002006b000100590002009c0001007d,
    0x100670001005b000100c8000200c10002009c0001007d0002006b00010067,
    0x2006b000100670001005c000100ca000200c10002009c0001007d0002006b,
    0x1005e0002009c000100860001005d000100cc000200c10002009c0001007d,
    0x100890001005f000100cf000200c10002009c0001007d0002006b00010067,
    0x100d2000200c10002009c0001007d0002006b00010067000100600002009c,
    0x2009c0001007d0002006b00010067000100620002009c0001008c00010061,
    0x2006b00010067000100640002009c0001008f00010063000100d5000200c1,
    0x2006b0002009c0001009200010065000100d8000200c10002009c0001007d,
    0x2006b0002009c0001007d000100710002006b0002009c0001007d00010070,
    0x2006b0002009c0001007d000100730002006b0002009c0001007d00010072,
    0x2006b0002009c0001007d000100750002006b0002009c0001007d00010074,
    0x2006b0002009c0001007d000100770002006b0002009c0001007d00010076,
    0x100670002009c0001007d000100790002006b0002009c0001007d00010078,
    0x10101000200ee0001005b000100dc000200c10002009c0001007d0002006b,
    0x200ee0001005b000100dd000200c10002009c0001007d0002006b00010067,
    0x2009c0001007d0002006b0001006700010103000200ee0001005b00010102,
    0x1005b000100b9000200aa0001005e0002009c00010096000100de000200c1,
    0x100df000200c10002009c0001007d0002006b0001006700010104000200ee,
    0x10105000200ee0001005b000100ba000200aa0001005e0002009c00010097,
    0x2009c00010098000100e0000200c10002009c0001007d0002006b00010067,
    0x2006b0001006700010106000200ee0001005b000100bb000200aa0001005e,
    0x200aa0001005e0002009c00010099000100e1000200c10002009c0001007d,
    0x2009c0001007d0002006b0001006700010107000200ee0001005b000100bc,
    0x1009b000100bd000200aa0001005e0002009c0001009a000100e2000200c1,
    0x2006b000100e3000200c10002009c0001007d0002006b000100670002009c,
    0x1007d0002006b00010067000200aa0001005e0002009c0002009c0001007d,
    0x2009c0001007d0002006b00010067000200ee0001005b000200c10002009c,
    0x20122000100dc000200c1]
  kh := 7
  kφ := 0
  frees := []
  pairs := []
  bcells := []

/-- Level 2: the chains with 2 points. -/
def lv2 : FLevel where
  nl := 0x13a
  mt := ofLimbs [
    0x20000000000200000000800000000008000000040000000000400000001,
    0x8000000020000000000200000001000000000010000000040000000000400,
    0x8000000040000000000400000001000000000010000000080000000,
    0x1000000000010000000040000000000400000002000000000020000000080,
    0x400000001000000000010000000080000000000800000002000000000020000,
    0x400000001000000000020000000000400000000800000004000000000,
    0x80000000000800000002000000000020000000100000000001000000004000,
    0x80000000000800000004000000000040000000100000000001000000,
    0x20000000100000000001000000004000000000040000000200000000002,
    0x4000000000040000000100000000001000000008000000000080000000200000,
    0x4000000000040000000200000000002000000008000000000080000000,
    0x1000000008000000000080000000200000000002000000010000000000100,
    0x2000000008000000000080000000400000000004000000010000000,
    0x200000000002000000010000000000100000000400000000004000000020,
    0x80000000400000000004000000010000000000100000000800000000008000,
    0x100000000400000000004000000020000000000200000000800000000,
    0x10000000000100000000800000000008000000020000000000200000001000,
    0x4000000020000000000200000000800000000008000000040000000000400000,
    0x8000000020000000000200000001000000000010000000040000000000,
    0x1000008000000040000000000400000001000000000010000000080000,
    0x100010000000000000002000400000001000000000020000000,
    0x100000000000200000008000000000001000000400000000000000800020,
    0x20080000000100000000004000000000800000000200000000004000,
    0x10000080000000000000200004000000000000000100200000000,
    0x800000000002000000040000000000010000002000000000000080000100,
    0x100800000000000000002020000000008000000001000000000040000,
    0x2000400000000000000040020000000000000000801000000000,
    0x4000000000000040000200000000000000800010000000000000010000800,
    0x40000002000000000000800000100000000000010000008000000000000200,
    0x800000001000000000010000000080000000000200000004000000000,
    0x1020000000000000000040800000000200000000040000000004000000002000,
    0x4010000000000000000100800000000000000004040000000000000000,
    0x10008000000000000000400400000000000000010020000000000,
    0x80000000040000000004000000000000001000200000000000000040010000,
    0x40000000100000000002000000004000000000100000000100000000,
    0x10000000000020000000400000000001000000010000000000080000000400,
    0x400000000000000000410000001000000000000800000040000000000040000,
    0x100200000000000000004010000000000000000100800000000000000002,
    0x400100000000000000010008000000000000000400400000000000,
    0x1000000000000004000080000000000000080004000000000000001000200000,
    0x1000000800000000000020000040000000000000800002000000000000020000,
    0x8000000400000000000100000020000000000004000001000000000000,
    0x4000000000040000000200000000000800000010000000000020000000800000,
    0x2000000000200000000100000000004000000008000000000100000000,
    0x1000000000001000000020000000000080000000400000000004000000000800,
    0x4000000000000000800020000000000000040000100000000000002000000,
    0x8800000000000000000410000000000000000020080000000000000001,
    0x808000000000000000010400000000000000000214000000000000,
    0x2004000000000000000080200000000000000002010000000,
    0x400040000000000000008002000000000000000200100000000000000008008,
    0x4000020000000000000100001000000000000002000080000000000000,
    0x20000010000000000000800000800000000000010000040000000,
    0x100000000000100000008000000000004000000400000000000080000020,
    0x20000000080000000000800000004000000000020000000200000000000400,
    0x1000000000040000000004000000002000000000100000000100000000,
    0x400001000000000000020000000400000000001000000008000000000080,
    0x200800000000000000010004000000000000000800020000000000,
    0x1120000000000000000008400000000000000000410000000,
    0x102000000000000000004100000000000000000108000000000000000004400,
    0x2001000000000000000040080000000000000000804000000000000000,
    0x8000800000000000000200040000000000000008002000000000,
    0x8000000000000020000400000000000000800020000000000000020001000,
    0x8000004000000000000100000200000000000004000010000000000000100,
    0x40000002000000000000800000100000000000020000008000000000,
    0x20000000000200000001000000000004000000080000000000100000004000,
    0x10000000001000000000800000000020000000040000000000800000,
    0x80000000000008000000800000000000400000010000000000020000000008,
    0x80040000000000000004000200000000000000200001000000000000010000,
    0x244000000000000000002100000000000000000100800000000000000,
    0x840000000000000000022000000000000000000900000000000,
    0x400000000000000008020000000000000000101000000000000000002080000,
    0x1000200000000000000040010000000000000001000800000000000000040,
    0x4000100000000000000100008000000000000004000400000000000,
    0x1000000000000020000080000000000000800004000000000000020000200000,
    0x8000000800000000000100000040000000000004000002000000000000100000,
    0x40000000400000000000800000020000000000020000001000000000000,
    0x4000000000400000000200000000004000000010000000000100000000800000,
    0x2000000200000000000100000004000000000008000000002000000000,
    0x1000020000000000000080000100000000000004000000800000,
    0x800000000000000000820000000000000000040080000000000000002000400,
    0x40010000000000000001000800000000000000040040000000000000001001,
    0x100008000000000000004000400000000000000100020000000000000,
    0x400004000000000000010000200000000000000400010000000,
    0x40000000000001000002000000000000040000100000000000001000008,
    0x100000020000000000004000001000000000000100000080000000000004,
    0x400000010000000000010000000800000000000400000040000000,
    0x100000000001000000008000000000040000000400000000001000000020,
    0x80000001000000000004000000040000000000200000000004000,
    0x100000000000040000004000000000002000000100000000000100000004,
    0x400000400000000000020000010000000000001000000400000000000080,
    0x200001000000000000010000040000000000000800001000000000,
    0x100000000000000100004000000000000008000100000000000000400004000,
    0x1000400000000000000080010000000000000004000400000000000000200,
    0x801000000000000000040040000000000000002001000000000000,
    0x20100000000000000001004000000]
  ft := ofLimbs [
    0x25000400250003002400030024000200230002002300010022000100220000,
    0x29000800290007002800070028000600270006002700050026000500260004,
    0x2d000c002d000b002c000b002c000a002b0009002b0000002a0009002a0008,
    0x3100100031000f0030000f0030000e002f000e002f000d002e000d002e000c,
    0x35001400350013003400130034001200330012003300110032001100320010,
    0x39001800390017003800170038001600370016003700150036001500360014,
    0x3d001c003d001b003c001b003c001a003b001a003b0019003a0019003a0018,
    0x4100200041001f0040001f0040001e003f001e003f001d003e001d003e001c,
    0x440011004400090044000700440005004300210043000a0042002100420020,
    0x45000d0045000b0045000300450001004400210044001d0044001900440015,
    0x46000400460002004600000045001f0045001b00450017004500130045000f,
    0x46001400460012004600100046000e0046000c0046000a0046000800460006,
    0x47000100470000004600200046001e0046001c0046001a0046001800460016,
    0x47000900470008004700070047000600470005004700040047000300470002,
    0x47002900470028004700270047002600470025004700240047002300470022,
    0x48000700480006004800050048000400480002004800000047002b0047002a,
    0x48001200480011004800100048000e0048000c0048000a0048000900480008,
    0x48001d0048001c0048001a0048001900480018004800160048001500480014,
    0x480036004800320048002b004800290048002700480021004800200048001e,
    0x49000400490002004900000048004600480044004800420048003e0048003a,
    0x49000e0049000c0049000a0049000900490008004900070049000600490005,
    0x49001900490018004900160049001500490014004900120049001100490010,
    0x4900280049002600490021004900200049001e0049001d0049001c0049001a,
    0x49004600490044004900430049003f0049003b00490037004900330049002a,
    0x4a000a004a0008004a0006004a0004004a0003004a0002004a0001004a0000,
    0x4a0013004a0012004a0010004a000f004a000e004a000d004a000c004a000b,
    0x4a001e004a001c004a001b004a001a004a0018004a0017004a0016004a0014,
    0x4a0035004a0031004a002e004a002c004a0024004a0022004a0020004a001f,
    0x4b0002004b0001004b0000004a0046004a0045004a0041004a003d004a0039,
    0x4b000d004b000c004b000b004b000a004b0008004b0006004b0004004b0003,
    0x4b0017004b0016004b0014004b0013004b0012004b0010004b000f004b000e,
    0x4b0023004b0020004b001f004b001e004b001c004b001b004b001a004b0018,
    0x4b0040004b003c004b0038004b0034004b0030004b002f004b002d004b0025,
    0x4c000f004c000e004c000d004c000c004c000b004c000a004b0046004b0045,
    0x4c0017004c0016004c0015004c0014004c0013004c0012004c0011004c0010,
    0x4c001f004c001e004c001d004c001c004c001b004c001a004c0019004c0018,
    0x4c0031004c0030004c002f004c002e004c002d004c002c004c0021004c0020,
    0x4c0039004c0038004c0037004c0036004c0035004c0034004c0033004c0032,
    0x4c0041004c0040004c003f004c003e004c003d004c003c004c003b004c003a,
    0x4c0043004c0042]
  hoff := ofLimbs [
    0x2f0000002e0000002d0000002800000025000000240000002300000000,
    0x4500000044000000430000003d00000039000000380000003700000034,
    0x9e0000009700000096000000940000009300000072000000710000005a,
    0xb7000000b6000000af000000ac000000a9000000a2000000a10000009f,
    0xcf000000ce000000c7000000c4000000c3000000bc000000bb000000b9,
    0xe9000000e8000000e1000000de000000db000000d4000000d3000000d1,
    0x10300000102000000fb000000f8000000f5000000ee000000ed000000eb,
    0x11d0000011c00000115000001120000010f000001080000010700000105,
    0x1590000013d0000012d0000012c0000012500000122000001210000011f,
    0x16a000001690000015f0000015e0000015d0000015c0000015b0000015a,
    0x17000000170000001700000016f0000016e0000016d0000016c0000016b,
    0x17000000170000001700000017000000170000001700000017000000170,
    0x19200000170000001700000017000000170000001700000017000000170,
    0x1b50000019f0000019f0000019a0000019a000001960000019600000192,
    0x1b5000001b5000001b5000001b5000001b5000001b5000001b5000001b5,
    0x1b9000001b8000001b8000001b7000001b6000001b5000001b5000001b5,
    0x1ec000001ec000001eb000001ea000001e9000001e8000001cb000001ca,
    0x1f2000001f1000001f0000001f0000001ef000001ee000001ee000001ed,
    0x2280000022800000209000001f6000001f4000001f4000001f3000001f2,
    0x22c0000022a000002280000022800000228000002280000022800000228,
    0x25e0000025c0000025a0000023f0000023d00000232000002300000022e,
    0x27400000272000002700000026a00000268000002680000026200000260,
    0x28e0000028e0000028800000286000002840000027e0000027c0000027a,
    0x2b4000002b0000002b0000002b0000002b0000002b0000002b000000297,
    0x2e8000002e7000002e6000002e5000002dc000002db000002db000002b5,
    0x2ed000002ec000002eb000002eb000002ea000002ea000002e9000002e9,
    0x2f2000002f1000002f1000002f0000002ef000002ef000002ee000002ed,
    0x2fd000002fd000002fd000002fd000002f6000002f4000002f3000002f3,
    0x301000002ff000002fd000002fd000002fd000002fd000002fd000002fd,
    0x335000003350000032f0000032d0000032b000003290000031200000303,
    0x3510000034f0000034d0000034700000345000003430000033d0000033b,
    0x36d0000036b0000036500000363000003610000035b0000035900000357,
    0x37e0000037e0000037e0000037e0000037e0000037e0000037e0000036d,
    0x3be000003a500000394000003880000038600000383000003820000037e,
    0x54a00000503000004c40000048a0000045500000424000003fd000003db,
    0x87a000007ff0000078b0000071c000006b20000064f000005f30000059c,
    0xa5600000a3d00000a2800000a1900000a0f00000a0f00000983000008fc,
    0xbff00000bb500000b7200000b3500000afe00000ac900000a9a00000a75,
    0xf4700000ec900000e5100000ddf00000d7300000d0d00000cad00000c53,
    0x105c0000105500000fcb]
  hent := ofLimbs [
    0x1000f0002000e0001000d0002000c0001000b0002000a0004000900020000,
    0x2001700010016000200150001001400020013000100120001001100020010,
    0x100300001002f0001002c0002002600020025000300240001001900020018,
    0x1004f0001004e0004004d0002004200010041000200400001003f0003003e,
    0x200b3000100ae0002009300020002000200010003005e0002005900020058,
    0x200070002000600020005000200b3000100ae000200930002000400010003,
    0x200090002005e000100570002003d0002005e000100570002003d00010008,
    0x2000c0001000b0002000a0001002f00020015000100140002000a0002000a,
    0x1000b0002000a000200090002000e0002000d0001002f0002001500010014,
    0x10024000200170001001600020015000100140002000e0001000d0002000c,
    0x1004e0002004d000200400001003f0001003e000100300001002f00020025,
    0x2000e0001000d0002000c0001000b0002000a000200090001005e00020058,
    0x200250001002400020017000100160002001500010014000200100001000f,
    0x200580001004e0002004d000200400001003f0001003e000100300001002f,
    0x2000e0001000d0002000c0001000b0002000a00040009000200110001005e,
    0x200170001001600020015000100140002001300010011000200100001000f,
    0x100300001002f0001002c0002002600020025000300240001001900020018,
    0x1004f0001004e0004004d0002004200010041000200400001003f0003003e,
    0x200020002006b000100860002006a000200130003005e0002005900020058,
    0x2006c00020097000100a6000200a400020096000100920002007a00010078,
    0x200a400020098000100920002007b00010078000200020002006d00010087,
    0x20002000100b4000200b30002009a000100b4000200b300020099000100a7,
    0x2006f0002006e000100a8000200a40002009b000100920002007c00010078,
    0x1003e0002002700010024000200090002001b000100340002001a00010089,
    0x20002000100b6000200b30002009c00020044000100500002004d00020043,
    0x2007100020070000100a9000200a40002009d000100920002007d00010078,
    0x1003e0002002800010024000200090002001d000100360002001c0001008b,
    0x200b30002009e000100600002005e00020046000100510002004d00020045,
    0x100aa000200a40002009f000100920002007e0001007800020002000100b8,
    0x10024000200090002001f000100380002001e0001008d0002007300020072,
    0x100620002005e00020048000100520002004d000200470001003e00020029,
    0x200a1000100920002007f0001007800020002000100ba000200b3000200a0,
    0x200210001003a000200200001008f0002007500020074000100ab000200a4,
    0x2004a000100530002004d000200490001003e0002002a0001002400020009,
    0x200800001007800020002000100bc000200b3000200a2000100640002005e,
    0x20022000100910002007700020076000100ac000200a4000200a300010092,
    0x2002b00010024000200090002005e0001005a0002004b000200230001003c,
    0x2000b0001000a0001000900020024000100540002004d0002004c0001003e,
    0x2003f0002003e0002002f0002002400010015000200140002000d0001000c,
    0x2000b0001000a000300090002005e000100580002004e0001004d00010040,
    0x100150002001400020011000100100002000f0001000e0002000d0001000c,
    0x2003f0004003e000200300002002f00010025000400240001001700020016,
    0x10059000100580002004f0002004e0003004d000100420002004100010040,
    0x20003000200780002002b0002002a0002002900020028000200270004005e,
    0x200ae00010093000100820002007900010069000200680002000500010004,
    0x200800002007f0002007e0002007d0002007c0002007b0002007a000100b3,
    0x200100001000f0002000e0001000d0002000c0001000b0002000a00040009,
    0x2001800020017000100160002001500010014000200130001001200010011,
    0x3003e000100300001002f0001002c00020026000200250003002400010019,
    0x200580001004f0001004e0004004d0002004200010041000200400001003f,
    0x2003d00010008000200b3000100ae00020093000100030003005e00020059,
    0x200090001002f00020015000100140001000b0002000a0002005e00010057,
    0x20015000100140001000f0002000e0001000d0002000c0001000b0002000a,
    0x1003f0001003e000100300001002f00020025000100240002001700010016,
    0x1002e0001002d0001002c0001005e000200580001004e0002004d00020040,
    0x10015000200140002000d0001000c0002000b0001000a000100090001002f,
    0x2004e0001004d000100400002003f0002003e0002002f0001002500020024,
    0x2000d0001000c0002000b0001000a00030009000100300002005e00010058,
    0x1001700020016000100150002001400020011000100100002000f0001000e,
    0x100400002003f0004003e000200300002002f000100260001002500040024,
    0x4005e00010059000100580002004f0002004e0003004d0001004200020041,
    0x1003800010037000100360001003500010034000100330001003200010031,
    0x1000a00010009000200140001000a0001003c0001003b0001003a00010039,
    0x200240002001600010015000200140001000e0002000d0001000c0002000b,
    0x100580002004e0001004d000100400002003f0002003e0002002f00010025,
    0x2000f0001000e0002000d0001000c0002000b0001000a000300090002005e,
    0x2001900010017000200160001001500020014000100130002001100010010,
    0x100400002003f0004003e000200300002002f000100260001002500040024,
    0x4005e00010059000100580002004f0002004e0003004d0001004200020041,
    0x1003e000200090002005e000100570002005e000100560002005e00010055,
    0x10015000200140002000d0001000c0002000b0001000a0002005e00010058,
    0x100090002005e000100590002005e00010058000100400002003f0002002f,
    0x20011000100100002000f0001000e0002000d0001000c0002000b0001000a,
    0x200300002002f000100250002002400010017000200160001001500020014,
    0x100580002004e0001004d0001004200020041000100400002003f0002003e,
    0x2005e0001005c0002005e0001005b0002005e0001005a0004005e00010059,
    0x100500002004d0001003e0002002700010024000200090002005e0001005d,
    0x100510002004d0001003e0002002800010024000200090001005f0002005e,
    0x1003e000200290001002400020009000100610002005e000100600002005e,
    0x1002400020009000100630002005e000100620002005e000100520002004d,
    0x100650002005e000100640002005e000100530002004d0001003e0002002a,
    0x2000b0001000a000100540002004d0001003e0002002b0001002400020009,
    0x100090002005e000100580002003f0002002f00010015000200140001000c,
    0x20014000100100002000f0001000e0002000d0001000c0002000b0001000a,
    0x2003e000200300002002f0001002500020024000100170002001600010015,
    0x4005e00010059000100580002004e0001004d00020041000100400002003f,
    0x4000900010001000200000002005e0002004d0001003e0001002400020009,
    0x10011000200100001000f0002000e0001000d0002000c0001000b0002000a,
    0x1001900020018000200170001001600020015000100140002001300010012,
    0x1003f0003003e000100300001002f0001002c000200260002002500030024,
    0x20059000200580001004f0001004e0004004d000200420001004100020040,
    0x200680002000500010004000200030001008200020067000100660003005e,
    0x100850001008400010083000100b3000200ae000100930001008200010069,
    0x1008d0001008c0001008b0001008a00010089000100880001008700010086,
    0x1000400020003000200670001000100010091000100900001008f0001008e,
    0x20002000200b3000100ad000100b3000200ae000100930001008200020068,
    0x2006800020005000100040002000300020002000200b3000100ae00010092,
    0x100a5000200a4000100930001009200010082000200790001007800010069,
    0x200070001000600020005000100040002000300020002000100b3000200ae,
    0x200790001007800010069000200680002005e000100570002003d00010008,
    0x200ae000100a5000200a40001009500020094000100930001009200010082,
    0x20002000200b3000100b2000200b3000100b1000200b3000100b0000100b3,
    0x2007b0001007800020002000100a6000200a4000100920002007a00010078,
    0x2007c0001007800020002000100b4000200b3000100a7000200a400010092,
    0x20002000100b6000200b3000100b5000200b3000100a8000200a400010092,
    0x200b3000100b7000200b3000100a9000200a4000100920002007d00010078,
    0x200b3000100aa000200a4000100920002007e0001007800020002000100b8,
    0x200a4000100920002007f0001007800020002000100ba000200b3000100b9,
    0x200800001007800020002000100bc000200b3000100bb000200b3000100ab,
    0x100040002000300020002000100bd000200b3000100ac000200a400010092,
    0x1009200010082000200790001007800010069000200680001000600020005,
    0x1007800020002000100b3000200ae000100a5000200a40002009400010093,
    0x100bf0002006b000100be000100860002006a000200b3000200a400010092,
    0x100a40002009700010096000200920001007a000200780002006b00010002,
    0x2006d0001006c0002006b00010002000100c1000200c0000100bf000200a6,
    0x200a6000100a4000200970001009600020092000200870001007a00020078,
    0x1006c0002006b00030002000100c3000200c2000100c1000200c0000100bf,
    0x200970001009600040092000200870001007b0001007a000400780002006d,
    0x100bf000100b4000200b3000200a7000200a6000300a40002009900010098,
    0x2006b00010002000100c5000200c4000100c3000200c2000100c1000200c0,
    0x20092000200870002007c0001007b0001007a000200780002006d0001006c,
    0x200a6000100a40002009b0001009a00020099000100980002009700010096,
    0x200c4000100c3000200c2000100c1000200c0000100bf000100a8000200a7,
    0x1006e0002006d0001006c0002006b00010002000100c7000200c6000100c5,
    0x2009200010089000200870002007c0001007b0001007a000200780002006f,
    0x200a6000100a40002009b0001009a00020099000100980002009700010096,
    0x200c4000100c3000200c2000100c1000200c0000100bf000100a8000200a7,
    0x2001b0001001a00010002000100c9000200c8000100c7000200c6000100c5,
    0x1007a000200780002006f0001006e0002006d0001006c0002006b00020034,
    0x1009800020097000100960002009200010089000200870002007c0001007b,
    0x100bf000100a8000200a7000200a6000100a40002009b0001009a00020099,
    0x100c7000200c6000100c5000200c4000100c3000200c2000100c1000200c0,
    0x2001b0001001a0001000900010002000100cb000200ca000100c9000200c8,
    0x200500001004d00020044000100430002003e000200340001002700020024,
    0x1007b0001007a000200780002006f0001006e0002006d0001006c0002006b,
    0x200990001009800020097000100960002009200010089000200870002007c,
    0x200c0000100bf000100a8000200a7000200a6000100a40002009b0001009a,
    0x200c8000100c7000200c6000100c5000200c4000100c3000200c2000100c1,
    0x2001b0001001a00010009000100cd000200cc000100cb000200ca000100c9,
    0x200500001004d00020044000100430002003e000200340001002700020024,
    0x2007c0001007b0001007a0002006f0001006e0002006d0001006c0002006b,
    0x1009a0002009900010098000200970001009600010089000200870002007d,
    0x100b3000100a9000100a8000200a7000200a60002009d0001009c0002009b,
    0x100c5000200c4000100c3000200c2000100c1000200c0000100bf000200b6,
    0x100cd000200cc000100cb000200ca000100c9000200c8000100c7000200c6,
    0x2003400010027000200240002001b0001001a00010009000100cf000200ce,
    0x2006d0001006c0002006b000200500001004d00020044000100430002003e,
    0x2007d0002007c0001007b0001007a00020071000100700002006f0001006e,
    0x1009a000200990001009800020097000100960001008b0001008900020087,
    0x100b3000100a9000100a8000200a7000200a60002009d0001009c0002009b,
    0x100c5000200c4000100c3000200c2000100c1000200c0000100bf000200b6,
    0x100cd000200cc000100cb000200ca000100c9000200c8000100c7000200c6,
    0x1001c0002001b0001001a00010009000100d1000200d0000100cf000200ce,
    0x20044000100430002003e000200360002003400010027000200240002001d,
    0x100700002006f0001006e0002006d0001006c0002006b000200500001004d,
    0x1008b00010089000200870002007d0002007c0001007b0001007a00020071,
    0x2009d0001009c0002009b0001009a00020099000100980002009700010096,
    0x200c0000100bf000200b6000100b3000100a9000100a8000200a7000200a6,
    0x200c8000100c7000200c6000100c5000200c4000100c3000200c2000100c1,
    0x200d0000100cf000200ce000100cd000200cc000100cb000200ca000100c9,
    0x2001d0001001c0002001b0001001a00030009000100d3000200d2000100d1,
    0x20044000100430004003e0002003600020034000100280001002700040024,
    0x2006b000100600002005e00020051000200500003004d0002004600010045,
    0x1007b0001007a00020071000100700002006f0001006e0002006d0001006c,
    0x1009800020097000100960001008b00010089000200870002007d0002007c,
    0x100a8000200a7000200a60002009d0001009c0002009b0001009a00020099,
    0x100c3000200c2000100c1000200c0000100bf000200b6000100b3000100a9,
    0x100cb000200ca000100c9000200c8000100c7000200c6000100c5000200c4,
    0x100d3000200d2000100d1000200d0000100cf000200ce000100cd000200cc,
    0x2001d0001001c0002001b0001001a0003000900020002000100d5000200d4,
    0x20044000100430004003e0002003600020034000100280001002700040024,
    0x2006b000100600002005e00020051000200500003004d0002004600010045,
    0x1007a0001007800020071000100700002006f0001006e0002006d0001006c,
    0x100920001008b00010089000200870002007e0002007d0002007c0001007b,
    0x2009d0001009c0002009b0001009a00020099000100980002009700010096,
    0x100aa000100a9000100a8000200a7000200a6000200a40002009f0001009e,
    0x100c3000200c2000100c1000200c0000100bf000200b8000200b6000300b3,
    0x100cb000200ca000100c9000200c8000100c7000200c6000100c5000200c4,
    0x100d3000200d2000100d1000200d0000100cf000200ce000100cd000200cc,
    0x2001b0001001a0003000900020002000100d7000200d6000100d5000200d4,
    0x4003e00020036000200340001002800010027000400240002001d0001001c,
    0x2005e00020051000200500003004d00020046000100450002004400010043,
    0x20071000100700002006f0001006e0002006d0001006c0002006b00010060,
    0x2007e0002007d0002007c0001007b0001007a000100780002007300010072,
    0x100980002009700010096000100920001008d0001008b0001008900020087,
    0x200a40002009f0001009e0002009d0001009c0002009b0001009a00020099,
    0x200b8000200b6000300b3000100aa000100a9000100a8000200a7000200a6,
    0x200c6000100c5000200c4000100c3000200c2000100c1000200c0000100bf,
    0x200ce000100cd000200cc000100cb000200ca000100c9000200c8000100c7,
    0x200d6000100d5000200d4000100d3000200d2000100d1000200d0000100cf,
    0x1001c0002001b0001001a0003000900020002000100d9000200d8000100d7,
    0x20036000200340001002800010027000400240002001f0001001e0002001d,
    0x200500003004d000200460001004500020044000100430004003e00020038,
    0x2006f0001006e0002006d0001006c0002006b000100600002005e00020051,
    0x2007c0001007b0001007a0001007800020073000100720002007100010070,
    0x10096000100920001008d0001008b00010089000200870002007e0002007d,
    0x1009e0002009d0001009c0002009b0001009a000200990001009800020097,
    0x300b3000100aa000100a9000100a8000200a7000200a6000200a40002009f,
    0x200c4000100c3000200c2000100c1000200c0000100bf000200b8000200b6,
    0x200cc000100cb000200ca000100c9000200c8000100c7000200c6000100c5,
    0x200d4000100d3000200d2000100d1000200d0000100cf000200ce000100cd,
    0x20002000100db000200da000100d9000200d8000100d7000200d6000100d5,
    0x600240002001f0001001e0002001d0001001c0002001b0001001a00050009,
    0x100430006003e000200380002003600020034000100290001002800010027,
    0x20051000200500005004d0002004800010047000200460001004500020044,
    0x1006e0002006d0001006c0002006b00010062000100600004005e00020052,
    0x1007b0001007a00010078000200730001007200020071000100700002006f,
    0x100920001008d0001008b00010089000200870002007e0002007d0002007c,
    0x2009d0001009c0002009b0001009a00020099000100980002009700010096,
    0x100aa000100a9000100a8000200a7000200a6000200a40002009f0001009e,
    0x100c3000200c2000100c1000200c0000100bf000200b8000200b6000300b3,
    0x100cb000200ca000100c9000200c8000100c7000200c6000100c5000200c4,
    0x100d3000200d2000100d1000200d0000100cf000200ce000100cd000200cc,
    0x100db000200da000100d9000200d8000100d7000200d6000100d5000200d4,
    0x2001d0001001c0002001b0001001a0005000900040002000100dd000200dc,
    0x2003600020034000100290001002800010027000600240002001f0001001e,
    0x2004800010047000200460001004500020044000100430006003e00020038,
    0x2006b00010062000100600004005e0002005200020051000200500005004d,
    0x200730001007200020071000100700002006f0001006e0002006d0001006c,
    0x200870002007f0002007e0002007d0002007c0001007b0001007a00030078,
    0x20099000100980002009700010096000300920001008d0001008b00010089,
    0x200a1000100a00002009f0001009e0002009d0001009c0002009b0001009a,
    0x500b3000100ab000100aa000100a9000100a8000200a7000200a6000400a4,
    0x100c3000200c2000100c1000200c0000100bf000200ba000200b8000200b6,
    0x100cb000200ca000100c9000200c8000100c7000200c6000100c5000200c4,
    0x100d3000200d2000100d1000200d0000100cf000200ce000100cd000200cc,
    0x100db000200da000100d9000200d8000100d7000200d6000100d5000200d4,
    0x2001b0001001a0005000900040002000100df000200de000100dd000200dc,
    0x100290001002800010027000600240002001f0001001e0002001d0001001c,
    0x200460001004500020044000100430006003e000200380002003600020034,
    0x100600004005e0002005200020051000200500005004d0002004800010047,
    0x20071000100700002006f0001006e0002006d0001006c0002006b00010062,
    0x2007c0001007b0001007a0003007800020075000100740002007300010072,
    0x1008f0001008d0001008b00010089000200870002007f0002007e0002007d,
    0x1009c0002009b0001009a0002009900010098000200970001009600030092,
    0x200a7000200a6000400a4000200a1000100a00002009f0001009e0002009d,
    0x200ba000200b8000200b6000500b3000100ab000100aa000100a9000100a8,
    0x200c6000100c5000200c4000100c3000200c2000100c1000200c0000100bf,
    0x200ce000100cd000200cc000100cb000200ca000100c9000200c8000100c7,
    0x200d6000100d5000200d4000100d3000200d2000100d1000200d0000100cf,
    0x200de000100dd000200dc000100db000200da000100d9000200d8000100d7,
    0x1001c0002001b0001001a0005000900040002000100e1000200e0000100df,
    0x10028000100270006002400020021000100200002001f0001001e0002001d,
    0x20044000100430006003e0002003a00020038000200360002003400010029,
    0x2005200020051000200500005004d00020048000100470002004600010045,
    0x2006f0001006e0002006d0001006c0002006b00010062000100600004005e,
    0x1007a00030078000200750001007400020073000100720002007100010070,
    0x1008b00010089000200870002007f0002007e0002007d0002007c0001007b,
    0x1009a00020099000100980002009700010096000300920001008f0001008d,
    0x400a4000200a1000100a00002009f0001009e0002009d0001009c0002009b,
    0x200b6000500b3000100ab000100aa000100a9000100a8000200a7000200a6,
    0x200c4000100c3000200c2000100c1000200c0000100bf000200ba000200b8,
    0x200cc000100cb000200ca000100c9000200c8000100c7000200c6000100c5,
    0x200d4000100d3000200d2000100d1000200d0000100cf000200ce000100cd,
    0x200dc000100db000200da000100d9000200d8000100d7000200d6000100d5,
    0x40002000100e3000200e2000100e1000200e0000100df000200de000100dd,
    0x100200002001f0001001e0002001d0001001c0002001b0001001a00070009,
    0x20036000200340001002a0001002900010028000100270008002400020021,
    0x10047000200460001004500020044000100430008003e0002003a00020038,
    0x200530002005200020051000200500007004d0002004a0001004900020048,
    0x1006e0002006d0001006c0002006b0001006400010062000100600006005e,
    0x300780002007500010074000200730001007200020071000100700002006f,
    0x10089000200870002007f0002007e0002007d0002007c0001007b0001007a,
    0x20099000100980002009700010096000300920001008f0001008d0001008b,
    0x200a1000100a00002009f0001009e0002009d0001009c0002009b0001009a,
    0x500b3000100ab000100aa000100a9000100a8000200a7000200a6000400a4,
    0x100c3000200c2000100c1000200c0000100bf000200ba000200b8000200b6,
    0x100cb000200ca000100c9000200c8000100c7000200c6000100c5000200c4,
    0x100d3000200d2000100d1000200d0000100cf000200ce000100cd000200cc,
    0x100db000200da000100d9000200d8000100d7000200d6000100d5000200d4,
    0x100e3000200e2000100e1000200e0000100df000200de000100dd000200dc,
    0x2001d0001001c0002001b0001001a0007000900060002000100e5000200e4,
    0x1002900010028000100270008002400020021000100200002001f0001001e,
    0x20044000100430008003e0002003a0002003800020036000200340001002a,
    0x200500007004d0002004a0001004900020048000100470002004600010045,
    0x2006b0001006400010062000100600006005e000200530002005200020051,
    0x200730001007200020071000100700002006f0001006e0002006d0001006c,
    0x2007e0002007d0002007c0001007b0001007a000500780002007500010074,
    0x500920001008f0001008d0001008b0001008900020087000200800002007f,
    0x2009d0001009c0002009b0001009a00020099000100980002009700010096,
    0x200a6000600a4000200a3000100a2000200a1000100a00002009f0001009e,
    0x200b6000700b3000100ac000100ab000100aa000100a9000100a8000200a7,
    0x100c3000200c2000100c1000200c0000100bf000200bc000200ba000200b8,
    0x100cb000200ca000100c9000200c8000100c7000200c6000100c5000200c4,
    0x100d3000200d2000100d1000200d0000100cf000200ce000100cd000200cc,
    0x100db000200da000100d9000200d8000100d7000200d6000100d5000200d4,
    0x100e3000200e2000100e1000200e0000100df000200de000100dd000200dc,
    0x2001b0001001a0007000900060002000100e7000200e6000100e5000200e4,
    0x100270008002400020021000100200002001f0001001e0002001d0001001c,
    0x8003e0002003a0002003800020036000200340001002a0001002900010028,
    0x2004a00010049000200480001004700020046000100450002004400010043,
    0x10062000100600006005e000200530002005200020051000200500007004d,
    0x20071000100700002006f0001006e0002006d0001006c0002006b00010064,
    0x1007a00050078000200770001007600020075000100740002007300010072,
    0x1008900020087000200800002007f0002007e0002007d0002007c0001007b,
    0x10098000200970001009600050092000100910001008f0001008d0001008b,
    0x100a00002009f0001009e0002009d0001009c0002009b0001009a00020099,
    0x100a9000100a8000200a7000200a6000600a4000200a3000100a2000200a1,
    0x200bc000200ba000200b8000200b6000700b3000100ac000100ab000100aa,
    0x200c6000100c5000200c4000100c3000200c2000100c1000200c0000100bf,
    0x200ce000100cd000200cc000100cb000200ca000100c9000200c8000100c7,
    0x200d6000100d5000200d4000100d3000200d2000100d1000200d0000100cf,
    0x200de000100dd000200dc000100db000200da000100d9000200d8000100d7,
    0x200e6000100e5000200e4000100e3000200e2000100e1000200e0000100df,
    0x1001c0002001b0001001a0007000900060002000100e9000200e8000100e7,
    0x80024000200230001002200020021000100200002001f0001001e0002001d,
    0x2003a0002003800020036000200340001002a000100290001002800010027,
    0x2004800010047000200460001004500020044000100430008003e0002003c,
    0x6005e000200530002005200020051000200500007004d0002004a00010049,
    0x2006f0001006e0002006d0001006c0002006b000100640001006200010060,
    0x2007700010076000200750001007400020073000100720002007100010070,
    0x200800002007f0002007e0002007d0002007c0001007b0001007a00050078,
    0x1009600050092000100910001008f0001008d0001008b0001008900020087,
    0x1009e0002009d0001009c0002009b0001009a000200990001009800020097,
    0x200a7000200a6000600a4000200a3000100a2000200a1000100a00002009f,
    0x200b8000200b6000700b3000100ac000100ab000100aa000100a9000100a8,
    0x200c4000100c3000200c2000100c1000200c0000100bf000200bc000200ba,
    0x200cc000100cb000200ca000100c9000200c8000100c7000200c6000100c5,
    0x200d4000100d3000200d2000100d1000200d0000100cf000200ce000100cd,
    0x200dc000100db000200da000100d9000200d8000100d7000200d6000100d5,
    0x200e4000100e3000200e2000100e1000200e0000100df000200de000100dd,
    0x10002000100eb000200ea000100e9000200e8000100e7000200e6000100e5,
    0x100bf000200a6000100a400010096000200920001007a000200780002006b,
    0x20092000200870001007a000200780001006c0002006b00010002000200c0,
    0x200c2000100c1000200c0000100bf000200a6000100a40002009700010096,
    0x200870001007b0001007a000400780002006d0001006c0002006b00030002,
    0x100bf000200a7000200a6000300a400010098000200970001009600040092,
    0x1006c0002006b00030002000200c4000100c3000200c2000100c1000200c0,
    0x200970001009600040092000200870001007b0001007a000400780002006d,
    0x200c0000100bf000200a7000200a6000300a40001009a0002009900010098,
    0x2006b00010002000200c6000100c5000200c4000100c3000200c2000100c1,
    0x200870002007c0001007b0001007a000200780001006e0002006d0001006c,
    0x100a40002009b0001009a0002009900010098000200970001009600020092,
    0x100c3000200c2000100c1000200c0000100bf000100a8000200a7000200a6,
    0x200340001001a00010002000200c8000100c7000200c6000100c5000200c4,
    0x1007b0001007a000200780002006f0001006e0002006d0001006c0002006b,
    0x200990001009800020097000100960002009200010089000200870002007c,
    0x200c0000100bf000100a8000200a7000200a6000100a40002009b0001009a,
    0x200c8000100c7000200c6000100c5000200c4000100c3000200c2000100c1,
    0x10027000200240002001b0001001a0001000900010002000200ca000100c9,
    0x2006d0001006c0002006b000200500001004d000100430002003e00020034,
    0x10089000200870002007c0001007b0001007a000200780002006f0001006e,
    0x100a40002009b0001009a0002009900010098000200970001009600020092,
    0x100c3000200c2000100c1000200c0000100bf000100a8000200a7000200a6,
    0x100cb000200ca000100c9000200c8000100c7000200c6000100c5000200c4,
    0x2003400010027000200240002001b0001001a0001000900010002000200cc,
    0x2006d0001006c0002006b000200500001004d00020044000100430002003e,
    0x10089000200870002007c0001007b0001007a000200780002006f0001006e,
    0x1009c0002009b0001009a0002009900010098000200970001009600020092,
    0x200c0000100bf000200b6000100b3000100a8000200a7000200a6000100a4,
    0x200c8000100c7000200c6000100c5000200c4000100c3000200c2000100c1,
    0x1001a00010009000200ce000100cd000200cc000100cb000200ca000100c9,
    0x1004d00020044000100430002003e0002003400010027000200240002001b,
    0x1007a000100700002006f0001006e0002006d0001006c0002006b00020050,
    0x10098000200970001009600010089000200870002007d0002007c0001007b,
    0x100a8000200a7000200a60002009d0001009c0002009b0001009a00020099,
    0x100c3000200c2000100c1000200c0000100bf000200b6000100b3000100a9,
    0x100cb000200ca000100c9000200c8000100c7000200c6000100c5000200c4,
    0x2001b0001001a00010009000200d0000100cf000200ce000100cd000200cc,
    0x20044000100430002003e000200360002003400010027000200240001001c,
    0x100700002006f0001006e0002006d0001006c0002006b000200500001004d,
    0x1008b00010089000200870002007d0002007c0001007b0001007a00020071,
    0x2009d0001009c0002009b0001009a00020099000100980002009700010096,
    0x200c0000100bf000200b6000100b3000100a9000100a8000200a7000200a6,
    0x200c8000100c7000200c6000100c5000200c4000100c3000200c2000100c1,
    0x200d0000100cf000200ce000100cd000200cc000100cb000200ca000100c9,
    0x400240002001d0001001c0002001b0001001a00030009000200d2000100d1,
    0x1004500020044000100430004003e00020036000200340001002800010027,
    0x2006f0001006e0002006d0001006c0002006b00020051000200500003004d,
    0x10089000200870002007d0002007c0001007b0001007a0002007100010070,
    0x1009c0002009b0001009a000200990001009800020097000100960001008b,
    0x100bf000200b6000100b3000100a9000100a8000200a7000200a60002009d,
    0x100c7000200c6000100c5000200c4000100c3000200c2000100c1000200c0,
    0x100cf000200ce000100cd000200cc000100cb000200ca000100c9000200c8,
    0x2001b0001001a00030009000200d4000100d3000200d2000100d1000200d0,
    0x4003e00020036000200340001002800010027000400240002001d0001001c,
    0x2005e00020051000200500003004d00020046000100450002004400010043,
    0x20071000100700002006f0001006e0002006d0001006c0002006b00010060,
    0x100960001008b00010089000200870002007d0002007c0001007b0001007a,
    0x1009e0002009d0001009c0002009b0001009a000200990001009800020097,
    0x100bf000200b8000200b6000300b3000100a9000100a8000200a7000200a6,
    0x100c7000200c6000100c5000200c4000100c3000200c2000100c1000200c0,
    0x100cf000200ce000100cd000200cc000100cb000200ca000100c9000200c8,
    0x20002000200d6000100d5000200d4000100d3000200d2000100d1000200d0,
    0x1002800010027000400240002001d0001001c0002001b0001001a00030009,
    0x3004d000200460001004500020044000100430004003e0002003600020034,
    0x1006e0002006d0001006c0002006b000100600002005e0002005100020050,
    0x2007c0001007b0001007a000100780001007200020071000100700002006f,
    0x2009700010096000100920001008b00010089000200870002007e0002007d,
    0x2009f0001009e0002009d0001009c0002009b0001009a0002009900010098,
    0x200b6000300b3000100aa000100a9000100a8000200a7000200a6000200a4,
    0x100c5000200c4000100c3000200c2000100c1000200c0000100bf000200b8,
    0x100cd000200cc000100cb000200ca000100c9000200c8000100c7000200c6,
    0x100d5000200d4000100d3000200d2000100d1000200d0000100cf000200ce,
    0x1001c0002001b0001001a0003000900020002000200d8000100d7000200d6,
    0x2003800020036000200340001002800010027000400240001001e0002001d,
    0x20051000200500003004d000200460001004500020044000100430004003e,
    0x100700002006f0001006e0002006d0001006c0002006b000100600002005e,
    0x2007d0002007c0001007b0001007a00010078000200730001007200020071,
    0x2009700010096000100920001008d0001008b00010089000200870002007e,
    0x2009f0001009e0002009d0001009c0002009b0001009a0002009900010098,
    0x200b6000300b3000100aa000100a9000100a8000200a7000200a6000200a4,
    0x100c5000200c4000100c3000200c2000100c1000200c0000100bf000200b8,
    0x100cd000200cc000100cb000200ca000100c9000200c8000100c7000200c6,
    0x100d5000200d4000100d3000200d2000100d1000200d0000100cf000200ce,
    0x1001a0005000900020002000200da000100d9000200d8000100d7000200d6,
    0x1002800010027000600240002001f0001001e0002001d0001001c0002001b,
    0x1004500020044000100430006003e00020038000200360002003400010029,
    0x100600002005e0002005200020051000200500005004d0001004700020046,
    0x1007200020071000100700002006f0001006e0002006d0001006c0002006b,
    0x200870002007e0002007d0002007c0001007b0001007a0001007800020073,
    0x20099000100980002009700010096000100920001008d0001008b00010089,
    0x200a6000200a40002009f0001009e0002009d0001009c0002009b0001009a,
    0x100bf000200b8000200b6000300b3000100aa000100a9000100a8000200a7,
    0x100c7000200c6000100c5000200c4000100c3000200c2000100c1000200c0,
    0x100cf000200ce000100cd000200cc000100cb000200ca000100c9000200c8,
    0x100d7000200d6000100d5000200d4000100d3000200d2000100d1000200d0,
    0x1001a0005000900020002000200dc000100db000200da000100d9000200d8,
    0x1002800010027000600240002001f0001001e0002001d0001001c0002001b,
    0x1004500020044000100430006003e00020038000200360002003400010029,
    0x4005e0002005200020051000200500005004d000200480001004700020046,
    0x100700002006f0001006e0002006d0001006c0002006b0001006200010060,
    0x2007d0002007c0001007b0001007a00010078000200730001007200020071,
    0x2009700010096000100920001008d0001008b00010089000200870002007e,
    0x2009f0001009e0002009d0001009c0002009b0001009a0002009900010098,
    0x500b3000100aa000100a9000100a8000200a7000200a6000200a4000100a0,
    0x100c3000200c2000100c1000200c0000100bf000200ba000200b8000200b6,
    0x100cb000200ca000100c9000200c8000100c7000200c6000100c5000200c4,
    0x100d3000200d2000100d1000200d0000100cf000200ce000100cd000200cc,
    0x100db000200da000100d9000200d8000100d7000200d6000100d5000200d4,
    0x1001c0002001b0001001a0005000900040002000200de000100dd000200dc,
    0x20034000100290001002800010027000600240002001f0001001e0002001d,
    0x10047000200460001004500020044000100430006003e0002003800020036,
    0x10062000100600004005e0002005200020051000200500005004d00020048,
    0x1007200020071000100700002006f0001006e0002006d0001006c0002006b,
    0x2007e0002007d0002007c0001007b0001007a000300780001007400020073,
    0x2009700010096000300920001008d0001008b00010089000200870002007f,
    0x2009f0001009e0002009d0001009c0002009b0001009a0002009900010098,
    0x100aa000100a9000100a8000200a7000200a6000400a4000200a1000100a0,
    0x100c1000200c0000100bf000200ba000200b8000200b6000500b3000100ab,
    0x100c9000200c8000100c7000200c6000100c5000200c4000100c3000200c2,
    0x100d1000200d0000100cf000200ce000100cd000200cc000100cb000200ca,
    0x100d9000200d8000100d7000200d6000100d5000200d4000100d3000200d2,
    0x40002000200e0000100df000200de000100dd000200dc000100db000200da,
    0x100200002001f0001001e0002001d0001001c0002001b0001001a00050009,
    0x2003a00020038000200360002003400010029000100280001002700060024,
    0x5004d0002004800010047000200460001004500020044000100430006003e,
    0x1006c0002006b00010062000100600004005e000200520002005100020050,
    0x10074000200730001007200020071000100700002006f0001006e0002006d,
    0x2007f0002007e0002007d0002007c0001007b0001007a0003007800020075,
    0x2009700010096000300920001008f0001008d0001008b0001008900020087,
    0x2009f0001009e0002009d0001009c0002009b0001009a0002009900010098,
    0x100aa000100a9000100a8000200a7000200a6000400a4000200a1000100a0,
    0x100c1000200c0000100bf000200ba000200b8000200b6000500b3000100ab,
    0x100c9000200c8000100c7000200c6000100c5000200c4000100c3000200c2,
    0x100d1000200d0000100cf000200ce000100cd000200cc000100cb000200ca,
    0x100d9000200d8000100d7000200d6000100d5000200d4000100d3000200d2,
    0x100e1000200e0000100df000200de000100dd000200dc000100db000200da,
    0x1001e0002001d0001001c0002001b0001001a0007000900040002000200e2,
    0x1002a0001002900010028000100270008002400020021000100200002001f,
    0x1004500020044000100430008003e0002003a000200380002003600020034,
    0x2005200020051000200500007004d00010049000200480001004700020046,
    0x1006e0002006d0001006c0002006b00010062000100600004005e00020053,
    0x300780002007500010074000200730001007200020071000100700002006f,
    0x10089000200870002007f0002007e0002007d0002007c0001007b0001007a,
    0x20099000100980002009700010096000300920001008f0001008d0001008b,
    0x200a1000100a00002009f0001009e0002009d0001009c0002009b0001009a,
    0x500b3000100ab000100aa000100a9000100a8000200a7000200a6000400a4,
    0x100c3000200c2000100c1000200c0000100bf000200ba000200b8000200b6,
    0x100cb000200ca000100c9000200c8000100c7000200c6000100c5000200c4,
    0x100d3000200d2000100d1000200d0000100cf000200ce000100cd000200cc,
    0x100db000200da000100d9000200d8000100d7000200d6000100d5000200d4,
    0x100e3000200e2000100e1000200e0000100df000200de000100dd000200dc,
    0x1001e0002001d0001001c0002001b0001001a0007000900040002000200e4,
    0x1002a0001002900010028000100270008002400020021000100200002001f,
    0x1004500020044000100430008003e0002003a000200380002003600020034,
    0x20051000200500007004d0002004a00010049000200480001004700020046,
    0x1006c0002006b0001006400010062000100600006005e0002005300020052,
    0x10074000200730001007200020071000100700002006f0001006e0002006d,
    0x2007f0002007e0002007d0002007c0001007b0001007a0003007800020075,
    0x2009700010096000300920001008f0001008d0001008b0001008900020087,
    0x2009f0001009e0002009d0001009c0002009b0001009a0002009900010098,
    0x100a9000100a8000200a7000200a6000400a4000100a2000200a1000100a0,
    0x100bf000200bc000200ba000200b8000200b6000700b3000100ab000100aa,
    0x100c7000200c6000100c5000200c4000100c3000200c2000100c1000200c0,
    0x100cf000200ce000100cd000200cc000100cb000200ca000100c9000200c8,
    0x100d7000200d6000100d5000200d4000100d3000200d2000100d1000200d0,
    0x100df000200de000100dd000200dc000100db000200da000100d9000200d8,
    0x60002000200e6000100e5000200e4000100e3000200e2000100e1000200e0,
    0x100200002001f0001001e0002001d0001001c0002001b0001001a00070009,
    0x20036000200340001002a0001002900010028000100270008002400020021,
    0x10047000200460001004500020044000100430008003e0002003a00020038,
    0x200530002005200020051000200500007004d0002004a0001004900020048,
    0x1006e0002006d0001006c0002006b0001006400010062000100600006005e,
    0x100760002007500010074000200730001007200020071000100700002006f,
    0x200800002007f0002007e0002007d0002007c0001007b0001007a00050078,
    0x2009700010096000500920001008f0001008d0001008b0001008900020087,
    0x2009f0001009e0002009d0001009c0002009b0001009a0002009900010098,
    0x100a8000200a7000200a6000600a4000200a3000100a2000200a1000100a0,
    0x200ba000200b8000200b6000700b3000100ac000100ab000100aa000100a9,
    0x100c5000200c4000100c3000200c2000100c1000200c0000100bf000200bc,
    0x100cd000200cc000100cb000200ca000100c9000200c8000100c7000200c6,
    0x100d5000200d4000100d3000200d2000100d1000200d0000100cf000200ce,
    0x100dd000200dc000100db000200da000100d9000200d8000100d7000200d6,
    0x100e5000200e4000100e3000200e2000100e1000200e0000100df000200de,
    0x1001c0002001b0001001a0007000900060002000200e8000100e7000200e6,
    0x10027000800240001002200020021000100200002001f0001001e0002001d,
    0x2003c0002003a0002003800020036000200340001002a0001002900010028,
    0x100490002004800010047000200460001004500020044000100430008003e,
    0x100600006005e000200530002005200020051000200500007004d0002004a,
    0x100700002006f0001006e0002006d0001006c0002006b0001006400010062,
    0x5007800020077000100760002007500010074000200730001007200020071,
    0x20087000200800002007f0002007e0002007d0002007c0001007b0001007a,
    0x200970001009600050092000100910001008f0001008d0001008b00010089,
    0x2009f0001009e0002009d0001009c0002009b0001009a0002009900010098,
    0x100a8000200a7000200a6000600a4000200a3000100a2000200a1000100a0,
    0x200ba000200b8000200b6000700b3000100ac000100ab000100aa000100a9,
    0x100c5000200c4000100c3000200c2000100c1000200c0000100bf000200bc,
    0x100cd000200cc000100cb000200ca000100c9000200c8000100c7000200c6,
    0x100d5000200d4000100d3000200d2000100d1000200d0000100cf000200ce,
    0x100dd000200dc000100db000200da000100d9000200d8000100d7000200d6,
    0x100e5000200e4000100e3000200e2000100e1000200e0000100df000200de,
    0x1005e0002005a0001004b000200ea000100e9000200e8000100e7000200e6,
    0x200ec000100be000100860002006a]
  kh := 0xa5
  kφ := 5
  frees := []
  pairs := [
    (-1, ⟨[(91, 4), (103, 1), (107, 3), (113, -4), (125, -3), (156, 3), (193, -1), (228, 1),
       (238, -4), (255, 4)],
      ofLimbs [
        0x1100adb6afd416492110030000280004440000020688484848481158181,
        0x2eeeef0cccce401],
      ofLimbs [
        0x2000000000000000000000000000100010000000000000000000000000004,
        0x2000000000000000000000000000200000000000000020000000400000002,
        0x2000000000000000000020000000000020000000000000000000200000000,
        0x2000000000000000000020000000000020000000000000000000200000000,
        0x20000000000000000000000000003000100000002000000000000,
        0x0,
        0x200000000000000010000000000000004000000000000000000000000,
        0x1000000000000000000000000000000000000000000000000000000000000,
        0x30000,
        0x300010000000000000000,
        0x2000000000002000000000002000000000000000000010000000000000002,
        0x200000000000000000000000100000002000200000000000200000000,
        0x200020000000200000002000000020002000200020002000200000004,
        0x200000002000000020002000000020002000000020002,
        0x200000000000000020000000000000000,
        0x0,
        0x1000100010000000000020000000000000000000000000000000000000002,
        0x1000100000000000100010000000000010001000000000001000100000000,
        0x1000100010000000100010001000000010001000100010000000000000000,
        0x2000000010001000100000001000100010000]⟩),
    (1, ⟨[(91, -2), (94, 1), (103, -1), (113, 2), (116, -1), (170, -1), (182, 1), (193, 1),
       (228, -1), (238, 2), (255, -2)],
      ofLimbs [
        0x20000000001416492110030000280004440000000680404040400058181,
        0x1fffe03fffc0000],
      ofLimbs [
        0x2000000000000000000000000000100010000000000000000000000000004,
        0x400000002,
        0x20000000000000000000000000000000200000000,
        0x20000000000000000000000000000000200000000,
        0x3000100000002000000000000,
        0x0,
        0x200000000000000010000000000000004000000000000000000000000,
        0x1000000000000000000000000000000000000000000000000000000000000,
        0x30000,
        0x300010000000000000000,
        0x2000000000002000000000002000000000000000000010000000000000002,
        0x200000000000000000000000100000002000200000000000200000000,
        0x4,
        0x0,
        0x1000000000000000000000000000000000000,
        0x0,
        0x0,
        0x7000700050005000500050003000300030003000100010001000100000000,
        0x3000300030001000100010001000000000000000000000000000000070007,
        0x700070007000700050005000500050003]⟩),
    (-1, ⟨[(91, 1), (107, 1), (113, -1), (125, -1), (156, 1), (238, -1), (255, 1)],
      ofLimbs [
        0xa492a1500adb6afd41649211003000028000454000002068a4a4a4a4a5558199,
        0x3f79ffbf7bff501],
      ofLimbs [
        0x3000000000000000000000000000400040000000000010001000000000007,
        0x7000000020000000000020000000700000002000000070000000700000003,
        0x7000000020000000000030000000000070000000200000000000300000000,
        0x7000000020000000000030000000000070000000200000000000300000000,
        0x50000000000000000000000000008000400000003000000000000,
        0x0,
        0x300000000000000040000000100000007000000000000000000000000,
        0x4000000000000000000000000000000000000000000000000000000000000,
        0x80000,
        0x800040000000000000000,
        0x3000000000003000000000003000000000000000000040000000000000003,
        0x300000000000000000000000400000003000300000000000300000000,
        0x700070000000700000007000000070007000700070005000700000007,
        0x500000007000000070007000000070007000000070007,
        0x2000000020000000000000000000300000002000000070000000000000000,
        0x2000000020000000000020000000000020000000000020000000000020000,
        0x6000400060001000000070000000200000000000000000000000000000003,
        0x1000300070007000000010005000500020000000300030004000200010001,
        0x2000000000003000400020002000100060004000400060001000000090009,
        0x7000900010003000300070000000100010005]⟩)]
  bcells := []

/-- Level 3: the chains with 3 points. -/
def lv3 : FLevel where
  nl := 0xee
  mt := ofLimbs [
    0x20200000000200000000810000000008000000040800000000400000001,
    0x8000000020100000000200000001008000000010000000040400000000400,
    0x1000000008000000040080000000400000001004000000010000000080200000,
    0x1000800000010000000040040000000400000002002000000020000000080,
    0x400000001000400000010000000080020000000800000002001000000020000,
    0x4000000400000001000200000020000000000410000000800000004000800000,
    0x8004000000080000000200200000001000000008010000000080000000200,
    0x400002000000100000000400100000008000000000108000000100000,
    0x800000004000001000040000000100000080000200000001000004000010,
    0x10040000000100000000800200000001000000040010000000040000002,
    0x2008200000001000000000410000000040000000020080000000400,
    0x8000000000001000004400000000000000800220000000000000010011000000,
    0x44000000000800000002200000000004000000110000000000020000008,
    0x4028000000000000000081400000000000000001088000000010000,
    0x80014000000000000001000a00000000000000020050000000,
    0x14000000000000100000a000000000000020000500000000000000400028,
    0x10000000a0000000000020000005000000000000400000280000000000008,
    0x20000000050000000000400000002800000000008000000140000000,
    0x2008000000010000000080400000000800000002014000000001000000000a0,
    0x800400000008000000020020000000100000000801000000008000000,
    0x100000000400000200000800000004000010000040000000100000800000010,
    0x2000800000004000000100040000000100000008000200000001000000400,
    0x2000000001040000000000000200080200000001000000004010000000040000,
    0x1000840000000000000020042000000000000000402080000000,
    0x8400000000008000000420000000000040000021000000000000200001080,
    0x104800000000000000002210000000020000000010800000000100000,
    0x2002400000000000000040120000000000000000809000000000,
    0x24000000000000040001200000000000000800090000000000000010004800,
    0x40000012000000000000800000900000000000010000048000000000000200,
    0x800000009000000000010000000480000000000200000024000000000,
    0x1100000000010000000044800000000200000000240000000004000000012000,
    0x100080000000020000000104000000001000000004200000000020000000,
    0x80000000400040000004000000010002000000080000000400100000004000,
    0x400002000000008000020000010000000080001000000800000002000080000,
    0x8000000200010000000080000010000800000002000000800004000000020000,
    0x80000000100800000002000000008004000000020000000400200000000,
    0x1080000000000000200084000000000000000104200000000000000002201000,
    0x2000000840000000000010000042000000000000080002100000000000001000,
    0x2420000000008000000021000000000040000001080000000000,
    0x4400000000000000040220000000000000000811000000000000000010880000,
    0x40002200000000000000800110000000000000010008800000000000000200,
    0x800001100000000000010000088000000000000200004400000000000,
    0x1000000000010000000880000000000200000044000000000004000002200000,
    0x88800000000200000000440000000004000000022000000000080000001,
    0x40000000208000000002000000008400000000040000000220000000002000,
    0x8000000020004000000100000000800200000008000000020010000000,
    0x4000040000008000000040002000000400000001000100000010000000080008,
    0x40000020000400000001000001000002000000010000080000100000000,
    0x400000001000000010002000000010000000800100000000400000040000800,
    0x200104000000000000000108200000000000000002400800000004000000020,
    0x10000082000000000000080004100000000000001000208000000000000,
    0x8000000041000000000040000002080000000000200000104000000,
    0x40420000000000000000821000000000000000011080000000000000000282,
    0x800210000000000000010010800000000000000200840000000000000,
    0x10000108000000000000200008400000000000004000420000000,
    0x1080000000000200000084000000000004000004200000000000080000210,
    0x200000000840000000004000000042000000000080000002100000000001000,
    0x200000000800800000008000000040040000000400000001001080000000,
    0x8000000200000001000400000010000000040020000000400000002001000,
    0x40004000000400000001000200000010000000080010000000800000002,
    0x10000000040002000000400000002000100000020000000080008000000800,
    0x20000010000000080001000000800000002000080000020000000100004000,
    0x2000010000020000000080000800000800000004000040000040000000100,
    0x800000002000008000020000000100000400001000000004000020000040000,
    0x80000800000004000004000040000000100000200001000000008000010000,
    0x100000040001000000004000002000040000000200000100002000000008000,
    0x100000020001000000008000001000080000000200000080002000000,
    0x200040000000200000010002000000008000000800080000000400000040004,
    0x8000000100080000000200000008002000000010000000400100000000400000,
    0x8000000080080000000400000004004000000010000000200100000000,
    0x802000000010000000040100000000400000002004000000020000000100200,
    0x20100000000400000001008000000000000040]
  ft := ofLimbs [
    0x5007200680004007100680003007100670002007000670001007000660000,
    0x6b000a0074006b00090074006a00080073006a000700730069000600720069,
    0x77006e000f0077006d000e0076006d000d0076006c000c0075006c000b0075,
    0xb0093007d000a0079006f00130079006600120078006f00110078006e0010,
    0x8500200095008100130095007a001200940080000f0094007f000e0093007e,
    0x98008c00310098008b00300097008900290097008800280096008600210096,
    0x45009b007d0044009a00920041009a009100400099008f00390099008e0038,
    0x8f004a009b008c0049009b00890048009b00860047009b00810046009b007f,
    0x9c007e0058009c007c0057009c007b0056009c007a0055009b0092004b009b,
    0x5e009c0085005d009c0084005c009c0083005b009c0082005a009c00800059,
    0x8e0063009c008d0062009c008b0061009c008a0060009c0088005f009c0087,
    0xb700a1000c00b600a0000900b6009f0008009c00910065009c00900064009c,
    0x2a00b900aa002300b900a9002200b800a4001100b800a3001000b700a2000d,
    0xb3003b00bc00b2003a00bb00b0003300bb00af003200ba00ad002b00ba00ac,
    0xbe00a4004600be00a2004500be00a0004400bd00b5004300bd00a5004200bc,
    0x5500be00b5004b00be00b2004a00be00af004900be00ac004800be00a90047,
    0xa5005a00bf00a3005900bf00a1005800bf009f005700bf009e005600bf009d,
    0xbf00ab005f00bf00aa005e00bf00a8005d00bf00a7005c00bf00a6005b00bf,
    0x6500bf00b3006400bf00b1006300bf00b0006200bf00ae006100bf00ad0060,
    0xc7001400db00c3000500db00c2000400da00c1000100da00c0000000bf00b4,
    0xde00cd001f00de00cc001e00dd00ca001900dd00c9001800dc00c8001500dc,
    0x3700e100d5003600e000d3002f00e000d2002e00df00d0002700df00cf0026,
    0xc8004e00e300c3004d00e300c1004c00e200d9003f00e200d8003e00e100d6,
    0xe300d5005300e300d2005200e300cf005100e300cc005000e300ca004f00e3,
    0x5900e400c5005800e400c4005700e400c2005600e400c0005500e300d80054,
    0xce005e00e400cd005d00e400cb005c00e400c9005b00e400c7005a00e400c6,
    0xe400d6006300e400d4006200e400d3006100e400d1006000e400d0005f00e4,
    0x7010000e8000600ff00e7000300ff00e6000200e400d9006500e400d70064,
    0xf0001c010200f0001b010200ef001a010100ee0017010100ed0016010000e9,
    0x10500f7002d010500f6002c010400f40025010400f30024010300f1001d0103,
    0x4d010800e6004c010700fd003d010700fc003c010600fa0035010600f90034,
    0xf70052010800f40051010800f10050010800ef004f010800ed004e010800e8,
    0x10900e90057010900e70056010900e50055010800fd0054010800fa00530108,
    0x5d010900f0005c010900ee005b010900ec005a010900eb0059010900ea0058,
    0xf90062010900f80061010900f60060010900f5005f010900f3005e010900f2,
    0x122010b00150122010a0014010900fe0065010900fc0064010900fb00630109,
    0x1b0125010d001a0124010d00190124010c00180123010c00170123010b0016,
    0x110002001270110001f0127010f001e0126010f001d0126010e001c0125010e,
    0x12a01130025012a011200240129011200230129011100220128011100210128,
    0x2b012d0115002a012c01150029012c01140028012b01140027012b01130026,
    0x1180030012f0118002f012f0117002e012e0117002d012e0116002c012d0116,
    0x132011b00350132011a00340131011a00330131011900320130011900310130,
    0x3b0135011d003a0134011d00390134011c00380133011c00370133011b0036,
    0x120004001370120003f0137011f003e0136011f003d0136011e003c0135011e,
    0x139012100430139010a00420138012100410138]
  hoff := 0
  hent := 0
  kh := 0
  kφ := 5
  frees := []
  pairs := []
  bcells := [
    ⟨[(0, 1), (1, -1), (2, 2), (3, 2), (4, -2), (5, 2), (6, -2), (7, 2), (8, -2),
      (9, 2), (10, 1), (11, -1), (12, 1), (13, -1), (14, 1), (15, -1), (16, 1),
      (17, -1), (18, -1), (19, 1), (20, -1), (21, 1), (22, -1), (23, 1), (24, 1),
      (25, -1), (36, -2), (37, 1), (38, 1), (44, -1), (47, -1), (48, -1), (61, 2),
      (62, -2), (63, -1), (64, 1), (65, -1), (66, 1), (77, 2), (78, -1), (79, -1),
      (87, -2), (88, 1), (89, 1), (102, -1), (103, 1), (104, 2), (105, -2), (120, -2),
      (121, 2), (129, 1), (130, -2), (146, -2), (147, -2), (148, 2), (149, -2),
      (164, 2), (165, -2), (174, 2), (175, 2), (179, -4)],
     0x200000000000000000000000000200000000000000000000000000000000,
     ofLimbs [
       0x0,
       0x0,
       0x0,
       0x0,
       0x0,
       0x0,
       0x0,
       0x0,
       0x20000,
       0x0,
       0x0,
       0x0,
       0x0,
       0x0,
       0x30000000000000000000000000000000000000000000000000000]⟩,
    ⟨[(2, 1), (3, 1), (4, -1), (5, 1), (6, -1), (7, 1), (8, -1), (61, 1), (87, -1),
      (94, 1), (104, 1), (105, -1), (120, -1), (121, 1), (130, -1), (146, -1),
      (147, -1), (148, 1), (149, -1), (164, 1), (165, -1), (174, 1), (175, 1), (179, -2)],
     0x200000000000000080000000000200000000000000000000000000000000,
     ofLimbs [
       0x0,
       0x0,
       0x0,
       0x0,
       0x0,
       0x0,
       0x0,
       0x0,
       0x30000,
       0x0,
       0x2000000000000000000000000000000000000000000000000000000000000,
       0x0,
       0x0,
       0x0,
       0xa0000000000000000000000000000000000000000000000000000]⟩,
    ⟨[(0, 2), (1, -2), (2, 2), (3, -1), (4, 1), (5, -1), (6, 1), (7, -1), (8, 1),
      (9, -1), (10, 2), (11, -2), (12, 2), (13, -2), (14, 2), (15, -2), (16, 2),
      (17, -2), (18, -2), (19, 2), (20, -2), (21, 2), (22, -2), (23, 2), (24, 2),
      (25, -2), (26, -1), (27, 1), (28, -1), (29, 1), (30, -1), (31, 1), (32, -1),
      (33, 1), (34, -1), (35, 1), (36, 1), (37, 2), (38, 2), (39, -1), (40, -1),
      (41, -1), (42, -1), (43, -1), (44, -2), (47, -2), (48, -2), (52, 1), (54, 1),
      (56, 1), (58, 1), (60, 1), (61, -1), (62, 1), (63, -2), (64, 2), (65, -2),
      (66, 2), (67, -1), (68, 1), (69, -1), (70, 1), (71, -1), (72, 1), (73, -1),
      (74, 1), (75, 1), (76, -1), (77, -1), (78, -2), (79, -2), (80, 1), (81, 1),
      (82, 1), (83, 1), (84, 1), (87, 1), (88, 2), (89, 2), (90, -1), (94, -1),
      (96, -1), (98, -1), (100, -1), (102, -2), (103, 2), (104, -1), (105, 1),
      (106, -1), (107, 1), (108, -1), (109, 1), (110, -1), (111, 1), (112, -1),
      (113, 1), (114, -1), (115, 1), (116, -1), (117, 1), (118, -1), (119, 1),
      (120, -2), (121, -1), (122, -1), (123, -1), (124, 1), (125, 1), (126, 1),
      (127, 1), (128, 1), (129, 2), (130, 1), (134, 1), (135, 1), (137, -1), (139, -1),
      (141, -1), (143, -1), (145, -1), (146, -2), (147, 1), (148, -1), (149, 1),
      (150, -1), (151, 1), (152, -1), (153, 1), (154, -1), (155, 1), (156, -1),
      (157, 1), (158, -1), (159, 1), (160, -1), (161, 1), (162, -1), (163, 1), (164, 2),
      (165, 1), (166, 1), (167, 1), (168, -1), (169, -1), (170, -1), (171, -1),
      (172, -1), (174, -1), (175, -1), (179, -2), (182, 1), (184, 1), (186, 1),
      (188, 1), (190, 1), (191, -1), (192, 1), (193, -1), (194, 1), (195, -1), (196, 1),
      (197, -1), (198, 1), (199, -1), (200, 1), (201, -1), (202, 1), (203, -1),
      (204, 1), (205, -1), (206, 1), (207, -1), (208, 1), (209, -1), (210, 1),
      (211, -1), (212, 1), (213, -1), (214, 1), (215, -1), (216, 1), (217, -1),
      (218, 1), (219, -1), (220, 1), (221, -1), (222, 1), (223, -1), (224, 1),
      (225, -1), (226, 1), (227, -1), (228, 1), (229, -1), (230, 1), (231, -1),
      (232, 1), (233, -1), (234, 1), (235, -1), (236, -1), (237, 1)],
     0x200000000000000000000000000000000000000000000000000000000000,
     ofLimbs [
       0x0,
       0x0,
       0x0,
       0x0,
       0x0,
       0x0,
       0x0,
       0x0,
       0x0,
       0x0,
       0x0,
       0x0,
       0x0,
       0x0,
       0x20000000000000000000000000000000000000000000000000000]⟩]

/-- The certificate. -/
def cert : FCert := ⟨13, [lv0, lv1, lv2, lv3]⟩

theorem top_ok : topOK code (llen cert.levels) = true := by decide +kernel

theorem valid_ok : lall (validT code) (allTuples code) = true := by decide +kernel

theorem bcells_ok : Nat.beq (llen (cert.lvl 0).bcells) 0 = true := by decide +kernel

theorem tuples_ok_0 : tuplesOK code (cert.lvl (0 - 1)) (cert.lvl 0) 0 = true := by
  decide +kernel

theorem tuples_ok_1 : tuplesOK code (cert.lvl (1 - 1)) (cert.lvl 1) 1 = true := by
  decide +kernel

theorem tuples_ok_2 : tuplesOK code (cert.lvl (2 - 1)) (cert.lvl 2) 2 = true := by
  decide +kernel

theorem tuples_ok_3 : tuplesOK code (cert.lvl (3 - 1)) (cert.lvl 3) 3 = true := by
  decide +kernel

theorem tuples_upto_1 : allBelow 1 (fun L ↦ tuplesOK code (cert.lvl (L - 1)) (cert.lvl L) L) =
    true :=
  allBelow_succ tuples_ok_0 allBelow_zero

theorem tuples_upto_2 : allBelow 2 (fun L ↦ tuplesOK code (cert.lvl (L - 1)) (cert.lvl L) L) =
    true :=
  allBelow_succ tuples_ok_1 tuples_upto_1

theorem tuples_upto_3 : allBelow 3 (fun L ↦ tuplesOK code (cert.lvl (L - 1)) (cert.lvl L) L) =
    true :=
  allBelow_succ tuples_ok_2 tuples_upto_2

theorem tuples_upto_4 : allBelow 4 (fun L ↦ tuplesOK code (cert.lvl (L - 1)) (cert.lvl L) L) =
    true :=
  allBelow_succ tuples_ok_3 tuples_upto_3

theorem global_ok : cert.globalOK code = true :=
  Bool.and_intro (Bool.and_intro (Bool.and_intro top_ok valid_ok) bcells_ok) tuples_upto_4

theorem level_ok_0 : cert.levelOK 0 = true := by decide +kernel

theorem rows_ok_0_0 : cert.rowsOK 0 0 1 = true := by decide +kernel

theorem rows_ok_0 : cert.rowsOK 0 0 1 = true :=
  rows_ok_0_0

theorem level_ok_1 : cert.levelOK 1 = true := by decide +kernel

theorem rows_ok_1_0 : cert.rowsOK 1 0 77 = true := by decide +kernel

theorem rows_ok_1 : cert.rowsOK 1 0 77 = true :=
  rows_ok_1_0

theorem level_ok_2 : cert.levelOK 2 = true := by decide +kernel

theorem rows_ok_2_0 : cert.rowsOK 2 0 314 = true := by decide +kernel

theorem rows_ok_2 : cert.rowsOK 2 0 314 = true :=
  rows_ok_2_0

theorem level_ok_3 : cert.levelOK 3 = true := by decide +kernel

theorem rows_ok_3_0 : cert.rowsOK 3 0 238 = true := by decide +kernel

theorem rows_ok_3 : cert.rowsOK 3 0 238 = true :=
  rows_ok_3_0

theorem levels_upto_1 : allBelow 1 (fun L ↦ cert.levelOK L && cert.rowsOK L 0 (cert.lvl L).nl) =
    true :=
  allBelow_succ (Bool.and_intro level_ok_0 rows_ok_0) allBelow_zero

theorem levels_upto_2 : allBelow 2 (fun L ↦ cert.levelOK L && cert.rowsOK L 0 (cert.lvl L).nl) =
    true :=
  allBelow_succ (Bool.and_intro level_ok_1 rows_ok_1) levels_upto_1

theorem levels_upto_3 : allBelow 3 (fun L ↦ cert.levelOK L && cert.rowsOK L 0 (cert.lvl L).nl) =
    true :=
  allBelow_succ (Bool.and_intro level_ok_2 rows_ok_2) levels_upto_2

theorem levels_upto_4 : allBelow 4 (fun L ↦ cert.levelOK L && cert.rowsOK L 0 (cert.lvl L).nl) =
    true :=
  allBelow_succ (Bool.and_intro level_ok_3 rows_ok_3) levels_upto_3

/-- All the checks. -/
theorem ok : cert.ok code = true :=
  Bool.and_intro global_ok levels_upto_4

theorem low_ok : lall Block.lowOK (cert.toCert code).blocks = true := by decide +kernel

theorem values : HomologyValues.ofCert (cert.toCert code) = ⟨true, true, true, true⟩ := by
  decide +kernel

/-- The homology values of the space. -/
theorem agrees : (⟨true, true, true, true⟩ : HomologyValues).Agrees code.Space :=
  values ▸ HomologyValues.agrees_ofCert (FCert.sound ok) low_ok

end Icosahedral
end TopologyByExample.FinitePoset.HomologyCert

end

end _Consolidated_006

-- Source: TopologyByExample.Wip.FiniteT0FullWedgeHomology
section _Consolidated_007

/-!
# Homology of a wedge along an open point

If `W` is the union of open sets `A` and `B` meeting exactly in a point, the Mayer–Vietoris
sequence of the cover `{A, B}` shows that the inclusions induce an isomorphism
`H_n(A) × H_n(B) ≅ H_n(W)` in every positive degree `n`, with any coefficient ring. In degree one
this uses that the point includes injectively into `A` on `H_0`, since it is a retract of `A`.

## Main results

* `TopologyByExample.Wedge.IsOpenWedge.bijective_mayerVietorisOut`: the sum of the maps induced
  by the inclusions is bijective in positive degrees.
* `TopologyByExample.Wedge.IsOpenWedge.singularHomologyEquiv`: the resulting linear equivalence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology CategoryTheory

namespace TopologyByExample.Wedge.IsOpenWedge

universe u

variable {W : Type u} [TopologicalSpace W] {A B : Set W} {p : W}

/-- The two pieces of an open wedge meet in a single point. -/
theorem subsingleton_inter (h : IsOpenWedge A B p) : Subsingleton (A ∩ B : Set W) := by
  rw [h.inter_eq]
  infer_instance

/-- The intersection of the pieces has no positive-degree homology. -/
theorem subsingleton_singularHomology_inter (h : IsOpenWedge A B p) (R : Type) [CommRing R]
    {n : ℕ} (hn : 1 ≤ n) : Subsingleton (SingularHomology R (A ∩ B : Set W) n) := by
  have := h.subsingleton_inter
  exact totallyDisconnected_singularHomology_subsingleton R hn

/-- The wedge point includes injectively into the first piece on homology. -/
theorem injective_singularHomologyMap_inter (h : IsOpenWedge A B p) (R : Type) [CommRing R]
    (n : ℕ) : Function.Injective (singularHomologyMap R (mvInclUVToU A B) n) := by
  have := h.subsingleton_inter
  let r : C(A, (A ∩ B : Set W)) := ContinuousMap.const _ ⟨p, h.mem_inter⟩
  have hr : r.comp (mvInclUVToU A B) = ContinuousMap.id _ :=
    ContinuousMap.ext fun _ ↦ Subsingleton.elim _ _
  intro x y hxy
  have hx : singularHomologyMap R r n (singularHomologyMap R (mvInclUVToU A B) n x) = x := by
    rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, hr, singularHomologyMap_id,
      ConcreteCategory.id_apply]
  have hy : singularHomologyMap R r n (singularHomologyMap R (mvInclUVToU A B) n y) = y := by
    rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, hr, singularHomologyMap_id,
      ConcreteCategory.id_apply]
  rw [← hx, ← hy, hxy]

/-- In positive degrees the sum of the maps induced by the inclusions of the pieces is
bijective. -/
theorem bijective_mayerVietorisOut (h : IsOpenWedge A B p) (R : Type) [CommRing R] (n : ℕ) :
    Function.Bijective (mayerVietorisOut R A B (n + 1)) := by
  have hA := h.isOpen_left
  have hB := h.isOpen_right
  have hAB := h.union_eq
  constructor
  · rw [injective_iff_map_eq_zero]
    intro x hx
    obtain ⟨y, rfl⟩ := (mayerVietoris_exact_mid R hA hB hAB (n + 1) x).1 hx
    have := h.subsingleton_singularHomology_inter R (n := n + 1) (by omega)
    rw [Subsingleton.elim y 0, map_zero]
  · intro z
    refine (mayerVietoris_exact_right R hA hB hAB n z).1 ?_
    cases n with
    | zero =>
      apply h.injective_singularHomologyMap_inter R 0
      have h0 := (mayerVietoris_exact_left R hA hB hAB 0
        (mayerVietorisBoundary R hA hB hAB 0 z)).2 ⟨z, rfl⟩
      rw [mayerVietorisIn_apply, Prod.ext_iff] at h0
      exact h0.1.trans (map_zero _).symm
    | succ n =>
      have := h.subsingleton_singularHomology_inter R (n := n + 1) (by omega)
      exact Subsingleton.elim _ _

/-- The homology of an open wedge in a positive degree is the product of the homology of its
pieces. -/
def singularHomologyEquiv (h : IsOpenWedge A B p) (R : Type) [CommRing R] (n : ℕ) :
    (SingularHomology R A (n + 1) × SingularHomology R B (n + 1)) ≃ₗ[R]
      SingularHomology R W (n + 1) :=
  LinearEquiv.ofBijective _ (h.bijective_mayerVietorisOut R n)

end TopologyByExample.Wedge.IsOpenWedge

end

end _Consolidated_007

end _Consolidated_002

-- Source: TopologyByExample.Slices.FiniteT0.PromotedCorePart04
section _Consolidated_003

/-!
# `TopologyByExample.Slices.FiniteT0.PromotedCorePart04`

Consolidated from 1 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Wip.FiniteT0ReductionQuillenCertificates
section _Consolidated_001

/-!
# Weak elimination certificates for cover contractions

A weak elimination sequence reduces a poset to a point by deleting vertices with
contractible strict lower or upper sets. Such sequences certify the hypotheses
of the fibre theorem for the changing inverse ideals of a cover contraction.
Principal ideals need no sequence, since they have a greatest vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology ContinuousMap
open TopologyByExample.McCord.Realization

namespace TopologyByExample.FinitePoset

universe u

variable {α : Type u} [PartialOrder α] [Finite α]

/-- The order realization is unchanged by passing to the opposite order. -/
def finiteRealizationDual (α : Type*) [PartialOrder α] [Finite α] :
    OfFinite α ≃ₜ OfFinite αᵒᵈ := by
  let : Fintype α := Fintype.ofFinite α
  let : Fintype αᵒᵈ := Fintype.ofFinite αᵒᵈ
  exact congr (Equiv.refl _) fun _ _ ↦ or_comm

/-- The realization of a principal lower ideal is contractible. -/
theorem contractibleSpace_Iic_realization (a : α) : ContractibleSpace (OfFinite (Iic a)) := by
  let : Fintype ↑(Iic a) := Fintype.ofFinite ↑(Iic a)
  have hc : ContractibleSpace (WithUpperSet ↑(Iic a)) := by
    let b : WithUpperSet ↑(Iic a) := WithUpperSet.toUpperSet ⟨a, le_rfl⟩
    apply (contractible_iff_id_nullhomotopic _).2
    refine ⟨b, (homotopicRel_of_le (f := ContinuousMap.id _) (g := ContinuousMap.const _ b)
      fun x ↦ ?_).homotopic.symm⟩
    exact (WithUpperSet.ofUpperSet x).property
  exact contractibleSpace_of_upperSet

/-- The realization of a principal upper filter is contractible. -/
theorem contractibleSpace_Ici_realization (a : α) : ContractibleSpace (OfFinite (Ici a)) := by
  let : Fintype ↑(Ici a) := Fintype.ofFinite ↑(Ici a)
  have hc : ContractibleSpace (WithUpperSet ↑(Ici a)) :=
    contractibleSpace_of_forall_specializes (WithUpperSet.toUpperSet ⟨a, le_rfl⟩) fun x ↦
      Topology.IsUpperSet.specializes_iff_le.mpr (WithUpperSet.ofUpperSet x).property
  exact contractibleSpace_of_upperSet

/-- Deleting a point with contractible strict upper realization preserves the homotopy type. -/
def homotopyEquivDeleteOfContractibleUpper (a : α)
    (h : ContractibleSpace (OfFinite (Ioi a))) :
    OfFinite α ≃ₕ OfFinite ↑(({a} : Set α)ᶜ) := by
  let b := OrderDual.toDual a
  let : Fintype αᵒᵈ := Fintype.ofFinite αᵒᵈ
  let : Fintype ↑(Iio b) := Fintype.ofFinite ↑(Iio b)
  let : Fintype ↑(({b} : Set αᵒᵈ)ᶜ) := Fintype.ofFinite ↑(({b} : Set αᵒᵈ)ᶜ)
  have hi : ContractibleSpace (OfFinite (Iio b)) := by
    change ContractibleSpace (OfFinite (↑(Ioi a))ᵒᵈ)
    exact (Homeomorph.contractibleSpace_iff (finiteRealizationDual ↑(Ioi a))).mp h
  let d : OfFinite αᵒᵈ ≃ₕ OfFinite ↑(({b} : Set αᵒᵈ)ᶜ) :=
    homotopyEquivDeleteOfContractibleLower b hi
  let e : OfFinite ↑(({a} : Set α)ᶜ) ≃ₜ OfFinite ↑(({b} : Set αᵒᵈ)ᶜ) :=
    finiteRealizationDual ↑(({a} : Set α)ᶜ)
  exact ((finiteRealizationDual α).toHomotopyEquiv.trans d).trans e.symm.toHomotopyEquiv

/-- The complement of a point in an induced poset, flattened to a subset of the
original poset. -/
def deleteFlatten (s : Set α) (x : s) :
    ↑(({x} : Set s)ᶜ) ≃o ↑(s \ {x.val}) where
  toFun a := ⟨a.val.val, a.val.property, fun h ↦ a.property (Subtype.ext h)⟩
  invFun a := ⟨⟨a.val, a.property.1⟩, fun h ↦ a.property.2 (congrArg Subtype.val h)⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_rel_iff' := Iff.rfl

/-- Elimination of an induced subposet down to a point by weak vertices. Each
removed vertex has a contractible strict lower or upper finite space. -/
inductive WeaklyDismantlesToPoint : Set α → Prop
  | singleton (a : α) : WeaklyDismantlesToPoint {a}
  | erase {s : Set α} (x : s) (h : ContractibleSpace (WithUpperSet ↑(Iio x)) ∨
      ContractibleSpace (WithUpperSet ↑(Ioi x)))
      (rest : WeaklyDismantlesToPoint (s \ {x.val})) : WeaklyDismantlesToPoint s

theorem WeaklyDismantlesToPoint.contractibleSpace_realization {s : Set α}
    (h : WeaklyDismantlesToPoint s) : ContractibleSpace (OfFinite s) := by
  classical
  induction h with
  | singleton a =>
    let : Fintype ↑({a} : Set α) := Fintype.ofFinite ↑({a} : Set α)
    have : Unique ↑({a} : Set α) :=
      ⟨⟨⟨a, rfl⟩⟩, fun x ↦ Subtype.ext x.property⟩
    have : Unique (WithUpperSet ↑({a} : Set α)) := inferInstanceAs (Unique ↑({a} : Set α))
    have : ContractibleSpace (WithUpperSet ↑({a} : Set α)) := by infer_instance
    exact contractibleSpace_of_upperSet
  | @erase s x hx _ ih =>
    let e := ofFiniteCongr (deleteFlatten s x)
    have hrest : ContractibleSpace (OfFinite ↑(({x} : Set s)ᶜ)) :=
      (Homeomorph.contractibleSpace_iff e).mpr ih
    let : Fintype s := Fintype.ofFinite s
    let : Fintype ↑(Iio x) := Fintype.ofFinite ↑(Iio x)
    let : Fintype ↑(Ioi x) := Fintype.ofFinite ↑(Ioi x)
    let : Fintype ↑(({x} : Set s)ᶜ) := Fintype.ofFinite ↑(({x} : Set s)ᶜ)
    have hd : Nonempty (OfFinite s ≃ₕ OfFinite ↑(({x} : Set s)ᶜ)) := by
      rcases hx with hl | hu
      · exact ⟨homotopyEquivDeleteOfContractibleLower x contractibleSpace_of_upperSet⟩
      · exact ⟨homotopyEquivDeleteOfContractibleUpper x contractibleSpace_of_upperSet⟩
    exact (CWComplexes.contractibleSpace_iff_of_homotopyEquiv hd.some).mpr hrest

variable {β : Type u} [PartialOrder β] [Finite β]

/-- The dual fibre criterion, using inverse principal upper filters. -/
def homotopyEquivOfContractibleUpperFilters (f : α →o β)
    (hf : ∀ b : β, ContractibleSpace (OfFinite (f ⁻¹' Ici b))) :
    OfFinite α ≃ₕ OfFinite β := by
  let f' : αᵒᵈ →o βᵒᵈ := OrderHom.dual f
  have hd (b : βᵒᵈ) : ContractibleSpace (OfFinite (f' ⁻¹' Iic b)) := by
    change ContractibleSpace (OfFinite (↑(f ⁻¹' Ici (OrderDual.ofDual b)))ᵒᵈ)
    exact (Homeomorph.contractibleSpace_iff (finiteRealizationDual _)).mp (hf _)
  exact ((finiteRealizationDual α).toHomotopyEquiv.trans
    (FibreTheorem.homotopyEquiv f' hd)).trans (finiteRealizationDual β).symm.toHomotopyEquiv

namespace CoverContraction

variable {a b : α} (h : a ⋖ b)

instance : Finite (CoverContraction h) := inferInstanceAs (Finite {x : α // x ≠ b})

/-- Only unions of principal ideals at vertices strictly above the lower
endpoint and outside the upper endpoint's filter need certificates. -/
def homotopyEquivOfContractibleChangedLower
    (hc : ∀ y, a < y → ¬ b ≤ y → ContractibleSpace (OfFinite ↑(Iic y ∪ Iic b))) :
    OfFinite α ≃ₕ OfFinite (CoverContraction h) := by
  let p : α →o CoverContraction h := ⟨project h, monotone_project h⟩
  apply FibreTheorem.homotopyEquiv p
  intro y
  change ContractibleSpace (OfFinite (project h ⁻¹' Iic y))
  by_cases hy : a ≤ y.vertex
  · by_cases hb : b ≤ y.vertex
    · rw [preimage_Iic_of_upper_le h hb]
      exact contractibleSpace_Iic_realization y.vertex
    · by_cases he : y.vertex = a
      · have heq : y = project h b := vertex_injective h (he.trans (vertex_project_upper h).symm)
        rw [heq, preimage_Iic_project_upper]
        exact contractibleSpace_Iic_realization b
      · rw [preimage_Iic_of_le h hy]
        exact hc _ (lt_of_le_of_ne hy (Ne.symm he)) hb
  · rw [preimage_Iic_of_not_le h hy]
    exact contractibleSpace_Iic_realization y.vertex

/-- Weak elimination certificates of all changed lower ideals give the required
contractible realizations. -/
def homotopyEquivOfWeaklyDismantles
    (hc : ∀ y, a < y → ¬ b ≤ y → WeaklyDismantlesToPoint (Iic y ∪ Iic b)) :
    OfFinite α ≃ₕ OfFinite (CoverContraction h) :=
  homotopyEquivOfContractibleChangedLower h
    (fun y hy hb ↦ (hc y hy hb).contractibleSpace_realization)

/-- The dual certificate rule for a cover contraction, checking only the
changed unions of principal upper filters. -/
def homotopyEquivOfWeaklyDismantlesUpper
    (hc : ∀ y, y < b → ¬ y ≤ a → WeaklyDismantlesToPoint (Ici y ∪ Ici a)) :
    OfFinite α ≃ₕ OfFinite (CoverContraction h) := by
  let p : α →o CoverContraction h := ⟨project h, monotone_project h⟩
  apply homotopyEquivOfContractibleUpperFilters p
  intro y
  change ContractibleSpace (OfFinite (project h ⁻¹' Ici y))
  by_cases hy : y.vertex ≤ b
  · by_cases ha : y.vertex ≤ a
    · rw [preimage_Ici_of_le_lower h ha]
      exact contractibleSpace_Ici_realization y.vertex
    · rw [preimage_Ici_of_le h hy]
      exact (hc _ (lt_of_le_of_ne hy (vertex_ne h y)) ha).contractibleSpace_realization
  · rw [preimage_Ici_of_not_le h hy]
    exact contractibleSpace_Ici_realization y.vertex

assert_standard_axioms WeaklyDismantlesToPoint.contractibleSpace_realization
assert_standard_axioms homotopyEquivOfWeaklyDismantles
assert_standard_axioms homotopyEquivOfWeaklyDismantlesUpper

end CoverContraction

private theorem pathPreconnected_of_preconnected_realization
    (h : PreconnectedSpace (OfFinite α)) : PathPreconnectedSpace (OfFinite α) := by
  let : Fintype α := Fintype.ofFinite α
  let : PartialOrder (WithUpperSet α) := ‹PartialOrder α›
  have := FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr (preconnectedSpace_iff.mp h)
  exact ⟨fun x y ↦ (joined_iff_comparison_joined x y).mpr (PathPreconnectedSpace.joined _ _)⟩

private theorem pathPreconnected_of_homotopyEquiv {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₕ Y) (h : PathPreconnectedSpace Y) :
    PathPreconnectedSpace X := by
  obtain ⟨H⟩ := e.left_inv
  let p (x : X) : Path (e.invFun (e x)) x := {
    toFun := fun t ↦ H (t, x)
    continuous_toFun := H.continuous.comp (continuous_id.prodMk continuous_const)
    source' := H.apply_zero x
    target' := H.apply_one x }
  refine ⟨fun x y ↦ ?_⟩
  have hx : Joined x (e.invFun (e x)) := ⟨(p x).symm⟩
  have hy : Joined (e.invFun (e y)) y := ⟨p y⟩
  exact hx.trans (((h.joined (e x) (e y)).map e.invFun.continuous).trans hy)

/-- A homotopy equivalence of finite order realizations preserves every
weak homotopy coordinate of the corresponding finite spaces. -/
theorem sameWeakHomotopyCoordinates_of_homotopyEquiv_realizations
    (e : OfFinite α ≃ₕ OfFinite β) :
    SameWeakHomotopyCoordinates (WithUpperSet α) (WithUpperSet β) := by
  let : Fintype α := Fintype.ofFinite α
  let : Fintype β := Fintype.ofFinite β
  have hα := (SameWeakHomotopyCoordinates.of_weakComparison (weakComparison (α := α))).symm
  have hβ := SameWeakHomotopyCoordinates.of_weakComparison (weakComparison (α := β))
  refine hα.trans (SameWeakHomotopyCoordinates.trans ?_ hβ)
  intro p hp
  cases p <;> first
    | exact absurd hp (by decide)
    | exact ⟨fun h ↦ (pathPreconnected_of_homotopyEquiv e.symm
        (pathPreconnected_of_preconnected_realization h)).preconnectedSpace,
      fun h ↦ (pathPreconnected_of_homotopyEquiv e
        (pathPreconnected_of_preconnected_realization h)).preconnectedSpace⟩
    | exact e.simplyConnectedSpace_iff
    | exact CWComplexes.asphericalSpace_iff_of_homotopyEquiv e
    | exact CWComplexes.abelianFundamentalGroupSpace_iff_of_homotopyEquiv e
    | exact FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e
    | exact CWComplexes.torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e
    | exact CWComplexes.acyclicSpace_iff_of_homotopyEquiv e
    | exact CWComplexes.rationallyAcyclicSpace_iff_of_homotopyEquiv e
    | exact CWComplexes.torsionFreeHomologySpace_iff_of_homotopyEquiv e
    | exact CWComplexes.trivialFirstHomologySpace_iff_of_homotopyEquiv e
    | exact CWComplexes.eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e

namespace CoverContraction

/-- The reducer's lower-fibre certificate preserves all weak homotopy coordinates. -/
theorem sameWeakHomotopyCoordinates_of_weaklyDismantles {a b : α} (h : a ⋖ b)
    (hc : ∀ y, a < y → ¬ b ≤ y → WeaklyDismantlesToPoint (Iic y ∪ Iic b)) :
    SameWeakHomotopyCoordinates (WithUpperSet α) (WithUpperSet (CoverContraction h)) :=
  sameWeakHomotopyCoordinates_of_homotopyEquiv_realizations (homotopyEquivOfWeaklyDismantles h hc)

/-- The reducer's upper-fibre certificate preserves all weak homotopy coordinates. -/
theorem sameWeakHomotopyCoordinates_of_weaklyDismantles_upper {a b : α} (h : a ⋖ b)
    (hc : ∀ y, y < b → ¬ y ≤ a → WeaklyDismantlesToPoint (Ici y ∪ Ici a)) :
    SameWeakHomotopyCoordinates (WithUpperSet α) (WithUpperSet (CoverContraction h)) :=
  sameWeakHomotopyCoordinates_of_homotopyEquiv_realizations
    (homotopyEquivOfWeaklyDismantlesUpper h hc)

assert_standard_axioms sameWeakHomotopyCoordinates_of_weaklyDismantles
assert_standard_axioms sameWeakHomotopyCoordinates_of_weaklyDismantles_upper

end CoverContraction

end TopologyByExample.FinitePoset

end

end _Consolidated_001

end _Consolidated_003
