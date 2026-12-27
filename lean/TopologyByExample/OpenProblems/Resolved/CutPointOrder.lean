/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CutPointExamples
import TopologyByExample.Theorems.BiconnectedFiniteRemoval
import Mathlib.Tactic

/-!
# The order of a cut-point space with the countable chain condition

In a cut-point space fix a point `p₀` and, for every other closed point `p`, a separation of the
complement of `p` into two open sets; let `B p` be the one that does not contain `p₀`. The relation
`q ∈ B p` orders the closed points other than `p₀` so that the predecessors of each point form a
chain. If the space satisfies the countable chain condition, then there is no strictly decreasing
sequence of length `ω₁`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.CutPointDispersion

variable {X : Type} [TopologicalSpace X]

/-- For each closed point `p` other than `p₀`, two disjoint open sets with union the complement of
`p`, the first of which contains `p₀`. -/
structure Cuts (p₀ : X) where
  /-- The side of the base point. -/
  A : {p : X // p ≠ p₀ ∧ IsClosed ({p} : Set X)} → Set X
  /-- The other side. -/
  B : {p : X // p ≠ p₀ ∧ IsClosed ({p} : Set X)} → Set X
  base p : p₀ ∈ A p
  nonempty p : (B p).Nonempty
  union p : A p ∪ B p = {p.val}ᶜ
  disjoint p : Disjoint (A p) (B p)
  isOpen_A p : IsOpen (A p)
  isOpen_B p : IsOpen (B p)
  conn_A p : IsPreconnected (insert p.val (A p))
  conn_B p : IsPreconnected (insert p.val (B p))

/-- Every point of a cut-point space is the base point of such a choice of cuts. -/
theorem exists_cuts [CutPointSpace X] (p₀ : X) : Nonempty (Cuts p₀) := by
  have h : ∀ p : {p : X // p ≠ p₀ ∧ IsClosed ({p} : Set X)}, ∃ A B : Set X, p₀ ∈ A ∧ B.Nonempty ∧
      A ∪ B = {p.val}ᶜ ∧ SeparatedPair A B := by
    intro p
    obtain ⟨A, B, hA, hB, hAB, hs⟩ := exists_separatedPair (CutPointSpace.cut p.val)
    have h0 : p₀ ∈ A ∪ B := by
      rw [hAB]
      exact fun h ↦ p.property.1 (mem_singleton_iff.mp h).symm
    rcases h0 with h0 | h0
    · exact ⟨A, B, h0, hB, hAB, hs⟩
    · exact ⟨B, A, h0, hA, (union_comm B A).trans hAB, hs.2, hs.1⟩
  choose A B h0 hB hAB hs using h
  have hd : ∀ p, Disjoint (A p) (B p) := fun p ↦ (hs p).1.mono_right subset_closure
  have hop : ∀ (p : {p : X // p ≠ p₀ ∧ IsClosed ({p} : Set X)}) (C D : Set X), C ∪ D = {p.val}ᶜ →
      SeparatedPair C D → IsOpen C := by
    intro p C D hCD hs
    have : C = {p.val}ᶜ ∩ (closure D)ᶜ := by
      ext x
      refine ⟨fun hx ↦ ⟨hCD ▸ Or.inl hx, disjoint_left.mp hs.1 hx⟩, fun hx ↦ ?_⟩
      have h : x ∈ C ∪ D := hCD ▸ hx.1
      exact h.resolve_right fun h ↦ hx.2 (subset_closure h)
    rw [this]
    exact p.property.2.isOpen_compl.inter isClosed_closure.isOpen_compl
  exact ⟨⟨A, B, h0, hB, hAB, hd, fun p ↦ hop p _ _ (hAB p) (hs p),
    fun p ↦ hop p _ _ ((union_comm _ _).trans (hAB p)) ⟨(hs p).2, (hs p).1⟩,
    fun p ↦ isPreconnected_insert_of_separatedPair ((union_comm _ _).trans (hAB p))
      ⟨(hs p).2, (hs p).1⟩, fun p ↦ isPreconnected_insert_of_separatedPair (hAB p) (hs p)⟩⟩

namespace Cuts

variable {p₀ : X} (c : Cuts p₀)

/-- The closed points other than the base point. -/
abbrev Pt (_ : Cuts p₀) : Type := {p : X // p ≠ p₀ ∧ IsClosed ({p} : Set X)}

variable {c} {p q r : c.Pt}

theorem not_mem_B (p : c.Pt) : p.val ∉ c.B p := fun h ↦
  ((c.union p).subset (Or.inr h)) rfl

theorem not_mem_A (p : c.Pt) : p.val ∉ c.A p := fun h ↦
  ((c.union p).subset (Or.inl h)) rfl

theorem mem_or {x : X} (h : x ≠ p.val) : x ∈ c.A p ∨ x ∈ c.B p :=
  (c.union p).superset h

/-- A preconnected set that misses a point is on one side of it. -/
theorem side {C : Set X} (hC : IsPreconnected C) (hp : p.val ∉ C) : C ⊆ c.A p ∨ C ⊆ c.B p := by
  have hcov : C ⊆ c.A p ∪ c.B p := by
    rw [c.union p]
    exact fun x hx h ↦ hp ((mem_singleton_iff.mp h) ▸ hx)
  exact isPreconnected_iff_subset_of_disjoint.mp hC _ _ (c.isOpen_A p) (c.isOpen_B p) hcov
    (by rw [(c.disjoint p).inter_eq, inter_empty])

theorem A_subset (h : q.val ∈ c.B p) : insert p.val (c.A p) ⊆ c.A q := by
  have hq : q.val ∉ insert p.val (c.A p) := by
    rintro (hq | hq)
    · exact not_mem_B p (hq ▸ h)
    · exact disjoint_left.mp (c.disjoint p) hq h
  exact (side (c.conn_A p) hq).resolve_right fun h' ↦
    disjoint_left.mp (c.disjoint q) (c.base q) (h' (Or.inr (c.base p)))

theorem B_subset (h : q.val ∈ c.B p) : insert q.val (c.B q) ⊆ c.B p := by
  rintro x (rfl | hx)
  · exact h
  · by_contra hxp
    by_cases hxp' : x = p.val
    · exact disjoint_left.mp (c.disjoint q) (A_subset h (Or.inl hxp')) hx
    · exact disjoint_left.mp (c.disjoint q)
        (A_subset h (Or.inr ((mem_or hxp').resolve_right hxp))) hx

theorem asymm (h : q.val ∈ c.B p) : p.val ∉ c.B q := fun h' ↦
  disjoint_left.mp (c.disjoint q) (A_subset h (Or.inl rfl)) h'

/-- Points with a common successor are comparable. -/
theorem comparable (hne : p ≠ q) {x : X} (hp : x ∈ insert p.val (c.B p))
    (hq : x ∈ insert q.val (c.B q)) : q.val ∈ c.B p ∨ p.val ∈ c.B q := by
  by_contra! h
  have hqp : q.val ∉ insert p.val (c.B p) := by
    rintro (h' | h')
    exacts [hne (Subtype.ext h'.symm), h.1 h']
  have hpq : p.val ≠ q.val := fun h' ↦ hne (Subtype.ext h')
  have hsub : insert p.val (c.B p) ⊆ c.A q := (side (c.conn_B p) hqp).resolve_right fun h' ↦
    h.2 (h' (Or.inl rfl))
  rcases hq with rfl | hq
  · exact not_mem_A q (hsub hp)
  · exact disjoint_left.mp (c.disjoint q) (hsub hp) hq

/-- The open set of the points beyond `p` and on the near side of `q`. -/
def gap (c : Cuts p₀) (p q : c.Pt) : Set X := c.B p ∩ c.A q

theorem isOpen_gap (p q : c.Pt) : IsOpen (c.gap p q) := (c.isOpen_B p).inter (c.isOpen_A q)

theorem gap_nonempty [PreconnectedSpace X] (h : q.val ∈ c.B p) : (c.gap p q).Nonempty := by
  refine nonempty_inter (c.isOpen_B p) (c.isOpen_A q) (eq_univ_of_forall fun x ↦ ?_)
    (c.nonempty p) ⟨p₀, c.base q⟩
  by_cases hx : x = q.val
  · exact Or.inl (hx ▸ h)
  · rcases mem_or hx with hx | hx
    exacts [Or.inr hx, Or.inl (B_subset h (Or.inr hx))]

end Cuts

/-- The countable chain condition, in the form of the catalogue. -/
def Ccc (X : Type) [TopologicalSpace X] : Prop :=
  ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable

/-- An index set is countable if its members have pairwise disjoint nonempty open sets. -/
theorem Ccc.countable (h : Ccc X) {ι : Type} {S : Set ι} {O : ι → Set X}
    (hO : ∀ i ∈ S, IsOpen (O i) ∧ (O i).Nonempty)
    (hd : ∀ i ∈ S, ∀ j ∈ S, i ≠ j → Disjoint (O i) (O j)) : S.Countable := by
  have hi : InjOn O S := by
    intro i hiS j hj hij
    by_contra hne
    have := hd i hiS j hj hne
    rw [hij, disjoint_self] at this
    exact (hO j hj).2.ne_empty this
  refine countable_of_injective_of_countable_image hi (h _ ?_ ?_)
  · rintro _ ⟨i, hiS, rfl⟩
    exact hO i hiS
  · rintro _ ⟨i, hiS, rfl⟩ _ ⟨j, hj, rfl⟩ hne
    exact hd i hiS j hj fun h ↦ hne (by rw [h])

/-- There is no decreasing sequence of length `ω₁`. -/
theorem Cuts.countable_of_decreasing [PreconnectedSpace X] (hX : Ccc X) {p₀ : X} (c : Cuts p₀)
    {I : Type} [LinearOrder I] [WellFoundedLT I] (hI : ∀ a : I, (Iic a).Countable) {S : Set I}
    {w : I → c.Pt} (hw : ∀ a ∈ S, ∀ b ∈ S, b < a → (w b).val ∈ c.B (w a)) : S.Countable := by
  by_contra hS
  have hn : ∀ a, ∃ b, b ∈ S ∧ a < b ∧ ∀ d ∈ S, a < d → b ≤ d := by
    intro a
    have hne : (S ∩ Ioi a).Nonempty := by
      by_contra h
      refine hS ((hI a).mono fun b hb ↦ ?_)
      by_contra hab
      exact h ⟨b, hb, not_le.mp hab⟩
    obtain ⟨b, hb, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := I)) _ hne
    exact ⟨b, hb.1, hb.2, fun d hd had ↦ not_lt.mp (hmin d ⟨hd, had⟩)⟩
  choose s hsS hs hsle using hn
  have hlt : ∀ a ∈ S, ∀ b ∈ S, a < b →
      Disjoint (c.gap (w (s a)) (w a)) (c.gap (w (s b)) (w b)) := by
    intro a _ b hb hab
    have hsub : c.B (w (s a)) ⊆ c.B (w b) := by
      rcases (hsle a b hb hab).eq_or_lt with h | h
      · rw [h]
      · exact (subset_insert _ _).trans (B_subset (hw b hb _ (hsS a) h))
    exact disjoint_left.mpr fun x hx hx' ↦ disjoint_left.mp (c.disjoint (w b)) hx'.2 (hsub hx.1)
  refine hS (hX.countable (O := fun a ↦ c.gap (w (s a)) (w a))
    (fun a ha ↦ ⟨isOpen_gap _ _, gap_nonempty (hw _ (hsS a) a ha (hs a))⟩) fun a ha b hb hab ↦ ?_)
  rcases hab.lt_or_gt with h | h
  exacts [hlt a ha b hb h, (hlt b hb a ha h).symm]

end TopologyByExample.OpenProblems.Resolved.CutPointDispersion
