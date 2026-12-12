/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastTwins

/-!
# Enumerated models of finite T₀ spaces

An ordered list of points names every point exactly once. Its length and the
comparison on the listed points give an executable presentation of the space.
The list need not be a linear extension of the order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

/-- A finite order with its upper topology and an explicit numbering of the points. -/
structure Model where
  /-- The underlying type. -/
  carrier : Type
  /-- The specialization order. -/
  [order : PartialOrder carrier]
  /-- The topology on the underlying type. -/
  [topology : TopologicalSpace carrier]
  /-- The open sets are precisely the upper sets. -/
  [upper : Topology.IsUpperSet carrier]
  /-- The points in enumeration order. -/
  points : List carrier
  /-- No point is repeated. -/
  nodup : points.Nodup
  /-- Every point occurs. -/
  complete : ∀ x, x ∈ points
  /-- Bound on the auxiliary labels used to distinguish points during marking. -/
  width : ℕ
  /-- Fast injective labels. Unlike list indices, they can have gaps. -/
  label : carrier ↪ Fin width
  /-- Compare any two points. -/
  [compareLE : DecidableLE carrier]
  /-- Decorations can test maximality without scanning the larger order. -/
  maxDec : DecidablePred (IsMax : carrier → Prop) := fun x ↦
    decidable_of_iff (∀ y ∈ points, x ≤ y → y ≤ x)
      ⟨fun h y ↦ h y (complete y), fun h _ _ ↦ fun hxy ↦ h hxy⟩

namespace Model

attribute [instance] order topology upper compareLE

variable (m : Model)

/-- The number of points in the presentation. -/
def size : ℕ := m.points.length

/-- The point with a given label. -/
def point (i : Fin m.size) : m.carrier := m.points.get i

theorem bijective_point : Function.Bijective m.point :=
  ⟨List.nodup_iff_injective_get.mp m.nodup, fun x ↦ List.mem_iff_get.mp (m.complete x)⟩

instance : Finite m.carrier := Finite.of_surjective _ m.bijective_point.surjective

instance : T0Space m.carrier := t0Space_of_isUpperSet

theorem card : Nat.card m.carrier = m.size := by
  rw [← Nat.card_congr (Equiv.ofBijective _ m.bijective_point), Nat.card_fin]

/-- Entry in the specialization order, indexed by the two point labels. -/
def entry (i j : Fin m.size) : Bool := decide (m.point i ≤ m.point j)

theorem entry_iff (i j : Fin m.size) :
    m.entry i j = true ↔ m.point j ⤳ m.point i := by
  rw [Topology.IsUpperSet.specializes_iff_le, entry, decide_eq_true_eq]

/-- The principal down-set of a labelled point, in enumeration order. -/
def down (j : Fin m.size) : List Bool :=
  m.points.map fun x ↦ decide (x ≤ m.point j)

theorem down_eq (j : Fin m.size) : m.down j = List.ofFn fun i ↦ m.entry i j := by
  unfold down
  rw [← List.ofFn_get m.points, List.map_ofFn]
  rfl

/-- Present the points of a code in their original order. -/
def ofCode (c : Code) : Model where
  carrier := c.Space
  width := c.n
  label := Code.equivFin.toEmbedding
  points := List.ofFn Code.equivFin.symm
  nodup := List.nodup_ofFn.mpr Code.equivFin.symm.injective
  complete x := List.mem_ofFn.mpr (Code.equivFin.symm.surjective x)

/-- Enumerate the left summand first. -/
def sum (n : Model) : Model where
  carrier := m.carrier ⊕ n.carrier
  width := m.width + n.width
  label := (m.label.sumMap n.label).trans finSumFinEquiv.toEmbedding
  points := m.points.map Sum.inl ++ n.points.map Sum.inr
  nodup := by
    refine List.nodup_append.mpr ⟨m.nodup.map Sum.inl_injective, n.nodup.map Sum.inr_injective, ?_⟩
    simp
  complete x := by cases x <;> simp [m.complete, n.complete]
  maxDec
    | .inl x => by
      letI := m.maxDec x
      refine decidable_of_iff (IsMax x) ⟨?_, fun h _ hy ↦
        Sum.inl_le_inl_iff.mp (h (Sum.inl_le_inl_iff.mpr hy))⟩
      rintro h (y | y) hy
      · exact Sum.inl_le_inl_iff.mpr (h (Sum.inl_le_inl_iff.mp hy))
      · simp at hy
    | .inr x => by
      letI := n.maxDec x
      refine decidable_of_iff (IsMax x) ⟨?_, fun h _ hy ↦
        Sum.inr_le_inr_iff.mp (h (Sum.inr_le_inr_iff.mpr hy))⟩
      rintro h (y | y) hy
      · simp at hy
      · exact Sum.inr_le_inr_iff.mpr (h (Sum.inr_le_inr_iff.mp hy))
  compareLE
    | .inl x, .inl y => decidable_of_iff (x ≤ y) Sum.inl_le_inl_iff.symm
    | .inr x, .inr y => decidable_of_iff (x ≤ y) Sum.inr_le_inr_iff.symm
    | .inl _, .inr _ => isFalse (by simp)
    | .inr _, .inl _ => isFalse (by simp)

open Decoration

theorem maximal_old {S : Set m.carrier} {x : m.carrier} :
    IsMax (of x : Decoration m.carrier S) ↔ IsMax x ∧ x ∉ S := by
  constructor
  · intro h
    exact ⟨fun y hy ↦ of_le_of.mp (h (of_le_of.mpr hy)),
      fun hx ↦ not_top_le_of ⟨x, hx⟩ x (h (of_le_top.mpr le_rfl))⟩
  · rintro ⟨h, hn⟩ (y | y) hy
    · exact of_le_of.mpr (h (of_le_of.mp hy))
    · exact (hn ((h.eq_of_le (of_le_top.mp hy)).symm ▸ y.property)).elim

/-- Attach one new maximal point to each selected point, in enumeration order. -/
def decorate (S : Set m.carrier) (d : DecidablePred (· ∈ S)) : Model :=
  letI := d
  let xs := m.points.filter (fun x ↦ decide (x ∈ S))
  let ys := xs.attachWith (· ∈ S) (fun _ h ↦ of_decide_eq_true (List.mem_filter.mp h).2)
  letI : DecidableEq m.carrier := fun x y ↦
    decidable_of_iff (x ≤ y ∧ y ≤ x) le_antisymm_iff.symm
  { carrier := Decoration m.carrier S
    width := m.width + m.width
    label := equivSum.toEmbedding.trans
      ((m.label.sumMap ((Function.Embedding.subtype _).trans m.label)).trans
        finSumFinEquiv.toEmbedding)
    points := m.points.map of ++ ys.map top
    nodup := by
      have hyn : ys.Nodup := List.nodup_attachWith.mpr (m.nodup.filter _)
      refine List.nodup_append.mpr ⟨m.nodup.map of_injective, hyn.map (fun _ _ ↦ top.inj), ?_⟩
      simp
    complete := by
      intro x
      cases x with
      | of x => exact List.mem_append_left _ (List.mem_map_of_mem (m.complete x))
      | top x =>
        apply List.mem_append_right
        apply List.mem_map_of_mem
        exact (List.mem_attachWith _ _).mpr
          (List.mem_filter.mpr ⟨m.complete _, decide_eq_true x.property⟩)
    maxDec := fun x ↦ by
      cases x with
      | top y => exact isTrue (isMax_top y)
      | of x =>
        by_cases hx : x ∈ S
        · exact isFalse (fun h ↦ (m.maximal_old.mp h).2 hx)
        · exact @decidable_of_iff _ _ ((and_iff_left hx).symm.trans m.maximal_old.symm)
            (m.maxDec x)
    compareLE := fun x y ↦ by
      cases x with
      | of x =>
        cases y with
        | of y => exact inferInstanceAs (Decidable (x ≤ y))
        | top y => exact inferInstanceAs (Decidable (x ≤ y.val))
      | top x =>
        cases y with
        | of _ => exact isFalse id
        | top y => exact inferInstanceAs (Decidable (x = y)) }

/-- One successor over each maximal point. -/
def cap : Model := m.decorate {x | IsMax x} m.maxDec

/-- Two successors over every point. -/
def twins : Model :=
  let n := m.decorate Set.univ (fun _ ↦ isTrue trivial)
  n.decorate {x | ¬ IsMax x} (fun x ↦ @instDecidableNot _ (n.maxDec x))

/-- All coordinates agree with the indicated word on this specific carrier. -/
def Realises (w : ℕ) : Prop := ∀ i, (coordinate i).holds m.carrier ↔ wordRow32 w i = true

end Model

/-- A particular enumerated space with a proof of all its coordinates. -/
structure Certified (w : ℕ) where
  /-- The executable presentation. -/
  model : Model
  /-- All 32 properties of this presentation. -/
  correct : model.Realises w

namespace Certified

variable {w v t : ℕ}

/-- Forget the presentation only at the interface to the abstract classification. -/
theorem mem (h : Certified w) : wordRow32 w ∈ realisedRows :=
  ⟨h.model.carrier, inferInstance, inferInstance, inferInstance, h.correct⟩

/-- Retain the code from its full coordinate proof. -/
def ofCode {c : Code} (h : c.RealisesWord32 w) : Certified w :=
  ⟨.ofCode c, h⟩

/-- Adjoin a leaf over each maximum. -/
def cap (h : Certified w)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ Compact.cap w = v) : Certified v :=
  ⟨h.model.cap, by
    intro i
    rw [← hc.2.2, ← Compact.cap_eq]
    exact FastCap.cap_agrees h.correct hc.1 hc.2.1 i⟩

/-- Adjoin a pair of leaves over each point. -/
def twins (h : Certified w)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ Twins.word w = v) : Certified v :=
  ⟨h.model.twins, by
    intro i
    rw [← hc.2.2, ← Twins.word_eq]
    exact Twins.twin_agrees h.correct hc.1 hc.2.1 i⟩

/-- Two disjoint copies of one model. -/
def double (h : Certified w) (hc : w.testBit 0 = false ∧ Compact.double w = v) : Certified v :=
  ⟨h.model.sum h.model, by
    intro i
    rw [← hc.2, ← Compact.double_eq]
    exact FastSum.double_agrees h.correct hc.1 i⟩

/-- A disjoint sum with the two summands given by codes. -/
def pair {a b : Code} (h : a.RealisesWord32 w) (k : b.RealisesWord32 v)
    (checks : (w.testBit 0 = false ∧ v.testBit 0 = false) ∧
      ((w.testBit 13 = true ∧ b.n < a.n) ∨
        ((w.testBit 7 && v.testBit 7) = false ∧ (w.testBit 20 || v.testBit 20) = false)) ∧
      FastSum.eulerCheck a b w v = t.testBit 31 ∧ Compact.pair w v t = t) : Certified t :=
  ⟨(Model.ofCode a).sum (.ofCode b), by
    obtain ⟨hd, hm, he, ht⟩ := checks
    refine FastSum.pair_word_agrees h k hd hm he ?_
    intro i
    rw [Compact.pair_eq, ht]⟩

end Certified

end TopologyByExample.FinitePoset
