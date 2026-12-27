/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Consolidated.Dimension
public import Mathlib.Topology.UnitInterval
import Mathlib.Tactic

/-!
# Label sets with prescribed information at a frontier

One colour uses a countable dense set and disjoint dense sets of exceptional labels.
The second colour diagonalises against countable families of projections of closed sets.
In each colour the exceptional label determines a tag. The diagonal argument is adapted
from the alphabet construction of Lucas Wiman in the dimension gap modules.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Tagged

/-- All labels lie in a compact metrizable space. -/
abbrev C := ℕ → ℕ → Bool

/-- A tag records the height and the relevant parts of both sequences of labels. -/
abbrev Tag := unitInterval × (ℕ → C) × (ℕ → C)

/-- Ordinary labels and disjoint classes of exceptional labels. -/
structure Alphabet where
  /-- The code to be read at a frontier. -/
  read : C → Option Tag

/-- The second colour also needs to avoid obstacles with these parameters. -/
abbrev Tail := (ℕ → ℕ) × (ℕ → C)

private theorem card_bits : #(ℕ → Bool) = 𝔠 := by
  rw [← power_def, mk_bool, mk_nat, two_power_aleph0]

private theorem card_c : #C = 𝔠 := by
  unfold C
  rw [← power_def, card_bits, mk_nat, continuum_power_aleph0]

private theorem card_tag : #Tag = 𝔠 := by
  have h : #(ℕ → C) = 𝔠 := by rw [← power_def, card_c, mk_nat, continuum_power_aleph0]
  simp only [Tag, mk_prod, lift_id, mk_unitInterval, h, continuum_mul_self]

private theorem dense_eventual (p : ℕ → Bool) :
    Dense {a : C | ∀ᶠ n in atTop, a n = p} := by
  intro a
  let f (k : ℕ) (n : ℕ) := if k ≤ n then p else a n
  have ht : Tendsto f atTop (𝓝 a) := by
    refine tendsto_pi_nhds.2 fun n ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop n] with k hk
    exact (ite_eq_right hk.not_ge).symm
  refine mem_closure_of_tendsto ht (Eventually.of_forall fun k ↦ ?_)
  exact (eventually_ge_atTop k).mono fun n hn ↦ ite_eq_left hn

/-- The first colour has countably many ordinary labels available densely, and
a dense set of exceptional labels for each possible tag. -/
theorem first : ∃ (A : Alphabet) (d : ℕ → C), DenseRange d ∧
    (∀ n, A.read (d n) = none) ∧ ∀ t, Dense {c | A.read c = some t} := by
  classical
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (card_tag.trans card_bits.symm).le
  let p (t : Tag) : ℕ → Bool := Nat.rec true (fun i _ ↦ e t i)
  have hp : Function.Injective p := by
    intro t u h
    exact e.injective (funext fun n ↦ congrFun h (n + 1))
  let A : Alphabet := ⟨fun c ↦ if h : ∃ t, ∀ᶠ n in atTop, c n = p t then
    some h.choose else none⟩
  let D := {c : C | ∀ᶠ n in atTop, c n = (fun _ ↦ false)}
  have hd : Dense D := dense_eventual _
  have := hd.nonempty.to_subtype
  obtain ⟨d, hd'⟩ := exists_dense_seq D
  refine ⟨A, fun n ↦ (d n).val, hd.denseRange_subtypeVal.comp hd' continuous_subtypeVal, ?_, ?_⟩
  · intro n
    apply dite_eq_right
    rintro ⟨t, ht⟩
    obtain ⟨i, hi, hi'⟩ := ((d n).property.and ht).exists
    exact Bool.false_ne_true (congrFun (hi.symm.trans hi') 0)
  · intro t
    refine (dense_eventual (p t)).mono fun c hc ↦ ?_
    have h : ∃ u, ∀ᶠ n in atTop, c n = p u := ⟨t, hc⟩
    change A.read c = some t
    simp only [A, dite_eq_left h, Option.some.injEq]
    obtain ⟨i, hi, hi'⟩ := (h.choose_spec.and hc).exists
    exact hp (hi.symm.trans hi')

/-- For any countable family of closed obstacles, if each projection misses the
labels for its assigned tag, their union misses an ordinary label. -/
def Avoids (B : Alphabet) : Prop :=
  ∀ {I : Type} [Countable I] [Nonempty I] (p : I → Tag) (R : I → Set (C × Tail)),
    (∀ i, IsClosed (R i)) → (∀ i c k, (c, k) ∈ R i → B.read c ≠ some (p i)) →
    ∃ c, B.read c = none ∧ ∀ i k, (c, k) ∉ R i

/-- An alphabet satisfying the diagonal avoidance property. -/
theorem second : ∃ B : Alphabet, Avoids B := by
  classical
  let F := {s : Set (C × Tail) // IsClosed s}
  let Code := ℕ → Tag × F
  have hc : #Code ≤ #C := by
    rw [card_c, show Code = (ℕ → Tag × F) from rfl, ← power_def, mk_nat]
    refine (power_le_power_right ?_).trans_eq continuum_power_aleph0
    rw [mk_prod, lift_id, lift_id, card_tag]
    exact (mul_le_mul' le_rfl Dimension.Wage.mk_isClosed_le).trans_eq continuum_mul_self
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hc
  let Hit (c : C) (q : Code × ℕ) := e q.1 = c ∧ ∃ k, (c, k) ∈ (q.1 q.2).2.val
  let B : Alphabet := ⟨fun c ↦ if h : ∃ q, Hit c q then
    some (h.choose.1 h.choose.2).1 else none⟩
  refine ⟨B, ?_⟩
  intro I _ _ p R hR hmiss
  obtain ⟨f, hf⟩ := exists_surjective_nat I
  let u : Code := fun n ↦ (p (f n), ⟨R (f n), hR (f n)⟩)
  have hn : ¬ ∃ q, Hit (e u) q := by
    intro h
    have hu := e.injective h.choose_spec.1
    obtain ⟨k, hk⟩ := h.choose_spec.2
    rw [hu] at hk
    apply hmiss (f h.choose.2) (e u) k hk
    simp only [B, dite_eq_left h, hu]
    rfl
  refine ⟨e u, dite_eq_right hn, fun i k hk ↦ ?_⟩
  obtain ⟨n, rfl⟩ := hf i
  exact hn ⟨(u, n), rfl, k, hk⟩

end TopologyByExample.OpenProblems.Resolved.Tagged
