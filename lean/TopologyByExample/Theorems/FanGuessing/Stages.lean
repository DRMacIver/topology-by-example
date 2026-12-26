/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanGuessing.Principle
import Mathlib.Topology.Constructions

/-!
# Closed sets of binary sequences given by rules for the successive values

A *stage* at a countable ordinal `a` consists of an increasing sequence of finite sets with union
`a`, a closed set `Z` of binary sequences of length `a` and a colouring of finite traces. It gives a
rule for the value of a point at `a`. If the restriction of the point to `a` belongs to `Z`, then
both values are allowed. Otherwise there is a first of the finite sets on which the point differs
from all members of `Z`, and its trace on this finite set has a colour, which is the only value
allowed.

A stage for each countable ordinal gives a closed set of binary sequences of length `ω₁`. Every
sequence of countable length which obeys the rules is the restriction of a point of this set.
A stage also contains a sequence of *fans*, which are finite sets of traces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.Capturing

open OrdinalCombinatorics (OmegaOne)
open SplittingCompacta (AgreeBelow)

/-- The points agree on the finite set. -/
@[expose] def Agree (t : Finset OmegaOne) (p q : Point) : Prop := ∀ b ∈ t, p b = q b

/-- The trace of a point on a finite set. -/
@[expose] def trace (t : Finset OmegaOne) (p : Point) : Finset OmegaOne :=
  t.filter fun b ↦ p b = true

/-- The point with a given trace. -/
@[expose] def ofTrace (s : Finset OmegaOne) : Point := fun b ↦ decide (b ∈ s)

section Agree

variable {s t : Finset OmegaOne} {p q r : Point} {a : OmegaOne}

theorem Agree.refl (t : Finset OmegaOne) (p : Point) : Agree t p p := fun _ _ ↦ rfl

theorem Agree.symm (h : Agree t p q) : Agree t q p := fun b hb ↦ (h b hb).symm

theorem Agree.trans (h : Agree t p q) (h' : Agree t q r) : Agree t p r :=
  fun b hb ↦ (h b hb).trans (h' b hb)

theorem Agree.mono (h : Agree t p q) (hs : s ⊆ t) : Agree s p q := fun b hb ↦ h b (hs hb)

theorem agree_of_agreeBelow (h : AgreeBelow p q a) (ht : ∀ b ∈ t, b < a) : Agree t p q :=
  fun b hb ↦ h b (ht b hb)

theorem trace_eq_iff : trace t p = trace t q ↔ Agree t p q := by
  simp only [trace, Finset.ext_iff, Finset.mem_filter, and_congr_right_iff, Agree]
  exact forall₂_congr fun b _ ↦ Bool.eq_iff_iff.symm

theorem trace_subset : trace t p ⊆ t := Finset.filter_subset _ _

theorem trace_ofTrace (h : s ⊆ t) : trace t (ofTrace s) = s := by
  ext b
  simp only [trace, ofTrace, Finset.mem_filter, decide_eq_true_eq]
  exact ⟨And.right, fun hb ↦ ⟨h hb, hb⟩⟩

theorem agree_ofTrace (t : Finset OmegaOne) (p : Point) : Agree t (ofTrace (trace t p)) p :=
  trace_eq_iff.mp (trace_ofTrace trace_subset)

end Agree

/-- A set is open if a finite part of each of its points implies membership. -/
theorem isOpen_of_finite {U : Set Point} (h : ∀ p ∈ U, ∃ t, ∀ q, Agree t q p → q ∈ U) :
    IsOpen U := by
  refine isOpen_iff_forall_mem_open.mpr fun p hp ↦ ?_
  obtain ⟨t, ht⟩ := h p hp
  refine ⟨⋂ b ∈ t, {q | q b = p b}, fun q hq ↦ ht q fun b hb ↦ mem_iInter₂.mp hq b hb,
    isOpen_biInter_finset fun b _ ↦
      (isOpen_discrete {p b}).preimage (f := fun q : Point ↦ q b) (continuous_apply b),
    mem_iInter₂.mpr fun _ _ ↦ rfl⟩

/-- A fan consists of a number `N` and a finite set of traces, on the finite set with number
`N`. -/
abbrev Fan : Type := ℕ × Finset (Finset OmegaOne)

/-- The data for the values at a countable ordinal, and a sequence of fans. -/
structure Stage where
  /-- The finite sets of the stage. -/
  level : ℕ → Finset OmegaOne
  /-- The fans which are announced at the stage. -/
  fan : ℕ → Fan
  /-- The points at which both values are allowed. -/
  base : Set Point
  /-- The colours of the traces. -/
  colour : ℕ → Finset OmegaOne → Bool

/-- A stage for each countable ordinal. -/
abbrev Run : Type := OmegaOne → Stage

/-- The finite sets increase and have the union `a`. -/
structure IsLevel (a : OmegaOne) (L : ℕ → Finset OmegaOne) : Prop where
  /-- The finite sets consist of ordinals below `a`. -/
  lt : ∀ n, ∀ b ∈ L n, b < a
  /-- The finite sets increase. -/
  mono : Monotone L
  /-- Every ordinal below `a` occurs. -/
  exhaust : ∀ b < a, ∃ n, b ∈ L n

/-- The finite set is contained in one of the sets of the level. -/
theorem IsLevel.exists_subset {a : OmegaOne} {L : ℕ → Finset OmegaOne} (h : IsLevel a L)
    {t : Finset OmegaOne} (ht : ∀ b ∈ t, b < a) : ∃ n, t ⊆ L n := by
  classical
  induction t using Finset.induction_on with
  | empty => exact ⟨0, Finset.empty_subset _⟩
  | @insert b t _ ih =>
    obtain ⟨n, hn⟩ := ih fun c hc ↦ ht c (Finset.mem_insert_of_mem hc)
    obtain ⟨m, hm⟩ := h.exhaust b (ht b (Finset.mem_insert_self _ _))
    exact ⟨max n m, Finset.insert_subset (h.mono (le_max_right _ _) hm)
      (hn.trans (h.mono (le_max_left _ _)))⟩

namespace Stage

variable {S : Stage} {a : OmegaOne} {p q : Point} {n m : ℕ}

/-- The finite set with number `n` is the first one on which the point differs from all members of
the base. -/
@[expose] def Leaves (S : Stage) (q : Point) (n : ℕ) : Prop :=
  (∀ z ∈ S.base, ¬ Agree (S.level n) q z) ∧ ∀ m < n, ∃ z ∈ S.base, Agree (S.level m) q z

/-- The value of the point at `a` is allowed by the stage. -/
@[expose] def Allows (S : Stage) (a : OmegaOne) (q : Point) : Prop :=
  q ∈ S.base ∨ ∃ n, S.Leaves q n ∧ q a = S.colour n (trace (S.level n) q)

/-- The stage is suitable for the ordinal `a`. -/
structure IsGood (S : Stage) (a : OmegaOne) : Prop where
  /-- The finite sets of the stage. -/
  isLevel : IsLevel a S.level
  /-- The base is closed. -/
  closed : ∀ q, (∀ n, ∃ z ∈ S.base, Agree (S.level n) q z) → q ∈ S.base

theorem Leaves.unique (h : S.Leaves q n) (h' : S.Leaves q m) : n = m := by
  rcases lt_trichotomy n m with hl | hl | hl
  · obtain ⟨z, hz, ha⟩ := h'.2 n hl
    exact (h.1 z hz ha).elim
  · exact hl
  · obtain ⟨z, hz, ha⟩ := h.2 m hl
    exact (h'.1 z hz ha).elim

namespace IsGood

variable (hS : S.IsGood a)
include hS

theorem mem_base_or (q : Point) : q ∈ S.base ∨ ∃ n, S.Leaves q n := by
  classical
  refine or_iff_not_imp_left.mpr fun hq ↦ ?_
  have h : ∃ n, ∀ z ∈ S.base, ¬ Agree (S.level n) q z := by
    by_contra! h
    exact hq (hS.closed q h)
  exact ⟨Nat.find h, Nat.find_spec h, fun m hm ↦ by simpa using Nat.find_min h hm⟩

theorem leaves_congr (h : Agree (S.level n) p q) (hp : S.Leaves p n) : S.Leaves q n :=
  ⟨fun z hz ha ↦ hp.1 z hz (h.trans ha), fun m hm ↦
    let ⟨z, hz, ha⟩ := hp.2 m hm
    ⟨z, hz, (h.symm.mono (hS.isLevel.mono hm.le)).trans ha⟩⟩

theorem mem_base_congr (h : AgreeBelow p q a) (hp : p ∈ S.base) : q ∈ S.base :=
  hS.closed q fun n ↦ ⟨p, hp, agree_of_agreeBelow h.symm (hS.isLevel.lt n)⟩

theorem allows_congr (h : AgreeBelow p q a) (h' : p a = q a) (hp : S.Allows a p) :
    S.Allows a q := by
  rcases hp with hp | ⟨n, hn, hc⟩
  · exact .inl (hS.mem_base_congr h hp)
  · have hl := agree_of_agreeBelow h (hS.isLevel.lt n)
    exact .inr ⟨n, hS.leaves_congr hl hn, by rw [← h', hc, trace_eq_iff.mpr hl]⟩

/-- The points with an allowed value form a closed set. -/
theorem isClosed_allows : IsClosed {q | S.Allows a q} := by
  classical
  refine isOpen_compl_iff.mp (isOpen_of_finite fun p hp ↦ ?_)
  obtain ⟨n, hn⟩ := (hS.mem_base_or p).resolve_left fun h ↦ hp (.inl h)
  refine ⟨insert a (S.level n), fun q hq hq' ↦ hp ?_⟩
  have hl := hq.mono (Finset.subset_insert a _)
  rcases hq' with hq' | ⟨m, hm, hc⟩
  · exact (hn.1 q hq' hl.symm).elim
  · obtain rfl := hm.unique (hS.leaves_congr hl.symm hn)
    exact .inr ⟨m, hn, by rw [← hq a (Finset.mem_insert_self _ _), hc, trace_eq_iff.mpr hl]⟩

/-- One can change the value at `a` to an allowed one. -/
theorem exists_allowed (q : Point) : ∃ i, ∀ p, AgreeBelow p q a → p a = i → S.Allows a p := by
  rcases hS.mem_base_or q with hq | ⟨n, hn⟩
  · exact ⟨true, fun p hp _ ↦ .inl (hS.mem_base_congr hp.symm hq)⟩
  · refine ⟨S.colour n (trace (S.level n) q), fun p hp hi ↦ .inr ⟨n, ?_⟩⟩
    have hl := agree_of_agreeBelow hp (hS.isLevel.lt n)
    exact ⟨hS.leaves_congr hl.symm hn, by rw [hi, trace_eq_iff.mpr hl]⟩

end IsGood

end Stage

/-- The points whose values below `b` are allowed. -/
@[expose] def points (R : Run) (b : OmegaOne) : Set Point := {q | ∀ a < b, (R a).Allows a q}

/-- The points all of whose values are allowed. -/
@[expose] def space (R : Run) : Set Point := {q | ∀ a, (R a).Allows a q}

variable {R : Run} {a b : OmegaOne} {p q : Point}

theorem space_subset_points : space R ⊆ points R b := fun _ h a _ ↦ h a

theorem points_anti (h : a ≤ b) : points R b ⊆ points R a := fun _ hq c hc ↦ hq c (hc.trans_le h)

theorem mem_points_congr (hR : ∀ a < b, (R a).IsGood a) (h : AgreeBelow p q b)
    (hp : p ∈ points R b) : q ∈ points R b := fun a ha ↦
  (hR a ha).allows_congr (h.mono ha.le) (h a ha) (hp a ha)

theorem isClosed_space (hR : ∀ a, (R a).IsGood a) : IsClosed (space R) := by
  have h : space R = ⋂ a, {q | (R a).Allows a q} := by
    ext q
    simp [space]
  exact h ▸ isClosed_iInter fun a ↦ (hR a).isClosed_allows

/-- A point which obeys the rules below `b` can be changed above `b` to obey all given rules. -/
private theorem exists_obeys {I : Set OmegaOne} (hR : ∀ a ∈ I, (R a).IsGood a)
    (hq : ∀ a ∈ I, a < b → (R a).Allows a q) :
    ∃ p, (∀ a ∈ I, (R a).Allows a p) ∧ AgreeBelow p q b := by
  classical
  have h (a : OmegaOne) (r : Point) : ∃ i, a ∈ I → ∀ p : Point, AgreeBelow p r a → p a = i →
      (R a).Allows a p := by
    by_cases ha : a ∈ I
    · obtain ⟨i, hi⟩ := (hR a ha).exists_allowed r
      exact ⟨i, fun _ ↦ hi⟩
    · exact ⟨true, fun h ↦ (ha h).elim⟩
  choose f hf using h
  let step (a : OmegaOne) (r : ∀ x, x < a → Bool) : Bool :=
    if a < b then q a else f a fun x ↦ if hx : x < a then r x hx else false
  let p : Point := wellFounded_lt.fix step
  have hp (a : OmegaOne) : p a = if a < b then q a else
      f a fun x ↦ if x < a then p x else false := by
    simpa only [step, dite_eq_ite] using wellFounded_lt.fix_eq step a
  have hpq : AgreeBelow p q b := fun a ha ↦ by rw [hp, ite_eq_left ha]
  refine ⟨p, fun a haI ↦ ?_, hpq⟩
  by_cases ha : a < b
  · exact (hR a haI).allows_congr (hpq.symm.mono ha.le) (hpq a ha).symm (hq a haI ha)
  · refine hf a (fun x ↦ if x < a then p x else false) haI p (fun x hx ↦ ?_) ?_
    · exact (ite_eq_left hx).symm
    · rw [hp, ite_eq_right ha]

/-- **Every point which obeys the rules below `b` can be extended to one which obeys more
rules.** -/
theorem exists_extension {c : OmegaOne} (hR : ∀ a < c, (R a).IsGood a) (hq : q ∈ points R b) :
    ∃ p ∈ points R c, AgreeBelow p q b :=
  exists_obeys (I := Iio c) hR fun a _ ha ↦ hq a ha

/-- Every point which obeys the rules below `b` can be extended to a point of the space. -/
theorem exists_mem_space (hR : ∀ a, (R a).IsGood a) (hq : q ∈ points R b) :
    ∃ p ∈ space R, AgreeBelow p q b := by
  obtain ⟨p, hp, h⟩ := exists_obeys (I := univ) (fun a _ ↦ hR a) fun a _ ha ↦ hq a ha
  exact ⟨p, fun a ↦ hp a (mem_univ a), h⟩

/-- A point whose restriction to `a` belongs to the base at `a` is not determined by this
restriction. -/
theorem exists_split (hR : ∀ a, (R a).IsGood a) (hq : q ∈ space R) (ha : q ∈ (R a).base) :
    ∃ p ∈ space R, AgreeBelow p q a ∧ p ≠ q := by
  classical
  let r : Point := Function.update q a (!q a)
  have hr : AgreeBelow r q a := fun x hx ↦ Function.update_of_ne hx.ne _ _
  obtain ⟨c, hc⟩ := SplittingCompacta.exists_gt' a
  -- the least ordinal above `a`
  let s := wellFounded_lt.min {c | a < c} ⟨c, hc⟩
  have has : a < s := wellFounded_lt.min_mem {c | a < c} ⟨c, hc⟩
  have hs {x : OmegaOne} (hx : x < s) : x ≤ a :=
    not_lt.mp fun h ↦ wellFounded_lt.not_lt_min {c | a < c} h hx
  have hrs : r ∈ points R s := fun x hx ↦ by
    rcases (hs hx).lt_or_eq with h | rfl
    · exact (hR x).allows_congr (hr.symm.mono h.le) (hr x h).symm (hq x)
    · exact .inl ((hR x).mem_base_congr hr.symm ha)
  obtain ⟨p, hp, hpr⟩ := exists_mem_space hR hrs
  refine ⟨p, hp, (hpr.mono has.le).trans hr, fun h ↦ ?_⟩
  have h₁ := hpr a has
  rw [h, show r a = !q a from Function.update_self _ _ _] at h₁
  cases h₂ : q a <;> simp [h₂] at h₁

end TopologyByExample.Capturing
