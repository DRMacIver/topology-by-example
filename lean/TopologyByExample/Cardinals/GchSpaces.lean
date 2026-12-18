/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.PiLex
public import TopologyByExample.Cardinals.SpacesGchSuccessors
public import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.TypeStar

/-!
# Higher Souslin Continua and Bucket D Topological Spaces

Extracted from `Cardinals.GchConsistency` so that pure-topology consumers of
`SpacesHigherSuslin` and `SpacesBucketD` do not depend on the `BucketDGCH` forcing chain.

This file was refactored by Antigravity (Google's AI model) working under the
direction of David R. MacIver.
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
      simp only [haz, htz, lt_self_iff_false] at ha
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
    ext x; simp only [mem_univ, Icc_top, Ici_bot]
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
      simp only [hfz, Option.elim_some]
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
            left_inv := fun p ↦ by ext; simp only [OrderIso.symm_apply_apply, ofOrd_ordOf]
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
  simpa only [ge_iff_le, Cardinal.mk_range_eq r hinj] using hcard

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
  simpa only [ge_iff_le, Cardinal.mk_range_eq f hfinj] using hcard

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
