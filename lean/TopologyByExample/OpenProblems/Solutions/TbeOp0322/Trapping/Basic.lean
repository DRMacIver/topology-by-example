/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Escape
public import Mathlib.Topology.Algebra.Group.Compact
public import Mathlib.Topology.Algebra.Group.Quotient

/-!
# Finite trapping for unions of small subgroups

The word estimate in the first step of subgroup trapping follows from the
weighted estimate by charging a constant small cost on the union of the
subgroups. This follows Tao, *Hilbert's Fifth Problem and Related Topics*,
§1.5, especially Proposition 1.5.14.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Function Filter
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

namespace Trapping

variable {G : Type} [Group G]

/-- Union of all subgroups contained in a given set. -/
def pieces (V : Set G) : Set G := {x | ∃ K : Subgroup G, (K : Set G) ⊆ V ∧ x ∈ K}

/-- The trivial subgroup contributes the identity. -/
theorem one_mem_pieces {V : Set G} (h : (1 : G) ∈ V) : 1 ∈ pieces V := by
  refine ⟨⊥, ?_, (⊥ : Subgroup G).one_mem⟩
  simpa using h

/-- Inversion preserves the union of the subgroups inside the chosen set. -/
theorem inv_mem_pieces {V : Set G} {x : G} : x⁻¹ ∈ pieces V ↔ x ∈ pieces V := by
  constructor
  · rintro ⟨K, hk, hx⟩
    exact ⟨K, hk, K.inv_mem_iff.mp hx⟩
  · rintro ⟨K, hk, hx⟩
    exact ⟨K, hk, K.inv_mem hx⟩

/-- The inverse word has the same length. -/
theorem inv_mem_words {V : Set G} {n : ℕ} {x : G} (hx : x ∈ pieces V ^ n) :
    x⁻¹ ∈ pieces V ^ n := by
  induction n generalizing x with
  | zero => simpa using hx
  | succ n ih =>
    rw [pow_succ] at hx
    obtain ⟨a, ha, b, hb, rfl⟩ := mem_mul.mp hx
    rw [mul_inv_rev, pow_succ']
    exact mul_mem_mul (inv_mem_pieces.mpr hb) (ih ha)

/-- Words of arbitrary finite length in the small subgroups. -/
def words (V : Set G) : Subgroup G where
  carrier := {x | ∃ n : ℕ, x ∈ pieces V ^ n}
  one_mem' := ⟨0, by simp⟩
  mul_mem' := by
    rintro x y ⟨m, hx⟩ ⟨n, hy⟩
    exact ⟨m + n, by rw [pow_add]; exact mul_mem_mul hx hy⟩
  inv_mem' := by
    rintro x ⟨n, hx⟩
    exact ⟨n, inv_mem_words hx⟩

/-- Each element of a small subgroup gives a word of length one. -/
theorem pieces_subset_words (V : Set G) : pieces V ⊆ (words V : Set G) :=
  fun _ hx => ⟨1, by simpa using hx⟩

private theorem prod_mem_power {S : Set G} {l : List G} (hl : ∀ x ∈ l, x ∈ S) :
    l.prod ∈ S ^ l.length := by
  induction l with
  | nil => simp
  | cons x l ih =>
    rw [List.length_cons, List.prod_cons, pow_succ']
    exact mul_mem_mul (hl x (by simp)) (ih (fun y hy => hl y (List.mem_cons_of_mem _ hy)))

private theorem list_of_power {S : Set G} {n : ℕ} {x : G} (hx : x ∈ S ^ n) :
    ∃ l : List G, l.length = n ∧ (∀ y ∈ l, y ∈ S) ∧ l.prod = x := by
  induction n generalizing x with
  | zero =>
    simp only [pow_zero, Set.mem_one] at hx
    exact ⟨[], rfl, by simp, hx.symm⟩
  | succ n ih =>
    rw [pow_succ'] at hx
    obtain ⟨a, ha, b, hb, rfl⟩ := mem_mul.mp hx
    obtain ⟨l, hl, hm, rfl⟩ := ih hb
    exact ⟨a :: l, by simp [hl], by simpa using And.intro ha hm, rfl⟩

omit [Group G] in
private theorem cost_sum {S : Set G} {l : List G} (hl : ∀ y ∈ l, y ∈ S)
    {c : G → ℝ} {a : ℝ} (hc : ∀ y ∈ S, c y = a) :
    (l.map c).sum = l.length * a := by
  rw [List.map_congr_left (g := fun _ => a) (fun y hy => hc y (hl y hy)),
    List.map_const', List.sum_replicate, nsmul_eq_mul]

variable [TopologicalSpace G]

/-- An initial bound up to length n−1 gives a bound up to any fixed multiple
of n, after reducing the neighbourhood used to choose the subgroups. -/
theorem finite_trapping (hw : Weighted G) {U : Set G} (hc : IsCompact U)
    (hu : U ∈ 𝓝 (1 : G)) (hs : U⁻¹ = U) {m : ℕ} (hm : 0 < m) :
    ∃ W ∈ 𝓝 (1 : G), ∀ V ⊆ W, ∀ n : ℕ, 0 < n →
      (∀ j < n, pieces V ^ j ⊆ U) → pieces V ^ (m * n) ⊆ U ^ 5 := by
  classical
  obtain ⟨k, W, hk, hW, h⟩ := hw U hc hu hs m hm
  refine ⟨W, hW, ?_⟩
  intro V hv n hn hsmall
  let c (x : G) : ℝ := if x ∈ pieces V then (n : ℝ)⁻¹ else k + 1
  have hp (x : G) : 0 < c x := by unfold c; split <;> positivity
  have he (x : G) (hx : x ∈ pieces V) : c x = (n : ℝ)⁻¹ := by simp [c, hx]
  have hsym (x : G) : c x⁻¹ = c x := by simp only [c, inv_mem_pieces]
  have hshort (l : List G) (hl : (l.map c).sum < 1) : l.prod ∈ U := by
    have hmem (x : G) (hx : x ∈ l) : x ∈ pieces V := by
      by_contra h'
      have hn' : ∀ y ∈ l.map c, 0 ≤ y := by
        intro y hy
        obtain ⟨z, _, rfl⟩ := List.mem_map.mp hy
        exact (hp z).le
      have ht := lt_of_le_of_lt (List.single_le_sum hn' _ (List.mem_map_of_mem hx)) hl
      rw [show c x = k + 1 by simp [c, h']] at ht
      linarith
    rw [cost_sum hmem he, ← div_eq_mul_inv, div_lt_one (by positivity)] at hl
    exact hsmall l.length (by exact_mod_cast hl) (prod_mem_power hmem)
  have hpow (x : G) (j : ℕ) (hj : j * c x ≤ k) : x ^ j ∈ W := by
    by_cases h' : x ∈ pieces V
    · obtain ⟨K, hK, hx⟩ := h'
      exact hv (hK (K.pow_mem hx j))
    · by_cases hj' : j = 0
      · rw [hj', pow_zero]
        exact mem_of_mem_nhds hW
      have h₁ : (1 : ℝ) ≤ j := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr hj'
      rw [show c x = k + 1 by simp [c, h']] at hj
      nlinarith
  intro x hx
  obtain ⟨l, hl, hl', rfl⟩ := list_of_power hx
  apply h c hp hsym hshort hpow
  rw [cost_sum hl' he, hl, Nat.cast_mul, mul_assoc, mul_inv_cancel₀ (by positivity), mul_one]

omit [TopologicalSpace G] in
/-- The first length of a word leaving U, with zero as the default. -/
noncomputable def firstExit (U V : Set G) : ℕ :=
  sInf {n : ℕ | ¬ pieces V ^ n ⊆ U}

omit [TopologicalSpace G] in
/-- If some word leaves the set, a word of the first exit length does so. -/
theorem exit_spec {U V : Set G} (h : ¬ (words V : Set G) ⊆ U) :
    ¬ pieces V ^ firstExit U V ⊆ U := by
  obtain ⟨x, ⟨n, hx⟩, hx'⟩ := not_subset.mp h
  exact Nat.sInf_mem (s := {n : ℕ | ¬ pieces V ^ n ⊆ U})
    ⟨n, fun h' => hx' (h' hx)⟩

omit [TopologicalSpace G] in
/-- An escaping word has positive length when the identity lies inside. -/
theorem exit_pos {U V : Set G} (hu : 1 ∈ U) (h : ¬ (words V : Set G) ⊆ U) :
    0 < firstExit U V := by
  apply Nat.pos_of_ne_zero
  intro he
  have h' := exit_spec h
  rw [he, pow_zero] at h'
  exact h' (by simpa using hu)

omit [TopologicalSpace G] in
/-- Enlarging the target cannot shorten the first exit time when exit is possible. -/
theorem exit_mono {L U V : Set G} (hle : L ⊆ U) (h : ¬ (words V : Set G) ⊆ U) :
    firstExit L V ≤ firstExit U V :=
  Nat.sInf_le (s := {n : ℕ | ¬ pieces V ^ n ⊆ L}) (fun h' => exit_spec h (h'.trans hle))

omit [TopologicalSpace G] in
/-- Every shorter word stays inside. -/
theorem before_exit (U V : Set G) (j : ℕ) (hj : j < firstExit U V) : pieces V ^ j ⊆ U :=
  not_not.mp (Nat.notMem_of_lt_sInf (s := {n : ℕ | ¬ pieces V ^ n ⊆ U}) hj)

/-- An ultrafilter of identity neighbourhoods tending to the identity filter. -/
theorem exists_shrinking_ultrafilter (G : Type) [Group G] [TopologicalSpace G] :
    ∃ f : Ultrafilter (Set G), (∀ᶠ V in f, V ∈ 𝓝 (1 : G)) ∧
      ∀ U ∈ 𝓝 (1 : G), ∀ᶠ V in f, V ⊆ U := by
  let l := (𝓝 (1 : G)).smallSets ⊓ 𝓟 {V | V ∈ 𝓝 (1 : G)}
  have : l.NeBot := frequently_iff_neBot.mp
    (frequently_smallSets.mpr (fun U hu => ⟨U, Subset.rfl, hu⟩))
  refine ⟨Ultrafilter.of l, ?_, ?_⟩
  · exact Eventually.filter_mono (Ultrafilter.of_le l)
      (eventually_inf_principal.mpr (Eventually.of_forall fun _ h => h))
  · intro U hu
    exact Eventually.filter_mono ((Ultrafilter.of_le l).trans inf_le_left)
      (eventually_smallSets.mpr ⟨U, hu, fun _ h => h⟩)

end Trapping

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
