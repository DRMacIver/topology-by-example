/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01

/-!
# Infinitely many ends of digital rays

Take countably many digital rays with a common open first point. On such a ray open points
alternate with closed places. Replace each closed place by a copy of the real line in which the
open sets are the lower sets, so that every nonempty closed subset of a place is uncountable. Add an
end point to each ray, with the tails of the ray as neighbourhoods.

Every continuous real function is constant on the rays, hence on the space. The end points form an
infinite set without accumulation points. A countable closed set consists of end points only, and
the closures of short tails separate it from every closed set disjoint from it.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.RayEnds

/-- The points of the space. -/
inductive Pt : Type
  /-- The common first point of the rays. -/
  | start : Pt
  /-- The open points of the rays. -/
  | mid (i n : ℕ) : Pt
  /-- The points of the closed places. -/
  | place (i n : ℕ) (r : ℝ) : Pt
  /-- The end points. -/
  | fin (i : ℕ) : Pt

open Pt

/-- The open point before a closed place. -/
def prev (i : ℕ) : ℕ → Pt
  | 0 => start
  | n + 1 => mid i n

/-- Open sets are lower sets at each place, contain the two neighbours of each of their places, and
contain a tail of the ray of each of their end points. -/
instance : TopologicalSpace Pt where
  IsOpen U := (∀ i n r, place i n r ∈ U → (∀ s ≤ r, place i n s ∈ U) ∧ mid i n ∈ U ∧ prev i n ∈ U) ∧
    ∀ i, fin i ∈ U → ∃ k, ∀ n, k ≤ n → mid i n ∈ U ∧ ∀ r, place i n r ∈ U
  isOpen_univ := by simp
  isOpen_inter U V hU hV := by
    refine ⟨fun i n r h ↦ ?_, fun i h ↦ ?_⟩
    · have h1 := hU.1 i n r h.1
      have h2 := hV.1 i n r h.2
      exact ⟨fun s hs ↦ ⟨h1.1 s hs, h2.1 s hs⟩, ⟨h1.2.1, h2.2.1⟩, h1.2.2, h2.2.2⟩
    · obtain ⟨k, hk⟩ := hU.2 i h.1
      obtain ⟨l, hl⟩ := hV.2 i h.2
      refine ⟨max k l, fun n hn ↦ ?_⟩
      have h1 := hk n ((le_max_left _ _).trans hn)
      have h2 := hl n ((le_max_right _ _).trans hn)
      exact ⟨⟨h1.1, h2.1⟩, fun r ↦ ⟨h1.2 r, h2.2 r⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun i n r ⟨U, hU, h⟩ ↦ ?_, fun i ⟨U, hU, h⟩ ↦ ?_⟩
    · have h1 := (hS U hU).1 i n r h
      exact ⟨fun s hs ↦ ⟨U, hU, h1.1 s hs⟩, ⟨U, hU, h1.2.1⟩, U, hU, h1.2.2⟩
    · obtain ⟨k, hk⟩ := (hS U hU).2 i h
      exact ⟨k, fun n hn ↦ ⟨⟨U, hU, (hk n hn).1⟩, fun r ↦ ⟨U, hU, (hk n hn).2 r⟩⟩⟩

private theorem isOpen_def {U : Set Pt} : IsOpen U ↔
    (∀ i n r, place i n r ∈ U → (∀ s ≤ r, place i n s ∈ U) ∧ mid i n ∈ U ∧ prev i n ∈ U) ∧
    ∀ i, fin i ∈ U → ∃ k, ∀ n, k ≤ n → mid i n ∈ U ∧ ∀ r, place i n r ∈ U := Iff.rfl

private theorem isOpen_pred {p : Pt → Prop} : IsOpen {x | p x} ↔
    (∀ i n r, p (place i n r) → (∀ s ≤ r, p (place i n s)) ∧ p (mid i n) ∧ p (prev i n)) ∧
    ∀ i, p (fin i) → ∃ k, ∀ n, k ≤ n → p (mid i n) ∧ ∀ r, p (place i n r) := Iff.rfl

private theorem closed_up {C : Set Pt} (hC : IsClosed C) (i n : ℕ) {r s : ℝ} (hrs : r ≤ s)
    (h : place i n r ∈ C) : place i n s ∈ C := by
  by_contra h'
  exact ((isOpen_def.mp hC.isOpen_compl).1 i n s h').1 r hrs h

private theorem closed_mid {C : Set Pt} (hC : IsClosed C) (i n : ℕ) (r : ℝ)
    (h : mid i n ∈ C) : place i n r ∈ C := by
  by_contra h'
  exact ((isOpen_def.mp hC.isOpen_compl).1 i n r h').2.1 h

private theorem closed_prev {C : Set Pt} (hC : IsClosed C) (i n : ℕ) (r : ℝ)
    (h : prev i n ∈ C) : place i n r ∈ C := by
  by_contra h'
  exact ((isOpen_def.mp hC.isOpen_compl).1 i n r h').2.2 h

private theorem place_notMem {C : Set Pt} (hC : IsClosed C) (hc : C.Countable) (i n : ℕ) (r : ℝ) :
    place i n r ∉ C := by
  intro h
  have h1 : (place i n ⁻¹' C).Countable := hc.preimage fun a b h ↦ by simpa using h
  have h2 : Ici r ⊆ place i n ⁻¹' C := fun s hs ↦ closed_up hC i n hs h
  have h3 := (h1.mono h2).le_aleph0
  rw [Cardinal.mk_Ici_real] at h3
  exact h3.not_gt Cardinal.aleph0_lt_continuum

private theorem eq_fin {C : Set Pt} (hC : IsClosed C) (hc : C.Countable) {x : Pt} (hx : x ∈ C) :
    ∃ i, x = fin i := by
  cases x with
  | start => exact absurd (closed_prev hC 0 0 0 hx) (place_notMem hC hc _ _ _)
  | mid i n => exact absurd (closed_mid hC i n 0 hx) (place_notMem hC hc _ _ _)
  | place i n r => exact absurd hx (place_notMem hC hc _ _ _)
  | fin i => exact ⟨i, rfl⟩

private theorem pseudonormal : PseudonormalSpace Pt := by
  refine ⟨fun C T hc hC hT hd ↦ ?_⟩
  have h : ∀ i, ∃ k, fin i ∈ C → ∀ n, k ≤ n → mid i n ∉ T ∧ ∀ r, place i n r ∉ T := by
    intro i
    by_cases hi : fin i ∈ C
    · obtain ⟨k, hk⟩ := (isOpen_def.mp hT.isOpen_compl).2 i (hd.notMem_of_mem_left hi)
      exact ⟨k, fun _ ↦ hk⟩
    · exact ⟨0, fun h ↦ absurd h hi⟩
  choose k hk using h
  let U : Pt → Prop := fun x ↦ match x with
    | start => False
    | mid i n => fin i ∈ C ∧ k i + 1 ≤ n
    | place i n _ => fin i ∈ C ∧ k i + 2 ≤ n
    | fin i => fin i ∈ C
  let V : Pt → Prop := fun x ↦ match x with
    | start => True
    | mid i n => fin i ∈ C → n ≤ k i
    | place i n _ => fin i ∈ C → n ≤ k i
    | fin i => fin i ∉ C
  refine ⟨{x | U x}, {x | V x}, isOpen_pred.mpr ⟨?_, ?_⟩, isOpen_pred.mpr ⟨?_, ?_⟩, ?_, ?_, ?_⟩
  · rintro i n r ⟨hi, hn⟩
    refine ⟨fun s _ ↦ ⟨hi, hn⟩, ⟨hi, by omega⟩, ?_⟩
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    exact ⟨hi, by omega⟩
  · intro i hi
    exact ⟨k i + 2, fun n hn ↦ ⟨⟨hi, by omega⟩, fun r ↦ ⟨hi, hn⟩⟩⟩
  · intro i n r h
    refine ⟨fun s _ ↦ h, h, ?_⟩
    cases n with
    | zero => exact trivial
    | succ n => exact fun hi ↦ (Nat.le_succ n).trans (h hi)
  · intro i hi
    exact ⟨0, fun n _ ↦ ⟨fun h ↦ absurd h hi, fun r h ↦ absurd h hi⟩⟩
  · intro x hx
    obtain ⟨i, rfl⟩ := eq_fin hC hc hx
    exact hx
  · intro x hx
    change V x
    cases x with
    | start => exact trivial
    | mid i n => exact fun hi ↦ not_lt.mp fun hn ↦ (hk i hi n hn.le).1 hx
    | place i n r => exact fun hi ↦ not_lt.mp fun hn ↦ (hk i hi n hn.le).2 r hx
    | fin i => exact fun hi ↦ hd.notMem_of_mem_left hi hx
  · rw [disjoint_left]
    intro x (hU : U x) (hV : V x)
    cases x with
    | start => exact hU
    | mid i n => exact absurd (hV hU.1) (by have := hU.2; omega)
    | place i n r => exact absurd (hV hU.1) (by have := hU.2; omega)
    | fin i => exact hV hU

private theorem stronglyConnected : StronglyConnectedSpace Pt := by
  refine ⟨fun f ↦ ?_⟩
  have hC : IsClosed {x | f x = f start} := isClosed_eq f.continuous continuous_const
  have hD (y : Pt) : IsClosed {x | f x = f y} := isClosed_eq f.continuous continuous_const
  have h1 : ∀ i n r, f (place i n r) = f (mid i n) := fun i n r ↦
    closed_mid (hD (mid i n)) i n r rfl
  have h2 : ∀ i n r, f (place i n r) = f (prev i n) := fun i n r ↦
    closed_prev (hD (prev i n)) i n r rfl
  have h3 : ∀ i n, f (mid i n) = f start := by
    intro i n
    induction n with
    | zero => exact (h1 i 0 0).symm.trans (h2 i 0 0)
    | succ n ih => exact ((h1 i (n + 1) 0).symm.trans (h2 i (n + 1) 0)).trans ih
  have h4 : ∀ x, f x = f start := by
    intro x
    cases x with
    | start => rfl
    | mid i n => exact h3 i n
    | place i n r => exact (h1 i n r).trans (h3 i n)
    | fin i =>
      by_contra h
      obtain ⟨k, hk⟩ := (isOpen_def.mp hC.isOpen_compl).2 i h
      exact (hk k le_rfl).1 (h3 i k)
  exact fun x y ↦ (h4 x).trans (h4 y).symm

private theorem not_accPt (x : Pt) : ¬AccPt x (𝓟 (range fin)) := by
  rw [accPt_iff_nhds]
  push Not
  have hopen : IsOpen ((range fin)ᶜ ∪ {x}) := by
    refine isOpen_def.mpr ⟨fun i n r _ ↦ ⟨fun s _ ↦ Or.inl (by simp), Or.inl (by simp), Or.inl ?_⟩,
      fun i _ ↦ ⟨0, fun n _ ↦ ⟨Or.inl (by simp), fun r ↦ Or.inl (by simp)⟩⟩⟩
    cases n <;> simp [prev]
  refine ⟨_, hopen.mem_nhds (Or.inr rfl), ?_⟩
  rintro y ⟨hy | hy, hy'⟩
  · exact absurd hy' hy
  · exact hy

/-- TBE-OP-11281. -/
theorem op11281 : FrontierMined.RankedTriple0092 := by
  refine ⟨Pt, inferInstance, fun h ↦ ?_, pseudonormal, stronglyConnected⟩
  obtain ⟨x, hx⟩ := h (range fin) (infinite_range_of_injective fun a b h ↦ by simpa using h)
  exact not_accPt x hx

end TopologyByExample.OpenProblems.Resolved.RayEnds
