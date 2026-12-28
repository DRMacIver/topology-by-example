/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.OmegaResolvable
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.VolterraSpaces
public import Mathlib.Tactic.DeriveCountable
import Mathlib.Topology.Connected.Clopen

/-!
# A sequential fan with two vertices and open indiscrete blocks

Both vertices see the tails of all rows, and each has its own block
contained in every neighbourhood. Singletons give a submaximal space,
and countably infinite blocks give a nodec ω-resolvable space. Both
are almost P-spaces failing the fourth α-property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DoubleFan

/-- Two additional blocks and a countable array of ordinary blocks. -/
abbrev Label := Bool ⊕ ℕ × ℕ

/-- The two vertices and the points of the blocks. -/
inductive Space (A : Type)
  | vertex (r : Bool)
  | leaf (i : Label) (a : A)
  deriving Countable

open Space

variable {A : Type}

instance : Nontrivial (Space A) := ⟨vertex false, vertex true, by simp⟩

/-- Open sets contain every block they meet. Each vertex requires
its own additional block and a tail of each row of ordinary blocks. -/
def OpenPred (U : Set (Space A)) : Prop :=
  (∀ i a, leaf i a ∈ U → ∀ b, leaf i b ∈ U) ∧
    ∀ r, vertex r ∈ U → (∀ a, leaf (.inl r) a ∈ U) ∧
      ∀ n : ℕ, ∃ k : ℕ, ∀ m ≥ k, ∀ a, leaf (.inr (n, m)) a ∈ U

instance : TopologicalSpace (Space A) where
  IsOpen := OpenPred
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ _ ↦ ⟨fun _ ↦ trivial, fun _ ↦
    ⟨0, fun _ _ _ ↦ trivial⟩⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun i a h b ↦ ⟨hu.1 i a h.1 b, hv.1 i a h.2 b⟩,
      fun r h ↦ ⟨fun a ↦ ⟨(hu.2 r h.1).1 a, (hv.2 r h.2).1 a⟩, fun n ↦ ?_⟩⟩
    obtain ⟨i, hi⟩ := (hu.2 r h.1).2 n
    obtain ⟨j, hj⟩ := (hv.2 r h.2).2 n
    exact ⟨max i j, fun m hm a ↦ ⟨hi m (le_of_max_le_left hm) a, hj m (le_of_max_le_right hm) a⟩⟩
  isOpen_sUnion S h := by
    refine ⟨?_, ?_⟩
    · rintro i a ⟨U, hu, ha⟩ b
      exact ⟨U, hu, (h U hu).1 i a ha b⟩
    rintro r ⟨U, hu, hr⟩
    obtain ⟨he, ht⟩ := (h U hu).2 r hr
    refine ⟨fun a ↦ ⟨U, hu, he a⟩, fun n ↦ ?_⟩
    obtain ⟨k, hk⟩ := ht n
    exact ⟨k, fun m hm a ↦ ⟨U, hu, hk m hm a⟩⟩

private theorem open_block (i : Label) : IsOpen (range (leaf i : A → Space A)) := by
  refine ⟨?_, ?_⟩
  · rintro j a ⟨b, hb⟩ c
    cases hb
    exact mem_range_self c
  rintro r ⟨a, ha⟩
  cases ha

private theorem open_of_all {U : Set (Space A)} (h : ∀ i a, leaf i a ∈ U) : IsOpen U :=
  ⟨fun _ _ _ _ ↦ h _ _, fun _ _ ↦ ⟨fun _ ↦ h _ _, fun _ ↦ ⟨0, fun _ _ _ ↦ h _ _⟩⟩⟩

/-- A nowhere dense set misses all blocks and therefore is closed. -/
theorem nodec : NodecSpace (Space A) := by
  intro S hs
  apply isOpen_compl_iff.mp
  apply open_of_all
  intro i a ha
  have sub : range (leaf i) ⊆ closure S := by
    rintro _ ⟨b, rfl⟩
    exact mem_closure_iff.mpr fun U hu hb ↦ ⟨_, hu.1 i b hb a, ha⟩
  exact (show leaf i a ∉ interior (closure S) from hs.symm ▸ notMem_empty _)
    (interior_maximal sub (open_block i) (mem_range_self a))

/-- Singleton blocks force every dense set to be open. -/
theorem submaximal : SubmaximalSpace (Space Unit) := by
  intro S hs
  refine open_of_all fun i a ↦ ?_
  obtain ⟨_, ⟨b, rfl⟩, hb⟩ := hs.inter_open_nonempty _ (open_block i)
    (range_nonempty (leaf i : Unit → Space Unit))
  exact Subsingleton.elim b a ▸ hb

/-- Each label within the blocks gives a different dense set. -/
theorem omegaResolvable : OmegaResolvableSpace (Space ℕ) := by
  refine ⟨fun n ↦ range fun i ↦ leaf i n, fun n ↦ dense_iff_inter_open.mpr ?_, ?_⟩
  · rintro U hu ⟨r | ⟨i, a⟩, hx⟩
    · exact ⟨_, (hu.2 r hx).1 n, mem_range_self _⟩
    exact ⟨_, hu.1 i a hx n, mem_range_self _⟩
  · intro i j hij
    refine disjoint_left.mpr ?_
    rintro _ ⟨k, rfl⟩ ⟨l, hl⟩
    exact hij (leaf.inj hl).2.symm

private def label : Space A → Label
  | vertex r => .inl r
  | leaf i _ => i

private theorem entire {U : Set (Space A)} (hu : IsOpen U) {x : Space A} (hx : x ∈ U) :
    range (leaf (label x)) ⊆ U := by
  rintro _ ⟨b, rfl⟩
  cases x with
  | vertex r => exact (hu.2 r hx).1 b
  | leaf i a => exact hu.1 i a hx b

/-- Every nonempty intersection of open sets contains an open block. -/
theorem almostP [Nonempty A] : AlmostPSpace (Space A) := by
  rintro S hs ⟨x, hx⟩
  obtain ⟨U, hu, rfl⟩ := hs.eq_iInter_nat
  have sub := subset_iInter fun n ↦ entire (hu n) (mem_iInter.mp hx n)
  exact (range_nonempty _).mono (interior_maximal sub (open_block _))

/-- No set converging to a vertex can meet infinitely many rows. -/
theorem not_four [Nonempty A] : ¬ Alpha.Space .four (Space A) := by
  let a := Classical.arbitrary A
  let p (n m : ℕ) := leaf (.inr (n, m)) a
  apply Alpha.not_four_of_fan (vertex false) p (by simp [p])
  · intro n
    refine tendsto_def.mpr fun U hu ↦ ?_
    obtain ⟨V, hs, hv, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨k, hk⟩ := (hv.2 false hx).2 n
    exact eventually_atTop.mpr ⟨k, fun m hm ↦ hs (hk m hm a)⟩
  · intro d
    let D : Set (Space A) := {x | ∃ n, label x = .inr (n, d n)}
    have ho : IsOpen Dᶜ := by
      refine ⟨fun _ _ h _ ↦ h, fun r _ ↦ ⟨?_, ?_⟩⟩
      · rintro _ ⟨_, he⟩
        cases he
      intro n
      refine ⟨d n + 1, ?_⟩
      rintro m hm _ ⟨j, hj⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Sum.inr.inj hj)
      exact Nat.not_succ_le_self _ hm
    exact ⟨_, ho.mem_nhds (by simp [D, label]), fun n h ↦ h ⟨n, rfl⟩⟩


private theorem clopen_block (n m : ℕ) :
    IsClopen (range (leaf (.inr (n, m)) : A → Space A)) := by
  refine ⟨isOpen_compl_iff.mp ?_, open_block _⟩
  refine ⟨?_, fun r _ ↦ ⟨?_, ?_⟩⟩
  · rintro i a h b ⟨c, hc⟩
    cases hc
    exact h (mem_range_self _)
  · rintro _ ⟨_, he⟩
    cases he
  intro k
  refine ⟨m + 1, ?_⟩
  rintro j hj _ ⟨_, he⟩
  cases he
  exact Nat.not_succ_le_self _ hj

private def side (r : Bool) : Set (Space A) := {x | label x ≠ .inl (!r)}

private theorem open_side (r : Bool) : IsOpen (side r : Set (Space A)) := by
  refine ⟨fun _ _ h _ ↦ h, fun _ h ↦ ⟨fun _ ↦ h, fun _ ↦ ⟨0, ?_⟩⟩⟩
  exact fun _ _ _ h ↦ nomatch h

private theorem different : (vertex true : Space A) ∉ connectedComponent (vertex false) := by
  intro h
  have cover : connectedComponent (vertex false : Space A) ⊆ side false ∪ side true := by
    intro x _
    by_cases h' : label x = .inl true
    · exact .inr (by simp [side, h'])
    exact .inl h'
  obtain ⟨p, hp, hl, hr⟩ := isPreconnected_connectedComponent _ _
    (open_side false) (open_side true) cover ⟨_, mem_connectedComponent, by simp [side, label]⟩
    ⟨_, h, by simp [side, label]⟩
  have hn : ∀ r, label p ≠ .inl r := by
    rintro (_ | _)
    · exact hr
    exact hl
  cases p with
  | vertex r => exact hn r rfl
  | leaf i a =>
    cases i with
    | inl r => exact hn r rfl
    | inr q =>
      exact (clopen_block q.1 q.2).compl.connectedComponent_subset
        (by simp : (vertex false : Space A) ∉ range (leaf (.inr (q.1, q.2)))) hp
        (mem_range_self a)

/-- The vertices lie in different components but cannot be separated by a clopen set. -/
theorem not_connectedQuasicomponents [Nonempty A] : ¬ ConnectedQuasicomponents (Space A) := by
  intro h
  obtain ⟨U, hu, hl, hr⟩ := h.out different
  obtain ⟨n, hn⟩ := (hu.isOpen.2 false hl).2 0
  obtain ⟨m, hm⟩ := (hu.compl.isOpen.2 true hr).2 0
  exact hm (max n m) (le_max_right _ _) (Classical.arbitrary A)
    (hn (max n m) (le_max_left _ _) _)

end TopologyByExample.DoubleFan
