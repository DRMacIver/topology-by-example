/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCantorHomeomorph
public import TopologyByExample.Theorems.CompleteBiconnectedCantorFusionTools
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Prescribing convergent sequences in relative Cantor homeomorphisms

A closure point outside a set admits an injective convergent sequence from
that set. Two such sequences, including their limits, give a compact partial
matching to which the relative homeomorphism construction applies.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Filter Metric
open TopologyByExample.ClopenPatterns
open scoped OnePoint

namespace TopologyByExample.Conj5CantorHomeomorph

/-- A closure point outside a set is the limit of an injective sequence in that set. -/
theorem exists_injective_sequence_tendsto {X : Type*} [MetricSpace X]
    {A : Set X} {x : X} (hx : x ∈ closure A) (hxA : x ∉ A) :
    ∃ a : ℕ → X, Function.Injective a ∧ (∀ n, a n ∈ A) ∧ Tendsto a atTop (𝓝 x) := by
  have step (n : ℕ) (old : ∀ m, m < n → X) :
      ∃ y ∈ A, dist x y < 1 / (n + 1 : ℝ) ∧ ∀ m (hm : m < n), y ≠ old m hm := by
    let F := (range (fun m : Fin n ↦ old m.val m.isLt)) ∩ ({x} : Set X)ᶜ
    have hF : F.Finite := (finite_range _).subset inter_subset_left
    have hxF : x ∉ F := fun h ↦ h.2 rfl
    have hε : 0 < 1 / (n + 1 : ℝ) := by positivity
    obtain ⟨y, hyU, hyA⟩ := mem_closure_iff.mp hx
      (ball x (1 / (n + 1 : ℝ)) ∩ Fᶜ) (isOpen_ball.inter hF.isClosed.isOpen_compl)
      ⟨mem_ball_self hε, hxF⟩
    refine ⟨y, hyA, by simpa [dist_comm] using hyU.1, ?_⟩
    intro m hm he
    apply hyU.2
    refine ⟨⟨⟨m, hm⟩, he.symm⟩, ?_⟩
    intro hyx
    exact hxA (mem_singleton_iff.mp hyx ▸ hyA)
  let a : ℕ → X := Nat.lt_wfRel.wf.fix fun n old ↦ (step n old).choose
  have ha (n : ℕ) : a n ∈ A ∧ dist x (a n) < 1 / (n + 1 : ℝ) ∧
      ∀ m < n, a n ≠ a m := by
    have he : a n = (step n (fun m _ ↦ a m)).choose := WellFounded.fix_eq _ _ n
    rw [he]
    exact (step n (fun m _ ↦ a m)).choose_spec
  refine ⟨a, ?_, fun n ↦ (ha n).1, ?_⟩
  · intro m n he
    rcases lt_trichotomy m n with hlt | heq | hlt
    · exact ((ha n).2.2 m hlt he.symm).elim
    · exact heq
    · exact ((ha m).2.2 n hlt he).elim
  · apply Metric.tendsto_atTop.mpr
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨N, fun n hn ↦ ?_⟩
    rw [dist_comm]
    apply lt_trans (ha n).2.1
    apply lt_of_le_of_lt _ hN
    apply one_div_le_one_div_of_le (by positivity)
    exact_mod_cast Nat.add_le_add_right hn 1

/-- An injective convergent sequence avoiding its limit embeds its one-point compactification. -/
theorem injective_sequenceMap {X : Type*} [TopologicalSpace X]
    {a : ℕ → X} {x : X} (ha : Tendsto a atTop (𝓝 x))
    (hi : Function.Injective a) (hne : ∀ n, a n ≠ x) :
    Function.Injective (OnePoint.continuousMapMkNat a x ha) := by
  intro p q
  refine OnePoint.rec ?_ (fun m ↦ ?_) p <;> clear p
  · refine OnePoint.rec ?_ (fun n ↦ ?_) q
    · exact fun _ ↦ rfl
    · intro h
      exact (hne n h.symm).elim
  · refine OnePoint.rec ?_ (fun n ↦ ?_) q
    · intro h
      exact (hne m h).elim
    · intro h
      exact congrArg (fun n : ℕ ↦ (n : OnePoint ℕ)) (hi h)

/-- A relative Cantor homeomorphism can map two injective convergent sequences term by term. -/
theorem exists_homeomorph_sequences {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    [CompactSpace X] [CompactSpace Y] [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y]
    [PerfectSpace X] [PerfectSpace Y] [Nonempty X] [Nonempty Y]
    {D : Set X} {E : Set Y} (hD : Dense D) (hDc : D.Countable)
    (hE : Dense E) (hEc : E.Countable)
    {a : ℕ → X} {b : ℕ → Y} {x : X} {y : Y}
    (ha : Tendsto a atTop (𝓝 x)) (hb : Tendsto b atTop (𝓝 y))
    (hai : Function.Injective a) (hbi : Function.Injective b)
    (hax : ∀ n, a n ≠ x) (hby : ∀ n, b n ≠ y)
    (hxy : x ∈ D ↔ y ∈ E) (hab : ∀ n, a n ∈ D ↔ b n ∈ E) :
    ∃ e : X ≃ₜ Y, e x = y ∧ (∀ n, e (a n) = b n) ∧ e '' D = E := by
  let f := OnePoint.continuousMapMkNat a x ha
  let g := OnePoint.continuousMapMkNat b y hb
  let k (z : OnePoint ℕ) := (f z, g z)
  let K := range k
  have hKc : IsCompact K := isCompact_range (f.continuous.prodMk g.continuous)
  have hf : Function.Injective f := injective_sequenceMap ha hai hax
  have hg : Function.Injective g := injective_sequenceMap hb hbi hby
  let : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  have hKcount : K.Countable := countable_range k
  let initial : MatchingState D E := {
    graph := K
    compact_graph := hKc
    fst_inj := by
      rintro p ⟨m, rfl⟩ q ⟨n, rfl⟩ hmn
      exact congrArg k (hf hmn)
    snd_inj := by
      rintro p ⟨m, rfl⟩ q ⟨n, rfl⟩ hmn
      exact congrArg k (hg hmn)
    fst_thin := Conj5Cantor.isNowhereDense_of_isCompact_countable
      (hKc.image continuous_fst) (hKcount.image _)
    snd_thin := Conj5Cantor.isNowhereDense_of_isCompact_countable
      (hKc.image continuous_snd) (hKcount.image _)
    dense_agree := by
      rintro p ⟨z, rfl⟩
      exact OnePoint.rec hxy hab z
    pairs := ∅
    finite_pairs := finite_empty
    corresponds := corresponds_empty
    respects := fun _ h ↦ h.elim }
  obtain ⟨e, he, hDE⟩ := exists_homeomorph_of_matchingState hD hDc hE hEc initial
  exact ⟨e, he (k ∞) (mem_range_self _),
    fun n ↦ he (k (n : OnePoint ℕ)) (mem_range_self _), hDE⟩

end TopologyByExample.Conj5CantorHomeomorph
