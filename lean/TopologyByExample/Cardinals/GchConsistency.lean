/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Int.Order.Basic
public import Mathlib.Order.CompleteLatticeIntervals
public import Mathlib.Order.PiLex
public import Mathlib.Topology.Order.Compact
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Cardinals.SpacesGchFrontier
public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.Examples.BucketDGCH
public import TopologyByExample.Forcing.Examples.HigherSouslinGCH
public import TopologyByExample.Forcing.Layer014

/-!
# `TopologyByExample.Cardinals.GchConsistency`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.SpacesHigherSuslin
section _Consolidated_001

/-!
# Higher Souslin Trees, Compact Souslin Continua, and Bucket B of the GCH Core

This module generalizes the normal binary `ω₁`-Souslin tree (`SuslinLine.BinarySouslinTree`) to any
cardinal successor `Order.succ κ` and builds the compact Hausdorff `κ⁺`-Souslin continuum
`HigherSuslinContinuum T`, resolving all **4 profiles of Bucket B** (`L < c = χ < d = w = |X|`)
under `GCH` together with normal binary `κ⁺`-Souslin trees at `κ ∈ {ℵ₁, ℵ₂, ℵ₃}`:

1. `(1, 2, 2, 0, 1, 2)`: `HigherSuslinPinned T₁` (`κ = ℵ₁ = 𝔠`)
2. `(2, 3, 3, 0, 2, 3)`: `HigherSuslinPinned T₂` (`κ = ℵ₂`)
3. `(2, 3, 3, 1, 2, 3)`: `HigherSuslinPinned T₂ ⊕ NiemytzkiSub 𝔠`
4. `(3, 4, 4, 2, 3, 4)`: `HigherSuslinPinned T₃ ⊕ DiscreteCard ℵ₂`

Together with the `286` GCH witnesses already proved in `ClassicSixWitnesses`, this lifts verified
GCH-core coverage to `290 / 304` (`95.4%`). The consistency of `GCH ∧ ExistsHigherSouslinTrees123`
with `ZFC` is established in `TopologyByExample.Forcing.Examples.HigherSouslinGCH`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Cardinal Filter
open scoped Cardinal Ordinal Topology

namespace TopologyByExample.Cardinals

/-! ### Part 0: `NoMaxOrder` on `SuccOrdIdx κ` for Infinite `κ` -/

theorem noMaxOrder_succOrdIdx {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    NoMaxOrder (SuccOrdIdx κ) := by
  refine ⟨fun a ↦ ?_⟩
  have hlt : ordOf a + 1 < (Order.succ κ).ord := by
    rw [Cardinal.lt_ord]
    have h1 : (ordOf a).card ≤ κ := card_ordOf_le a
    have hadd : (ordOf a + 1).card ≤ κ := by
      rw [Ordinal.card_add, Ordinal.card_one]
      calc
        (ordOf a).card + 1 ≤ κ + 1 := add_le_add_left h1 1
        _ = max κ 1 := Cardinal.add_eq_max hκ
        _ = κ := max_eq_left (Cardinal.one_lt_aleph0.le.trans hκ)
    exact Order.lt_succ_iff.mpr hadd
  exact ⟨ofOrd (ordOf a + 1) hlt, ordOf_lt_iff.mp (by rw [ordOf_ofOrd]; exact Order.lt_succ _)⟩

theorem lt_succ_succOrdIdx {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (a : SuccOrdIdx κ) : a < Order.succ a := by
  have : NoMaxOrder (SuccOrdIdx κ) := noMaxOrder_succOrdIdx hκ
  exact Order.lt_succ a

theorem succ_le_succ_succOrdIdx {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    {a b : SuccOrdIdx κ} : Order.succ a ≤ Order.succ b ↔ a ≤ b := by
  have : NoMaxOrder (SuccOrdIdx κ) := noMaxOrder_succOrdIdx hκ
  exact Order.succ_le_succ_iff

/-! ### Part 1: Normal Binary `κ⁺`-Souslin Trees -/

/-- Initial-segment extension of coded binary sequences of ordinal length `< (Order.succ κ).ord`. -/
def HigherIsPrefix {κ : Cardinal.{0}} {N : Set (Lex (SuccOrdIdx κ → ℤ))}
    (height : N → SuccOrdIdx κ) (s t : N) : Prop :=
  height s ≤ height t ∧ ∀ a < height s, s.val a = t.val a

/-- A normal binary `(Order.succ κ)`-Souslin tree, specified purely in terms of padded binary
sequences and order: nodes have lengths in `SuccOrdIdx κ`, take values `±1` below their length
and `0` from their length on, are closed under initial segments, split binary at every node,
extend to every higher level `< (Order.succ κ).ord`, and have all antichains of size `≤ κ`. -/
structure HigherBinarySouslinTree (κ : Cardinal.{0}) where
  /-- The family of padded binary sequences. -/
  nodes : Set (Lex (SuccOrdIdx κ → ℤ))
  /-- At least one node exists. -/
  nonempty : nodes.Nonempty
  /-- The ordinal length of a node in `SuccOrdIdx κ`. -/
  height : nodes → SuccOrdIdx κ
  /-- Letters before the length are binary (`-1` or `1`). -/
  binary : ∀ t a, a < height t → t.val a = -1 ∨ t.val a = 1
  /-- The padding after the length is zero. -/
  zero : ∀ t a, height t ≤ a → t.val a = 0
  /-- Initial segments belong to the tree. -/
  initial : ∀ t a, a ≤ height t → ∃ s, height s = a ∧ HigherIsPrefix height s t
  /-- Every node has both binary immediate successors. -/
  split : ∀ t (e : ℤ), (e = -1 ∨ e = 1) →
    ∃ s, height s = Order.succ (height t) ∧ HigherIsPrefix height t s ∧ s.val (height t) = e
  /-- Every node extends to every higher level `< (Order.succ κ).ord`. -/
  normal : ∀ t a, height t ≤ a → ∃ s, height s = a ∧ HigherIsPrefix height t s
  /-- Every family of pairwise incompatible nodes has cardinality at most `κ`. -/
  antichains : ∀ A : Set nodes,
    (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬HigherIsPrefix height s t) → #A ≤ κ

/-- Existence of a normal binary `(Order.succ κ)`-Souslin tree. -/
def ExistsHigherBinarySouslinTree (κ : Cardinal.{0}) : Prop :=
  Nonempty (HigherBinarySouslinTree κ)

/-- Simultaneous existence of normal binary `κ⁺`-Souslin trees at `κ = ℵ₁, ℵ₂, ℵ₃`. -/
def ExistsHigherSouslinTrees123 : Prop :=
  ExistsHigherBinarySouslinTree (Cardinal.aleph.{0} 1) ∧
  ExistsHigherBinarySouslinTree (Cardinal.aleph.{0} 2) ∧
  ExistsHigherBinarySouslinTree (Cardinal.aleph.{0} 3)

namespace HigherBinarySouslinTree

variable {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ)

/-- Nodes ordered lexicographically, with terminating `0` strictly between `-1` and `1`. -/
abbrev Node : Type := T.nodes

instance : Nonempty T.Node := T.nonempty.to_subtype

/-- Initial-segment extension within the tree. -/
abbrev Prefix : T.Node → T.Node → Prop := HigherIsPrefix T.height

theorem prefix_refl (t : T.Node) : T.Prefix t t := ⟨le_rfl, fun _ _ ↦ rfl⟩

theorem prefix_trans {s t u : T.Node} (hst : T.Prefix s t) (htu : T.Prefix t u) :
    T.Prefix s u :=
  ⟨hst.1.trans htu.1, fun a ha ↦ (hst.2 a ha).trans (htu.2 a (ha.trans_le hst.1))⟩

theorem prefix_antisymm {s t : T.Node} (hst : T.Prefix s t) (hts : T.Prefix t s) : s = t := by
  have hh : T.height s = T.height t := le_antisymm hst.1 hts.1
  apply Subtype.ext
  apply ofLex.injective
  funext a
  by_cases ha : a < T.height s
  · exact hst.2 a ha
  · have h1 := T.zero s a (not_lt.mp ha)
    have h2 := T.zero t a (hh ▸ not_lt.mp ha)
    exact h1.trans h2.symm

theorem nonzero {t : T.Node} {a : SuccOrdIdx κ} (ha : a < T.height t) : t.val a ≠ 0 := by
  rcases T.binary t a ha with h | h <;> simp [h]

/-- The negative immediate successor of `t`. -/
def left (t : T.Node) : T.Node := (T.split t (-1) (Or.inl rfl)).choose

/-- The positive immediate successor of `t`. -/
def right (t : T.Node) : T.Node := (T.split t 1 (Or.inr rfl)).choose

theorem prefix_left (t : T.Node) : T.Prefix t (T.left t) :=
  (T.split t (-1) (Or.inl rfl)).choose_spec.2.1

theorem prefix_right (t : T.Node) : T.Prefix t (T.right t) :=
  (T.split t 1 (Or.inr rfl)).choose_spec.2.1

theorem left_value (t : T.Node) : (T.left t).val (T.height t) = -1 :=
  (T.split t (-1) (Or.inl rfl)).choose_spec.2.2

theorem right_value (t : T.Node) : (T.right t).val (T.height t) = 1 :=
  (T.split t 1 (Or.inr rfl)).choose_spec.2.2

theorem height_left (t : T.Node) : T.height (T.left t) = Order.succ (T.height t) :=
  (T.split t (-1) (Or.inl rfl)).choose_spec.1

theorem height_right (t : T.Node) : T.height (T.right t) = Order.succ (T.height t) :=
  (T.split t 1 (Or.inr rfl)).choose_spec.1

/-- Every extension of `T.left t` is lexicographically below `t`. -/
theorem lt_of_prefix_left (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) {t u : T.Node}
    (hu : T.Prefix (T.left t) u) : u < t := by
  refine ⟨T.height t, fun a ha ↦ ?_, ?_⟩
  · exact ((T.prefix_trans (T.prefix_left t) hu).2 a ha).symm
  · have hh : T.height t < T.height (T.left t) := by
      rw [height_left]
      exact lt_succ_succOrdIdx hκ _
    rw [← hu.2 _ hh, T.left_value, T.zero t _ le_rfl]
    norm_num

/-- Every extension of `T.right t` is lexicographically above `t`. -/
theorem lt_of_prefix_right (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) {t u : T.Node}
    (hu : T.Prefix (T.right t) u) : t < u := by
  refine ⟨T.height t, fun a ha ↦ ?_, ?_⟩
  · exact (T.prefix_trans (T.prefix_right t) hu).2 a ha
  · have hh : T.height t < T.height (T.right t) := by
      rw [height_right]
      exact lt_succ_succOrdIdx hκ _
    rw [← hu.2 _ hh, T.right_value, T.zero t _ le_rfl]
    norm_num

theorem left_lt (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (t : T.Node) : T.left t < t :=
  T.lt_of_prefix_left hκ (T.prefix_refl _)

theorem lt_right (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (t : T.Node) : t < T.right t :=
  T.lt_of_prefix_right hκ (T.prefix_refl _)

theorem noMinOrder_node (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) : NoMinOrder T.Node :=
  ⟨fun t ↦ ⟨T.left t, T.left_lt hκ t⟩⟩

theorem noMaxOrder_node (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) : NoMaxOrder T.Node :=
  ⟨fun t ↦ ⟨T.right t, T.lt_right hκ t⟩⟩

theorem nontrivial_node (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) : Nontrivial T.Node :=
  ⟨⟨Classical.arbitrary T.Node, T.right (Classical.arbitrary T.Node), (T.lt_right hκ _).ne⟩⟩

/-- Every lexicographic open interval contains the prefix cone of some node. -/
theorem exists_prefix_cone_subset (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) {s t : T.Node} (hst : s < t) :
    ∃ r : T.Node, ∀ u, T.Prefix r u → s < u ∧ u < t := by
  obtain ⟨a, he, ha⟩ := hst
  by_cases has : a < T.height s
  · refine ⟨T.right s, fun u hu ↦ ⟨T.lt_of_prefix_right hκ hu, ?_⟩⟩
    have hsu := T.prefix_trans (T.prefix_right s) hu
    refine ⟨a, fun b hb ↦ (hsu.2 b (hb.trans has)).symm.trans (he b hb), ?_⟩
    rwa [← hsu.2 a has]
  · have haz : s.val a = 0 := T.zero s a (le_of_not_gt has)
    have hat : a < T.height t := by
      by_contra hn
      have htz := T.zero t a (le_of_not_gt hn)
      simp [haz, htz] at ha
    refine ⟨T.left t, fun u hu ↦ ⟨?_, T.lt_of_prefix_left hκ hu⟩⟩
    have htu := T.prefix_trans (T.prefix_left t) hu
    refine ⟨a, fun b hb ↦ (he b hb).trans (htu.2 b (hb.trans hat)), ?_⟩
    rwa [← htu.2 a hat]

theorem denselyOrdered_node (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) : DenselyOrdered T.Node :=
  ⟨fun _ _ h ↦ by
    obtain ⟨r, hr⟩ := T.exists_prefix_cone_subset hκ h
    exact ⟨r, hr r (T.prefix_refl r)⟩⟩

/-- Two incompatible nodes have strictly separated prefix cones in the lexicographic order. -/
theorem incompatible_cones_ordered {s t : T.Node} (hst : ¬T.Prefix s t) (hts : ¬T.Prefix t s) :
    (∀ u v, T.Prefix s u → T.Prefix t v → u < v) ∨
      (∀ u v, T.Prefix s u → T.Prefix t v → v < u) := by
  have hex : ∃ a, a < T.height s ∧ a < T.height t ∧ s.val a ≠ t.val a := by
    by_contra hno
    push Not at hno
    rcases le_total (T.height s) (T.height t) with hle | hle
    · exact hst ⟨hle, fun a ha ↦ hno a ha (ha.trans_le hle)⟩
    · exact hts ⟨hle, fun a ha ↦ (hno a (ha.trans_le hle) ha).symm⟩
  let a := WellFounded.min (wellFounded_lt (α := SuccOrdIdx κ))
    {a | a < T.height s ∧ a < T.height t ∧ s.val a ≠ t.val a} hex
  obtain ⟨has, hat, hne⟩ := WellFounded.min_mem (wellFounded_lt (α := SuccOrdIdx κ))
    {a | a < T.height s ∧ a < T.height t ∧ s.val a ≠ t.val a} hex
  have hmin : ∀ b < a, s.val b = t.val b := fun b hb ↦ by
    by_contra hne'
    exact WellFounded.not_lt_min (wellFounded_lt (α := SuccOrdIdx κ))
      {a | a < T.height s ∧ a < T.height t ∧ s.val a ≠ t.val a}
      ⟨hb.trans has, hb.trans hat, hne'⟩ hb
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · left
    intro u v hu hv
    refine ⟨a, fun b hb ↦ ?_, ?_⟩
    · rw [← hu.2 b (hb.trans has), ← hv.2 b (hb.trans hat)]
      exact hmin b hb
    · rwa [← hu.2 a has, ← hv.2 a hat]
  · right
    intro u v hu hv
    refine ⟨a, fun b hb ↦ ?_, ?_⟩
    · rw [← hv.2 b (hb.trans hat), ← hu.2 b (hb.trans has)]
      exact (hmin b hb).symm
    · rwa [← hv.2 a hat, ← hu.2 a has]

/-- Every level `a : SuccOrdIdx κ` is nonempty. -/
theorem exists_node_of_height (a : SuccOrdIdx κ) : ∃ t : T.Node, T.height t = a := by
  obtain ⟨x, hx⟩ := T.nonempty
  let t0 : T.Node := ⟨x, hx⟩
  rcases le_total (T.height t0) a with hle | hle
  · obtain ⟨s, hs, _⟩ := T.normal t0 a hle
    exact ⟨s, hs⟩
  · obtain ⟨s, hs, _⟩ := T.initial t0 a hle
    exact ⟨s, hs⟩

/-- A `κ⁺`-Souslin tree has no chain intersecting every level `a : SuccOrdIdx κ`. -/
theorem no_full_chain (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (f : SuccOrdIdx κ → T.Node)
    (hht : ∀ a, T.height (f a) = a)
    (hmono : ∀ a b, a ≤ b → T.Prefix (f a) (f b)) : False := by
  let off : SuccOrdIdx κ → T.Node := fun a ↦
    if (f (Order.succ a)).val a = -1 then T.right (f a) else T.left (f a)
  have hoff_ht : ∀ a, T.height (off a) = Order.succ a := fun a ↦ by
    dsimp only [off]
    split_ifs <;> simp [height_left, height_right, hht]
  have hoff_pre : ∀ a, T.Prefix (f a) (off a) := fun a ↦ by
    dsimp only [off]
    split_ifs
    · exact T.prefix_right (f a)
    · exact T.prefix_left (f a)
  have hoff_val : ∀ a, (off a).val a ≠ (f (Order.succ a)).val a := fun a ↦ by
    dsimp only [off]
    split_ifs with h
    · have hr : (T.right (f a)).val a = 1 := by
        simpa only [hht a] using T.right_value (f a)
      rw [hr, h]; norm_num
    · have hl : (T.left (f a)).val a = -1 := by
        simpa only [hht a] using T.left_value (f a)
      rw [hl]; exact fun heq ↦ h heq.symm
  have hoff_anti : ∀ a b, a ≠ b → ¬T.Prefix (off a) (off b) := by
    intro a b hab hpre
    have hle : Order.succ a ≤ Order.succ b := by
      simpa only [hoff_ht] using hpre.1
    have hab_le : a ≤ b := (succ_le_succ_succOrdIdx hκ).mp hle
    have hab_lt : a < b := lt_of_le_of_ne hab_le hab
    have hsucc_le : Order.succ a ≤ b := Order.succ_le_of_lt hab_lt
    have ha_lt : a < T.height (off a) := by
      rw [hoff_ht]; exact lt_succ_succOrdIdx hκ a
    have ha_lt_succ : a < T.height (f (Order.succ a)) := by
      rw [hht]; exact lt_succ_succOrdIdx hκ a
    have h1 : (off a).val a = (off b).val a := hpre.2 a ha_lt
    have h2 : (f (Order.succ a)).val a = (f b).val a :=
      (hmono (Order.succ a) b hsucc_le).2 a ha_lt_succ
    have h3 : (f b).val a = (off b).val a :=
      (hoff_pre b).2 a (by rw [hht]; exact hab_lt)
    exact hoff_val a (h1.trans (h3.symm.trans h2.symm))
  have hoff_inj : Injective off := fun a b h ↦ by
    by_contra hne
    exact hoff_anti a b hne (h ▸ T.prefix_refl _)
  have hcard : #(range off) ≤ κ := by
    refine T.antichains (range off) ?_
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
    exact hoff_anti a b fun hab ↦ hne (congrArg off hab)
  rw [Cardinal.mk_range_eq off hoff_inj, mk_succOrdIdx] at hcard
  exact not_lt.mpr hcard (Order.lt_succ κ)

end HigherBinarySouslinTree

/-! ### Part 2: Dedekind–MacNeille Completion of a Dense Linear Order without Endpoints -/

/-- The Dedekind–MacNeille completion of a linear order `L`: subsets `I ⊆ L` equal to
`lowerBounds (upperBounds I)`. -/
structure DedekindCut (L : Type*) [LinearOrder L] where
  /-- Underlying lower set in `L`. -/
  set : Set L
  /-- Galois closure: every element below all upper bounds of `set` belongs to `set`. -/
  closed : ∀ x, (∀ y, (∀ z ∈ set, z ≤ y) → x ≤ y) → x ∈ set

namespace DedekindCut

variable {L : Type*} [LinearOrder L]

@[ext]
theorem ext {I J : DedekindCut L} (h : I.set = J.set) : I = J := by
  cases I; cases J; simp only [mk.injEq]; exact h

theorem down_closed (I : DedekindCut L) {x y : L} (hxy : x ≤ y) (hy : y ∈ I.set) : x ∈ I.set :=
  I.closed x fun _ hu ↦ hxy.trans (hu y hy)

instance : PartialOrder (DedekindCut L) where
  le I J := I.set ⊆ J.set
  le_refl _ := Subset.rfl
  le_trans _ _ _ h1 h2 := h1.trans h2
  le_antisymm _ _ h1 h2 := ext (Subset.antisymm h1 h2)

theorem le_iff {I J : DedekindCut L} : I ≤ J ↔ I.set ⊆ J.set := Iff.rfl

theorem lt_iff {I J : DedekindCut L} : I < J ↔ I.set ⊂ J.set := Iff.rfl

instance : LinearOrder (DedekindCut L) where
  le I J := I.set ⊆ J.set
  le_refl _ := Subset.rfl
  le_trans _ _ _ h1 h2 := h1.trans h2
  le_antisymm _ _ h1 h2 := ext (Subset.antisymm h1 h2)
  le_total I J := by
    by_cases h : I.set ⊆ J.set
    · exact Or.inl h
    · right
      obtain ⟨x, hxI, hxJ⟩ := Set.not_subset.mp h
      intro z hzJ
      by_cases hxz : x ≤ z
      · exact (hxJ (J.down_closed hxz hzJ)).elim
      · exact I.down_closed (le_of_not_ge hxz) hxI
  toDecidableLE := Classical.decRel _

/-- Normal closure of an arbitrary subset of `L`. -/
def close (S : Set L) : DedekindCut L where
  set := {x | ∀ y, (∀ z ∈ S, z ≤ y) → x ≤ y}
  closed _ hx y hy := hx y fun _ hz ↦ hz y hy

theorem subset_close (S : Set L) : S ⊆ (close S).set :=
  fun z hz _ hy ↦ hy z hz

theorem close_le_iff {S : Set L} {J : DedekindCut L} : close S ≤ J ↔ S ⊆ J.set := by
  refine ⟨fun h ↦ (subset_close S).trans h, fun h x hx ↦ ?_⟩
  exact J.closed x fun y hy ↦ hx y fun z hz ↦ hy z (h hz)

/-- The canonical order embedding `L ↪o DedekindCut L` sending `x ↦ (-∞, x]`. -/
def embed (x : L) : DedekindCut L where
  set := Set.Iic x
  closed _ hw := hw x fun _ hz ↦ hz

theorem embed_le_iff {x y : L} : embed x ≤ embed y ↔ x ≤ y :=
  ⟨fun h ↦ h le_rfl, fun h _ hz ↦ hz.trans h⟩

theorem embed_lt_iff {x y : L} : embed x < embed y ↔ x < y := by
  rw [lt_iff_le_not_ge, embed_le_iff, embed_le_iff, lt_iff_le_not_ge]

theorem mem_iff_embed_le {x : L} {I : DedekindCut L} : x ∈ I.set ↔ embed x ≤ I :=
  ⟨fun hx _ hz ↦ I.down_closed hz hx, fun h ↦ h le_rfl⟩

theorem le_embed_iff {I : DedekindCut L} {y : L} : I ≤ embed y ↔ ∀ z ∈ I.set, z ≤ y := Iff.rfl

instance [NoMinOrder L] : CompleteLattice (DedekindCut L) where
  top := ⟨Set.univ, fun _ _ ↦ trivial⟩
  le_top _ _ _ := trivial
  bot := ⟨∅, fun x hx ↦ by
    obtain ⟨y, hy⟩ := exists_lt x
    exact (not_le_of_gt hy (hx y fun _ h ↦ h.elim)).elim⟩
  bot_le _ _ h := h.elim
  sSup S := close (⋃ I ∈ S, I.set)
  isLUB_sSup S := ⟨fun I hI ↦ by
    change I.set ⊆ (close (⋃ J ∈ S, J.set)).set
    exact (Set.subset_biUnion_of_mem hI).trans (subset_close _),
    fun J hJ ↦ close_le_iff.mpr (Set.iUnion₂_subset fun I hI ↦ hJ hI)⟩
  sInf S := ⟨⋂ I ∈ S, I.set, fun x hx ↦ Set.mem_iInter₂.mpr fun I hI ↦
    I.closed x fun y hy ↦ hx y fun z hz ↦ hy z (Set.mem_iInter₂.mp hz I hI)⟩
  isGLB_sInf S := ⟨fun I hI x hx ↦ Set.mem_iInter₂.mp hx I hI,
    fun J hJ x hx ↦ Set.mem_iInter₂.mpr fun I hI ↦ hJ hI hx⟩
  sup := max
  le_sup_left := le_max_left
  le_sup_right := le_max_right
  sup_le _ _ _ := max_le
  inf := min
  inf_le_left := min_le_left
  inf_le_right := min_le_right
  le_inf _ _ _ := le_min

instance [NoMinOrder L] : CompleteLinearOrder (DedekindCut L) :=
  { (inferInstance : CompleteLattice (DedekindCut L)),
    (inferInstance : LinearOrder (DedekindCut L)),
    LinearOrder.toBiheytingAlgebra (DedekindCut L) with }

theorem exists_embed_between [DenselyOrdered L] {I J : DedekindCut L} (hIJ : I < J) :
    ∃ x : L, I < embed x ∧ embed x < J := by
  obtain ⟨y, hyJ, hyI⟩ := Set.ssubset_iff_exists.mp hIJ |>.2
  have hex : ∃ u : L, (∀ z ∈ I.set, z ≤ u) ∧ u < y := by
    by_contra hno
    push Not at hno
    exact hyI (I.closed y fun u hu ↦ hno u hu)
  obtain ⟨u, huI, huy⟩ := hex
  obtain ⟨m, hum, hmy⟩ := exists_between huy
  refine ⟨m, ?_, ?_⟩
  · exact lt_of_le_of_lt (le_embed_iff.mpr huI) (embed_lt_iff.mpr hum)
  · exact lt_of_lt_of_le (embed_lt_iff.mpr hmy) (mem_iff_embed_le.mp hyJ)

instance [DenselyOrdered L] : DenselyOrdered (DedekindCut L) :=
  ⟨fun _ _ h ↦ let ⟨x, h1, h2⟩ := exists_embed_between h; ⟨embed x, h1, h2⟩⟩

instance [Nonempty L] [NoMinOrder L] : Nontrivial (DedekindCut L) := by
  obtain ⟨x⟩ := ‹Nonempty L›
  refine ⟨⟨⊥, embed x, fun h ↦ ?_⟩⟩
  have hx : x ∈ (⊥ : DedekindCut L).set := h ▸ (le_rfl : x ≤ x)
  exact hx

instance : TopologicalSpace (DedekindCut L) := Preorder.topology (DedekindCut L)

instance : OrderTopology (DedekindCut L) := ⟨rfl⟩

instance [NoMinOrder L] : CompactSpace (DedekindCut L) := by
  constructor
  have h : (Set.univ : Set (DedekindCut L)) = Set.Icc ⊥ ⊤ := by
    ext x; simp
  rw [h]
  exact isCompact_Icc

/-- Every nonempty open set in a nontrivial bounded densely ordered `OrderTopology` contains a
nonempty open interval `(a, b)`. -/
theorem exists_Ioo_subset_of_isOpen {X : Type*} [LinearOrder X] [BoundedOrder X] [Nontrivial X]
    [TopologicalSpace X] [OrderTopology X]
    {U : Set X} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ a b : X, a < b ∧ Set.Ioo a b ⊆ U := by
  obtain ⟨x, hxU⟩ := hne
  have hnhds : U ∈ 𝓝 x := hU.mem_nhds hxU
  by_cases hbot : x = ⊥
  · subst hbot
    obtain ⟨b, hb, hsub⟩ := nhds_bot_basis.mem_iff.mp hnhds
    exact ⟨⊥, b, hb, fun w hw ↦ hsub hw.2⟩
  · by_cases htop : x = ⊤
    · subst htop
      obtain ⟨a, ha, hsub⟩ := nhds_top_basis.mem_iff.mp hnhds
      exact ⟨a, ⊤, ha, fun w hw ↦ hsub hw.1⟩
    · have hl : ∃ l, l < x := ⟨⊥, bot_lt_iff_ne_bot.mpr hbot⟩
      have hu : ∃ u, x < u := ⟨⊤, lt_top_iff_ne_top.mpr htop⟩
      obtain ⟨⟨a, b⟩, ⟨hax, hxb⟩, hsub⟩ := (nhds_basis_Ioo' hl hu).mem_iff.mp hnhds
      exact ⟨a, b, hax.trans hxb, hsub⟩

/-- Every nonempty open set in `DedekindCut L` contains a nonempty open interval
`(embed s, embed t)` with `s < t`. -/
theorem exists_embed_Ioo_subset [Nonempty L] [DenselyOrdered L] [NoMinOrder L]
    {U : Set (DedekindCut L)} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ s t : L, s < t ∧ Set.Ioo (embed s) (embed t) ⊆ U := by
  obtain ⟨a, b, hab, hsub⟩ := exists_Ioo_subset_of_isOpen hU hne
  obtain ⟨s, has, hsb⟩ := exists_embed_between hab
  obtain ⟨t, hst, htb⟩ := exists_embed_between hsb
  exact ⟨s, t, embed_lt_iff.mp hst, fun w hw ↦ hsub ⟨has.trans hw.1, hw.2.trans htb⟩⟩

end DedekindCut

/-! ### Part 3: Character Bound `χ(X) ≤ c(X)` for Bounded Densely Ordered LOTS -/

/-- In any densely ordered linear order with the order topology, every initial segment `Iio x` has
a cofinal subset of cardinality at most `cellularity X`. -/
private theorem exists_cofinal_Iio_le_cellularity {X : Type} [LinearOrder X] [TopologicalSpace X]
    [OrderTopology X] [DenselyOrdered X] (x : X) :
    ∃ A : Set X, A ⊆ Set.Iio x ∧ #A ≤ cellularity X ∧ ∀ y < x, ∃ a ∈ A, y ≤ a := by
  classical
  let κ := cellularity X
  have hκ : (ℵ₀ : Cardinal.{0}) ≤ κ := aleph0_le_cellularity X
  let step : ∀ α : SuccOrdIdx κ, (∀ β < α, Option {y : X // y < x}) → Option {y : X // y < x} :=
    fun α prev ↦
      if h : ∃ y : {y : X // y < x}, ∀ β (hβ : β < α), ∀ z, prev β hβ = some z → z.val < y.val then
        some h.choose
      else none
  let f : SuccOrdIdx κ → Option {y : X // y < x} :=
    WellFounded.fix (wellFounded_lt (α := SuccOrdIdx κ)) step
  have hf_eq : ∀ α, f α = step α (fun β _ ↦ f β) :=
    fun α ↦ WellFounded.fix_eq (wellFounded_lt (α := SuccOrdIdx κ)) step α
  have hnone : ∃ α : SuccOrdIdx κ, f α = none := by
    by_contra hall
    push Not at hall
    let g : SuccOrdIdx κ → {y : X // y < x} := fun α ↦ (Option.isSome_iff_exists.mp
      (Option.ne_none_iff_isSome.mp (hall α))).choose
    have hg_eq : ∀ α, f α = some (g α) := fun α ↦
      (Option.isSome_iff_exists.mp (Option.ne_none_iff_isSome.mp (hall α))).choose_spec
    have hg_mono : ∀ {β α : SuccOrdIdx κ}, β < α → (g β).val < (g α).val := by
      intro β α hβα
      have hstep := hf_eq α
      rw [hg_eq α] at hstep
      dsimp only [step] at hstep
      split_ifs at hstep with hex
      · have hch : hex.choose = g α := Option.some.inj hstep.symm
        rw [← hch]
        exact hex.choose_spec β hβα (g β) (hg_eq β)
    let fam : SuccOrdIdx κ → Set X := fun α ↦ Set.Ioo (g α).val (g (Order.succ α)).val
    have hfam_open : ∀ α, IsOpen (fam α) := fun _ ↦ isOpen_Ioo
    have hfam_ne : ∀ α, (fam α).Nonempty := fun α ↦
      let ⟨m, hm1, hm2⟩ := exists_between (hg_mono (lt_succ_succOrdIdx hκ α))
      ⟨m, hm1, hm2⟩
    have hfam_disj : Pairwise (Disjoint on fam) := by
      intro α β hne
      rw [Function.onFun, Set.disjoint_left]
      intro w hwα hwβ
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · have h1 : (g (Order.succ α)).val ≤ (g β).val := by
          rcases (Order.succ_le_of_lt hlt).lt_or_eq with h | h
          · exact (hg_mono h).le
          · rw [h]
        exact not_lt_of_ge (hwα.2.le.trans h1) hwβ.1
      · have h1 : (g (Order.succ β)).val ≤ (g α).val := by
          rcases (Order.succ_le_of_lt hgt).lt_or_eq with h | h
          · exact (hg_mono h).le
          · rw [h]
        exact not_lt_of_ge (hwβ.2.le.trans h1) hwα.1
    have hfam_inj : Injective fam := fun α β h ↦ by
      by_contra hne
      obtain ⟨w, hw⟩ := hfam_ne α
      exact Set.disjoint_left.mp (hfam_disj hne) hw (h ▸ hw)
    have hle : #(range fam) ≤ cellularity X :=
      mk_le_cellularity (by rintro _ ⟨α, rfl⟩; exact ⟨hfam_open α, hfam_ne α⟩)
        (by
          rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩ hne
          exact hfam_disj fun h ↦ hne (congrArg fam h))
    rw [Cardinal.mk_range_eq fam hfam_inj, mk_succOrdIdx] at hle
    exact not_lt.mpr hle (Order.lt_succ κ)
  obtain ⟨α₀, hα₀⟩ := hnone
  let A : Set X := {y | ∃ β < α₀, ∃ z : {z : X // z < x}, f β = some z ∧ z.val = y}
  refine ⟨A, ?_, ?_, ?_⟩
  · rintro y ⟨_, _, z, _, rfl⟩; exact z.property
  · have hsub : A ⊆ range (fun p : {β : SuccOrdIdx κ // β < α₀} ↦
        (f p.val).elim x Subtype.val) := by
      rintro y ⟨β, hβ, z, hfz, rfl⟩
      refine ⟨⟨β, hβ⟩, ?_⟩
      simp [hfz]
    calc
      #A ≤ #(range (fun p : {β : SuccOrdIdx κ // β < α₀} ↦ (f p.val).elim x Subtype.val)) :=
        Cardinal.mk_le_mk_of_subset hsub
      _ ≤ #{β : SuccOrdIdx κ // β < α₀} := Cardinal.mk_range_le
      _ = (ordOf α₀).card := by
        let e : {β : SuccOrdIdx κ // β < α₀} ≃ (ordOf α₀).ToType :=
          { toFun := fun p ↦ (Ordinal.ToType.mk : Set.Iio (ordOf α₀) ≃o (ordOf α₀).ToType)
              ⟨ordOf p.val, ordOf_lt_iff.mpr p.property⟩
            invFun := fun a ↦
              let o := ((Ordinal.ToType.mk : Set.Iio (ordOf α₀) ≃o (ordOf α₀).ToType).symm a)
              ⟨ofOrd o.val (o.property.trans (ordOf_lt α₀)),
                ordOf_lt_iff.mp (by rw [ordOf_ofOrd]; exact o.property)⟩
            left_inv := fun p ↦ by ext; simp
            right_inv := fun a ↦ by
              apply (Ordinal.ToType.mk : Set.Iio (ordOf α₀) ≃o (ordOf α₀).ToType).symm.injective
              ext; simp }
        rw [Cardinal.mk_congr e, Cardinal.mk_toType]
      _ ≤ κ := card_ordOf_le α₀
  · intro y hy
    have hstep := hf_eq α₀
    rw [hα₀] at hstep
    dsimp only [step] at hstep
    split_ifs at hstep with hex
    · push Not at hex
      obtain ⟨β, hβ, z, hfz, hle⟩ := hex ⟨y, hy⟩
      exact ⟨z.val, ⟨β, hβ, z, hfz, rfl⟩, hle⟩

/-- In any bounded nontrivial densely ordered linear order with the order topology,
`character X ≤ cellularity X`. -/
theorem character_le_cellularity_of_denselyOrdered {X : Type} [LinearOrder X] [BoundedOrder X]
    [Nontrivial X] [TopologicalSpace X] [OrderTopology X] [DenselyOrdered X] :
    character X ≤ cellularity X := by
  have hκ_inf : (ℵ₀ : Cardinal.{0}) ≤ cellularity X := aleph0_le_cellularity X
  rw [character_le_iff hκ_inf]
  intro x
  obtain ⟨A, hAsub, hAcard, hAcof⟩ := exists_cofinal_Iio_le_cellularity x
  have hcell_od : cellularity Xᵒᵈ = cellularity X := by
    let e : Xᵒᵈ ≃ₜ X :=
      { toFun := OrderDual.ofDual
        invFun := OrderDual.toDual
        left_inv := fun _ ↦ rfl
        right_inv := fun _ ↦ rfl
        continuous_toFun := continuous_id
        continuous_invFun := continuous_id }
    exact cellularity_homeomorph e
  obtain ⟨B', hB'sub, hB'card, hB'cof⟩ :=
    exists_cofinal_Iio_le_cellularity (X := Xᵒᵈ) (OrderDual.toDual x)
  rw [hcell_od] at hB'card
  let B : Set X := OrderDual.ofDual '' B'
  have hBsub : B ⊆ Set.Ioi x := by
    rintro y ⟨z, hz, rfl⟩
    exact hB'sub hz
  have hBcard : #B ≤ cellularity X := (Cardinal.mk_image_le).trans hB'card
  have hBcoi : ∀ y > x, ∃ b ∈ B, b ≤ y := fun y hy ↦ by
    obtain ⟨z, hz, hzy⟩ := hB'cof (OrderDual.toDual y) hy
    exact ⟨OrderDual.ofDual z, ⟨z, hz, rfl⟩, hzy⟩
  let ℬ : Set (Set X) :=
    ((fun a ↦ Set.Ioi a) '' A) ∪
    (((fun b ↦ Set.Iio b) '' B) ∪ range (fun p : A × B ↦ Set.Ioo p.1.val p.2.val))
  have hℬcard : #ℬ ≤ cellularity X := by
    have h1 : #((fun a ↦ Set.Ioi a) '' A) ≤ cellularity X := (Cardinal.mk_image_le).trans hAcard
    have h2 : #((fun b ↦ Set.Iio b) '' B) ≤ cellularity X := (Cardinal.mk_image_le).trans hBcard
    have h3 : #(range (fun p : A × B ↦ Set.Ioo p.1.val p.2.val)) ≤ cellularity X := by
      calc
        #(range (fun p : A × B ↦ Set.Ioo p.1.val p.2.val)) ≤ #(A × B) := Cardinal.mk_range_le
        _ = #A * #B := by rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
        _ ≤ cellularity X * cellularity X := mul_le_mul' hAcard hBcard
        _ = cellularity X := Cardinal.mul_eq_self hκ_inf
    have h23 : #(((fun b ↦ Set.Iio b) '' B) ∪
        range (fun p : A × B ↦ Set.Ioo p.1.val p.2.val) : Set (Set X)) ≤ cellularity X := by
      refine (Cardinal.mk_union_le _ _).trans ?_
      rw [← Cardinal.add_eq_self hκ_inf]
      exact add_le_add h2 h3
    refine (Cardinal.mk_union_le _ _).trans ?_
    rw [← Cardinal.add_eq_self hκ_inf]
    exact add_le_add h1 h23
  have hℬopen : ∀ V ∈ ℬ, IsOpen V ∧ x ∈ V := by
    intro V hV
    rcases hV with ⟨a, ha, rfl⟩ | (⟨b, hb, rfl⟩ | ⟨⟨⟨a, ha⟩, ⟨b, hb⟩⟩, rfl⟩)
    · exact ⟨isOpen_Ioi, hAsub ha⟩
    · exact ⟨isOpen_Iio, hBsub hb⟩
    · exact ⟨isOpen_Ioo, ⟨hAsub ha, hBsub hb⟩⟩
  have hℬbase : ∀ U, IsOpen U → x ∈ U → ∃ V ∈ ℬ, V ⊆ U := by
    intro U hUo hxU
    have hU : U ∈ 𝓝 x := hUo.mem_nhds hxU
    by_cases hbot : x = ⊥
    · subst hbot
      obtain ⟨z, hz, hsub⟩ := nhds_bot_basis.mem_iff.mp hU
      obtain ⟨b, hbB, hbz⟩ := hBcoi z hz
      exact ⟨Set.Iio b, Or.inr (Or.inl ⟨b, hbB, rfl⟩), fun w hw ↦ hsub (lt_of_lt_of_le hw hbz)⟩
    · by_cases htop : x = ⊤
      · subst htop
        obtain ⟨y, hy, hsub⟩ := nhds_top_basis.mem_iff.mp hU
        obtain ⟨a, haA, hya⟩ := hAcof y hy
        exact ⟨Set.Ioi a, Or.inl ⟨a, haA, rfl⟩, fun w hw ↦ hsub (lt_of_le_of_lt hya hw)⟩
      · have hl : ∃ l, l < x := ⟨⊥, bot_lt_iff_ne_bot.mpr hbot⟩
        have hu : ∃ u, x < u := ⟨⊤, lt_top_iff_ne_top.mpr htop⟩
        obtain ⟨⟨y, z⟩, ⟨hyx, hxz⟩, hsub⟩ := (nhds_basis_Ioo' hl hu).mem_iff.mp hU
        obtain ⟨a, haA, hya⟩ := hAcof y hyx
        obtain ⟨b, hbB, hbz⟩ := hBcoi z hxz
        exact ⟨Set.Ioo a b, Or.inr (Or.inr ⟨⟨⟨a, haA⟩, ⟨b, hbB⟩⟩, rfl⟩), fun w hw ↦
          hsub ⟨lt_of_le_of_lt hya hw.1, lt_of_lt_of_le hw.2 hbz⟩⟩
  exact ⟨ℬ, hℬopen, hℬbase, hℬcard⟩

/-! ### Part 4: Compact `κ⁺`-Souslin Continuum `HigherSuslinContinuum T` -/

/-- The compact Hausdorff `κ⁺`-Souslin continuum: the Dedekind–MacNeille completion of the
lexicographically ordered nodes of a normal binary `κ⁺`-Souslin tree `T`. -/
abbrev HigherSuslinContinuum {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ) : Type :=
  DedekindCut T.Node

namespace HigherSuslinContinuum

variable {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ)

/-- The open cone interval of a tree node `t` inside `HigherSuslinContinuum T`: all points strictly
between two embedded extensions of `t`. -/
def coneSet (t : T.Node) : Set (HigherSuslinContinuum T) :=
  {x | ∃ u₁ u₂ : T.Node, T.Prefix t u₁ ∧ T.Prefix t u₂ ∧
    DedekindCut.embed u₁ < x ∧ x < DedekindCut.embed u₂}

theorem isOpen_coneSet (t : T.Node) : IsOpen (coneSet T t) := by
  have hEq : coneSet T t =
      ⋃ (u₁ : {u : T.Node // T.Prefix t u}) (u₂ : {u : T.Node // T.Prefix t u}),
        Set.Ioo (DedekindCut.embed u₁.val) (DedekindCut.embed u₂.val) := by
    ext x
    simp only [coneSet, Set.mem_ofPred_eq, Set.mem_iUnion, Set.mem_Ioo]
    constructor
    · rintro ⟨u₁, u₂, hu₁, hu₂, h1, h2⟩; exact ⟨⟨u₁, hu₁⟩, ⟨u₂, hu₂⟩, h1, h2⟩
    · rintro ⟨⟨u₁, hu₁⟩, ⟨u₂, hu₂⟩, h1, h2⟩; exact ⟨u₁, u₂, hu₁, hu₂, h1, h2⟩
  rw [hEq]
  exact isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_Ioo

theorem embed_mem_coneSet (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (t : T.Node) :
    DedekindCut.embed t ∈ coneSet T t :=
  ⟨T.left t, T.right t, T.prefix_left t, T.prefix_right t,
    DedekindCut.embed_lt_iff.mpr (T.left_lt hκ t), DedekindCut.embed_lt_iff.mpr (T.lt_right hκ t)⟩

theorem coneSet_nonempty (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (t : T.Node) : (coneSet T t).Nonempty :=
  ⟨DedekindCut.embed t, embed_mem_coneSet T hκ t⟩

theorem coneSet_mono {s t : T.Node} (hst : T.Prefix s t) : coneSet T t ⊆ coneSet T s := by
  rintro x ⟨u₁, u₂, hu₁, hu₂, h1, h2⟩
  exact ⟨u₁, u₂, T.prefix_trans hst hu₁, T.prefix_trans hst hu₂, h1, h2⟩

theorem coneSet_disjoint_of_incompatible {s t : T.Node} (hst : ¬T.Prefix s t)
    (hts : ¬T.Prefix t s) : Disjoint (coneSet T s) (coneSet T t) := by
  rw [Set.disjoint_left]
  rintro x ⟨u₁, u₂, hu₁, hu₂, h1, h2⟩ ⟨v₁, v₂, hv₁, hv₂, k1, k2⟩
  rcases T.incompatible_cones_ordered hst hts with hlt | hgt
  · have h : DedekindCut.embed u₂ < DedekindCut.embed v₁ :=
      DedekindCut.embed_lt_iff.mpr (hlt u₂ v₁ hu₂ hv₁)
    exact not_lt_of_gt (h2.trans h) k1
  · have h : DedekindCut.embed v₂ < DedekindCut.embed u₁ :=
      DedekindCut.embed_lt_iff.mpr (hgt u₁ v₂ hu₁ hv₂)
    exact not_lt_of_gt (k2.trans h) h1

/-- Every nonempty open set in `HigherSuslinContinuum T` contains the embedded prefix cone of some
node `r ∈ T`. -/
theorem exists_node_cone_subset (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    {U : Set (HigherSuslinContinuum T)} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ r : T.Node, ∀ u, T.Prefix r u → DedekindCut.embed u ∈ U := by
  have : NoMinOrder T.Node := T.noMinOrder_node hκ
  have : NoMaxOrder T.Node := T.noMaxOrder_node hκ
  have : DenselyOrdered T.Node := T.denselyOrdered_node hκ
  obtain ⟨s, t, hst, hsub⟩ := DedekindCut.exists_embed_Ioo_subset hU hne
  obtain ⟨r, hr⟩ := T.exists_prefix_cone_subset hκ hst
  exact ⟨r, fun u hu ↦ hsub ⟨DedekindCut.embed_lt_iff.mpr (hr u hu).1,
    DedekindCut.embed_lt_iff.mpr (hr u hu).2⟩⟩

theorem cellularity_le (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    cellularity (HigherSuslinContinuum T) ≤ κ := by
  rw [cellularity_le_iff hκ]
  intro 𝒰 hopen hdisj
  choose r hr using fun u : 𝒰 ↦
    exists_node_cone_subset T hκ (hopen u u.property).1 (hopen u u.property).2
  have hanti : ∀ u v : 𝒰, u ≠ v → ¬T.Prefix (r u) (r v) := by
    intro u v huv hpre
    have hi : DedekindCut.embed (r v) ∈ u.val := hr u (r v) hpre
    have hj : DedekindCut.embed (r v) ∈ v.val := hr v (r v) (T.prefix_refl _)
    exact Set.disjoint_left.mp (hdisj u.property v.property (Subtype.coe_ne_coe.mpr huv)) hi hj
  have hinj : Injective r := fun u v h ↦ by
    by_contra hne
    exact hanti u v hne (h ▸ T.prefix_refl _)
  have hcard : #(range r) ≤ κ := by
    refine T.antichains (range r) ?_
    rintro _ ⟨u, rfl⟩ _ ⟨v, rfl⟩ hne
    exact hanti u v fun huv ↦ hne (congrArg r huv)
  simpa [Cardinal.mk_range_eq r hinj] using hcard

theorem character_le (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    character (HigherSuslinContinuum T) ≤ κ := by
  have : NoMinOrder T.Node := T.noMinOrder_node hκ
  have : DenselyOrdered T.Node := T.denselyOrdered_node hκ
  exact character_le_cellularity_of_denselyOrdered.trans (cellularity_le T hκ)

theorem lindelofDegree_eq (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    lindelofDegree (HigherSuslinContinuum T) = ℵ₀ := by
  have : NoMinOrder T.Node := T.noMinOrder_node hκ
  exact lindelofDegree_eq_aleph0_iff.mpr inferInstance

/-- Every single point `x` in `HigherSuslinContinuum T` misses all node cones at some level
`a : SuccOrdIdx κ`. -/
theorem exists_level_disjoint (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (x : HigherSuslinContinuum T) :
    ∃ a : SuccOrdIdx κ, ∀ t : T.Node, T.height t = a → x ∉ coneSet T t := by
  by_contra hno
  push Not at hno
  choose f hfht hfx using hno
  have hmono : ∀ a b : SuccOrdIdx κ, a ≤ b → T.Prefix (f a) (f b) := by
    intro a b hab
    have hle_b : a ≤ T.height (f b) := by rw [hfht b]; exact hab
    obtain ⟨s, hsht, hspre⟩ := T.initial (f b) a hle_b
    have hxs : x ∈ coneSet T s := coneSet_mono T hspre (hfx b)
    have hsf : s = f a := by
      by_contra hne
      have h1 : ¬T.Prefix s (f a) := fun hp ↦
        hne (T.prefix_antisymm hp (by
          have hh : T.height s = T.height (f a) := hsht.trans (hfht a).symm
          exact ⟨hh.symm.le, fun c hc ↦ (hp.2 c (hh ▸ hc)).symm⟩))
      have h2 : ¬T.Prefix (f a) s := fun hp ↦
        hne (T.prefix_antisymm (by
          have hh : T.height s = T.height (f a) := hsht.trans (hfht a).symm
          exact ⟨hh.le, fun c hc ↦ (hp.2 c (hh.symm ▸ hc)).symm⟩) hp)
      exact Set.disjoint_left.mp (coneSet_disjoint_of_incompatible T h1 h2) hxs (hfx a)
    exact hsf ▸ hspre
  exact T.no_full_chain hκ f hfht hmono

/-- No subset of cardinality `≤ κ` is dense in `HigherSuslinContinuum T`, so `κ⁺ ≤ d`. -/
theorem succ_le_density (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    Order.succ κ ≤ density (HigherSuslinContinuum T) := by
  by_contra hlt
  have hle : density (HigherSuslinContinuum T) ≤ κ := Order.lt_succ_iff.mp (not_le.mp hlt)
  obtain ⟨D, hDdense, hDcard⟩ := exists_dense_mk_le_density (HigherSuslinContinuum T)
  have hDle : #D ≤ κ := hDcard.trans hle
  choose lv hlv using fun x : D ↦ exists_level_disjoint T hκ x.val
  have hImgCard : #(range lv) ≤ κ := Cardinal.mk_range_le.trans hDle
  obtain ⟨a, ha⟩ := exists_strict_upper_bound_succOrdIdx hκ hImgCard
  obtain ⟨t, ht⟩ := T.exists_node_of_height a
  obtain ⟨x, hxt, hxD⟩ := hDdense.inter_open_nonempty (coneSet T t) (isOpen_coneSet T t)
    (coneSet_nonempty T hκ t)
  have hle_a : lv ⟨x, hxD⟩ ≤ T.height t := ht ▸ (ha (lv ⟨x, hxD⟩) ⟨⟨x, hxD⟩, rfl⟩).le
  obtain ⟨s, hsht, hspre⟩ := T.initial t (lv ⟨x, hxD⟩) hle_a
  exact hlv ⟨x, hxD⟩ s hsht (coneSet_mono T hspre hxt)

theorem infinite_of_aleph0_le (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    Infinite (HigherSuslinContinuum T) := by
  have h1 : (ℵ₀ : Cardinal.{0}) ≤ card (HigherSuslinContinuum T) :=
    ((hκ.trans (Order.le_succ κ)).trans (succ_le_density T hκ)).trans (density_le_card _)
  by_contra hfin
  rw [not_infinite_iff_finite] at hfin
  have hlt : #(HigherSuslinContinuum T) < (ℵ₀ : Cardinal.{0}) := Cardinal.mk_lt_aleph0
  have hcard : card (HigherSuslinContinuum T) = ℵ₀ := by
    unfold card
    exact max_eq_left hlt.le
  have hsucc : Order.succ κ ≤ ℵ₀ :=
    ((succ_le_density T hκ).trans (density_le_card _)).trans hcard.le
  exact not_lt.mpr (hsucc.trans hκ) (Order.lt_succ κ)

/-- Under `GCH`, `card (HigherSuslinContinuum T) = Order.succ κ`. -/
theorem card_eq_of_gch (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (hGCH : GCH.{0}) :
    card (HigherSuslinContinuum T) = Order.succ κ := by
  have : Infinite (HigherSuslinContinuum T) := infinite_of_aleph0_le T hκ
  refine le_antisymm ?_ ((succ_le_density T hκ).trans (density_le_card _))
  calc
    card (HigherSuslinContinuum T) ≤ (2 : Cardinal.{0}) ^
        (cellularity (HigherSuslinContinuum T) * character (HigherSuslinContinuum T)) :=
      card_le_two_pow_cellularity_mul_character _
    _ ≤ (2 : Cardinal.{0}) ^ (κ * κ) :=
      Cardinal.power_le_power_left two_ne_zero (mul_le_mul' (cellularity_le T hκ)
        (character_le T hκ))
    _ = (2 : Cardinal.{0}) ^ κ := by rw [Cardinal.mul_eq_self hκ]
    _ = Order.succ κ := hGCH κ hκ

/-- Under `GCH`, `density (HigherSuslinContinuum T) = Order.succ κ`. -/
theorem density_eq_of_gch (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (hGCH : GCH.{0}) :
    density (HigherSuslinContinuum T) = Order.succ κ :=
  le_antisymm ((density_le_card _).trans (card_eq_of_gch T hκ hGCH).le) (succ_le_density T hκ)

/-- Under `GCH`, `weight (HigherSuslinContinuum T) = Order.succ κ`. -/
theorem weight_eq_of_gch (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (hGCH : GCH.{0}) :
    weight (HigherSuslinContinuum T) = Order.succ κ := by
  refine le_antisymm ?_ ((succ_le_density T hκ).trans (density_le_weight _))
  calc
    weight (HigherSuslinContinuum T) ≤
        max (card (HigherSuslinContinuum T)) (character (HigherSuslinContinuum T)) :=
      weight_le_max_card_character _
    _ ≤ max (Order.succ κ) κ :=
      max_le_max (card_eq_of_gch T hκ hGCH).le (character_le T hκ)
    _ = Order.succ κ := max_eq_left (Order.le_succ κ)

end HigherSuslinContinuum

/-! ### Part 5: Pinned Space `HigherSuslinPinned T` and All Four Bucket B Profiles -/

/-- The pinned compact Hausdorff `κ⁺`-Souslin continuum `HigherSuslinContinuum T ⊕ FortCard κ`,
which pins `c = χ = κ` while keeping `L = ℵ₀` and `d = w = card = κ⁺` under `GCH`. -/
abbrev HigherSuslinPinned {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ) : Type :=
  HigherSuslinContinuum T ⊕ FortCard κ

theorem classicSixVec_higherSuslinPinned {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ)
    (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (hGCH : GCH.{0}) :
    classicSixVec (HigherSuslinPinned T) =
      ![κ, Order.succ κ, Order.succ κ, ℵ₀, κ, Order.succ κ] := by
  have : Infinite (HigherSuslinContinuum T) := HigherSuslinContinuum.infinite_of_aleph0_le T hκ
  have : Infinite κ.out := Cardinal.aleph0_le_mk_iff.mp (by rw [Cardinal.mk_out]; exact hκ)
  have : Infinite (FortCard κ) :=
    Infinite.of_injective (Option.some : κ.out → FortCard κ) (Option.some_injective κ.out)
  have hκ_succ : κ ≤ Order.succ κ := Order.le_succ κ
  ext i
  rw [classicSixVec_sum]
  fin_cases i
  · change max (cellularity (HigherSuslinContinuum T)) (cellularity (FortCard κ)) = κ
    rw [FortCard.cellularity_eq hκ, max_eq_right (HigherSuslinContinuum.cellularity_le T hκ)]
  · change max (density (HigherSuslinContinuum T)) (density (FortCard κ)) = Order.succ κ
    rw [HigherSuslinContinuum.density_eq_of_gch T hκ hGCH, FortCard.density_eq hκ,
      max_eq_left hκ_succ]
  · change max (weight (HigherSuslinContinuum T)) (weight (FortCard κ)) = Order.succ κ
    rw [HigherSuslinContinuum.weight_eq_of_gch T hκ hGCH, FortCard.weight_eq hκ,
      max_eq_left hκ_succ]
  · change max (lindelofDegree (HigherSuslinContinuum T)) (lindelofDegree (FortCard κ)) = ℵ₀
    rw [HigherSuslinContinuum.lindelofDegree_eq T hκ, FortCard.lindelofDegree_eq, max_self]
  · change max (character (HigherSuslinContinuum T)) (character (FortCard κ)) = κ
    rw [FortCard.character_eq hκ, max_eq_right (HigherSuslinContinuum.character_le T hκ)]
  · change max (card (HigherSuslinContinuum T)) (card (FortCard κ)) = Order.succ κ
    rw [HigherSuslinContinuum.card_eq_of_gch T hκ hGCH, FortCard.card_eq hκ, max_eq_left hκ_succ]

/-- **Bucket B, Profile 1**: `(ℵ₁, ℵ₂, ℵ₂, ℵ₀, ℵ₁, ℵ₂)` from `GCH` and an `ℵ₂`-Souslin tree. -/
theorem classicSixVec_bucketB_122012 (hGCH : GCH.{0})
    (T : HigherBinarySouslinTree (Cardinal.aleph.{0} 1)) :
    classicSixVec (HigherSuslinPinned T) =
      ![Cardinal.aleph.{0} 1, Cardinal.aleph.{0} 2, Cardinal.aleph.{0} 2,
        ℵ₀, Cardinal.aleph.{0} 1, Cardinal.aleph.{0} 2] := by
  refine (classicSixVec_higherSuslinPinned T (Cardinal.aleph0_le_aleph 1) hGCH).trans ?_
  have h12 : Order.succ (Cardinal.aleph.{0} 1) = Cardinal.aleph.{0} 2 := by
    rw [Cardinal.succ_aleph]; congr 1; norm_num
  rw [h12]

/-- **Bucket B, Profile 2**: `(ℵ₂, ℵ₃, ℵ₃, ℵ₀, ℵ₂, ℵ₃)` from `GCH` and an `ℵ₃`-Souslin tree. -/
theorem classicSixVec_bucketB_233023 (hGCH : GCH.{0})
    (T : HigherBinarySouslinTree (Cardinal.aleph.{0} 2)) :
    classicSixVec (HigherSuslinPinned T) =
      ![Cardinal.aleph.{0} 2, Cardinal.aleph.{0} 3, Cardinal.aleph.{0} 3,
        ℵ₀, Cardinal.aleph.{0} 2, Cardinal.aleph.{0} 3] := by
  refine (classicSixVec_higherSuslinPinned T (Cardinal.aleph0_le_aleph 2) hGCH).trans ?_
  have h23 : Order.succ (Cardinal.aleph.{0} 2) = Cardinal.aleph.{0} 3 := by
    rw [Cardinal.succ_aleph]; norm_num
  rw [h23]

/-- **Bucket B, Profile 3**: `(ℵ₂, ℵ₃, ℵ₃, ℵ₁, ℵ₂, ℵ₃)` from `GCH` and an `ℵ₃`-Souslin tree
(`HigherSuslinPinned T₂ ⊕ NiemytzkiSub 𝔠 le_rfl`). -/
theorem classicSixVec_bucketB_233123 (hGCH : GCH.{0})
    (T : HigherBinarySouslinTree (Cardinal.aleph.{0} 2)) :
    classicSixVec (HigherSuslinPinned T ⊕ NiemytzkiSub 𝔠 le_rfl) =
      ![Cardinal.aleph.{0} 2, Cardinal.aleph.{0} 3, Cardinal.aleph.{0} 3,
        Cardinal.aleph.{0} 1, Cardinal.aleph.{0} 2, Cardinal.aleph.{0} 3] := by
  have : Infinite (HigherSuslinContinuum T) :=
    HigherSuslinContinuum.infinite_of_aleph0_le T (Cardinal.aleph0_le_aleph 2)
  have hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1 := by
    rw [← Cardinal.two_power_aleph0, hGCH ℵ₀ le_rfl, Cardinal.succ_aleph0]
  have h1 := classicSixVec_bucketB_233023 hGCH T
  have hle0c : (ℵ₀ : Cardinal.{0}) ≤ 𝔠 := Cardinal.aleph0_lt_continuum.le
  have hle01 : (ℵ₀ : Cardinal.{0}) ≤ Cardinal.aleph.{0} 1 := Cardinal.aleph0_le_aleph 1
  have hle02 : (ℵ₀ : Cardinal.{0}) ≤ Cardinal.aleph.{0} 2 := Cardinal.aleph0_le_aleph 2
  have hle03 : (ℵ₀ : Cardinal.{0}) ≤ Cardinal.aleph.{0} 3 := Cardinal.aleph0_le_aleph 3
  have hle13 : Cardinal.aleph.{0} 1 ≤ Cardinal.aleph.{0} 3 :=
    Cardinal.aleph_le_aleph.mpr (by norm_num)
  ext i
  rw [classicSixVec_sum, congrFun h1 i]
  fin_cases i
  · change max (Cardinal.aleph.{0} 2) (cellularity (NiemytzkiSub 𝔠 le_rfl)) = Cardinal.aleph.{0} 2
    rw [NiemytzkiSub.cellularity_eq, max_eq_left hle02]
  · change max (Cardinal.aleph.{0} 3) (density (NiemytzkiSub 𝔠 le_rfl)) = Cardinal.aleph.{0} 3
    rw [NiemytzkiSub.density_eq, max_eq_left hle03]
  · change max (Cardinal.aleph.{0} 3) (weight (NiemytzkiSub 𝔠 le_rfl)) = Cardinal.aleph.{0} 3
    rw [NiemytzkiSub.weight_eq hle0c, hCH, max_eq_left hle13]
  · change max ℵ₀ (lindelofDegree (NiemytzkiSub 𝔠 le_rfl)) = Cardinal.aleph.{0} 1
    rw [NiemytzkiSub.lindelofDegree_eq hle0c, hCH, max_eq_right hle01]
  · change max (Cardinal.aleph.{0} 2) (character (NiemytzkiSub 𝔠 le_rfl)) = Cardinal.aleph.{0} 2
    rw [NiemytzkiSub.character_eq, max_eq_left hle02]
  · change max (Cardinal.aleph.{0} 3) (card (NiemytzkiSub 𝔠 le_rfl)) = Cardinal.aleph.{0} 3
    rw [NiemytzkiSub.card_eq hle0c, hCH, max_eq_left hle13]

/-- **Bucket B, Profile 4**: `(ℵ₃, ℵ₄, ℵ₄, ℵ₂, ℵ₃, ℵ₄)` from `GCH` and an `ℵ₄`-Souslin tree
(`HigherSuslinPinned T₃ ⊕ DiscreteCard ℵ₂`). -/
theorem classicSixVec_bucketB_344234 (hGCH : GCH.{0})
    (T : HigherBinarySouslinTree (Cardinal.aleph.{0} 3)) :
    classicSixVec (HigherSuslinPinned T ⊕ DiscreteCard (Cardinal.aleph.{0} 2)) =
      ![Cardinal.aleph.{0} 3, Cardinal.aleph.{0} 4, Cardinal.aleph.{0} 4,
        Cardinal.aleph.{0} 2, Cardinal.aleph.{0} 3, Cardinal.aleph.{0} 4] := by
  have : Infinite (HigherSuslinContinuum T) :=
    HigherSuslinContinuum.infinite_of_aleph0_le T (Cardinal.aleph0_le_aleph 3)
  have hinf2 : (ℵ₀ : Cardinal.{0}) ≤ Cardinal.aleph.{0} 2 := Cardinal.aleph0_le_aleph 2
  have : Infinite (DiscreteCard (Cardinal.aleph.{0} 2)) :=
    Cardinal.aleph0_le_mk_iff.mp (by
      change (ℵ₀ : Cardinal.{0}) ≤ #(Cardinal.aleph.{0} 2).out
      rw [Cardinal.mk_out]; exact hinf2)
  have h1 : classicSixVec (HigherSuslinPinned T) =
      ![Cardinal.aleph.{0} 3, Cardinal.aleph.{0} 4, Cardinal.aleph.{0} 4,
        ℵ₀, Cardinal.aleph.{0} 3, Cardinal.aleph.{0} 4] := by
    refine (classicSixVec_higherSuslinPinned T (Cardinal.aleph0_le_aleph 3) hGCH).trans ?_
    have h34 : Order.succ (Cardinal.aleph.{0} 3) = Cardinal.aleph.{0} 4 := by
      rw [Cardinal.succ_aleph]; norm_num
    rw [h34]
  have hle03 : (ℵ₀ : Cardinal.{0}) ≤ Cardinal.aleph.{0} 3 := Cardinal.aleph0_le_aleph 3
  have hle23 : Cardinal.aleph.{0} 2 ≤ Cardinal.aleph.{0} 3 :=
    Cardinal.aleph_le_aleph.mpr (by
      change ((2 : ℕ) : Ordinal.{0}) ≤ (3 : ℕ)
      exact_mod_cast (by omega : 2 ≤ 3))
  have hle24 : Cardinal.aleph.{0} 2 ≤ Cardinal.aleph.{0} 4 :=
    Cardinal.aleph_le_aleph.mpr (by
      change ((2 : ℕ) : Ordinal.{0}) ≤ (4 : ℕ)
      exact_mod_cast (by omega : 2 ≤ 4))
  ext i
  rw [classicSixVec_sum, congrFun h1 i]
  fin_cases i
  · change max (Cardinal.aleph.{0} 3) (cellularity (DiscreteCard (Cardinal.aleph.{0} 2))) =
      Cardinal.aleph.{0} 3
    rw [DiscreteCard.cellularity_eq hinf2, max_eq_left hle23]
  · change max (Cardinal.aleph.{0} 4) (density (DiscreteCard (Cardinal.aleph.{0} 2))) =
      Cardinal.aleph.{0} 4
    rw [DiscreteCard.density_eq hinf2, max_eq_left hle24]
  · change max (Cardinal.aleph.{0} 4) (weight (DiscreteCard (Cardinal.aleph.{0} 2))) =
      Cardinal.aleph.{0} 4
    rw [DiscreteCard.weight_eq hinf2, max_eq_left hle24]
  · change max ℵ₀ (lindelofDegree (DiscreteCard (Cardinal.aleph.{0} 2))) = Cardinal.aleph.{0} 2
    rw [DiscreteCard.lindelofDegree_eq hinf2, max_eq_right hinf2]
  · change max (Cardinal.aleph.{0} 3) (character (DiscreteCard (Cardinal.aleph.{0} 2))) =
      Cardinal.aleph.{0} 3
    rw [DiscreteCard.character_eq, max_eq_left hle03]
  · change max (Cardinal.aleph.{0} 4) (card (DiscreteCard (Cardinal.aleph.{0} 2))) =
      Cardinal.aleph.{0} 4
    rw [DiscreteCard.card_eq hinf2, max_eq_left hle24]

end TopologyByExample.Cardinals

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.SpacesBucketD
section _Consolidated_002

/-!
# Bucket D Topological Witnesses: First-Countable `ℵ₁`-cc Spaces of Size `ℵ₂`

This module defines the purely combinatorial first-countable clopen neighborhood-base inputs on
`OmegaTwo := (Cardinal.aleph.{0} 2).ord.ToType` realizing the **2 profiles of Bucket D** under
`CH` (and hence under `GCH`):

1. **`BucketD1Space W`** (`(1, 2, 2, 1, 0, 2)`): `c = L = ℵ₁ = 𝔠`, `χ = ℵ₀`, `d = w = |X| = ℵ₂`.
2. **`BucketD2Space W`** (`(1, 2, 2, 2, 0, 2)`): `c = ℵ₁ = 𝔠`, `χ = ℵ₀`, `d = w = L = |X| = ℵ₂`.

Notice that under `CH` (`𝔠 = ℵ₁`), any first-countable Hausdorff space `X` of cardinality `ℵ₂`
with `c(X) ≤ ℵ₁` automatically satisfies `c(X) = ℵ₁` (by Hajnal–Juhász, `|X| ≤ 2 ^ (c · χ)`),
`d(X) = w(X) = ℵ₂` (by Pospíšil, `|X| ≤ d ^ χ`, and `w ≤ max card χ`), and `L(X) ≥ ℵ₁` (by
Arhangel'skiĭ, `|X| ≤ 2 ^ (L · χ)`). Thus `L(X) ≤ ℵ₁` pins `(1, 2, 2, 1, 0, 2)` and a closed
discrete subset of size `ℵ₂` pins `(1, 2, 2, 2, 0, 2)`.

The consistency of `GCH ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness` with `ZFC` is proved by
countably closed `ℵ₂`-cc forcing over `L` in `TopologyByExample.Forcing.Examples.BucketDGCH`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Cardinal Filter
open scoped Cardinal Ordinal Topology

namespace TopologyByExample.Cardinals

/-- The ordinal index type of order type `ω₂ = (ℵ₂).ord`, of cardinality `ℵ₂`. -/
abbrev OmegaTwo : Type := OrdIdx (Cardinal.aleph.{0} 2)

theorem mk_omegaTwo : #OmegaTwo = Cardinal.aleph.{0} 2 :=
  mk_ordIdx (Cardinal.aleph.{0} 2)

/-- A purely combinatorial countable clopen neighborhood-base system on `OmegaTwo`. -/
structure FirstCountableOmegaTwoBase where
  /-- Decreasing basic clopen neighborhoods `nbhd α n` around each `α : OmegaTwo`. -/
  nbhd : OmegaTwo → ℕ → Set OmegaTwo
  /-- Each point lies in every one of its own basic neighborhoods. -/
  mem_self : ∀ α n, α ∈ nbhd α n
  /-- Basic neighborhoods at each point are decreasing. -/
  antitone : ∀ α n, nbhd α (n + 1) ⊆ nbhd α n
  /-- Each basic neighborhood is open. -/
  open_base : ∀ α n β, β ∈ nbhd α n → ∃ m, nbhd β m ⊆ nbhd α n
  /-- Each basic neighborhood is closed. -/
  closed_base : ∀ α n β, β ∉ nbhd α n → ∃ m, Disjoint (nbhd β m) (nbhd α n)
  /-- Distinct points are separated by basic neighborhoods. -/
  separates : ∀ α β, α ≠ β → ∃ n, β ∉ nbhd α n

namespace FirstCountableOmegaTwoBase

variable (W : FirstCountableOmegaTwoBase)

theorem antitone_le {α : OmegaTwo} {m n : ℕ} (hmn : m ≤ n) : W.nbhd α n ⊆ W.nbhd α m := by
  induction hmn with
  | refl => exact Subset.rfl
  | step _ ih => exact (W.antitone α _).trans ih

/-- The carrier type equipped with the topology generated by `W.nbhd`. -/
structure Space (W : FirstCountableOmegaTwoBase) : Type where
  /-- Underlying point in `OmegaTwo`. -/
  val : OmegaTwo

theorem Space.ext {x y : Space W} (h : x.val = y.val) : x = y := by
  cases x; cases y; simp only [Space.mk.injEq]; exact h

/-- The image of a basic neighborhood in `Space W`. -/
def basicOpen (α : OmegaTwo) (n : ℕ) : Set (Space W) :=
  {x | x.val ∈ W.nbhd α n}

instance instTopologicalSpace : TopologicalSpace (Space W) where
  IsOpen U := ∀ x ∈ U, ∃ n, W.basicOpen x.val n ⊆ U
  isOpen_univ x _ := ⟨0, fun _ _ ↦ trivial⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨n, hn⟩ := hU x hx.1
    obtain ⟨m, hm⟩ := hV x hx.2
    refine ⟨max n m, fun y hy ↦ ⟨hn ?_, hm ?_⟩⟩
    · exact W.antitone_le (le_max_left n m) hy
    · exact W.antitone_le (le_max_right n m) hy
  isOpen_sUnion 𝒮 h𝒮 x hx := by
    obtain ⟨U, hU𝒮, hxU⟩ := Set.mem_sUnion.mp hx
    obtain ⟨n, hn⟩ := h𝒮 U hU𝒮 x hxU
    exact ⟨n, fun y hy ↦ Set.mem_sUnion.mpr ⟨U, hU𝒮, hn hy⟩⟩

theorem isOpen_basicOpen (α : OmegaTwo) (n : ℕ) : IsOpen (W.basicOpen α n) := by
  intro x hx
  obtain ⟨m, hm⟩ := W.open_base α n x.val hx
  exact ⟨m, fun y hy ↦ hm hy⟩

theorem mem_basicOpen_self (x : Space W) (n : ℕ) : x ∈ W.basicOpen x.val n :=
  W.mem_self x.val n

instance instT2Space : T2Space (Space W) where
  t2 x y hxy := by
    have hne : x.val ≠ y.val := fun h ↦ hxy (Space.ext W h)
    obtain ⟨n, hn⟩ := W.separates x.val y.val hne
    obtain ⟨m, hm⟩ := W.closed_base x.val n y.val hn
    refine ⟨W.basicOpen x.val n, W.basicOpen y.val m,
      W.isOpen_basicOpen x.val n, W.isOpen_basicOpen y.val m,
      W.mem_basicOpen_self x n, W.mem_basicOpen_self y m, ?_⟩
    rw [Set.disjoint_left]
    intro z hzx hzy
    exact Set.disjoint_left.mp hm hzy hzx

theorem card_eq : card (Space W) = Cardinal.aleph.{0} 2 := by
  have e : Space W ≃ OmegaTwo :=
    { toFun := Space.val
      invFun := Space.mk
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl }
  have hmk : #(Space W) = Cardinal.aleph.{0} 2 := by
    rw [Cardinal.mk_congr e, mk_omegaTwo]
  unfold card
  rw [hmk, max_eq_right (Cardinal.aleph0_le_aleph 2)]

instance instInfinite : Infinite (Space W) := by
  have e : Space W ≃ OmegaTwo :=
    { toFun := Space.val
      invFun := Space.mk
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl }
  exact Cardinal.aleph0_le_mk_iff.mp (by
    rw [Cardinal.mk_congr e, mk_omegaTwo]
    exact Cardinal.aleph0_le_aleph 2)

theorem character_eq : character (Space W) = ℵ₀ := by
  refine le_antisymm ?_ (aleph0_le_character _)
  rw [character_le_iff le_rfl]
  intro x
  refine ⟨range (W.basicOpen x.val), ?_, ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨W.isOpen_basicOpen x.val n, W.mem_basicOpen_self x n⟩
  · intro U hU hxU
    obtain ⟨n, hn⟩ := hU x hxU
    exact ⟨W.basicOpen x.val n, ⟨n, rfl⟩, hn⟩
  · exact Cardinal.mk_range_le.trans (by rw [Cardinal.mk_nat])

/-- Under `CH` (`𝔠 = ℵ₁`), `Space W` has `d = w = |X| = ℵ₂` and `c ≥ ℵ₁`, `L ≥ ℵ₁`. -/
theorem density_eq_of_ch (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1) :
    density (Space W) = Cardinal.aleph.{0} 2 := by
  have hcard : card (Space W) = Cardinal.aleph.{0} 2 := W.card_eq
  refine le_antisymm ((density_le_card _).trans hcard.le) ?_
  by_contra hlt
  have hle : density (Space W) ≤ Cardinal.aleph.{0} 1 := by
    have hsucc : Order.succ (Cardinal.aleph.{0} 1) = Cardinal.aleph.{0} 2 := by
      rw [Cardinal.succ_aleph]; norm_num
    exact Order.lt_succ_iff.mp (hsucc.symm ▸ not_le.mp hlt)
  have hposp : card (Space W) ≤ density (Space W) ^ character (Space W) :=
    card_le_density_pow_character _
  rw [hcard, W.character_eq] at hposp
  have hpow : density (Space W) ^ (ℵ₀ : Cardinal.{0}) ≤ Cardinal.aleph.{0} 1 := by
    calc
      density (Space W) ^ (ℵ₀ : Cardinal.{0}) ≤ (Cardinal.aleph.{0} 1) ^ (ℵ₀ : Cardinal.{0}) :=
        Cardinal.power_le_power_right hle
      _ = (𝔠 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) := by rw [hCH]
      _ = ((2 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0})) ^ (ℵ₀ : Cardinal.{0}) := by
        rw [Cardinal.two_power_aleph0]
      _ = (2 : Cardinal.{0}) ^ ((ℵ₀ : Cardinal.{0}) * (ℵ₀ : Cardinal.{0})) := by
        rw [← Cardinal.power_mul]
      _ = (2 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) := by rw [Cardinal.mul_eq_self le_rfl]
      _ = Cardinal.aleph.{0} 1 := by rw [Cardinal.two_power_aleph0, hCH]
  have h2le1 : Cardinal.aleph.{0} 2 ≤ Cardinal.aleph.{0} 1 := hposp.trans hpow
  exact not_lt.mpr h2le1 (Cardinal.aleph_lt_aleph.mpr (by norm_num))

theorem weight_eq_of_ch (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1) :
    weight (Space W) = Cardinal.aleph.{0} 2 := by
  refine le_antisymm ?_ ((W.density_eq_of_ch hCH).symm.le.trans (density_le_weight _))
  calc
    weight (Space W) ≤ max (card (Space W)) (character (Space W)) :=
      weight_le_max_card_character _
    _ = max (Cardinal.aleph.{0} 2) ℵ₀ := by rw [W.card_eq, W.character_eq]
    _ = Cardinal.aleph.{0} 2 := max_eq_left (Cardinal.aleph0_le_aleph 2)

theorem aleph1_le_cellularity_of_ch (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1) :
    Cardinal.aleph.{0} 1 ≤ cellularity (Space W) := by
  by_contra hlt
  have hc0 : cellularity (Space W) = ℵ₀ := by
    have hle : cellularity (Space W) ≤ ℵ₀ :=
      Order.lt_succ_iff.mp (Cardinal.succ_aleph0.symm ▸ not_le.mp hlt)
    exact le_antisymm hle (aleph0_le_cellularity _)
  have hhj : card (Space W) ≤ (2 : Cardinal.{0}) ^ (cellularity (Space W) * character (Space W)) :=
    card_le_two_pow_cellularity_mul_character _
  rw [W.card_eq, hc0, W.character_eq, Cardinal.mul_eq_self le_rfl,
    Cardinal.two_power_aleph0, hCH] at hhj
  exact not_lt.mpr hhj (Cardinal.aleph_lt_aleph.mpr (by norm_num))

theorem aleph1_le_lindelofDegree_of_ch (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1) :
    Cardinal.aleph.{0} 1 ≤ lindelofDegree (Space W) := by
  by_contra hlt
  have hL0 : lindelofDegree (Space W) = ℵ₀ := by
    have hle : lindelofDegree (Space W) ≤ ℵ₀ :=
      Order.lt_succ_iff.mp (Cardinal.succ_aleph0.symm ▸ not_le.mp hlt)
    exact le_antisymm hle (aleph0_le_lindelofDegree _)
  have harh : card (Space W) ≤
      (2 : Cardinal.{0}) ^ (character (Space W) * lindelofDegree (Space W)) :=
    card_le_two_pow_character_mul_lindelofDegree _
  rw [W.card_eq, hL0, W.character_eq, Cardinal.mul_eq_self le_rfl,
    Cardinal.two_power_aleph0, hCH] at harh
  exact not_lt.mpr harh (Cardinal.aleph_lt_aleph.mpr (by norm_num))

theorem cellularity_le_aleph1_of_basic
    (hcc : ∀ A : Set (OmegaTwo × ℕ),
      (∀ p ∈ A, ∀ q ∈ A, p ≠ q → Disjoint (W.nbhd p.1 p.2) (W.nbhd q.1 q.2)) →
      #A ≤ Cardinal.aleph.{0} 1) :
    cellularity (Space W) ≤ Cardinal.aleph.{0} 1 := by
  rw [cellularity_le_iff (Cardinal.aleph0_le_aleph 1)]
  intro 𝒰 hopen hdisj
  have hpick : ∀ u : 𝒰, ∃ p : OmegaTwo × ℕ, W.basicOpen p.1 p.2 ⊆ u.val := fun u ↦ by
    obtain ⟨x, hx⟩ := (hopen u.val u.property).2
    obtain ⟨n, hn⟩ := (hopen u.val u.property).1 x hx
    exact ⟨(x.val, n), hn⟩
  choose f hf using hpick
  have hfdisj : ∀ u v : 𝒰, u ≠ v → Disjoint (W.nbhd (f u).1 (f u).2) (W.nbhd (f v).1 (f v).2) := by
    intro u v huv
    rw [Set.disjoint_left]
    intro γ hγu hγv
    exact Set.disjoint_left.mp (hdisj u.property v.property (Subtype.coe_ne_coe.mpr huv))
      (hf u hγu) (hf v hγv)
  have hfinj : Injective f := fun u v h ↦ by
    by_contra hne
    have hd := hfdisj u v hne
    rw [h] at hd
    exact Set.disjoint_left.mp hd (W.mem_self (f v).1 (f v).2) (W.mem_self (f v).1 (f v).2)
  have hcard : #(range f) ≤ Cardinal.aleph.{0} 1 := by
    refine hcc (range f) ?_
    rintro _ ⟨u, rfl⟩ _ ⟨v, rfl⟩ hne
    exact hfdisj u v fun huv ↦ hne (congrArg f huv)
  simpa [Cardinal.mk_range_eq f hfinj] using hcard

end FirstCountableOmegaTwoBase

/-! ### Bucket D Profile 1: `(1, 2, 2, 1, 0, 2)` (`L = ℵ₁`) -/

/-- Pure combinatorial witness to Bucket D Profile 1 (`(1, 2, 2, 1, 0, 2)`): a countable clopen
neighborhood-base system on `ω₂` with cellularity `≤ ℵ₁` and Lindelöf degree `≤ ℵ₁`. -/
structure BucketD1Witness extends FirstCountableOmegaTwoBase where
  /-- Every pairwise disjoint family of basic neighborhoods has size at most `ℵ₁`. -/
  cellularity_aleph1 : ∀ A : Set (OmegaTwo × ℕ),
    (∀ p ∈ A, ∀ q ∈ A, p ≠ q → Disjoint (nbhd p.1 p.2) (nbhd q.1 q.2)) →
    #A ≤ Cardinal.aleph.{0} 1
  /-- Every basic open cover `{nbhd α (f α)}` admits a subcover of size at most `ℵ₁`. -/
  lindelof_aleph1 : ∀ f : OmegaTwo → ℕ,
    ∃ S : Set OmegaTwo, #S ≤ Cardinal.aleph.{0} 1 ∧ ∀ β : OmegaTwo, ∃ α ∈ S, β ∈ nbhd α (f α)

/-- Existence of a Bucket D1 witness. -/
def ExistsBucketD1Witness : Prop := Nonempty BucketD1Witness

/-- Topological space realizing Bucket D Profile 1 (`(1, 2, 2, 1, 0, 2)`) under `CH`. -/
abbrev BucketD1Space (W : BucketD1Witness) : Type :=
  FirstCountableOmegaTwoBase.Space W.toFirstCountableOmegaTwoBase

theorem BucketD1Space.lindelofDegree_le (W : BucketD1Witness) :
    lindelofDegree (BucketD1Space W) ≤ Cardinal.aleph.{0} 1 := by
  rw [lindelofDegree_le_iff (Cardinal.aleph0_le_aleph 1)]
  intro 𝒰 h𝒰open h𝒰cov
  have hpick : ∀ α : OmegaTwo, ∃ U ∈ 𝒰, ∃ n : ℕ,
      W.toFirstCountableOmegaTwoBase.basicOpen α n ⊆ U := fun α ↦ by
    have hmem : (⟨α⟩ : BucketD1Space W) ∈ ⋃₀ 𝒰 := by rw [h𝒰cov]; trivial
    obtain ⟨U, hU𝒰, hαU⟩ := Set.mem_sUnion.mp hmem
    obtain ⟨n, hn⟩ := h𝒰open U hU𝒰 ⟨α⟩ hαU
    exact ⟨U, hU𝒰, n, hn⟩
  choose U hU𝒰 n hn using hpick
  obtain ⟨S, hScard, hScov⟩ := W.lindelof_aleph1 n
  refine ⟨U '' S, ?_, (Cardinal.mk_image_le).trans hScard, ?_⟩
  · rintro _ ⟨α, _, rfl⟩; exact hU𝒰 α
  · ext x
    simp only [Set.mem_sUnion, Set.mem_univ, iff_true]
    obtain ⟨α, hαS, hβα⟩ := hScov x.val
    exact ⟨U α, ⟨α, hαS, rfl⟩, hn α hβα⟩

/-- **Bucket D, Profile 1**: under `CH` (`𝔠 = ℵ₁`), `BucketD1Space W` has exact Classic Six vector
`(ℵ₁, ℵ₂, ℵ₂, ℵ₁, ℵ₀, ℵ₂)`. -/
theorem classicSixVec_bucketD1 (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1)
    (W : BucketD1Witness) :
    classicSixVec (BucketD1Space W) =
      ![Cardinal.aleph.{0} 1, Cardinal.aleph.{0} 2, Cardinal.aleph.{0} 2,
        Cardinal.aleph.{0} 1, ℵ₀, Cardinal.aleph.{0} 2] := by
  let B := W.toFirstCountableOmegaTwoBase
  ext i
  fin_cases i
  · exact le_antisymm (B.cellularity_le_aleph1_of_basic W.cellularity_aleph1)
      (B.aleph1_le_cellularity_of_ch hCH)
  · exact B.density_eq_of_ch hCH
  · exact B.weight_eq_of_ch hCH
  · exact le_antisymm (BucketD1Space.lindelofDegree_le W)
      (B.aleph1_le_lindelofDegree_of_ch hCH)
  · exact B.character_eq
  · exact B.card_eq

/-! ### Bucket D Profile 2: `(1, 2, 2, 2, 0, 2)` (`L = ℵ₂`) -/

/-- Pure combinatorial witness to Bucket D Profile 2 (`(1, 2, 2, 2, 0, 2)`): a countable clopen
neighborhood-base system on `ω₂` with cellularity `≤ ℵ₁` and a closed discrete subset `E` of
cardinality `ℵ₂`. -/
structure BucketD2Witness extends FirstCountableOmegaTwoBase where
  /-- Every pairwise disjoint family of basic neighborhoods has size at most `ℵ₁`. -/
  cellularity_aleph1 : ∀ A : Set (OmegaTwo × ℕ),
    (∀ p ∈ A, ∀ q ∈ A, p ≠ q → Disjoint (nbhd p.1 p.2) (nbhd q.1 q.2)) →
    #A ≤ Cardinal.aleph.{0} 1
  /-- There exists a closed discrete subset `E ⊆ ω₂` of cardinality `ℵ₂`. -/
  closedDiscrete_aleph2 : ∃ E : Set OmegaTwo, #E = Cardinal.aleph.{0} 2 ∧
    ∀ α : OmegaTwo, ∃ n : ℕ, ∀ β ∈ E, β ∈ nbhd α n → β = α

/-- Existence of a Bucket D2 witness. -/
def ExistsBucketD2Witness : Prop := Nonempty BucketD2Witness

/-- Topological space realizing Bucket D Profile 2 (`(1, 2, 2, 2, 0, 2)`) under `CH`. -/
abbrev BucketD2Space (W : BucketD2Witness) : Type :=
  FirstCountableOmegaTwoBase.Space W.toFirstCountableOmegaTwoBase

theorem BucketD2Space.lindelofDegree_eq (W : BucketD2Witness) :
    lindelofDegree (BucketD2Space W) = Cardinal.aleph.{0} 2 := by
  let B := W.toFirstCountableOmegaTwoBase
  refine le_antisymm ((lindelofDegree_le_card _).trans B.card_eq.le) ?_
  obtain ⟨E, hEcard, hEdisc⟩ := W.closedDiscrete_aleph2
  choose n hn using hEdisc
  let 𝒰 : Set (Set (BucketD2Space W)) := range fun α : OmegaTwo ↦ B.basicOpen α (n α)
  have h𝒰open : ∀ U ∈ 𝒰, IsOpen U := by
    rintro _ ⟨α, rfl⟩
    exact B.isOpen_basicOpen α (n α)
  have h𝒰cov : ⋃₀ 𝒰 = Set.univ := by
    ext x
    simp only [Set.mem_sUnion, Set.mem_univ, iff_true]
    exact ⟨B.basicOpen x.val (n x.val), ⟨x.val, rfl⟩, B.mem_basicOpen_self x (n x.val)⟩
  have hle : lindelofDegree (BucketD2Space W) ≤ lindelofDegree (BucketD2Space W) := le_rfl
  obtain ⟨𝒱, h𝒱sub, h𝒱card, h𝒱cov⟩ :=
    (lindelofDegree_le_iff (aleph0_le_lindelofDegree _)).mp hle 𝒰 h𝒰open h𝒰cov
  have hpick : ∀ β : E, ∃ V ∈ 𝒱, (⟨β.val⟩ : BucketD2Space W) ∈ V := fun β ↦ by
    have hmem : (⟨β.val⟩ : BucketD2Space W) ∈ ⋃₀ 𝒱 := by rw [h𝒱cov]; trivial
    exact Set.mem_sUnion.mp hmem
  choose f hf𝒱 hfmem using hpick
  have hfinj : Injective f := by
    intro β₁ β₂ heq
    obtain ⟨α, hα⟩ := h𝒱sub (hf𝒱 β₁)
    have h1 : β₁.val ∈ B.nbhd α (n α) := by
      have hm := hfmem β₁; rw [← hα] at hm; exact hm
    have h2 : β₂.val ∈ B.nbhd α (n α) := by
      have hm := hfmem β₂; rw [← heq, ← hα] at hm; exact hm
    exact Subtype.ext ((hn α β₁.val β₁.property h1).trans (hn α β₂.val β₂.property h2).symm)
  calc
    Cardinal.aleph.{0} 2 = #E := hEcard.symm
    _ = #(range fun β : E ↦ (⟨f β, hf𝒱 β⟩ : 𝒱)) := by
      rw [Cardinal.mk_range_eq _ fun a b h ↦ hfinj (congrArg Subtype.val h)]
    _ ≤ #𝒱 := Cardinal.mk_set_le _
    _ ≤ lindelofDegree (BucketD2Space W) := h𝒱card

/-- **Bucket D, Profile 2**: under `CH` (`𝔠 = ℵ₁`), `BucketD2Space W` has exact Classic Six vector
`(ℵ₁, ℵ₂, ℵ₂, ℵ₂, ℵ₀, ℵ₂)`. -/
theorem classicSixVec_bucketD2 (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1)
    (W : BucketD2Witness) :
    classicSixVec (BucketD2Space W) =
      ![Cardinal.aleph.{0} 1, Cardinal.aleph.{0} 2, Cardinal.aleph.{0} 2,
        Cardinal.aleph.{0} 2, ℵ₀, Cardinal.aleph.{0} 2] := by
  let B := W.toFirstCountableOmegaTwoBase
  ext i
  fin_cases i
  · exact le_antisymm (B.cellularity_le_aleph1_of_basic W.cellularity_aleph1)
      (B.aleph1_le_cellularity_of_ch hCH)
  · exact B.density_eq_of_ch hCH
  · exact B.weight_eq_of_ch hCH
  · exact BucketD2Space.lindelofDegree_eq W
  · exact B.character_eq
  · exact B.card_eq

end TopologyByExample.Cardinals

end
end _Consolidated_002

-- Source: TopologyByExample.Cardinals.GchConsistency
section _Consolidated_003

/-!
# Faithfulness and Relative Consistency Certificates for Buckets B and D under GCH

This module bridges the forcing models built in
`TopologyByExample.Forcing.Examples.HigherSouslinGCH` (for Bucket B) and
`TopologyByExample.Forcing.Examples.BucketDGCH` (for Bucket D) to the Lean-level topological
hypotheses in `TopologyByExample.Cardinals`:

* `gchIn_univ_iff`: `GCHIn (Set.univ : Set ZFSet.{0}) ↔ GCH.{0}`.
* `existsHigherSouslinTrees123In_univ_iff`:
  `ExistsHigherSouslinTrees123In (Set.univ : Set ZFSet.{0}) ↔ ExistsHigherSouslinTrees123`.
* `existsBucketD1WitnessIn_univ_iff`:
  `ExistsBucketD1WitnessIn (Set.univ : Set ZFSet.{0}) ↔ ExistsBucketD1Witness`.
* `existsBucketD2WitnessIn_univ_iff`:
  `ExistsBucketD2WitnessIn (Set.univ : Set ZFSet.{0}) ↔ ExistsBucketD2Witness`.
* `gchConsistentWithZFC : ConsistentWithZFC GCH.{0}`.
* `gchAndHigherSouslinTrees123ConsistentWithZFC :
    ConsistentWithZFC (GCH.{0} ∧ ExistsHigherSouslinTrees123)`.
* `gchAndBucketDWitnessesConsistentWithZFC :
    ConsistentWithZFC (GCH.{0} ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness)`.

As with all `ConsistentWithZFC` certificates in this library, each bundle certifies that a closed
first-order sentence of set theory—which in the ambient universe `ZFSet.{0}` says exactly the
stated Lean proposition—holds in a countable transitive model of ZFC.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal
open TopologyByExample.Forcing

namespace TopologyByExample.Cardinals

/-! ### Part 1: Faithfulness of `GCH` -/

/-- `ω.toZFSet = ZFSet.omega` at universe `0`. -/
private theorem omega0_toZFSet_eq : (ω : Ordinal.{0}).toZFSet = ZFSet.omega.{0} := by
  rw [← alephNatIn_zero (M := (Set.univ : Set ZFSet.{0})), alephNatIn_univ, Nat.cast_zero,
    Ordinal.omega_zero]

/-- In `Set.univ`, every initial ordinal `κ.ord.toZFSet` is an internal cardinal. -/
private theorem isCardinalIn_univ_ord_toZFSet (κ : Cardinal.{0}) :
    IsCardinalIn (Set.univ : Set ZFSet.{0}) κ.ord.toZFSet := by
  refine ⟨ZFSet.isOrdinal_toZFSet _, fun α hα hInj => ?_⟩
  obtain ⟨o, ho, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hα
  rw [hasInjectionIn_univ_iff, Ordinal.card_toZFSet, Ordinal.card_toZFSet,
    Cardinal.card_ord] at hInj
  exact not_lt.mpr hInj (Cardinal.lt_ord.mp ho)

/-- The Generalized Continuum Hypothesis computed in the ambient universe `ZFSet.{0}` is
`TopologyByExample.Cardinals.GCH.{0}`. -/
theorem gchIn_univ_iff :
    GCHIn (Set.univ : Set ZFSet.{0}) ↔ GCH.{0} := by
  constructor
  · intro hGCH κ hκ
    have hOrdSub : ZFSet.omega.{0} ⊆ κ.ord.toZFSet := by
      rw [← omega0_toZFSet_eq, Ordinal.toZFSet_subset_toZFSet_iff, ← Cardinal.ord_aleph0]
      exact Cardinal.ord_le_ord.mpr hκ
    have hInj := hGCH κ.ord.toZFSet (Set.mem_univ _) (isCardinalIn_univ_ord_toZFSet κ) hOrdSub
    rw [hasInjectionIn_univ_iff, powersetIn_univ, ZFSet.card_powerset, cardSuccIn_univ,
      Ordinal.card_toZFSet, Ordinal.card_toZFSet, Cardinal.card_ord, Cardinal.card_ord] at hInj
    exact le_antisymm hInj (Order.succ_le_of_lt (Cardinal.cantor κ))
  · intro hGCH κ _ _ hWκ
    have hInf : (ℵ₀ : Cardinal.{0}) ≤ ZFSet.card κ := by
      have hInj : HasInjectionIn (Set.univ : Set ZFSet.{0}) ZFSet.omega.{0} κ :=
        hasInjectionIn_of_subset (Set.mem_univ _) hWκ
      rwa [hasInjectionIn_univ_iff, card_omega] at hInj
    rw [hasInjectionIn_univ_iff, powersetIn_univ, ZFSet.card_powerset, cardSuccIn_univ,
      Ordinal.card_toZFSet, Cardinal.card_ord]
    exact (hGCH (ZFSet.card κ) hInf).le

/-- The closed sentence `gchSentence`, read in `ZFSet.{0}`, says `GCH.{0}`. -/
theorem satisfies_gchSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) gchSentence ↔ GCH.{0} :=
  satisfies_gchSentence_iff.trans gchIn_univ_iff

/-- `GCH.{0}` is expressed in `ZFSet.{0}` by `gchSentence`, which holds in a countable transitive
model of ZFC (the constructible model `L`). -/
def gchConsistentWithZFC : ConsistentWithZFC GCH.{0} where
  sentence := gchSentence
  isSentence := isSentence_gchSentence
  faithful := satisfies_gchSentence_univ_iff
  model :=
    let ⟨M, hGCH, _⟩ := exists_ctm_satisfies_gch_and_higherSouslinTrees123.{0}
    ⟨M, hGCH⟩

/-! ### Part 2: Faithfulness of Higher Souslin Trees (`ExistsHigherSouslinTrees123`) -/

/-- The height of a coded binary sequence on `o.ToType`: the first position where it vanishes. -/
private def higherHeightOf {o : Ordinal.{0}} [Nonempty o.ToType] (f : o.ToType → ℤ) : o.ToType :=
  open Classical in
  if h : {a | f a = 0}.Nonempty then
    (wellFounded_lt (α := o.ToType)).min {a | f a = 0} h
  else Classical.arbitrary o.ToType

private theorem higherHeightOf_binaryCode {o : Ordinal.{0}} [Nonempty o.ToType] {h : o.ToType}
    {t : ZFSet.{0}} (ht : ZFSet.IsFunc (toZFSetOrderIso o h : ZFSet.{0}) (zfNat 2) t) :
    higherHeightOf (binaryCode o t) = h := by
  classical
  have hne : {a : o.ToType | binaryCode o t a = 0}.Nonempty := ⟨h, binaryCode_of_le ht le_rfl⟩
  unfold higherHeightOf
  rw [dite_eq_left hne]
  have hmem : (wellFounded_lt (α := o.ToType)).min {a | binaryCode o t a = 0} hne ∈
      {a | binaryCode o t a = 0} :=
    (wellFounded_lt (α := o.ToType)).min_mem _ hne
  have hge : h ≤ (wellFounded_lt (α := o.ToType)).min {a | binaryCode o t a = 0} hne :=
    (binaryCode_eq_zero_iff ht).mp hmem
  have hle : (wellFounded_lt (α := o.ToType)).min {a | binaryCode o t a = 0} hne ≤ h :=
    not_lt.mp ((wellFounded_lt (α := o.ToType)).not_lt_min _ (binaryCode_of_le ht le_rfl))
  exact le_antisymm hle hge

/-- Cardinality of a `ZFSet` compared with a `Cardinal.{0}` via its `Set ZFSet.{0}` coercion. -/
private theorem zfset_card_le_iff {A : ZFSet.{0}} {κ : Cardinal.{0}} :
    ZFSet.card A ≤ κ ↔ #(A : Set ZFSet.{0}) ≤ Cardinal.lift.{1, 0} κ := by
  rw [← Cardinal.lift_le.{1, 0}, ← ZFSet.cardinalMk_coe_sort]
  rfl

private theorem cardSuccIn_univ_alephNatIn (k : ℕ) :
    cardSuccIn (Set.univ : Set ZFSet.{0}) (alephNatIn (Set.univ : Set ZFSet.{0}) k) =
      (Order.succ (Cardinal.aleph.{0} k)).ord.toZFSet := by
  rw [cardSuccIn_univ, card_alephNatIn_univ]

private theorem existsHigherBinarySouslinTree_of_in (k : ℕ)
    (hT : ExistsHigherBinarySouslinTreeIn (Set.univ : Set ZFSet.{0})
      (alephNatIn (Set.univ : Set ZFSet.{0}) k)) :
    ExistsHigherBinarySouslinTree (Cardinal.aleph.{0} k) := by
  classical
  let κ : Cardinal.{0} := Cardinal.aleph.{0} k
  let o : Ordinal.{0} := (Order.succ κ).ord
  have : Nonempty o.ToType :=
    ⟨Ordinal.ToType.mk ⟨0, Cardinal.ord_pos.mpr
      (Cardinal.aleph0_pos.trans_le ((Cardinal.aleph0_le_aleph k).trans (Order.le_succ _)))⟩⟩
  have hNoMax : NoMaxOrder (SuccOrdIdx κ) := noMaxOrder_succOrdIdx (Cardinal.aleph0_le_aleph k)
  obtain ⟨T, -, hfun, hne, hinit, hsplit, hnorm, hanti⟩ := hT
  rw [cardSuccIn_univ_alephNatIn k] at hfun hnorm
  have hseq : ∀ t ∈ T, ∃ h : SuccOrdIdx κ,
      ZFSet.IsFunc (toZFSetOrderIso o h : ZFSet.{0}) (zfNat 2) t := by
    intro t ht
    obtain ⟨α, hα, hf⟩ := hfun t ht
    obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hα
    exact ⟨a, hf⟩
  let nodes : Set (Lex (SuccOrdIdx κ → ℤ)) :=
    (fun t => toLex (binaryCode o t)) '' (T : Set ZFSet.{0})
  let height : nodes → SuccOrdIdx κ := fun n => higherHeightOf (ofLex n.val)
  let mk : ∀ t, t ∈ T → nodes := fun t ht => ⟨toLex (binaryCode o t), t, ht, rfl⟩
  have hmk : ∀ n : nodes, ∃ t, ∃ ht : t ∈ T, n = mk t ht := by
    rintro ⟨_, t, ht, rfl⟩; exact ⟨t, ht, rfl⟩
  have height_mk : ∀ {t : ZFSet.{0}} {h : SuccOrdIdx κ} (ht : t ∈ T),
      ZFSet.IsFunc (toZFSetOrderIso o h : ZFSet.{0}) (zfNat 2) t →
        height (mk t ht) = h :=
    fun _ hf => higherHeightOf_binaryCode hf
  have prefix_mk : ∀ {t s : ZFSet.{0}} {h k' : SuccOrdIdx κ} (ht : t ∈ T) (hs : s ∈ T),
      ZFSet.IsFunc (toZFSetOrderIso o h : ZFSet.{0}) (zfNat 2) t →
      ZFSet.IsFunc (toZFSetOrderIso o k' : ZFSet.{0}) (zfNat 2) s →
        (HigherIsPrefix height (mk t ht) (mk s hs) ↔ t ⊆ s) := by
    intro t s h k' ht hs htf hsf
    rw [subset_iff_binaryCode htf hsf, HigherIsPrefix, height_mk ht htf, height_mk hs hsf]
    rfl
  refine ⟨⟨nodes, ?_, height, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · obtain ⟨t, ht⟩ : ∃ t, t ∈ T := by
      by_contra hc
      exact hne ((ZFSet.eq_empty T).2 fun y hy => hc ⟨y, hy⟩)
    exact ⟨_, t, ht, rfl⟩
  · intro n a ha
    obtain ⟨t, ht, rfl⟩ := hmk n
    obtain ⟨h, htf⟩ := hseq t ht
    rw [height_mk ht htf] at ha
    exact binaryCode_eq_neg_one_or_one htf ha
  · intro n a ha
    obtain ⟨t, ht, rfl⟩ := hmk n
    obtain ⟨h, htf⟩ := hseq t ht
    rw [height_mk ht htf] at ha
    exact binaryCode_of_le htf ha
  · intro n a ha
    obtain ⟨t, ht, rfl⟩ := hmk n
    obtain ⟨h, htf⟩ := hseq t ht
    rw [height_mk ht htf] at ha
    rcases ha.lt_or_eq with ha | rfl
    · have hr := hinit t ht (toZFSetOrderIso o a)
        (by rw [dom_eq_of_isFunc htf]; exact toZFSetOrderIso_mem_iff.2 ha)
      have hrf := isFunc_sep_restrict htf ha.le
      exact ⟨mk _ hr, height_mk hr hrf, (prefix_mk hr ht hrf htf).2 ZFSet.sep_subset⟩
    · exact ⟨mk t ht, height_mk ht htf, le_rfl, fun _ _ => rfl⟩
  · intro n e he
    obtain ⟨t, ht, rfl⟩ := hmk n
    obtain ⟨h, htf⟩ := hseq t ht
    let c : ZFSet.{0} := if e = 1 then zfNat 1 else zfNat 0
    have hc : c ∈ zfNat.{0} 2 := by
      by_cases he1 : e = 1
      · simp only [c, he1, ↓reduceIte]; exact mem_zfNat_two.2 (Or.inr rfl)
      · simp only [c, he1, ↓reduceIte]; exact mem_zfNat_two.2 (Or.inl rfl)
    have hs := hsplit t ht c hc
    rw [dom_eq_of_isFunc htf] at hs
    have hcov : h ⋖ Order.succ h := Order.covBy_succ h
    have hsf := isFunc_insert_pair htf hcov hc
    refine ⟨mk _ hs, ?_, ?_, ?_⟩
    · rw [height_mk hs hsf, height_mk ht htf]
    · exact (prefix_mk ht hs htf hsf).2 fun x hx => ZFSet.mem_insert_of_mem _ hx
    · rw [height_mk ht htf]
      change binaryCode o _ h = e
      rw [binaryCode_insert_pair_self htf hcov hc]
      rcases he with rfl | rfl
      · have h01 := zfNat_zero_ne_zfNat_one.{0}
        simp [c, h01]
      · simp [c]
  · intro n a ha
    obtain ⟨t, ht, rfl⟩ := hmk n
    obtain ⟨h, htf⟩ := hseq t ht
    rw [height_mk ht htf] at ha
    obtain ⟨s, hs, hdom, hts⟩ := hnorm t ht _ (toZFSetOrderIso o a).property
      (by rw [dom_eq_of_isFunc htf]; exact toZFSetOrderIso_subset_iff.2 ha)
    obtain ⟨k', hsf⟩ := hseq s hs
    have hka : k' = a := toZFSetOrderIso_injective ((dom_eq_of_isFunc hsf).symm.trans hdom)
    subst hka
    exact ⟨mk s hs, height_mk hs hsf, (prefix_mk ht hs htf hsf).2 hts⟩
  · intro A hA
    let A' : ZFSet.{0} := ZFSet.sep (fun t => ∃ ht : t ∈ T, mk t ht ∈ A) T
    have hA' : HasInjectionIn (Set.univ : Set ZFSet.{0}) A'
        (alephNatIn (Set.univ : Set ZFSet.{0}) k) := by
      refine hanti A' (Set.mem_univ _) ZFSet.sep_subset fun s hs t ht hne hst => ?_
      obtain ⟨hsT, hsT', hsA⟩ := ZFSet.mem_sep.1 hs
      obtain ⟨htT, htT', htA⟩ := ZFSet.mem_sep.1 ht
      obtain ⟨h, hsf⟩ := hseq s hsT
      obtain ⟨k', htf⟩ := hseq t htT
      refine hA _ hsA _ htA (fun he => hne ?_) ((prefix_mk hsT' htT' hsf htf).2 hst)
      exact eq_of_binaryCode_eq hsf htf (toLex.injective (congrArg Subtype.val he))
    rw [hasInjectionIn_univ_iff, card_alephNatIn_univ, zfset_card_le_iff] at hA'
    have hsurj : Function.Surjective (fun t : (A' : Set ZFSet.{0}) =>
        (⟨mk t.val (ZFSet.mem_sep.1 t.property).1,
          (ZFSet.mem_sep.1 t.property).2.2⟩ : A)) := by
      intro ⟨n, hnA⟩
      obtain ⟨t, ht, rfl⟩ := hmk n
      exact ⟨⟨t, ZFSet.mem_sep.2 ⟨ht, ht, hnA⟩⟩, rfl⟩
    have hle : Cardinal.lift.{1, 0} #A ≤ #(A' : Set ZFSet.{0}) := by
      have := Cardinal.mk_le_of_surjective (f := fun t : (A' : Set ZFSet.{0}) =>
        ULift.up (⟨mk t.val (ZFSet.mem_sep.1 t.property).1,
          (ZFSet.mem_sep.1 t.property).2.2⟩ : A)) (fun ⟨x⟩ => by
        obtain ⟨t, ht⟩ := hsurj x; exact ⟨t, congrArg ULift.up ht⟩)
      simpa only [Cardinal.mk_uLift] using this
    exact Cardinal.lift_le.mp (hle.trans hA')

private theorem existsHigherBinarySouslinTreeIn_of_ext (k : ℕ)
    (hB : ExistsHigherBinarySouslinTree (Cardinal.aleph.{0} k)) :
    ExistsHigherBinarySouslinTreeIn (Set.univ : Set ZFSet.{0})
      (alephNatIn (Set.univ : Set ZFSet.{0}) k) := by
  classical
  let κ : Cardinal.{0} := Cardinal.aleph.{0} k
  let o : Ordinal.{0} := (Order.succ κ).ord
  have : Nonempty o.ToType :=
    ⟨Ordinal.ToType.mk ⟨0, Cardinal.ord_pos.mpr
      (Cardinal.aleph0_pos.trans_le ((Cardinal.aleph0_le_aleph k).trans (Order.le_succ _)))⟩⟩
  have hNoMax : NoMaxOrder (SuccOrdIdx κ) := noMaxOrder_succOrdIdx (Cardinal.aleph0_le_aleph k)
  obtain ⟨B⟩ := hB
  let D : B.nodes → ZFSet.{0} := fun n => binaryDecode o (B.height n) (ofLex n.val)
  have hD : ∀ n, ZFSet.IsFunc (toZFSetOrderIso o (B.height n) : ZFSet.{0}) (zfNat 2) (D n) :=
    fun n => isFunc_binaryDecode _ _
  have hcode : ∀ n, binaryCode o (D n) = ofLex n.val :=
    fun n => binaryCode_binaryDecode (B.binary n) (B.zero n)
  have hsub : ∀ n m, D n ⊆ D m ↔ HigherIsPrefix B.height n m := by
    intro n m
    rw [subset_iff_binaryCode (hD n) (hD m), hcode, hcode]
    rfl
  have hinj : ∀ n m, D n = D m → n = m := by
    intro n m he
    have := congrArg (binaryCode o) he
    rw [hcode, hcode] at this
    exact Subtype.ext (ofLex.injective this)
  have hmemT : ∀ {t}, t ∈ ZFSet.range D ↔ ∃ n, D n = t := ZFSet.mem_range
  refine ⟨ZFSet.range D, Set.mem_univ _, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro t ht
    obtain ⟨n, rfl⟩ := hmemT.1 ht
    exact ⟨_, by rw [cardSuccIn_univ_alephNatIn k]; exact (toZFSetOrderIso o (B.height n)).property,
      hD n⟩
  · obtain ⟨x, hx⟩ := B.nonempty
    intro he
    have hmem : D ⟨x, hx⟩ ∈ ZFSet.range D := hmemT.2 ⟨_, rfl⟩
    rw [he] at hmem
    exact ZFSet.notMem_empty _ hmem
  · intro t ht β hβ
    obtain ⟨n, rfl⟩ := hmemT.1 ht
    rw [dom_eq_of_isFunc (hD n)] at hβ
    obtain ⟨a, ha, rfl⟩ := mem_toZFSetOrderIso_iff.1 hβ
    obtain ⟨s, hsa, hpre⟩ := B.initial n a ha.le
    have hr := isFunc_sep_restrict (hD n) ha.le
    have hDs : ZFSet.IsFunc (toZFSetOrderIso o a : ZFSet.{0}) (zfNat 2) (D s) := by
      rw [← hsa]; exact hD s
    have heq := eq_of_binaryCode_eq_of_lt hr hDs fun b hb => by
      rw [((subset_iff_binaryCode hr (hD n)).1 ZFSet.sep_subset).2 b hb, hcode, hcode]
      exact (hpre.2 b (hsa ▸ hb)).symm
    rw [heq]
    exact hmemT.2 ⟨s, rfl⟩
  · intro t ht b hb
    obtain ⟨n, rfl⟩ := hmemT.1 ht
    let e : ℤ := if b = zfNat 1 then 1 else -1
    have he : e = -1 ∨ e = 1 := by
      by_cases hb1 : b = zfNat 1
      · exact Or.inr (by simp [e, hb1])
      · exact Or.inl (by simp [e, hb1])
    obtain ⟨s, hsh, hpre, hval⟩ := B.split n e he
    rw [dom_eq_of_isFunc (hD n)]
    have hcov : B.height n ⋖ Order.succ (B.height n) := Order.covBy_succ (B.height n)
    have hins := isFunc_insert_pair (hD n) hcov hb
    have hDs : ZFSet.IsFunc (toZFSetOrderIso o (Order.succ (B.height n)) : ZFSet.{0})
        (zfNat 2) (D s) := by
      rw [← hsh]; exact hD s
    have heq := eq_of_binaryCode_eq_of_lt hins hDs fun x hx => by
      rcases ((Order.lt_succ_iff (α := SuccOrdIdx κ)).1 hx).lt_or_eq with hx | rfl
      · rw [((subset_iff_binaryCode (hD n) hins).1
          fun y hy => ZFSet.mem_insert_of_mem _ hy).2 x hx |>.symm, hcode, hcode]
        exact hpre.2 x hx
      · rw [binaryCode_insert_pair_self (hD n) hcov hb, hcode]
        exact hval.symm
    rw [heq]
    exact hmemT.2 ⟨s, rfl⟩
  · intro t ht β hβ hle
    obtain ⟨n, rfl⟩ := hmemT.1 ht
    rw [cardSuccIn_univ_alephNatIn k] at hβ
    obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hβ
    rw [dom_eq_of_isFunc (hD n)] at hle
    replace hle := toZFSetOrderIso_subset_iff.1 hle
    obtain ⟨s, hsa, hpre⟩ := B.normal n a hle
    exact ⟨D s, hmemT.2 ⟨s, rfl⟩, by rw [dom_eq_of_isFunc (hD s), hsa], (hsub n s).2 hpre⟩
  · intro A _ hAT hA
    rw [hasInjectionIn_univ_iff, card_alephNatIn_univ, zfset_card_le_iff]
    let Bset : Set B.nodes := {n | D n ∈ A}
    have hBcard : #Bset ≤ κ :=
      B.antichains Bset fun s hs t ht hne hpre =>
        hA (D s) hs (D t) ht (fun he => hne (hinj _ _ he)) ((hsub s t).2 hpre)
    have hsurj : Function.Surjective (fun x : ULift.{1} Bset =>
        (⟨D x.down.val, x.down.property⟩ : (A : Set ZFSet.{0}))) := by
      intro ⟨t, htA⟩
      obtain ⟨n, rfl⟩ := hmemT.1 (hAT htA)
      exact ⟨ULift.up ⟨n, htA⟩, rfl⟩
    have hle := Cardinal.mk_le_of_surjective hsurj
    rw [Cardinal.mk_uLift] at hle
    exact hle.trans (Cardinal.lift_le.mpr hBcard)

/-- For every `k : ℕ`, internal existence of a normal binary `(ℵ_k)^+`-Souslin tree in `ZFSet.{0}`
is equivalent to `ExistsHigherBinarySouslinTree (Cardinal.aleph.{0} k)`. -/
theorem existsHigherBinarySouslinTreeIn_univ_iff (k : ℕ) :
    ExistsHigherBinarySouslinTreeIn (Set.univ : Set ZFSet.{0})
      (alephNatIn (Set.univ : Set ZFSet.{0}) k) ↔
      ExistsHigherBinarySouslinTree (Cardinal.aleph.{0} k) :=
  ⟨existsHigherBinarySouslinTree_of_in k, existsHigherBinarySouslinTreeIn_of_ext k⟩

/-- Simultaneous existence of normal binary `κ⁺`-Souslin trees at `κ ∈ {ℵ₁, ℵ₂, ℵ₃}` in `ZFSet.{0}`
is equivalent to `ExistsHigherSouslinTrees123`. -/
theorem existsHigherSouslinTrees123In_univ_iff :
    ExistsHigherSouslinTrees123In (Set.univ : Set ZFSet.{0}) ↔ ExistsHigherSouslinTrees123 := by
  unfold ExistsHigherSouslinTrees123In ExistsHigherSouslinTrees123
  rw [← alephNatIn_one, ← alephNatIn_two, aleph3In]
  have h1 := existsHigherBinarySouslinTreeIn_univ_iff 1
  have h2 := existsHigherBinarySouslinTreeIn_univ_iff 2
  have h3 := existsHigherBinarySouslinTreeIn_univ_iff 3
  simp only [Nat.cast_one, Nat.cast_ofNat] at h1 h2 h3
  exact and_congr h1 (and_congr h2 h3)

/-- The closed sentence `existsHigherSouslinTrees123Sentence`, read in `ZFSet.{0}`, says
`ExistsHigherSouslinTrees123`. -/
theorem satisfies_existsHigherSouslinTrees123Sentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) existsHigherSouslinTrees123Sentence ↔
      ExistsHigherSouslinTrees123 :=
  satisfies_existsHigherSouslinTrees123Sentence_iff.trans existsHigherSouslinTrees123In_univ_iff

/-- **Bucket B Relative Consistency Certificate:** the conjunction
`gchSentence ∧ existsHigherSouslinTrees123Sentence`, which in `ZFSet.{0}` says
`GCH.{0} ∧ ExistsHigherSouslinTrees123`, holds in a countable transitive model of ZFC. -/
def gchAndHigherSouslinTrees123ConsistentWithZFC :
    ConsistentWithZFC (GCH.{0} ∧ ExistsHigherSouslinTrees123) where
  sentence := gchSentence.and existsHigherSouslinTrees123Sentence
  isSentence := by
    change max gchSentence.freeBound existsHigherSouslinTrees123Sentence.freeBound = 0
    rw [show gchSentence.freeBound = 0 from isSentence_gchSentence,
      show existsHigherSouslinTrees123Sentence.freeBound = 0 from
        isSentence_existsHigherSouslinTrees123Sentence]
    rfl
  faithful := by
    simp only [Satisfies, Realize]
    exact and_congr satisfies_gchSentence_univ_iff
      satisfies_existsHigherSouslinTrees123Sentence_univ_iff
  model :=
    let ⟨M, hGCH, hT⟩ := exists_ctm_satisfies_gch_and_higherSouslinTrees123.{0}
    ⟨M, by simp only [Satisfies, Realize]; exact ⟨hGCH, hT⟩⟩

/-! ### Part 3: Faithfulness of Bucket D Witnesses -/

private theorem aleph2In_univ_eq_ord :
    aleph2In (Set.univ : Set ZFSet.{0}) = (Cardinal.aleph.{0} 2).ord.toZFSet := by
  rw [aleph2In_univ, Cardinal.ord_aleph]

/-- Bijection between `ℕ` and the elements of `ZFSet.omega.{0}`. -/
private def natEquivOmega : ℕ ≃ {x : ZFSet.{0} // x ∈ ZFSet.omega.{0}} where
  toFun n := ⟨zfNat.{0} n, zfNat_mem_omega n⟩
  invFun x := Classical.choose (mem_omega_iff.mp x.property)
  left_inv n := by
    have h := Classical.choose_spec (mem_omega_iff.mp (zfNat_mem_omega.{0} n))
    exact zfNat_injective h.symm
  right_inv x := Subtype.ext (Classical.choose_spec (mem_omega_iff.mp x.property)).symm

private theorem zfNat_succ_eq_zfSucc (n : ℕ) : zfNat.{0} (n + 1) = zfSucc (zfNat.{0} n) := rfl

/-- Decode an internal base `B` on `ω₂` into an external `FirstCountableOmegaTwoBase`. -/
private def decodeBucketDBase (B : ZFSet.{0})
    (hB : IsFirstCountableOmegaTwoBaseIn (Set.univ : Set ZFSet.{0}) B) :
    FirstCountableOmegaTwoBase where
  nbhd α n :=
    {β : OmegaTwo | (toZFSetOrderIso (Cardinal.aleph.{0} 2).ord β : ZFSet.{0}) ∈
      apply B (ZFSet.pair (toZFSetOrderIso (Cardinal.aleph.{0} 2).ord α) (zfNat.{0} n))}
  mem_self α n := by
    have hα : (toZFSetOrderIso _ α : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso _ α).property
    exact hB.2.1 _ hα _ (zfNat_mem_omega n)
  antitone α n β hβ := by
    have hα : (toZFSetOrderIso _ α : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso _ α).property
    exact hB.2.2.1 _ hα _ (zfNat_mem_omega n) (Set.mem_ofPred.mp hβ)
  open_base α n β hβ := by
    have hα : (toZFSetOrderIso _ α : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso _ α).property
    obtain ⟨m, hmW, hmSub⟩ := hB.2.2.2.1 _ hα _ (zfNat_mem_omega n) _ (Set.mem_ofPred.mp hβ)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hmW
    exact ⟨k, fun γ hγ => hmSub (Set.mem_ofPred.mp hγ)⟩
  closed_base α n β hβ := by
    have hα : (toZFSetOrderIso _ α : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso _ α).property
    have hβ2 : (toZFSetOrderIso _ β : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso _ β).property
    obtain ⟨m, hmW, hmDisj⟩ := hB.2.2.2.2.1 _ hα _ (zfNat_mem_omega n) _ hβ2 hβ
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hmW
    refine ⟨k, Set.disjoint_left.mpr fun γ hγ1 hγ2 => ?_⟩
    exact ZFSet.notMem_empty _
      (hmDisj ▸ ZFSet.mem_inter.mpr ⟨Set.mem_ofPred.mp hγ1, Set.mem_ofPred.mp hγ2⟩)
  separates α β hne := by
    have hα : (toZFSetOrderIso _ α : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso _ α).property
    have hβ : (toZFSetOrderIso _ β : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso _ β).property
    have hne' : (toZFSetOrderIso (Cardinal.aleph.{0} 2).ord α : ZFSet.{0}) ≠
        (toZFSetOrderIso (Cardinal.aleph.{0} 2).ord β : ZFSet.{0}) :=
      fun h => hne (toZFSetOrderIso_injective h)
    obtain ⟨n, hnW, hn⟩ := hB.2.2.2.2.2 _ hα _ hβ hne'
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    exact ⟨k, hn⟩

/-- Encode an external `FirstCountableOmegaTwoBase` into a `ZFSet` function `B`. -/
private def encodeBucketDBase (W : FirstCountableOmegaTwoBase) : ZFSet.{0} :=
  let o₂ := (Cardinal.aleph.{0} 2).ord
  ZFSet.range fun p : OmegaTwo × ℕ =>
    ZFSet.pair (ZFSet.pair (toZFSetOrderIso o₂ p.1) (zfNat.{0} p.2))
      (setEquivSubset o₂ (W.nbhd p.1 p.2) : ZFSet.{0})

private theorem isFunc_encodeBucketDBase (W : FirstCountableOmegaTwoBase) :
    ZFSet.IsFunc (ZFSet.prod (Cardinal.aleph.{0} 2).ord.toZFSet ZFSet.omega.{0})
      (ZFSet.powerset (Cardinal.aleph.{0} 2).ord.toZFSet) (encodeBucketDBase W) := by
  let o₂ := (Cardinal.aleph.{0} 2).ord
  refine ⟨fun z hz => ?_, fun z hz => ?_⟩
  · obtain ⟨p, rfl⟩ := ZFSet.mem_range.mp hz
    exact ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨(toZFSetOrderIso o₂ p.1).property, zfNat_mem_omega p.2⟩,
        ZFSet.mem_powerset.mpr (setEquivSubset o₂ _).property⟩
  · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    refine ⟨(setEquivSubset o₂ (W.nbhd α n) : ZFSet.{0}),
      ZFSet.mem_range.mpr ⟨(α, n), rfl⟩, fun w hw => ?_⟩
    obtain ⟨⟨β, m⟩, hEq⟩ := ZFSet.mem_range.mp hw
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨hαβ, hnm⟩ := ZFSet.pair_inj.mp h1
    have hα : β = α := toZFSetOrderIso_injective hαβ
    have hn : m = n := zfNat_injective hnm
    subst hα; subst hn; exact h2.symm

private theorem apply_encodeBucketDBase (W : FirstCountableOmegaTwoBase)
    (α : OmegaTwo) (n : ℕ) :
    apply (encodeBucketDBase W)
      (ZFSet.pair (toZFSetOrderIso (Cardinal.aleph.{0} 2).ord α) (zfNat.{0} n)) =
      (setEquivSubset (Cardinal.aleph.{0} 2).ord (W.nbhd α n) : ZFSet.{0}) :=
  apply_eq_of_mem (isFunction_of_isFunc (isFunc_encodeBucketDBase W))
    (ZFSet.mem_range.mpr ⟨(α, n), rfl⟩)

private theorem isFirstCountableOmegaTwoBaseIn_encode (W : FirstCountableOmegaTwoBase) :
    IsFirstCountableOmegaTwoBaseIn (Set.univ : Set ZFSet.{0}) (encodeBucketDBase W) := by
  rw [IsFirstCountableOmegaTwoBaseIn, aleph2In_univ_eq_ord, powersetIn_univ]
  refine ⟨isFunc_encodeBucketDBase W, ?_, ?_, ?_, ?_, ?_⟩
  · intro x hx y hy
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff]
    exact W.mem_self α n
  · intro x hx y hy z hz
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    rw [← zfNat_succ_eq_zfSucc, apply_encodeBucketDBase, mem_setEquivSubset] at hz
    obtain ⟨γ, hγ, rfl⟩ := hz
    rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff]
    exact W.antitone α n hγ
  · intro x hx y hy z hz
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    rw [apply_encodeBucketDBase, mem_setEquivSubset] at hz
    obtain ⟨β, hβ, rfl⟩ := hz
    obtain ⟨m, hm⟩ := W.open_base α n β hβ
    refine ⟨zfNat.{0} m, zfNat_mem_omega m, fun w hw => ?_⟩
    rw [apply_encodeBucketDBase, mem_setEquivSubset] at hw
    obtain ⟨γ, hγ, rfl⟩ := hw
    rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff]
    exact hm hγ
  · intro x hx y hy z hz hNot
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    obtain ⟨β, rfl⟩ := exists_toZFSetOrderIso_eq hz
    rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff] at hNot
    obtain ⟨m, hm⟩ := W.closed_base α n β hNot
    refine ⟨zfNat.{0} m, zfNat_mem_omega m, ?_⟩
    ext w
    simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
    intro hw1 hw2
    rw [apply_encodeBucketDBase, mem_setEquivSubset] at hw1
    obtain ⟨γ, hγ1, rfl⟩ := hw1
    rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff] at hw2
    exact Set.disjoint_left.mp hm hγ1 hw2
  · intro x hx y hy hne
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
    obtain ⟨β, rfl⟩ := exists_toZFSetOrderIso_eq hy
    obtain ⟨n, hn⟩ := W.separates α β (fun h => hne (by rw [h]))
    refine ⟨zfNat.{0} n, zfNat_mem_omega n, ?_⟩
    rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff]
    exact hn

private theorem cellularity_decode (B : ZFSet.{0})
    (hB : IsFirstCountableOmegaTwoBaseIn (Set.univ : Set ZFSet.{0}) B)
    (hCell : HasBasicCellularityAleph1In (Set.univ : Set ZFSet.{0}) B) :
    ∀ A : Set (OmegaTwo × ℕ),
      (∀ p ∈ A, ∀ q ∈ A, p ≠ q →
        Disjoint ((decodeBucketDBase B hB).nbhd p.1 p.2)
          ((decodeBucketDBase B hB).nbhd q.1 q.2)) →
      #A ≤ Cardinal.aleph.{0} 1 := by
  classical
  let o₂ := (Cardinal.aleph.{0} 2).ord
  intro A hDisj
  let enc : OmegaTwo × ℕ → ZFSet.{0} := fun p =>
    ZFSet.pair (toZFSetOrderIso o₂ p.1) (zfNat.{0} p.2)
  have hencInj : Function.Injective enc := fun p q h => by
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
    exact Prod.ext (toZFSetOrderIso_injective h1) (zfNat_injective h2)
  let A' : ZFSet.{0} := ZFSet.range (fun p : A => enc p.val)
  have hA'Sub : A' ⊆ ZFSet.prod (aleph2In (Set.univ : Set ZFSet.{0})) ZFSet.omega.{0} := by
    intro z hz
    obtain ⟨p, rfl⟩ := ZFSet.mem_range.mp hz
    rw [aleph2In_univ_eq_ord]
    exact ZFSet.pair_mem_prod.mpr ⟨(toZFSetOrderIso o₂ p.val.1).property, zfNat_mem_omega _⟩
  have hA'Disj : ∀ p ∈ A', ∀ q ∈ A', p ≠ q → apply B p ∩ apply B q = ∅ := by
    intro p hp q hq hne
    obtain ⟨⟨p₀, hp₀⟩, rfl⟩ := ZFSet.mem_range.mp hp
    obtain ⟨⟨q₀, hq₀⟩, rfl⟩ := ZFSet.mem_range.mp hq
    have hne0 : p₀ ≠ q₀ := fun h => hne (congrArg enc h)
    ext z
    simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
    intro hz1 hz2
    have hsub1 : apply B (enc p₀) ⊆ o₂.toZFSet := by
      have hm := apply_mem_codomain hB.1 (hA'Sub hp)
      rw [powersetIn_univ, aleph2In_univ_eq_ord, ZFSet.mem_powerset] at hm
      exact hm
    obtain ⟨γ, rfl⟩ := exists_toZFSetOrderIso_eq (hsub1 hz1)
    exact Set.disjoint_left.mp (hDisj p₀ hp₀ q₀ hq₀ hne0) hz1 hz2
  have hInj := hCell A' (Set.mem_univ _) hA'Sub hA'Disj
  rw [hasInjectionIn_univ_iff, card_aleph1In_univ, zfset_card_le_iff] at hInj
  have hle : Cardinal.lift.{1, 0} #A ≤ #(A' : Set ZFSet.{0}) := by
    have := Cardinal.mk_le_of_injective (f := fun p : ULift.{1} A =>
      (⟨enc p.down.val, ZFSet.mem_range.mpr ⟨p.down, rfl⟩⟩ : (A' : Set ZFSet.{0})))
      (fun a b h => by
        cases a; cases b
        exact congrArg ULift.up (Subtype.ext (hencInj (congrArg Subtype.val h))))
    simpa only [Cardinal.mk_uLift] using this
  exact Cardinal.lift_le.mp (hle.trans hInj)

private theorem cellularity_encode (W : FirstCountableOmegaTwoBase)
    (hCell : ∀ A : Set (OmegaTwo × ℕ),
      (∀ p ∈ A, ∀ q ∈ A, p ≠ q → Disjoint (W.nbhd p.1 p.2) (W.nbhd q.1 q.2)) →
      #A ≤ Cardinal.aleph.{0} 1) :
    HasBasicCellularityAleph1In (Set.univ : Set ZFSet.{0}) (encodeBucketDBase W) := by
  classical
  let o₂ := (Cardinal.aleph.{0} 2).ord
  intro A _ hASub hADisj
  rw [hasInjectionIn_univ_iff, card_aleph1In_univ, zfset_card_le_iff]
  let enc : OmegaTwo × ℕ → ZFSet.{0} := fun p =>
    ZFSet.pair (toZFSetOrderIso o₂ p.1) (zfNat.{0} p.2)
  let A₀ : Set (OmegaTwo × ℕ) := {p | enc p ∈ A}
  have hA₀Card : #A₀ ≤ Cardinal.aleph.{0} 1 := by
    refine hCell A₀ fun p hp q hq hne => Set.disjoint_left.mpr fun γ hγp hγq => ?_
    have hne' : enc p ≠ enc q := fun h => by
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
      exact hne (Prod.ext (toZFSetOrderIso_injective h1) (zfNat_injective h2))
    have hD := hADisj (enc p) hp (enc q) hq hne'
    have h1 : (toZFSetOrderIso o₂ γ : ZFSet.{0}) ∈ apply (encodeBucketDBase W) (enc p) := by
      dsimp only [enc]; rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff]
      exact hγp
    have h2 : (toZFSetOrderIso o₂ γ : ZFSet.{0}) ∈ apply (encodeBucketDBase W) (enc q) := by
      dsimp only [enc]; rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff]
      exact hγq
    exact ZFSet.notMem_empty _ (hD ▸ ZFSet.mem_inter.mpr ⟨h1, h2⟩)
  have hsurj : Function.Surjective (fun p : ULift.{1} A₀ =>
      (⟨enc p.down.val, p.down.property⟩ : (A : Set ZFSet.{0}))) := by
    intro ⟨z, hzA⟩
    have hzP := hASub hzA
    rw [aleph2In_univ_eq_ord] at hzP
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hzP
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    exact ⟨ULift.up ⟨(α, n), hzA⟩, rfl⟩
  have hle := Cardinal.mk_le_of_surjective hsurj
  rw [Cardinal.mk_uLift] at hle
  exact hle.trans (Cardinal.lift_le.mpr hA₀Card)

/-- Internal existence of a Bucket D1 witness in `ZFSet.{0}` is equivalent to
`ExistsBucketD1Witness`. -/
theorem existsBucketD1WitnessIn_univ_iff :
    ExistsBucketD1WitnessIn (Set.univ : Set ZFSet.{0}) ↔ ExistsBucketD1Witness := by
  let o₂ := (Cardinal.aleph.{0} 2).ord
  constructor
  · rintro ⟨B, -, hBase, hCell, hLind⟩
    refine ⟨⟨decodeBucketDBase B hBase, cellularity_decode B hBase hCell, ?_⟩⟩
    intro f
    let fZF : ZFSet.{0} := funGraph o₂.toZFSet fun x =>
      zfNat.{0} (f ((toZFSetOrderIso o₂).symm x))
    have hfFuns : fZF ∈ TransitiveModel.funsIn (Set.univ : Set ZFSet.{0})
        (aleph2In (Set.univ : Set ZFSet.{0})) ZFSet.omega.{0} := by
      rw [TransitiveModel.mem_funsIn (Set.mem_univ _) (Set.mem_univ _), aleph2In_univ_eq_ord]
      exact ⟨Set.mem_univ _, isFunc_funGraph fun _ => zfNat_mem_omega _⟩
    obtain ⟨S, -, hSSub, hSInj, hSCov⟩ := hLind fZF hfFuns
    rw [aleph2In_univ_eq_ord] at hSSub
    rw [hasInjectionIn_univ_iff, card_aleph1In_univ] at hSInj
    let S₀ : Set OmegaTwo := (setEquivSubset o₂).symm ⟨S, hSSub⟩
    have hS₀Card : #S₀ ≤ Cardinal.aleph.{0} 1 := by
      have hcard := card_setEquivSubset o₂ S₀
      simp only [S₀, Equiv.apply_symm_apply] at hcard
      exact hcard ▸ hSInj
    refine ⟨S₀, hS₀Card, fun β => ?_⟩
    have hβ2 : (toZFSetOrderIso o₂ β : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso o₂ β).property
    obtain ⟨x, hxS, hxβ⟩ := hSCov _ hβ2
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq (hSSub hxS)
    have hfApp : apply fZF (toZFSetOrderIso o₂ α : ZFSet.{0}) = zfNat.{0} (f α) := by
      dsimp only [fZF]
      rw [apply_funGraph _ (toZFSetOrderIso o₂ α).property]
      simp only [Subtype.coe_eta, OrderIso.symm_apply_apply]
    rw [hfApp] at hxβ
    exact ⟨α, by simp only [S₀, mem_setEquivSubset_symm]; exact hxS, hxβ⟩
  · rintro ⟨W⟩
    refine ⟨encodeBucketDBase W.toFirstCountableOmegaTwoBase, Set.mem_univ _,
      isFirstCountableOmegaTwoBaseIn_encode _, cellularity_encode _ W.cellularity_aleph1, ?_⟩
    intro f hfFuns
    rw [TransitiveModel.mem_funsIn (Set.mem_univ _) (Set.mem_univ _), aleph2In_univ_eq_ord]
      at hfFuns
    let f₀ : OmegaTwo → ℕ := fun α =>
      natEquivOmega.symm ⟨apply f (toZFSetOrderIso o₂ α),
        apply_mem_codomain hfFuns.2 (toZFSetOrderIso o₂ α).property⟩
    obtain ⟨S₀, hS₀Card, hS₀Cov⟩ := W.lindelof_aleph1 f₀
    let S : ZFSet.{0} := (setEquivSubset o₂ S₀ : ZFSet.{0})
    refine ⟨S, Set.mem_univ _, ?_, ?_, ?_⟩
    · rw [aleph2In_univ_eq_ord]; exact (setEquivSubset o₂ S₀).property
    · rw [hasInjectionIn_univ_iff, card_aleph1In_univ, card_setEquivSubset]
      exact hS₀Card
    · intro y hy
      rw [aleph2In_univ_eq_ord] at hy
      obtain ⟨β, rfl⟩ := exists_toZFSetOrderIso_eq hy
      obtain ⟨α, hαS, hβα⟩ := hS₀Cov β
      have hfEq : zfNat.{0} (f₀ α) = apply f (toZFSetOrderIso o₂ α) := by
        have h := natEquivOmega.apply_symm_apply
          ⟨apply f (toZFSetOrderIso o₂ α),
            apply_mem_codomain hfFuns.2 (toZFSetOrderIso o₂ α).property⟩
        exact congrArg Subtype.val h
      refine ⟨toZFSetOrderIso o₂ α, toZFSetOrderIso_mem_setEquivSubset_iff.2 hαS, ?_⟩
      rw [← hfEq, apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff]
      exact hβα

/-- Internal existence of a Bucket D2 witness in `ZFSet.{0}` is equivalent to
`ExistsBucketD2Witness`. -/
theorem existsBucketD2WitnessIn_univ_iff :
    ExistsBucketD2WitnessIn (Set.univ : Set ZFSet.{0}) ↔ ExistsBucketD2Witness := by
  let o₂ := (Cardinal.aleph.{0} 2).ord
  constructor
  · rintro ⟨B, -, hBase, hCell, E, -, hESub, hEInj, hEDisc⟩
    refine ⟨⟨decodeBucketDBase B hBase, cellularity_decode B hBase hCell, ?_⟩⟩
    rw [aleph2In_univ_eq_ord] at hESub
    rw [hasInjectionIn_univ_iff, card_aleph2In_univ] at hEInj
    let E₀ : Set OmegaTwo := (setEquivSubset o₂).symm ⟨E, hESub⟩
    have hE₀Card : #E₀ = Cardinal.aleph.{0} 2 := by
      have hcard := card_setEquivSubset o₂ E₀
      simp only [E₀, Equiv.apply_symm_apply] at hcard
      refine le_antisymm ?_ (hcard ▸ hEInj)
      calc
        #E₀ ≤ #OmegaTwo := Cardinal.mk_set_le E₀
        _ = Cardinal.aleph.{0} 2 := mk_omegaTwo
    refine ⟨E₀, hE₀Card, fun α => ?_⟩
    have hα2 : (toZFSetOrderIso o₂ α : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso o₂ α).property
    obtain ⟨n, hnW, hn⟩ := hEDisc _ hα2
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    refine ⟨k, fun β hβE hβα => ?_⟩
    have hβE' : (toZFSetOrderIso o₂ β : ZFSet.{0}) ∈ E := by
      simpa only [E₀, mem_setEquivSubset_symm] using hβE
    exact toZFSetOrderIso_injective (hn _ hβE' hβα)
  · rintro ⟨W⟩
    refine ⟨encodeBucketDBase W.toFirstCountableOmegaTwoBase, Set.mem_univ _,
      isFirstCountableOmegaTwoBaseIn_encode _, cellularity_encode _ W.cellularity_aleph1, ?_⟩
    obtain ⟨E₀, hE₀Card, hE₀Disc⟩ := W.closedDiscrete_aleph2
    let E : ZFSet.{0} := (setEquivSubset o₂ E₀ : ZFSet.{0})
    refine ⟨E, Set.mem_univ _, ?_, ?_, ?_⟩
    · rw [aleph2In_univ_eq_ord]; exact (setEquivSubset o₂ E₀).property
    · rw [hasInjectionIn_univ_iff, card_aleph2In_univ, card_setEquivSubset, hE₀Card]
    · intro x hx
      rw [aleph2In_univ_eq_ord] at hx
      obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
      obtain ⟨n, hn⟩ := hE₀Disc α
      refine ⟨zfNat.{0} n, zfNat_mem_omega n, fun y hyE hyU => ?_⟩
      obtain ⟨β, hβE, rfl⟩ := mem_setEquivSubset.mp hyE
      rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff] at hyU
      rw [hn β hβE hyU]

/-- The closed sentence `existsBucketD1Sentence`, read in `ZFSet.{0}`, says
`ExistsBucketD1Witness`. -/
theorem satisfies_existsBucketD1Sentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) existsBucketD1Sentence ↔ ExistsBucketD1Witness :=
  (satisfies_existsBucketD1Sentence_iff (Set.univ : Set ZFSet.{0})).trans
    existsBucketD1WitnessIn_univ_iff

/-- The closed sentence `existsBucketD2Sentence`, read in `ZFSet.{0}`, says
`ExistsBucketD2Witness`. -/
theorem satisfies_existsBucketD2Sentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) existsBucketD2Sentence ↔ ExistsBucketD2Witness :=
  (satisfies_existsBucketD2Sentence_iff (Set.univ : Set ZFSet.{0})).trans
    existsBucketD2WitnessIn_univ_iff

/-- **Bucket D Relative Consistency Certificate:** the conjunction
`gchSentence ∧ (existsBucketD1Sentence ∧ existsBucketD2Sentence)`, which in `ZFSet.{0}` says
`GCH.{0} ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness`, holds in a countable transitive model
of ZFC. -/
def gchAndBucketDWitnessesConsistentWithZFC :
    ConsistentWithZFC (GCH.{0} ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness) where
  sentence := gchSentence.and (existsBucketD1Sentence.and existsBucketD2Sentence)
  isSentence := by
    change max gchSentence.freeBound
      (max existsBucketD1Sentence.freeBound existsBucketD2Sentence.freeBound) = 0
    rw [show gchSentence.freeBound = 0 from isSentence_gchSentence,
      show existsBucketD1Sentence.freeBound = 0 from isSentence_existsBucketD1Sentence,
      show existsBucketD2Sentence.freeBound = 0 from isSentence_existsBucketD2Sentence]
    rfl
  faithful := by
    simp only [Satisfies, Realize]
    exact and_congr satisfies_gchSentence_univ_iff
      (and_congr satisfies_existsBucketD1Sentence_univ_iff
        satisfies_existsBucketD2Sentence_univ_iff)
  model := exists_ctm_satisfies_gch_and_bucketD.{0}

/-! ### Axiom Verification -/

assert_standard_axioms gchConsistentWithZFC
assert_standard_axioms gchAndHigherSouslinTrees123ConsistentWithZFC
assert_standard_axioms gchAndBucketDWitnessesConsistentWithZFC

end TopologyByExample.Cardinals

end
end _Consolidated_003
