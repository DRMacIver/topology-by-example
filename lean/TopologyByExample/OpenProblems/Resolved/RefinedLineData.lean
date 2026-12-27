/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.MetricSpace.Perfect
import TopologyByExample.OpenProblems.Resolved.RigidSubset

/-!
# Colours and sequences on the real line

The points of the real line are coloured by natural numbers. A colour `k` can *see* itself, and
the even colours also see the two neighbouring colours. Every real number `x` gets a sequence of
points that are smaller in a fixed well-order of the real line, converge to `x`, and have colours
that are seen by the colour of `x`; or else it gets the constant sequence. The sequences are
chosen by a transfinite recursion of the length of the continuum, so that the following holds: if
countably many countable sets of points with colours seen by `k` have uncountably many common
limit points, then there is a common limit point of colour `k` whose sequence meets each of the
countable sets infinitely often.

This follows E. K. van Douwen's method for refinements of the topology of the real line.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RefinedLine

/-- The colours seen by a colour. -/
def Sees (k j : ℕ) : Prop := j = k ∨ (k % 2 = 0 ∧ (j + 1 = k ∨ j = k + 1))

/-- The choice of colours and sequences. -/
structure Data where
  /-- a well-order of the real line -/
  lt : ℝ → ℝ → Prop
  /-- the relation is well-founded -/
  wf : WellFounded lt
  /-- the colours -/
  c : ℝ → ℕ
  /-- the sequences -/
  s : ℝ → ℕ → ℝ
  /-- a sequence is constant, or it converges from below -/
  spec : ∀ x, (∀ n, s x n = x) ∨
    ((∀ n, lt (s x n) x) ∧ Tendsto (s x) atTop (𝓝 x) ∧ ∀ n, Sees (c x) (c (s x n)))
  /-- the sequences meet many countable sets -/
  hit : ∀ (k : ℕ) (S : ℕ → ℕ → ℝ), ¬(⋂ i, closure (range (S i))).Countable →
    ∃ z, c z = k ∧ z ∈ ⋂ i, closure (range (S i)) ∧
      ((∀ i j, Sees k (c (S i j))) → ∀ i, ∃ᶠ n in atTop, s z n ∈ range (S i))

private theorem small_iUnion {A : ℕ → Set ℝ} (h : ∀ n, #(A n) < 𝔠) : #(⋃ n, A n : Set ℝ) < 𝔠 := by
  refine (Cardinal.mk_iUnion_le_sum_mk).trans_lt
    ((Cardinal.sum_lt_prod _ (fun _ ↦ 𝔠) h).trans_le ?_)
  rw [Cardinal.prod_const, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat,
    Cardinal.continuum_power_aleph0]

private theorem continuum_le {C : Set ℝ} (hC : IsClosed C) (h : ¬C.Countable) : 𝔠 ≤ #C := by
  obtain ⟨f, hf, -, hi⟩ := hC.exists_nat_bool_injection_of_not_countable h
  have h1 : #(ℕ → Bool) ≤ #C := Cardinal.mk_le_of_injective
    (f := fun a ↦ (⟨f a, hf (mem_range_self a)⟩ : C)) fun a b hab ↦ hi (congrArg Subtype.val hab)
  refine le_trans (le_of_eq ?_) h1
  simp

theorem exists_data : Nonempty Data := by
  classical
  obtain ⟨lt, hlt, hord⟩ := Cardinal.exists_ord_eq ℝ
  let I : Type := {p : ℕ × (ℕ → ℕ → ℝ) // ¬(⋂ i, closure (range (p.2 i))).Countable}
  let B (p : I) : Set ℝ := (⋂ i, closure (range (p.val.2 i))) \
    ⋃ i, ⋃ j, {r | lt r (p.val.2 i j) ∨ r = p.val.2 i j}
  have hI : #I ≤ 𝔠 := by
    refine (Cardinal.mk_subtype_le _).trans (le_of_eq ?_)
    simp [Cardinal.mk_real, Cardinal.continuum_power_aleph0, Cardinal.aleph0_mul_continuum]
  have hB (p : I) : 𝔠 ≤ #(B p) := by
    have h1 := continuum_le (isClosed_iInter fun i ↦ isClosed_closure) p.property
    have h2 : #(⋃ i, ⋃ j, {r | lt r (p.val.2 i j) ∨ r = p.val.2 i j} : Set ℝ) < 𝔠 := by
      refine small_iUnion fun i ↦ small_iUnion fun j ↦ ?_
      have h3 : #{r // lt r (p.val.2 i j)} < 𝔠 :=
        (Cardinal.card_typein_lt _ hord).trans_eq Cardinal.mk_real
      have h4 : {r | lt r (p.val.2 i j) ∨ r = p.val.2 i j} =
          {r | lt r (p.val.2 i j)} ∪ {p.val.2 i j} := rfl
      rw [h4]
      refine (Cardinal.mk_union_le _ _).trans_lt
        (Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum h3 ?_)
      rw [Cardinal.mk_singleton]
      exact Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum
    by_contra hlt'
    exact absurd (h1.trans (Cardinal.le_mk_sdiff_add_mk _ _))
      (not_le.mpr (Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum (not_le.mp hlt') h2))
  obtain ⟨g, hg, hinj⟩ := RigidSubset.exists_unrelated_choice hI B hB (fun _ x _ y ↦ x = y)
    fun j z r ↦ (countable_singleton z).mono (by rintro w ⟨-, h | h⟩ <;> simp [h])
  have hinj' {p q : I} (h : g p = g q) : p = q := by
    by_contra hne
    exact hinj p q hne h
  have hlt1 (p : I) (i j : ℕ) : lt (p.val.2 i j) (g p) := by
    have h := (hg p).2
    simp only [mem_iUnion, mem_ofPred_eq, not_exists, not_or] at h
    rcases trichotomous_of lt (p.val.2 i j) (g p) with h' | h' | h'
    · exact h'
    · exact absurd h'.symm (h i j).2
    · exact absurd h' (h i j).1
  have hseq (p : I) : ∃ t : ℕ → ℝ, (∀ n, t n ∈ range (p.val.2 n.unpair.1)) ∧
      Tendsto t atTop (𝓝 (g p)) := by
    have h (n : ℕ) : ∃ y ∈ range (p.val.2 n.unpair.1), dist y (g p) < 1 / ((n : ℝ) + 1) := by
      obtain ⟨y, hy, hd⟩ := Metric.mem_closure_iff.mp (mem_iInter.mp (hg p).1 n.unpair.1)
        (1 / ((n : ℝ) + 1)) (by positivity)
      exact ⟨y, hy, by rwa [dist_comm]⟩
    choose t ht ht' using h
    refine ⟨t, ht, tendsto_iff_dist_tendsto_zero.mpr ?_⟩
    exact squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ (ht' n).le)
      tendsto_one_div_add_atTop_nhds_zero_nat
  choose t ht ht' using hseq
  let c (x : ℝ) : ℕ := if h : ∃ p, g p = x then h.choose.val.1 else 0
  have hc (p : I) : c (g p) = p.val.1 := by
    have h : ∃ q, g q = g p := ⟨p, rfl⟩
    have h' : c (g p) = h.choose.val.1 := dite_eq_left h
    rw [h', hinj' h.choose_spec]
  let P (x : ℝ) (p : I) : Prop := g p = x ∧ ∀ i j, Sees p.val.1 (c (p.val.2 i j))
  let s (x : ℝ) : ℕ → ℝ := if h : ∃ p, P x p then t h.choose else fun _ ↦ x
  have hs (p : I) (h : ∀ i j, Sees p.val.1 (c (p.val.2 i j))) : s (g p) = t p := by
    have h1 : ∃ q, P (g p) q := ⟨p, rfl, h⟩
    have h' : s (g p) = t h1.choose := dite_eq_left h1
    rw [h', hinj' h1.choose_spec.1]
  refine ⟨⟨lt, hlt.wf, c, s, fun x ↦ ?_, fun k S hS ↦ ?_⟩⟩
  · by_cases h : ∃ p, P x p
    · obtain ⟨p, rfl, hp⟩ := h
      refine Or.inr ?_
      rw [hs p hp]
      refine ⟨fun n ↦ ?_, ht' p, fun n ↦ ?_⟩
      · obtain ⟨j, hj⟩ := ht p n
        exact hj ▸ hlt1 p _ j
      · obtain ⟨j, hj⟩ := ht p n
        rw [hc]
        exact hj ▸ hp _ j
    · exact Or.inl fun n ↦ congrFun (dite_eq_right h) n
  · let p : I := ⟨(k, S), hS⟩
    refine ⟨g p, hc p, (hg p).1, fun h i ↦ ?_⟩
    rw [hs p h, frequently_atTop]
    refine fun a ↦ ⟨Nat.pair i a, Nat.right_le_pair i a, ?_⟩
    have := ht p (Nat.pair i a)
    rwa [Nat.unpair_pair] at this

end TopologyByExample.OpenProblems.Resolved.RefinedLine
