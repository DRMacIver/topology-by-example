/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.AddCont

/-!
# Stabilising blocks for a continuous approximate homomorphism

For a continuous approximate homomorphism `Ψ : Set ℕ → Set ℕ` we build (`exists_blockData`)
strictly increasing sequences `N i` (input cut points) and `K i` (output cut points), windows
`W i ⊆ [N i, N (i + 1))` and patterns `P i ⊆ W i` such that

* (stabilisation) if `X` follows the pattern `P i` on `W i`, then changing `X` below `N i`
  changes `Ψ X` only below `K i`;
* (continuity) `Ψ X` below `K i` depends only on `X` below `N (i + 1)`.

The consequence used later is `BlockData.agreeOn_window`: if `X` follows the pattern `P i`, then
`Ψ X` on `[K i, K (i + 2))` depends only on `X` on `[N i, N (i + 3))`.

The surrounding argument (continuous liftings are completely additive) is the result that
B. De Bondt, I. Farah and A. Vignati, *Trivial isomorphisms between reduced products*,
arXiv:2307.06731 (preprint), and I. Farah, *Biba's trick, with applications*, arXiv:2412.09716
(preprint), quote from the literature (Veličković; Farah). The proof given here is our own
elementary argument, written without consulting those sources; it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

/-! ### Intervals cut out by a strictly increasing sequence -/

/-- Every point above `a 0` lies in some interval `[a j, a (j + 1))`. -/
lemma exists_mem_Ico_of_strictMono {a : ℕ → ℕ} (ha : StrictMono a) {p : ℕ} (hp : a 0 ≤ p) :
    ∃ j, a j ≤ p ∧ p < a (j + 1) := by
  classical
  have hex : ∃ j, p < a (j + 1) := ⟨p, by have := ha.id_le (p + 1); simp at this; omega⟩
  refine ⟨Nat.find hex, ?_, Nat.find_spec hex⟩
  rcases h : Nat.find hex with _ | j
  · exact hp
  · have := Nat.find_min hex (show j < Nat.find hex by omega)
    exact not_lt.mp this

/-- The intervals `[a j, a (j + 1))` are pairwise disjoint. -/
lemma eq_of_mem_Ico_of_strictMono {a : ℕ → ℕ} (ha : StrictMono a) {p j j' : ℕ}
    (h : a j ≤ p ∧ p < a (j + 1)) (h' : a j' ≤ p ∧ p < a (j' + 1)) : j = j' := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · have := ha.monotone (show j + 1 ≤ j' by omega)
    omega
  · have := ha.monotone (show j' + 1 ≤ j by omega)
    omega

/-! ### Block data -/

/-- Stabilising block data for `Ψ`; see the module docstring. -/
structure BlockData (Ψ : Set ℕ → Set ℕ) where
  /-- Input cut points. -/
  N : ℕ → ℕ
  /-- Output cut points. -/
  K : ℕ → ℕ
  /-- Windows carrying the patterns. -/
  W : ℕ → Set ℕ
  /-- The patterns. -/
  P : ℕ → Set ℕ
  /-- The input cut points increase strictly. -/
  N_mono : StrictMono N
  /-- The output cut points increase strictly. -/
  K_mono : StrictMono K
  /-- The window `W i` lies in `[N i, N (i + 1))`. -/
  W_sub : ∀ i, W i ⊆ Ico (N i) (N (i + 1))
  /-- The pattern `P i` lies in the window `W i`. -/
  P_sub : ∀ i, P i ⊆ W i
  /-- Stabilisation: following the pattern, changes below `N i` matter only below `K i`. -/
  stab : ∀ i X, AgreeOn (W i) X (P i) →
    ∀ w ⊆ Iio (N i), symmDiff (Ψ X) (Ψ ((X \ Iio (N i)) ∪ w)) ⊆ Iio (K i)
  /-- Continuity: `Ψ X` below `K i` depends only on `X` below `N (i + 1)`. -/
  cont : ∀ i X Y, AgreeOn (Iio (N (i + 1))) X Y → AgreeOn (Iio (K i)) (Ψ X) (Ψ Y)

/-- A continuous approximate homomorphism has stabilising block data. -/
theorem exists_blockData {Ψ : Set ℕ → Set ℕ} (hc : Continuous Ψ) (hΨ : ApproxHom Ψ) :
    Nonempty (BlockData Ψ) := by
  classical
  choose n' hn' u hu k hk using exists_stab hc hΨ
  choose c hcont using exists_uniform hc
  set kt : ℕ → ℕ := fun n => (Finset.range (n + 1)).sup k + n with hkt
  have hk_le : ∀ n, k n ≤ kt n := fun n =>
    le_add_right (Finset.le_sup (f := k) (Finset.mem_range.2 (Nat.lt_succ_self n)))
  have hkt_mono : StrictMono kt := by
    refine strictMono_nat_of_lt_succ fun n => ?_
    have : (Finset.range (n + 1)).sup k ≤ (Finset.range (n + 1 + 1)).sup k :=
      Finset.sup_mono (Finset.range_subset_range.2 (Nat.le_succ _))
    simp only [hkt]
    omega
  set f : ℕ → ℕ := fun n => max (n' n) (c (kt n)) with hf
  set N : ℕ → ℕ := fun i => Nat.rec 0 (fun _ m => f m) i with hN
  have hNsucc : ∀ i, N (i + 1) = f (N i) := fun i => rfl
  have hN_mono : StrictMono N := by
    refine strictMono_nat_of_lt_succ fun i => ?_
    rw [hNsucc]
    exact lt_max_of_lt_left (hn' (N i))
  refine ⟨{
    N := N
    K := fun i => kt (N i)
    W := fun i => Ico (N i) (n' (N i))
    P := fun i => u (N i)
    N_mono := hN_mono
    K_mono := hkt_mono.comp hN_mono
    W_sub := fun i => ?_
    P_sub := fun i => hu (N i)
    stab := fun i X hX w hw => ?_
    cont := fun i X Y hXY => ?_ }⟩
  · rw [hNsucc]
    exact Ico_subset_Ico_right (le_max_left _ _)
  · exact (hk (N i) X hX w hw).trans (Iio_subset_Iio (hk_le _))
  · refine hcont _ X Y (hXY.mono (Iio_subset_Iio ?_))
    rw [hNsucc]
    exact le_max_right _ _

namespace BlockData

variable {Ψ : Set ℕ → Set ℕ} (D : BlockData Ψ)

/-- If `X` follows the pattern `P i`, then `Ψ X` on `[K i, K (i + 2))` depends only on `X` on
`[N i, N (i + 3))`. -/
lemma agreeOn_window {i : ℕ} {X Y : Set ℕ} (hX : AgreeOn (D.W i) X (D.P i))
    (hXY : AgreeOn (Ico (D.N i) (D.N (i + 3))) X Y) :
    AgreeOn (Ico (D.K i) (D.K (i + 2))) (Ψ X) (Ψ Y) := by
  set X'' := (X \ Iio (D.N i)) ∪ (Y ∩ Iio (D.N i)) with hX''
  have h1 : AgreeOn (Iio (D.N (i + 2 + 1))) X'' Y := by
    intro p hp
    by_cases hpn : p < D.N i
    · simp [hX'', hpn]
    · have hpw : p ∈ Ico (D.N i) (D.N (i + 3)) := ⟨not_lt.mp hpn, hp⟩
      have := hXY p hpw
      simp only [hX'', mem_union, Set.mem_sdiff, mem_Iio, hpn, not_false_eq_true, and_true,
        mem_inter_iff, and_false, or_false]
      exact this
  have h2 := D.cont (i + 2) X'' Y h1
  have h3 := D.stab i X hX (Y ∩ Iio (D.N i)) inter_subset_right
  intro p hp
  have hpX : p ∈ Ψ X ↔ p ∈ Ψ X'' := by
    by_contra hne
    have : p ∈ symmDiff (Ψ X) (Ψ X'') := by
      rw [mem_symmDiff]
      tauto
    exact absurd (h3 this) (not_lt.mpr hp.1)
  exact hpX.trans (h2 p hp.2)

end BlockData

end TopologyByExample.OpenProblems.Solutions.OcaTrivial
