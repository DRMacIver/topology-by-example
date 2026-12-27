/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreBaire.Bits
public import Mathlib.Topology.Separation.Regular

/-!
# The tree of countable copies

A neighbourhood of a branch uses one side of the prescribed splitting
in every sufficiently late node along it. Two branches eventually have
different nodes. This gives clopen basic sets of both kinds.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.MooreBaire

/-- Points in the copies, together with one point per branch. -/
inductive Space
  | leaf (t : Node) (q : Q)
  | point (f : Branch)

open Space

/-- A cylinder in one copy. -/
def cyl (t : Node) (x : Bits) (n : ℕ) : Set Space :=
  {p | match p with
    | leaf u q => t = u ∧ Same n x q.val
    | point _ => False}

/-- A tail neighbourhood of a branch. -/
def fan (f : Branch) (n : ℕ) : Set Space :=
  {p | match p with
    | leaf t q => n ≤ t.1 ∧ t = stem f t.1 ∧ q ∈ W (f t.1)
    | point g => f = g}

/-- The chosen neighbourhood at a given depth. -/
def basic (n : ℕ) : Space → Set Space
  | leaf t q => cyl t q.val n
  | point f => fan f n

variable {x y : Bits} {t u : Node} {q p : Q} {n m : ℕ} {f g : Branch}

theorem mem_cyl : leaf t q ∈ cyl u x n ↔ u = t ∧ Same n x q.val := Iff.rfl

theorem mem_fan : leaf (stem f n) q ∈ fan f m ↔ m ≤ n ∧ q ∈ W (f n) := by
  exact ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, rfl, h.2⟩⟩

theorem self_mem (n : ℕ) (a : Space) : a ∈ basic n a := by
  cases a with
  | leaf _ _ => exact ⟨rfl, Same.refl _ _⟩
  | point _ => exact rfl

theorem cyl_sub (h : Same n x y) (hm : n ≤ m) : cyl t y m ⊆ cyl t x n := by
  rintro (⟨u, p⟩ | g) hp
  · exact ⟨hp.1, h.trans (hp.2.shorten hm)⟩
  exact hp.elim

theorem basic_sub (a : Space) (h : n ≤ m) : basic m a ⊆ basic n a := by
  cases a with
  | leaf _ _ => exact cyl_sub (Same.refl _ _) h
  | point f =>
    rintro (⟨t, p⟩ | g) hp
    · exact ⟨h.trans hp.1, hp.2⟩
    exact hp

instance : TopologicalSpace Space where
  IsOpen U := ∀ a ∈ U, ∃ n, basic n a ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter := by
    intro U V hu hv a ha
    obtain ⟨n, hn⟩ := hu a ha.1
    obtain ⟨m, hm⟩ := hv a ha.2
    exact ⟨max n m, subset_inter ((basic_sub a (le_max_left _ _)).trans hn)
      ((basic_sub a (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion := by
    rintro S hs a ⟨U, hu, ha⟩
    obtain ⟨n, hn⟩ := hs U hu a ha
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

theorem open_iff {U : Set Space} :
    IsOpen U ↔ ∀ a ∈ U, ∃ n, basic n a ⊆ U := Iff.rfl

theorem cyl_open (t x n) : IsOpen (cyl t x n) := by
  apply open_iff.mpr
  rintro (⟨u, q⟩ | f) h
  · obtain ⟨rfl, hp⟩ := mem_cyl.mp h
    exact ⟨n, cyl_sub hp le_rfl⟩
  exact h.elim

theorem fan_open (f n) : IsOpen (fan f n) := by
  apply open_iff.mpr
  rintro (⟨t, q⟩ | g) h
  · obtain ⟨k, hk⟩ := determined (f t.1) q
    refine ⟨k, ?_⟩
    rintro (⟨u, p⟩ | g) hp
    · obtain ⟨rfl, he⟩ := mem_cyl.mp hp
      exact ⟨h.1, h.2.1, (hk _ he).mpr h.2.2⟩
    exact hp.elim
  change f = g at h
  subst g
  exact ⟨n, subset_rfl⟩

theorem basic_open (n : ℕ) (a : Space) : IsOpen (basic n a) := by
  cases a with
  | leaf _ _ => exact cyl_open _ _ _
  | point _ => exact fan_open _ _

theorem cyl_closed (t x n) : IsClosed (cyl t x n) := by
  apply isOpen_compl_iff.mp
  apply open_iff.mpr
  rintro (⟨u, q⟩ | f) h
  · refine ⟨n, ?_⟩
    rintro (⟨v, p⟩ | g) hp hq
    · exact h ⟨hq.1.trans hp.1.symm, hq.2.trans hp.2.symm⟩
    exact hp.elim
  refine ⟨t.1 + 1, ?_⟩
  rintro (⟨v, p⟩ | g) hp hq
  · obtain ⟨rfl, _⟩ := mem_cyl.mp hq
    exact (Nat.not_succ_le_self _) hp.1
  exact hq.elim

theorem fan_closed (f n) : IsClosed (fan f n) := by
  apply isOpen_compl_iff.mp
  apply open_iff.mpr
  rintro (⟨t, q⟩ | g) h
  · obtain ⟨k, hk⟩ := determined (f t.1) q
    refine ⟨k, ?_⟩
    rintro (⟨u, p⟩ | g) hp hq
    · obtain ⟨rfl, he⟩ := mem_cyl.mp hp
      exact h ⟨hq.1, hq.2.1, (hk _ he).mp hq.2.2⟩
    exact hp.elim
  obtain ⟨N, hN⟩ := eventually_ne (show f ≠ g from h)
  refine ⟨N, ?_⟩
  rintro (⟨t, p⟩ | b) hp hq
  · exact hN _ hp.1 (hq.2.1.symm.trans hp.2.1)
  exact h (Eq.trans hq (Eq.symm hp))

theorem basic_closed (n : ℕ) (a : Space) : IsClosed (basic n a) := by
  cases a with
  | leaf _ _ => exact cyl_closed _ _ _
  | point _ => exact fan_closed _ _

theorem basic_basis {U : Set Space} {a : Space} (h : U ∈ 𝓝 a) :
    ∃ n, basic n a ⊆ U := by
  obtain ⟨V, hv, ho, ha⟩ := mem_nhds_iff.mp h
  obtain ⟨n, hn⟩ := open_iff.mp ho a ha
  exact ⟨n, hn.trans hv⟩

instance : RegularSpace Space := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset ?_
  intro a U hu
  obtain ⟨n, hn⟩ := basic_basis hu
  exact ⟨_, (basic_open n a).mem_nhds (self_mem n a), basic_closed _ _, hn⟩

instance : T1Space Space where
  t1 a := by
    apply isOpen_compl_iff.mp
    apply open_iff.mpr
    intro b hb
    by_contra! hn
    have h (k) : a ∈ basic k b := by
      by_contra ha
      exact hn k (by rintro _ h rfl; exact ha h)
    rcases b with ⟨u, p⟩ | g <;> rcases a with ⟨t, q⟩ | f
    · obtain ⟨rfl, _⟩ := mem_cyl.mp (h 0)
      have he : p = q := Subtype.ext (funext fun i ↦ (h (i + 1)).2 i (Nat.lt_succ_self _))
      exact hb (congrArg (leaf _) he)
    · exact (h 0).elim
    · exact (Nat.not_succ_le_self _) (h (t.1 + 1)).1
    exact hb (congrArg point (h 0))

end TopologyByExample.MooreBaire
