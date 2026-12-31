/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orthogonal.Principle
public import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Theorems.ThinSets.Upper
import Mathlib.Data.Nat.Find

/-!
# Weak separation and countably many separators

Suppose that countably many sets suffice to separate, modulo finite sets, each pair from two
families of subsets of `ℕ` of size at most `ℵ₁`. Weak separation first produces a sequence
of finite intersections which works frequently on the first side and eventually on the second.
If `ℵ₁ < 𝔟`, finite unions make both conclusions eventual, and one more bound gives a single
separator.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.WeakSeparation

open Set Filter Cardinal CardinalCharacteristics

variable {E F : Set OmegaOne} {X : OmegaOne → Set ℕ}

/-- Record, for each positive row, the initial segments of its set of successful separators.
A negative row forbids all finite sets of separators which fail on it. -/
private theorem frequently_separated (h : WeakSeparation) (hd : Disjoint E F)
    (W : ℕ → Set ℕ) (hw : ∀ i ∈ E, ∀ j ∈ F, ∃ k,
      (∀ᶠ n in atTop, n ∈ X i → n ∈ W k) ∧ (∀ᶠ n in atTop, n ∈ X j → n ∉ W k)) :
    ∃ V : ℕ → Set ℕ, (∀ i ∈ E, ∃ᶠ k in atTop, ∀ᶠ n in atTop, n ∈ X i → n ∈ V k) ∧
      ∀ j ∈ F, ∀ᶠ k in atTop, ∀ᶠ n in atTop, n ∈ X j → n ∉ V k := by
  classical
  obtain ⟨e⟩ : Nonempty ((ℕ × Finset ℕ) ≃ ℕ) := nonempty_equiv_of_countable
  let P (i : OmegaOne) (k : ℕ) := ∀ᶠ n in atTop, n ∈ X i → n ∈ W k
  let Q (j : OmegaOne) (k : ℕ) := ∀ᶠ n in atTop, n ∈ X j → n ∉ W k
  let code (i : OmegaOne) (m : ℕ) := e (m, (Finset.range m).filter (P i))
  let A (i : OmegaOne) := range (code i)
  let B (j : OmegaOne) := {k | ∀ a ∈ (e.symm k).2, ¬ Q j a}
  have ha (i) : (A i).Infinite :=
    infinite_range_of_injective (fun _ _ he ↦ congrArg Prod.fst (e.injective he))
  have hab (i) (hi : i ∈ E) (j) (hj : j ∈ F) : (A i ∩ B j).Finite := by
    obtain ⟨k, hk, hk'⟩ := hw i hi j hj
    refine ((finite_Iic k).image (code i)).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hm⟩
    refine ⟨m, mem_Iic.mpr (le_of_not_gt fun hkm ↦ hm k ?_ hk'), rfl⟩
    simp only [code, Equiv.symm_apply_apply]
    exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hkm, hk⟩
  obtain ⟨H, hneg, hpos⟩ := h (fun i ↦ if i ∈ F then B i else A i) F
  have hB (j) (hj : j ∈ F) : (H ∩ B j).Finite := by simpa [hj] using hneg j hj
  have hA (i) (hi : i ∈ E) : (H ∩ A i).Infinite := by
    have hn : i ∉ F := fun hf ↦ disjoint_left.mp hd hi hf
    have hp := hpos i
    rw [ite_eq_right hn] at hp
    refine hp (ha i) fun j hj ↦ ?_
    simpa [hj] using hab i hi j hj
  let V (k : ℕ) := {n | k ∈ H ∧ ∀ a ∈ (e.symm k).2, n ∈ W a}
  refine ⟨V, fun i hi ↦ frequently_atTop.mpr fun l ↦ ?_, fun j hj ↦ ?_⟩
  · obtain ⟨_, ⟨hk, m, rfl⟩, hl⟩ := (hA i hi).exists_gt l
    refine ⟨_, hl.le, ?_⟩
    have hall : ∀ᶠ n in atTop, ∀ a ∈ (e.symm (code i m)).2, n ∈ X i → n ∈ W a := by
      simp only [code, Equiv.symm_apply_apply]
      exact (eventually_all_finset _).mpr fun a ha ↦ (Finset.mem_filter.mp ha).2
    exact hall.mono fun n hn hx ↦ ⟨hk, fun a ha ↦ hn a ha hx⟩
  · obtain ⟨l, hl⟩ := (hB j hj).bddAbove
    filter_upwards [eventually_gt_atTop l] with k hk
    by_cases hH : k ∈ H
    · have hq : ∃ a ∈ (e.symm k).2, Q j a := by
        by_contra! hn
        exact hk.not_ge (hl (show k ∈ H ∩ B j from ⟨hH, hn⟩))
      obtain ⟨a, ha, hq⟩ := hq
      exact hq.mono fun n hn hx hv ↦ hn hx (hv.2 a ha)
    · exact Eventually.of_forall fun n _ hv ↦ hH hv.1

/-- An eventual bound gives a finite interval of trials which contains a successful trial
for each positive row, eventually. Finite unions still work on each negative row. -/
private theorem eventually_separated (hb : ℵ₁ < boundingNumber) (V : ℕ → Set ℕ)
    (he : ∀ i ∈ E, ∃ᶠ k in atTop, ∀ᶠ n in atTop, n ∈ X i → n ∈ V k)
    (hf : ∀ j ∈ F, ∀ᶠ k in atTop, ∀ᶠ n in atTop, n ∈ X j → n ∉ V k) :
    ∃ U : ℕ → Set ℕ, (∀ i ∈ E, ∀ᶠ l in atTop, ∀ᶠ n in atTop, n ∈ X i → n ∈ U l) ∧
      ∀ j ∈ F, ∀ᶠ l in atTop, ∀ᶠ n in atTop, n ∈ X j → n ∉ U l := by
  have aux (i l) : ∃ k, i ∈ E → l ≤ k ∧ ∀ᶠ n in atTop, n ∈ X i → n ∈ V k := by
    by_cases hi : i ∈ E
    · obtain ⟨k, hk, hk'⟩ := frequently_atTop.mp (he i hi) l
      exact ⟨k, fun _ ↦ ⟨hk, hk'⟩⟩
    · exact ⟨0, fun h ↦ (hi h).elim⟩
  choose f h using aux
  obtain ⟨g, hg⟩ := ThinSets.exists_bound hb f
  let U (l : ℕ) := {n | ∃ k ∈ Icc l (g l), n ∈ V k}
  refine ⟨U, fun i hi ↦ ?_, fun j hj ↦ ?_⟩
  · filter_upwards [hg i] with l hl
    obtain ⟨hl', hp⟩ := h i l hi
    exact hp.mono fun n hn hx ↦ ⟨_, ⟨hl', hl⟩, hn hx⟩
  · obtain ⟨k, hk⟩ := eventually_atTop.mp (hf j hj)
    filter_upwards [eventually_ge_atTop k] with l hl
    have hall : ∀ᶠ n in atTop, ∀ m ∈ Icc l (g l), n ∈ X j → n ∉ V m :=
      (eventually_all_finite (finite_Icc _ _)).mpr fun m hm ↦ hk m (hl.trans hm.1)
    exact hall.mono fun n hn hx ⟨m, hm, hmem⟩ ↦ hn m hm hx hmem

/-- A common diagonal for `ℵ₁` iterated eventual statements. -/
private theorem diagonal (hb : ℵ₁ < boundingNumber) (P : OmegaOne → ℕ → ℕ → Prop) :
    ∃ s : ℕ → ℕ, ∀ i, (∀ᶠ k in atTop, ∀ᶠ n in atTop, P i k n) →
      ∀ᶠ n in atTop, P i (s n) n := by
  have aux (i k) : ∃ l, (∀ᶠ n in atTop, P i k n) → ∀ n ≥ l, P i k n := by
    by_cases hp : ∀ᶠ n in atTop, P i k n
    · obtain ⟨l, hl⟩ := eventually_atTop.mp hp
      exact ⟨l, fun _ ↦ hl⟩
    · exact ⟨0, fun h ↦ (hp h).elim⟩
  choose f hf using aux
  obtain ⟨g, hg⟩ := ThinSets.exists_bound hb f
  let s (n : ℕ) := Nat.findGreatest (fun k ↦ g k ≤ n) n
  have hs : Tendsto s atTop atTop := tendsto_atTop.mpr fun k ↦ by
    filter_upwards [eventually_ge_atTop k, eventually_ge_atTop (g k)] with n hn hn'
    exact Nat.le_findGreatest hn hn'
  refine ⟨s, fun i hi ↦ ?_⟩
  filter_upwards [hs.eventually (hg i), hs.eventually hi, eventually_ge_atTop (g 0)]
    with n hn hp hn'
  exact hf i (s n) hp n (hn.trans
    (Nat.findGreatest_spec (P := fun k ↦ g k ≤ n) (Nat.zero_le n) hn'))

/-- A countable set of separators suffices for a single separator modulo finite sets. -/
theorem separate (h : WeakSeparation) (hb : ℵ₁ < boundingNumber) (hd : Disjoint E F)
    (W : ℕ → Set ℕ) (hw : ∀ i ∈ E, ∀ j ∈ F, ∃ k,
      (∀ᶠ n in atTop, n ∈ X i → n ∈ W k) ∧ (∀ᶠ n in atTop, n ∈ X j → n ∉ W k)) :
    ∃ H : Set ℕ, (∀ i ∈ E, ∀ᶠ n in atTop, n ∈ X i → n ∈ H) ∧
      ∀ j ∈ F, ∀ᶠ n in atTop, n ∈ X j → n ∉ H := by
  obtain ⟨V, he, hf⟩ := frequently_separated h hd W hw
  obtain ⟨U, hU, hU'⟩ := eventually_separated hb V he hf
  obtain ⟨s, hs⟩ := diagonal hb fun i k n ↦ n ∈ X i → (n ∈ U k ↔ i ∈ E)
  refine ⟨{n | n ∈ U (s n)}, fun i hi ↦ ?_, fun j hj ↦ ?_⟩
  · simpa [hi] using hs i (by simpa [hi] using hU i hi)
  · have hn : j ∉ E := fun he ↦ disjoint_left.mp hd he hj
    simpa [hn] using hs j (by simpa [hn] using hU' j hj)

end TopologyByExample.WeakSeparation
