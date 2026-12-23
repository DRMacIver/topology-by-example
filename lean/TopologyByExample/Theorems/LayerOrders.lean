/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Basic.Countable.Defs
public import Mathlib.Data.List.Infix
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Logic.Relation
public import Mathlib.Order.Max
public import Mathlib.Tactic

/-!
# Partially ordered sets for layered topologies

Let `E` be a relation between a set `D` of bottom elements and a set `I`, and let `R` be a partially
ordered set. The *hanging order* consists of the bottom elements, which are pairwise incomparable,
and of a copy of `R` for each `i : I`. The bottom element `d` lies below the whole copy
with index `i` if `E d i`, and is otherwise incomparable with it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample

/-- A partially ordered set with more than one element in which any two elements are joined by a
chain of comparabilities. -/
class ConnectedOrder (P : Type*) [PartialOrder P] : Prop extends Nontrivial P where
  /-- Any two elements are joined by a chain of comparabilities. -/
  connected : ∀ p q : P, Relation.EqvGen (· ≤ ·) p q

/-- Some two elements are strictly comparable. -/
theorem ConnectedOrder.exists_lt (P : Type*) [PartialOrder P] [h : ConnectedOrder P] :
    ∃ p q : P, p < q := by
  by_contra! hn
  obtain ⟨p, q, hpq⟩ := exists_pair_ne P
  have he : ∀ p q : P, Relation.EqvGen (· ≤ ·) p q → p = q := fun p q hpq ↦ by
    induction hpq with
    | rel p q hle => exact hle.eq_of_not_lt (hn p q)
    | refl => rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih₁ ih₂ => exact ih₁.trans ih₂
  exact hpq (he p q (h.connected p q))

/-- The bottom elements `D` together with copies of `R` indexed by `I`. -/
inductive Hanging {D I : Type*} (E : D → I → Prop) (R : Type*)
  /-- A bottom element. -/
  | low (d : D) : Hanging E R
  /-- An element of the copy of `R` with index `i`. -/
  | high (i : I) (r : R) : Hanging E R

namespace Hanging

variable {D I R : Type*} {E : D → I → Prop} [PartialOrder R]

/-- The bottom element `d` is below the copy with index `i` if `E d i`. -/
@[expose]
protected def le : Hanging E R → Hanging E R → Prop
  | low d, low e => d = e
  | low d, high i _ => E d i
  | high _ _, low _ => False
  | high i r, high j s => i = j ∧ r ≤ s

instance : PartialOrder (Hanging E R) where
  le := Hanging.le
  le_refl
    | low _ => rfl
    | high _ _ => ⟨rfl, le_rfl⟩
  le_trans
    | low _, low _, _, rfl, h => h
    | low _, high _ _, high _ _, h, ⟨rfl, _⟩ => h
    | high _ _, high _ _, high _ _, ⟨rfl, h⟩, ⟨rfl, h'⟩ => ⟨rfl, h.trans h'⟩
    | low _, high _ _, low _, _, h => h.elim
    | high _ _, low _, _, h, _ => h.elim
    | high _ _, high _ _, low _, _, h => h.elim
  le_antisymm
    | low _, low _, rfl, _ => rfl
    | high _ _, high _ _, ⟨rfl, h⟩, ⟨_, h'⟩ => by rw [h.antisymm h']
    | low _, high _ _, _, h => h.elim
    | high _ _, low _, h, _ => h.elim

@[simp] theorem low_le_low {d e : D} : (low d : Hanging E R) ≤ low e ↔ d = e := Iff.rfl

@[simp] theorem low_le_high {d : D} {i : I} {r : R} : (low d : Hanging E R) ≤ high i r ↔ E d i :=
  Iff.rfl

@[simp] theorem not_high_le_low {d : D} {i : I} {r : R} : ¬ (high i r : Hanging E R) ≤ low d :=
  id

@[simp] theorem high_le_high {i j : I} {r s : R} :
    (high i r : Hanging E R) ≤ high j s ↔ i = j ∧ r ≤ s := Iff.rfl

omit [PartialOrder R] in
theorem countable [Countable D] [Countable I] [Countable R] : Countable (Hanging E R) := by
  let f : D ⊕ I × R → Hanging E R := Sum.elim low fun p ↦ high p.1 p.2
  refine Surjective.countable (f := f) ?_
  rintro (d | ⟨i, r⟩)
  exacts [⟨.inl d, rfl⟩, ⟨.inr (i, r), rfl⟩]

theorem isMin_low (d : D) : IsMin (low d : Hanging E R) := by
  rintro (e | ⟨i, r⟩) h
  · exact low_le_low.2 (low_le_low.1 h).symm
  · exact (not_high_le_low h).elim

theorem isMax_high (i : I) {r : R} (hr : IsMax r) : IsMax (high i r : Hanging E R) := by
  rintro (e | ⟨j, s⟩) h
  · exact (not_high_le_low h).elim
  · obtain ⟨rfl, h⟩ := h
    exact ⟨rfl, hr h⟩

theorem noMaxOrder [NoMaxOrder R] [Nonempty R] (hE : ∀ d, ∃ i, E d i) :
    NoMaxOrder (Hanging E R) := by
  refine ⟨?_⟩
  rintro (d | ⟨i, r⟩)
  · obtain ⟨i, hi⟩ := hE d
    exact ⟨high i (Classical.arbitrary R), hi, not_high_le_low⟩
  · obtain ⟨s, hs⟩ := exists_gt r
    exact ⟨high i s, ⟨rfl, hs.le⟩, fun h ↦ hs.not_ge h.2⟩

/-- Every element of the hanging order lies above a bottom element. -/
theorem exists_low_le (hE : ∀ i, ∃ d, E d i) (q : Hanging E R) :
    ∃ p ∈ range (low : D → Hanging E R), p ≤ q := by
  obtain d | ⟨i, r⟩ := q
  · exact ⟨low d, ⟨d, rfl⟩, le_rfl⟩
  · obtain ⟨d, hd⟩ := hE i
    exact ⟨low d, ⟨d, rfl⟩, hd⟩

/-- Only finitely many bottom elements are compatible with a given element. -/
theorem finite_compatible (h₁ : ∀ i, {d | E d i}.Finite) (h₂ : ∀ d, {i | E d i}.Finite)
    (q : Hanging E R) :
    {p ∈ range (low : D → Hanging E R) | ∃ r, p ≤ r ∧ q ≤ r}.Finite := by
  obtain d | ⟨i, r⟩ := q
  · refine (((h₂ d).biUnion fun i _ ↦ h₁ i).union (finite_singleton d) |>.image low).subset ?_
    rintro _ ⟨⟨e, rfl⟩, f | ⟨i, r⟩, he, hd⟩
    · exact mem_image_of_mem _ (.inr ((low_le_low.1 he).trans (low_le_low.1 hd).symm))
    · exact mem_image_of_mem _ (.inl (mem_biUnion (show i ∈ {i | E d i} from hd) he))
  · refine ((h₁ i).image low).subset ?_
    rintro _ ⟨⟨e, rfl⟩, f | ⟨j, s⟩, he, hd⟩
    · exact (not_high_le_low hd).elim
    · obtain ⟨rfl, -⟩ := hd
      exact mem_image_of_mem _ he

/-- Only finitely many members of a sequence of distinct bottom elements lie above a given
element. -/
theorem finite_le_low {d : ℕ → D} (hd : Injective d) (q : Hanging E R) :
    {n | q ≤ low (d n)}.Finite := by
  obtain e | ⟨i, r⟩ := q
  · exact Set.Subsingleton.finite fun m (hm : e = d m) n (hn : e = d n) ↦
      hd (hm.symm.trans hn)
  · exact finite_empty.subset fun n (h : (high i r : Hanging E R) ≤ low (d n)) ↦
      not_high_le_low h

/-- If `R` is separative and two bottom elements can be told apart by the relation `E`, the hanging
order is separative. -/
theorem separative [Nonempty R]
    (hR : ∀ p q : R, ¬ p ≤ q → ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬ r ≤ s)
    (hE : ∀ d e, d ≠ e → ∃ i, E e i ∧ ¬ E d i) (hI : ∀ (i : I) (e : D), ∃ j, E e j ∧ j ≠ i)
    (p q : Hanging E R) (h : ¬ p ≤ q) : ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬ r ≤ s := by
  obtain ⟨r₀⟩ := ‹Nonempty R›
  obtain d | ⟨i, r⟩ := p <;> obtain e | ⟨j, s⟩ := q
  · obtain ⟨i, hi, hd⟩ := hE d e h
    refine ⟨high i r₀, hi, ?_⟩
    rintro (f | ⟨j, s⟩) h₁ h₂
    · exact not_high_le_low h₂
    · obtain ⟨rfl, -⟩ := h₂
      exact hd h₁
  · refine ⟨high j s, le_rfl, ?_⟩
    rintro (f | ⟨k, t⟩) h₁ h₂
    · exact not_high_le_low h₂
    · obtain ⟨rfl, -⟩ := h₂
      exact h h₁
  · obtain ⟨j, hj, hji⟩ := hI i e
    refine ⟨high j r₀, hj, ?_⟩
    rintro (f | ⟨k, t⟩) h₁ h₂
    · exact not_high_le_low h₂
    · exact hji (h₂.1.trans h₁.1.symm)
  · by_cases hij : i = j
    · subst hij
      obtain ⟨t, ht, hs⟩ := hR r s fun hrs ↦ h ⟨rfl, hrs⟩
      refine ⟨high i t, ⟨rfl, ht⟩, ?_⟩
      rintro (f | ⟨k, u⟩) h₁ h₂
      · exact not_high_le_low h₂
      · exact hs u h₁.2 h₂.2
    · refine ⟨high j s, le_rfl, ?_⟩
      rintro (f | ⟨k, t⟩) h₁ h₂
      · exact not_high_le_low h₂
      · exact hij (h₁.1.trans h₂.1.symm)

/-- An element of a linearly ordered copy is compatible with everything above another element of
this copy. -/
theorem compatible {R : Type*} [LinearOrder R] (i : I) (a b : R) (q : Hanging E R)
    (hq : high i a ≤ q) : ∃ s, high i b ≤ s ∧ q ≤ s := by
  obtain d | ⟨j, r⟩ := q
  · exact (not_high_le_low hq).elim
  · obtain ⟨rfl, -⟩ := hq
    exact ⟨high i (max b r), ⟨rfl, le_max_left _ _⟩, rfl, le_max_right _ _⟩

/-- If the bipartite graph of `E` is connected, so is the comparability graph of the hanging
order. -/
theorem connected (hE : ∀ i, ∃ d, E d i)
    (hD : ∀ d e, Relation.EqvGen (fun d e ↦ ∃ i, E d i ∧ E e i) d e) [Nonempty R]
    (p q : Hanging E R) : Relation.EqvGen (· ≤ ·) p q := by
  have hl (d e : D) : Relation.EqvGen (· ≤ ·) (low d : Hanging E R) (low e) := by
    induction hD d e with
    | rel d e h =>
      obtain ⟨i, hd, he⟩ := h
      have r : R := Classical.arbitrary R
      exact (Relation.EqvGen.rel _ (high i r) hd).trans _ _ _ (.symm _ _ (.rel _ _ he))
    | refl => exact .refl _
    | symm _ _ _ h => exact .symm _ _ h
    | trans _ _ _ _ _ h₁ h₂ => exact .trans _ _ _ h₁ h₂
  have hc (p : Hanging E R) : ∃ d, Relation.EqvGen (· ≤ ·) p (low d) := by
    obtain ⟨_, ⟨d, rfl⟩, h⟩ := exists_low_le hE p
    exact ⟨d, .symm _ _ (.rel _ _ h)⟩
  obtain ⟨d, hd⟩ := hc p
  obtain ⟨e, he⟩ := hc q
  exact .trans _ _ _ hd (.trans _ _ _ (hl d e) (.symm _ _ he))

end Hanging

/-! ### The tree of finite binary sequences -/

/-- Finite sequences of zeros and ones, ordered by extension. -/
@[ext]
structure BinaryTree where
  /-- The sequence. -/
  word : List Bool

namespace BinaryTree

instance : PartialOrder BinaryTree where
  le s t := s.word <+: t.word
  le_refl _ := List.prefix_rfl
  le_trans _ _ _ h h' := h.trans h'
  le_antisymm _ _ h h' := BinaryTree.ext (h.eq_of_length_le h'.length_le)

theorem le_def {s t : BinaryTree} : s ≤ t ↔ s.word <+: t.word := Iff.rfl

instance : Nonempty BinaryTree := ⟨⟨[]⟩⟩

instance : Countable BinaryTree :=
  Injective.countable (f := word) fun _ _ ↦ BinaryTree.ext

instance : NoMaxOrder BinaryTree where
  exists_gt s := ⟨⟨s.word ++ [true]⟩, List.prefix_append _ _, fun h ↦ by
    simpa using (le_def.1 h).length_le⟩

theorem separative (p q : BinaryTree) (h : ¬ p ≤ q) : ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬ r ≤ s := by
  by_cases hqp : q ≤ p
  · obtain ⟨u, hu⟩ := hqp
    obtain _ | ⟨b, u⟩ := u
    · exact (h (le_def.2 (by rw [← hu, List.append_nil]))).elim
    · refine ⟨⟨q.word ++ [!b]⟩, List.prefix_append _ _, fun s hs hs' ↦ ?_⟩
      have h₁ : q.word ++ [b] <+: s.word := by
        refine List.IsPrefix.trans ⟨u, ?_⟩ hs
        simpa using hu
      have h₂ := List.prefix_of_prefix_length_le h₁ hs' (by simp)
      simpa using h₂.eq_of_length (by simp)
  · exact ⟨q, le_rfl, fun s hs hs' ↦ (List.prefix_or_prefix_of_prefix hs hs').elim h hqp⟩

end BinaryTree

/-! ### Three relations -/

/-- A relation whose bipartite graph is connected, with at least two upper elements over
every lower one. -/
class Bipartite {D I : Type*} (E : D → I → Prop) : Prop where
  /-- There is a lower element. -/
  nonempty : Nonempty D
  /-- Every upper element lies over a lower one. -/
  exists_low : ∀ i, ∃ d, E d i
  /-- Every lower element has an upper element over it, different from any given one. -/
  exists_high : ∀ i d, ∃ j, E d j ∧ j ≠ i
  /-- The bipartite graph is connected. -/
  connected : ∀ d e, Relation.EqvGen (fun d e ↦ ∃ i, E d i ∧ E e i) d e
  /-- Every upper element. -/
  high : Nonempty I

namespace Hanging

variable {D I R : Type*} {E : D → I → Prop} [PartialOrder R]

theorem exists_two [h : Bipartite E] (d : D) : ∃ i j, E d i ∧ E d j ∧ i ≠ j := by
  obtain ⟨i₀⟩ := h.high
  obtain ⟨i, hi, -⟩ := h.exists_high i₀ d
  obtain ⟨j, hj, hij⟩ := h.exists_high i d
  exact ⟨i, j, hi, hj, hij.symm⟩

instance [h : Bipartite E] [Nonempty R] : ConnectedOrder (Hanging E R) where
  exists_pair_ne := by
    obtain ⟨d⟩ := h.nonempty
    obtain ⟨i⟩ := h.high
    exact ⟨low d, high i (Classical.arbitrary R), nofun⟩
  connected := connected h.exists_low h.connected

instance [Countable D] [Countable I] [Countable R] : Countable (Hanging E R) := countable

instance [h : Bipartite E] [NoMaxOrder R] [Nonempty R] : NoMaxOrder (Hanging E R) :=
  noMaxOrder fun d ↦ (exists_two d).imp fun _ ⟨_, h, _⟩ ↦ h

theorem exists_isMin [h : Bipartite E] : ∃ p : Hanging E R, IsMin p :=
  h.nonempty.elim fun d ↦ ⟨low d, isMin_low d⟩

theorem exists_isMax [h : Bipartite E] : ∃ p : Hanging E Unit, IsMax p :=
  h.high.elim fun i ↦ ⟨high i (), isMax_high i fun _ _ ↦ le_rfl⟩

/-- Some element lies below two incompatible ones. -/
theorem exists_branching [h : Bipartite E] [Nonempty R] :
    ∃ p q r : Hanging E R, p ≤ q ∧ p ≤ r ∧ ∀ s, q ≤ s → ¬ r ≤ s := by
  obtain ⟨d⟩ := h.nonempty
  obtain ⟨i, j, hi, hj, hij⟩ := exists_two (E := E) d
  have r : R := Classical.arbitrary R
  refine ⟨low d, high i r, high j r, hi, hj, ?_⟩
  rintro (e | ⟨k, t⟩) h₁ h₂
  · exact not_high_le_low h₁
  · exact hij (h₁.1.trans h₂.1.symm)

/-- With copies of the natural numbers the hanging order is not separative. -/
theorem not_separative [h : Bipartite E] : ∃ p q : Hanging E ℕ, ¬ p ≤ q ∧
    ∀ r, q ≤ r → ∃ s, p ≤ s ∧ r ≤ s := by
  obtain ⟨i⟩ := h.high
  exact ⟨high i 1, high i 0, fun h ↦ absurd h.2 (by decide), fun q hq ↦ compatible i 0 1 q hq⟩

end Hanging

/-- Two upper elements over a single lower element. -/
@[expose] def Fork (_ : Unit) (_ : Bool) : Prop := True

/-- The upper element `i` lies over the lower elements `i` and `i + 1`. -/
@[expose] def Fence (d i : ℤ) : Prop := d = i ∨ d = i + 1

/-- The upper element `none` lies over every lower element, and `some d` over `d` only. -/
@[expose] def Canopy (d : ℕ) (i : Option ℕ) : Prop := i = none ∨ i = some d

instance : Bipartite Fork where
  nonempty := inferInstance
  exists_low _ := ⟨(), trivial⟩
  exists_high i _ := ⟨!i, trivial, by cases i <;> decide⟩
  connected _ _ := .refl _
  high := inferInstance

instance : Bipartite Fence where
  nonempty := inferInstance
  exists_low i := ⟨i, .inl rfl⟩
  exists_high i d := by
    by_cases h : i = d
    · exact ⟨d - 1, .inr (by ring), by omega⟩
    · exact ⟨d, .inl rfl, Ne.symm h⟩
  connected := by
    have h (d : ℤ) (n : ℕ) :
        Relation.EqvGen (fun d e ↦ ∃ i, Fence d i ∧ Fence e i) d (d + n) := by
      induction n with
      | zero => simpa using Relation.EqvGen.refl d
      | succ n ih =>
        refine ih.trans _ _ _ (.rel _ _ ⟨d + n, .inl rfl, .inr ?_⟩)
        push_cast
        ring
    intro d e
    obtain hde | hde := le_total d e
    · obtain ⟨n, rfl⟩ := Int.le.dest hde
      exact h d n
    · obtain ⟨n, rfl⟩ := Int.le.dest hde
      exact .symm _ _ (h e n)
  high := inferInstance

instance : Bipartite Canopy where
  nonempty := inferInstance
  exists_low
    | none => ⟨0, .inl rfl⟩
    | some d => ⟨d, .inr rfl⟩
  exists_high i d := by
    obtain _ | i := i
    · exact ⟨some d, .inr rfl, nofun⟩
    · exact ⟨none, .inl rfl, nofun⟩
  connected _ _ := .rel _ _ ⟨none, .inl rfl, .inl rfl⟩
  high := inferInstance

namespace Hanging

variable {R : Type*} [PartialOrder R]

/-! ### The fork -/

theorem fork_least : ∃ p : Hanging Fork R, ∀ q, p ≤ q :=
  ⟨low (), fun | low _ => rfl | high _ _ => trivial⟩

theorem fork_separative [Nonempty R]
    (hR : ∀ p q : R, ¬ p ≤ q → ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬ r ≤ s) :
    ∀ p q : Hanging Fork R, ¬ p ≤ q → ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬ r ≤ s :=
  separative hR (fun _ _ h ↦ (h rfl).elim) Bipartite.exists_high

/-! ### The fence -/

theorem fence_finitely_compatible : ∃ D : Set (Hanging Fence R), (∀ q, ∃ p ∈ D, p ≤ q) ∧
    ∀ q, {p ∈ D | ∃ r, p ≤ r ∧ q ≤ r}.Finite := by
  refine ⟨range low, exists_low_le Bipartite.exists_low, finite_compatible (fun i ↦ ?_) fun d ↦ ?_⟩
  · exact (toFinite {i, i + 1}).subset fun d hd ↦ hd
  · refine (toFinite {d, d - 1}).subset fun i hi ↦ ?_
    obtain h | h := hi
    · exact .inl h.symm
    · exact .inr (show i = d - 1 by omega)

theorem fence_escaping : ∃ p : ℕ → Hanging Fence R, Injective p ∧ ∀ q, {n | q ≤ p n}.Finite :=
  ⟨fun n ↦ low (n : ℤ), fun _ _ h ↦ Int.ofNat_injective (low.inj h),
    finite_le_low Int.ofNat_injective⟩

theorem fence_separative [Nonempty R]
    (hR : ∀ p q : R, ¬ p ≤ q → ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬ r ≤ s) :
    ∀ p q : Hanging Fence R, ¬ p ≤ q → ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬ r ≤ s := by
  refine separative hR (fun d e hde ↦ ?_) Bipartite.exists_high
  by_cases h : d = e + 1
  · exact ⟨e - 1, .inr (by ring), by unfold Fence; omega⟩
  · exact ⟨e, .inl rfl, by unfold Fence; omega⟩

/-! ### The canopy -/

theorem canopy_escaping : ∃ p : ℕ → Hanging Canopy R, Injective p ∧ ∀ q, {n | q ≤ p n}.Finite :=
  ⟨low, fun _ _ h ↦ low.inj h, finite_le_low injective_id⟩

theorem canopy_separative [Nonempty R]
    (hR : ∀ p q : R, ¬ p ≤ q → ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬ r ≤ s) :
    ∀ p q : Hanging Canopy R, ¬ p ≤ q → ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬ r ≤ s := by
  refine separative hR (fun d e hde ↦ ⟨some e, .inr rfl, ?_⟩) Bipartite.exists_high
  rintro (h | h)
  · cases h
  · exact hde (Option.some_injective _ h).symm

/-- The upper sets that omit all but finitely many bottom elements exhaust the canopy, and each
misses an element below a fixed one. -/
theorem canopy_exhausted [Nonempty R] : ∃ (t : Hanging Canopy R) (Q : ℕ → Set (Hanging Canopy R)),
    (∀ n, IsUpperSet (Q n)) ∧ Monotone Q ∧ (∀ p, ∃ n, p ∈ Q n) ∧ ∀ n, ∃ p ≤ t, p ∉ Q n := by
  refine ⟨high none (Classical.arbitrary R), fun n ↦ {p | ∀ d, p = low d → d < n}, ?_, ?_, ?_, ?_⟩
  · rintro n (d | ⟨i, r⟩) (e | ⟨j, s⟩) hpq hp f hf
    · obtain rfl := low_le_low.1 hpq
      exact hp f hf
    · cases hf
    · exact (not_high_le_low hpq).elim
    · cases hf
  · exact fun m n hmn p hp d hd ↦ (hp d hd).trans_le hmn
  · rintro (d | ⟨i, r⟩)
    · exact ⟨d + 1, fun e he ↦ by obtain rfl := low.inj he; exact Nat.lt_succ_self _⟩
    · exact ⟨0, fun _ h ↦ by cases h⟩
  · exact fun n ↦ ⟨low n, .inl rfl, fun h ↦ lt_irrefl n (h n rfl)⟩

end Hanging

/-- Any partially ordered set with one element is separative. -/
theorem Unit.separative (p q : Unit) (h : ¬ p ≤ q) : ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬ r ≤ s :=
  (h le_rfl).elim

end TopologyByExample
