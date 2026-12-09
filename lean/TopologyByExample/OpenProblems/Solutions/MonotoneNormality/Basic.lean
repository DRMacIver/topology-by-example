/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.Order.T5
public import Mathlib.SetTheory.Cardinal.Order

/-!
# Monotone normality of ordered spaces and of their closed images

Two classical results of Heath, Lutzer and Zenor (R. W. Heath, D. J. Lutzer, P. L. Zenor,
*Monotonically normal spaces*, Trans. Amer. Math. Soc. 178 (1973), 481–493; cited here for the
statements, the paper itself was not consulted), for the definition
`TopologyByExample.OpenProblems.IsMonotonicallyNormal`:

* `TopologyByExample.OpenProblems.isMonotonicallyNormal_of_orderTopology`: every linearly
  ordered topological space is monotonically normal;
* `TopologyByExample.OpenProblems.IsMonotonicallyNormal.of_isClosedMap`: the image of a
  monotonically normal space under a continuous closed surjection onto a `T₁` space is
  monotonically normal.

We also record `TopologyByExample.OpenProblems.IsMonotonicallyNormal.exists_subset`: the
operator may be taken with `H x U ⊆ U`, so the definition (which omits that clause) agrees with
the usual one.

The proofs are our own. For the first, fix an auxiliary well-order `≺` of the space. Given a point
`x` of an open set `U`, let `C` be the order-convex component of `U` containing `x`, and let `r`
(respectively `l`) be the `≺`-least point of `C` above `x` (respectively below `x`), when there is
one. The operator sends `(x, U)` to the part of `C` strictly between `l` and `r`. If the values at
`(x, U)` and `(y, V)` meet with `x < y`, `x ∉ V` and `y ∉ U`, then `l` (for `(y, V)`) and `r` (for
`(x, U)`) both lie strictly between `x` and `y`, each lies in the other's candidate set, so they
are equal by `≺`-minimality; but the common point lies strictly between them, a contradiction.

For the second, the operator at `(y, V)` is the complement of the image of the complement of the
union of the values of the operator of the domain at the points of the fibre over `y`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.MonotoneNormality

open Set

section Order

variable {X : Type*}

/-- The least element of a nonempty set for the auxiliary well-order `WellOrderingRel`. -/
noncomputable def wellMin (S : Set X) (h : S.Nonempty) : X :=
  (WellOrderingRel.isWellOrder (α := X)).wf.min S h

/-- `wellMin S h` belongs to `S`. -/
lemma wellMin_mem (S : Set X) (h : S.Nonempty) : wellMin S h ∈ S :=
  WellFounded.min_mem _ _ _

/-- No element of `S` is `WellOrderingRel`-below `wellMin S h`. -/
lemma not_wellOrderingRel_wellMin (S : Set X) (h : S.Nonempty) {a : X} (ha : a ∈ S) :
    ¬ WellOrderingRel a (wellMin S h) :=
  WellFounded.not_lt_min _ _ ha

/-- Two elements, each in the set whose `WellOrderingRel`-minimum is the other, coincide. -/
lemma wellMin_eq_wellMin {S T : Set X} (hS : S.Nonempty) (hT : T.Nonempty)
    (h₁ : wellMin S hS ∈ T) (h₂ : wellMin T hT ∈ S) : wellMin S hS = wellMin T hT := by
  rcases trichotomous_of (WellOrderingRel (α := X)) (wellMin S hS) (wellMin T hT) with h | h | h
  · exact absurd h (not_wellOrderingRel_wellMin T hT h₁)
  · exact h
  · exact absurd h (not_wellOrderingRel_wellMin S hS h₂)

variable [LinearOrder X]

/-- The part of the order-convex component `ordConnectedComponent U x` above `x`. -/
def ordRight (x : X) (U : Set X) : Set X := ordConnectedComponent U x ∩ Ioi x

/-- The part of the order-convex component `ordConnectedComponent U x` below `x`. -/
def ordLeft (x : X) (U : Set X) : Set X := ordConnectedComponent U x ∩ Iio x

open Classical in
/-- The monotone normality operator of a linearly ordered space: the points of the order-convex
component of `U` containing `x` that lie strictly between the `WellOrderingRel`-least points of
that component on either side of `x`. -/
noncomputable def lotsMN (x : X) (U : Set X) : Set X :=
  ordConnectedComponent U x ∩
    (if h : (ordRight x U).Nonempty then Iio (wellMin _ h) else univ) ∩
    (if h : (ordLeft x U).Nonempty then Ioi (wellMin _ h) else univ)

/-- Points of `lotsMN x U` lie below the least point on the right, when it exists. -/
lemma lt_of_mem_lotsMN_right {x z : X} {U : Set X} (hz : z ∈ lotsMN x U)
    (h : (ordRight x U).Nonempty) : z < wellMin _ h := by
  have := hz.1.2
  simpa only [h, ↓reduceDIte, mem_Iio, mem_Ioi] using this

/-- Points of `lotsMN x U` lie above the least point on the left, when it exists. -/
lemma lt_of_mem_lotsMN_left {x z : X} {U : Set X} (hz : z ∈ lotsMN x U)
    (h : (ordLeft x U).Nonempty) : wellMin _ h < z := by
  have := hz.2
  simpa only [h, ↓reduceDIte, mem_Iio, mem_Ioi] using this

/-- `x ∈ lotsMN x U` whenever `x ∈ U`. -/
lemma mem_lotsMN_self {x : X} {U : Set X} (hx : x ∈ U) : x ∈ lotsMN x U := by
  refine ⟨⟨self_mem_ordConnectedComponent.2 hx, ?_⟩, ?_⟩
  · split_ifs with h
    · exact (wellMin_mem _ h).2
    · trivial
  · split_ifs with h
    · exact (wellMin_mem _ h).2
    · trivial

variable [TopologicalSpace X] [OrderTopology X]

/-- In an order topology, order-convex components of open sets are open. -/
lemma isOpen_ordConnectedComponent {U : Set X} (hU : IsOpen U) (x : X) :
    IsOpen (ordConnectedComponent U x) := by
  refine isOpen_iff_mem_nhds.2 fun z hz => ?_
  rw [ordConnectedComponent_eq (mem_ordConnectedComponent.1 hz)]
  exact ordConnectedComponent_mem_nhds.2
    (hU.mem_nhds (mem_ordConnectedComponent.1 hz right_mem_uIcc))

/-- `lotsMN x U` is open when `U` is open. -/
lemma isOpen_lotsMN {U : Set X} (hU : IsOpen U) (x : X) : IsOpen (lotsMN x U) := by
  refine ((isOpen_ordConnectedComponent hU x).inter ?_).inter ?_
  · split_ifs
    · exact isOpen_Iio
    · exact isOpen_univ
  · split_ifs
    · exact isOpen_Ioi
    · exact isOpen_univ

omit [TopologicalSpace X] [OrderTopology X] in
/-- The key separation property of `lotsMN`, in the case `x < y`. -/
lemma lotsMN_key {x y z : X} {U V : Set X} (hxy : x < y) (hzU : z ∈ lotsMN x U)
    (hzV : z ∈ lotsMN y V) (hxV : x ∉ V) (hyU : y ∉ U) : False := by
  have hCU : uIcc x z ⊆ U := mem_ordConnectedComponent.1 hzU.1.1
  have hCV : uIcc y z ⊆ V := mem_ordConnectedComponent.1 hzV.1.1
  have hzy : z < y := by
    by_contra h
    exact hyU (hCU (Icc_subset_uIcc ⟨hxy.le, not_lt.1 h⟩))
  have hxz : x < z := by
    by_contra h
    exact hxV (hCV (Icc_subset_uIcc' ⟨not_lt.1 h, hxy.le⟩))
  have hR : (ordRight x U).Nonempty := ⟨z, hzU.1.1, hxz⟩
  have hL : (ordLeft y V).Nonempty := ⟨z, hzV.1.1, hzy⟩
  set r := wellMin _ hR with hr
  set l := wellMin _ hL with hl
  have hzr : z < r := lt_of_mem_lotsMN_right hzU hR
  have hlz : l < z := lt_of_mem_lotsMN_left hzV hL
  have hrR : r ∈ ordRight x U := wellMin_mem _ hR
  have hlL : l ∈ ordLeft y V := wellMin_mem _ hL
  have hrU : uIcc x r ⊆ U := mem_ordConnectedComponent.1 hrR.1
  have hlV : uIcc y l ⊆ V := mem_ordConnectedComponent.1 hlL.1
  have hxl : x < l := by
    by_contra h
    exact hxV (hlV (Icc_subset_uIcc' ⟨not_lt.1 h, hxy.le⟩))
  have hry : r < y := by
    by_contra h
    exact hyU (hrU (Icc_subset_uIcc ⟨hxy.le, not_lt.1 h⟩))
  have hlR : l ∈ ordRight x U := by
    refine ⟨mem_ordConnectedComponent.2 ?_, hxl⟩
    rw [uIcc_of_le hxl.le]
    exact (Icc_subset_Icc_right (hlz.trans hzr).le).trans (by
      rw [← uIcc_of_le (hxz.trans hzr).le]; exact hrU)
  have hrL : r ∈ ordLeft y V := by
    refine ⟨mem_ordConnectedComponent.2 ?_, hry⟩
    rw [uIcc_of_ge hry.le]
    exact (Icc_subset_Icc_left (hlz.trans hzr).le).trans (by
      rw [← uIcc_of_ge (hlz.trans hzy).le]; exact hlV)
  have : r = l := wellMin_eq_wellMin hR hL hrL hlR
  exact lt_irrefl z (hzr.trans_le (this.le.trans hlz.le))

end Order

end TopologyByExample.MonotoneNormality

namespace TopologyByExample.OpenProblems

open Set TopologyByExample.MonotoneNormality

/-- A monotone normality operator can be chosen with `H x U ⊆ U`, so
`TopologyByExample.OpenProblems.IsMonotonicallyNormal` agrees with the usual definition. -/
theorem IsMonotonicallyNormal.exists_subset {X : Type*} [TopologicalSpace X]
    (hX : IsMonotonicallyNormal X) : ∃ H : X → Set X → Set X,
      (∀ x U, IsOpen U → x ∈ U → IsOpen (H x U) ∧ x ∈ H x U ∧ H x U ⊆ U) ∧
      (∀ x y U V, IsOpen U → x ∈ U → IsOpen V → y ∈ V →
        (H x U ∩ H y V).Nonempty → x ∈ V ∨ y ∈ U) := by
  obtain ⟨-, H, hH, hsep⟩ := hX
  refine ⟨fun x U => H x U ∩ U, fun x U hU hx => ⟨(hH x U hU hx).1.inter hU,
    ⟨(hH x U hU hx).2, hx⟩, inter_subset_right⟩, fun x y U V hU hx hV hy ⟨z, hz, hz'⟩ => ?_⟩
  exact hsep x y U V hU hx hV hy ⟨z, hz.1, hz'.1⟩

/-- Every linearly ordered topological space is monotonically normal (Heath–Lutzer–Zenor). -/
theorem isMonotonicallyNormal_of_orderTopology (X : Type*) [TopologicalSpace X] [LinearOrder X]
    [OrderTopology X] : IsMonotonicallyNormal X := by
  refine ⟨inferInstance, lotsMN, fun x U hU hx => ⟨isOpen_lotsMN hU x, mem_lotsMN_self hx⟩, ?_⟩
  rintro x y U V - hx - hy ⟨z, hzU, hzV⟩
  by_contra h
  push Not at h
  rcases lt_trichotomy x y with hxy | rfl | hxy
  · exact lotsMN_key hxy hzU hzV h.1 h.2
  · exact h.2 hx
  · exact lotsMN_key hxy hzV hzU h.2 h.1

/-- The image of a monotonically normal space under a continuous closed surjection onto a `T₁`
space is monotonically normal (Heath–Lutzer–Zenor). -/
theorem IsMonotonicallyNormal.of_isClosedMap {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [T1Space Y] (hX : IsMonotonicallyNormal X) (f : X → Y)
    (hf : Continuous f) (hc : IsClosedMap f) (hs : Function.Surjective f) :
    IsMonotonicallyNormal Y := by
  obtain ⟨-, H, hH, hHsep⟩ := hX
  let W : Y → Set Y → Set X := fun y V => ⋃ x ∈ f ⁻¹' {y}, H x (f ⁻¹' V)
  have hW : ∀ y V, IsOpen V → y ∈ V → IsOpen (W y V) := fun y V hV hy =>
    isOpen_biUnion fun x hx => (hH x _ (hV.preimage hf)
      (show f x ∈ V from (mem_singleton_iff.1 hx) ▸ hy)).1
  have hmemW : ∀ {y V x0}, f x0 ∉ f '' (W y V)ᶜ → ∃ x, f x = y ∧ x0 ∈ H x (f ⁻¹' V) := by
    intro y V x0 h
    have hx0 : x0 ∈ W y V := by
      by_contra h'
      exact h ⟨x0, h', rfl⟩
    obtain ⟨x, hx, hx0⟩ := mem_iUnion₂.1 hx0
    exact ⟨x, hx, hx0⟩
  refine ⟨inferInstance, fun y V => (f '' (W y V)ᶜ)ᶜ, fun y V hV hy => ⟨?_, ?_⟩, ?_⟩
  · exact (hc _ (hW y V hV hy).isClosed_compl).isOpen_compl
  · rintro ⟨x, hx, rfl⟩
    exact hx (mem_iUnion₂.2 ⟨x, rfl, (hH x _ (hV.preimage hf) hy).2⟩)
  · rintro y y' V V' hV hy hV' hy' ⟨z, hz, hz'⟩
    obtain ⟨x0, rfl⟩ := hs z
    obtain ⟨x, rfl, hx⟩ := hmemW hz
    obtain ⟨x', rfl, hx'⟩ := hmemW hz'
    exact hHsep x x' _ _ (hV.preimage hf) hy (hV'.preimage hf) hy' ⟨x0, hx, hx'⟩

end TopologyByExample.OpenProblems
