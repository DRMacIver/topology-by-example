/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.BigOperators.Group.List
public import Mathlib.Computability.Primrec.List
public import TopologyByExample.Forcing.Model.Naturals

/-!
# Labelled trees which meet a requirement at every step

We define the combinatorial notions for the preservation of partitions of the Cantor space into
closed sets. A label is a natural number which codes a number, its mark, a finite list of
strings, and further data. A requirement is given by an ordinal `b` and a number `m`. A label is
good for it if the mark is `m` and no string of the label belongs to the tree with index `b`. A tree
of finite sequences of labels is positive if every node has extensions good for all requirements.
A line gives a requirement and a bound for each level. A tree meets a line above a node if it has
arbitrarily long nodes whose labels are good for the requirements on the line and respect the
bounds.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

/-- Finite sequences of labels. -/
abbrev Node := List ℕ

/-! ### Labels -/

/-- The mark of a label. -/
def mark (x : ℕ) : ℕ := x.unpair.1

/-- The codes of the strings in a label. -/
def strs (x : ℕ) : List ℕ := (Encodable.decode x.unpair.2.unpair.1).getD []

/-- The further data in a label. -/
def extra (x : ℕ) : ℕ := x.unpair.2.unpair.2

/-- The label with given parts. -/
def label (m : ℕ) (l : List ℕ) (e : ℕ) : ℕ := Nat.pair m (Nat.pair (Encodable.encode l) e)

/-- The mark of a label with given parts. -/
@[simp] theorem mark_label (m : ℕ) (l : List ℕ) (e : ℕ) : mark (label m l e) = m := by
  simp [mark, label]

/-- The list of strings of a label with given parts. -/
@[simp] theorem strs_label (m : ℕ) (l : List ℕ) (e : ℕ) : strs (label m l e) = l := by
  simp [strs, label]

/-- The extra number of a label with given parts. -/
@[simp] theorem extra_label (m : ℕ) (l : List ℕ) (e : ℕ) : extra (label m l e) = e := by
  simp [extra, label]

/-- The further data are bounded by the label. -/
theorem extra_le (x : ℕ) : extra x ≤ x :=
  (Nat.unpair_right_le _).trans (Nat.unpair_right_le _)

/-- The mark is a primitive recursive function. -/
theorem primrec_mark : Primrec mark := Primrec.fst.comp Primrec.unpair

/-- The list of strings is a primitive recursive function. -/
theorem primrec_strs : Primrec strs :=
  Primrec.option_getD.comp (Primrec.decode.comp (Primrec.fst.comp (Primrec.unpair.comp
    (Primrec.snd.comp Primrec.unpair)))) (Primrec.const _)

/-- The further data are a primitive recursive function. -/
theorem primrec_extra : Primrec extra :=
  Primrec.snd.comp (Primrec.unpair.comp (Primrec.snd.comp Primrec.unpair))

/-- The label `x` is part of the label `y`. -/
structure Part (x y : ℕ) : Prop where
  mark : mark x = mark y
  strs : strs x ⊆ strs y
  le : x ≤ y

/-- Every label is part of itself. -/
theorem Part.refl (x : ℕ) : Part x x := ⟨rfl, fun _ h ↦ h, le_rfl⟩

/-- Being part of a label is transitive. -/
theorem Part.trans {x y z : ℕ} (h : Part x y) (h' : Part y z) : Part x z :=
  ⟨h.mark.trans h'.mark, fun _ hs ↦ h'.strs (h.strs hs), h.le.trans h'.le⟩

/-- Finitely many labels with the same mark are part of one label with given data. -/
theorem exists_label (m e : ℕ) (l : List ℕ) (hl : ∀ x ∈ l, mark x = m) :
    ∃ y, mark y = m ∧ (extra y).unpair.1 = e ∧ (∀ s ∈ strs y, ∃ x ∈ l, s ∈ strs x) ∧
      ∀ x ∈ l, Part x y := by
  refine ⟨label m (l.flatMap strs) (Nat.pair e l.sum), by simp, by simp, fun s hs ↦ ?_,
    fun x hx ↦ ⟨by simp [hl x hx], fun s hs ↦ ?_, ?_⟩⟩
  · simpa using hs
  · simpa using ⟨x, hx, hs⟩
  · exact (List.le_sum_of_mem hx).trans ((Nat.right_le_pair e _).trans
      ((Nat.right_le_pair _ _).trans (Nat.right_le_pair _ _)))

/-! ### Requirements -/

/-- The label `x` is good for the requirement given by `b` and `m`: its mark is `m`, and none of its
strings belongs to the tree with index `b`. The set `C` consists of the pairs of an index and a code
of a string in the tree with this index. -/
def Good (C b : ZFSet.{u}) (m x : ℕ) : Prop :=
  mark x = m ∧ ∀ s ∈ strs x, ZFSet.pair b (zfNat s) ∉ C

variable {C Ω b : ZFSet.{u}} {m n x y : ℕ} {w v w₀ : Node}

/-- Parts of good labels are good. -/
theorem Good.part (h : Good C b m y) (hx : Part x y) : Good C b m x :=
  ⟨hx.mark.trans h.1, fun s hs ↦ h.2 s (hx.strs hs)⟩

/-- A requirement and a bound for each level. -/
structure Line where
  /-- The indices of the trees to be avoided. -/
  idx : ℕ → ZFSet.{u}
  /-- The marks. -/
  num : ℕ → ℕ
  /-- The bounds for the labels. -/
  bd : ℕ → ℕ

variable {ℓ : Line.{u}}

/-- From level `n` on, the labels of `w` are good for the requirements on the line and respect the
bounds. -/
def On (C : ZFSet.{u}) (ℓ : Line.{u}) (n : ℕ) (w : Node) : Prop :=
  ∀ j x, n ≤ j → w[j]? = some x → Good C (ℓ.idx j) (ℓ.num j) x ∧ x ≤ ℓ.bd j

/-- From level `n` on, the labels of `v` are parts of the labels of `w`. -/
def Under (n : ℕ) (v w : Node) : Prop :=
  v.length = w.length ∧ ∀ j x y, n ≤ j → v[j]? = some x → w[j]? = some y → Part x y

/-- The relation is reflexive. -/
theorem Under.refl (n : ℕ) (w : Node) : Under n w w :=
  ⟨rfl, fun _ x _ _ h h' ↦ (Option.some.inj (h.symm.trans h')) ▸ .refl x⟩

/-- The relation is transitive. -/
theorem Under.trans {k : ℕ} {u : Node} (h : Under n u v) (h' : Under k v w) (hk : k ≤ n) :
    Under n u w := by
  refine ⟨h.1.trans h'.1, fun j x z hj hx hz ↦ ?_⟩
  obtain ⟨y, hy⟩ : ∃ y, v[j]? = some y :=
    ⟨_, List.getElem?_eq_getElem (h.1 ▸ (List.getElem?_eq_some_iff.mp hx).1)⟩
  exact (h.2 j x y hj hx hy).trans (h'.2 j y z (hk.trans hj) hy hz)

/-- Lying on a line passes to parts. -/
theorem On.under {k : ℕ} (h : On C ℓ n w) (hv : Under k v w) (hk : k ≤ n) : On C ℓ n v := by
  intro j x hj hx
  obtain ⟨y, hy⟩ : ∃ y, w[j]? = some y :=
    ⟨_, List.getElem?_eq_getElem (hv.1 ▸ (List.getElem?_eq_some_iff.mp hx).1)⟩
  have hp := hv.2 j x y (hk.trans hj) hx hy
  exact ⟨(h j y hj hy).1.part hp, hp.le.trans (h j y hj hy).2⟩

/-- Lying on a line from a level on implies this for later levels. -/
theorem On.mono {k : ℕ} (h : On C ℓ n w) (hk : n ≤ k) : On C ℓ k w :=
  fun j x hj ↦ h j x (hk.trans hj)

/-- Lying on a line passes to initial segments. -/
theorem On.prefix (h : On C ℓ n w) (hv : v <+: w) : On C ℓ n v := by
  obtain ⟨t, rfl⟩ := hv
  intro j x hj hx
  exact h j x hj (by rw [List.getElem?_append_left (List.getElem?_eq_some_iff.mp hx).1, hx])

/-! ### Trees -/

/-- The tree `S` contains the node `w₀`, and every node above `w₀` can be extended by a label which
is good for a given requirement with an index in `Ω`. -/
structure Positive (C Ω : ZFSet.{u}) (S : Set Node) (w₀ : Node) : Prop where
  root : w₀ ∈ S
  closed : ∀ w x, w₀ <+: w → w ++ [x] ∈ S → w ∈ S
  ext : ∀ w ∈ S, w₀ <+: w → ∀ b ∈ Ω, ∀ m, ∃ x, Good C b m x ∧ w ++ [x] ∈ S

/-- The tree `S` has arbitrarily long nodes above `w₀` which lie on the line from the level of `w₀`
on. -/
def Meets (C : ZFSet.{u}) (ℓ : Line.{u}) (S : Set Node) (w₀ : Node) : Prop :=
  ∀ l, ∃ w ∈ S, w₀ <+: w ∧ l ≤ w.length ∧ On C ℓ w₀.length w

/-- Every positive tree in the family `𝒩` meets the line above some node. Here a tree is given by
the codes of its nodes. -/
def Fast (C Ω : ZFSet.{u}) (ℓ : Line.{u}) (𝒩 : Set (Set ℕ)) : Prop :=
  ∀ S : Set Node, Encodable.encode '' S ∈ 𝒩 → Positive C Ω S [] → ∃ w₀ ∈ S, Meets C ℓ S w₀

/-- Above each node, the marks on the line bound the codes of the nodes on the line from some level
on. -/
def Line.Steep (C : ZFSet.{u}) (ℓ : Line.{u}) : Prop :=
  ∀ w₀ : Node, ∃ j₀, ∀ w : Node, j₀ ≤ w.length → w₀ <+: w → On C ℓ w₀.length w →
    Encodable.encode w ≤ ℓ.num w.length

/-! ### Submodels -/

/-- The subset of `ω` with the given numbers. -/
def natSet (S : Set ℕ) : ZFSet.{u} := ZFSet.sep (fun x ↦ ∃ n ∈ S, x = zfNat n) ZFSet.omega

/-- The numbers in the subset of `ω` given by `S` are the elements of `S`. -/
@[simp] theorem zfNat_mem_natSet {S : Set ℕ} : zfNat.{u} n ∈ natSet S ↔ n ∈ S := by
  rw [natSet, ZFSet.mem_sep, and_iff_right (zfNat_mem_omega n)]
  exact ⟨fun ⟨_, h, e⟩ ↦ zfNat_injective e ▸ h, fun h ↦ ⟨_, h, rfl⟩⟩

/-- The sets of natural numbers which belong to `N`. -/
def reals (N : Set ZFSet.{u}) : Set (Set ℕ) := {S | natSet S ∈ N}

end TopologyByExample.Forcing.PartitionTight
