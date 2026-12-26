/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.SequentialBRules
public import TopologyByExample.Forcing.OstaszewskiModels.Guess
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Theorems.SouslinResolution.Compactum
import TopologyByExample.Theorems.SouslinResolution.Tree

/-!
# Topological properties of universes: guesses, Souslin trees and sequential compactness

The rule `EG, ~O => ~SA`: if there are sequences of finite sets of countable ordinals which catch
each function, and there is a Souslin tree, then some countably tight compact Hausdorff space is not
sequentially compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.UniversePrinciple

open UniverseProperty SouslinResolution

/-- A guess for functions with finite sets as values gives fans which guess functions with natural
numbers as values. -/
private theorem exists_fans (h : EscapingGuess) :
    ∃ (H : OmegaOne → ℕ → Finset OmegaOne) (lo hi : OmegaOne → ℕ → ℕ) (col : ℕ → Bool),
      ∀ φ : Finset OmegaOne → ℕ → ℕ, ∃ c, ⊥ < c ∧ IsFan H lo hi c ∧
        ∀ j k, ∃ n, k ≤ n ∧ col n = j ∧ φ (H c n) (lo c n) ≤ hi c n := by
  classical
  obtain ⟨H, a, hH, hG⟩ := h
  let ι : ℕ ↪ OmegaOne := Infinite.natEmbedding OmegaOne
  let l (s : Finset OmegaOne) : ℕ := (s.preimage ι ι.injective.injOn).sup id
  have hl {s : Finset OmegaOne} {k : ℕ} (hk : ι k ∈ s) : k ≤ l s :=
    Finset.le_sup (f := id) (Finset.mem_preimage.mpr hk)
  have hmono (c : OmegaOne) : Monotone (H c) := monotone_nat_of_le_succ (hH c)
  have hlm {s t : Finset OmegaOne} (hst : s ⊆ t) : l s ≤ l t :=
    Finset.sup_mono fun k hk ↦ Finset.mem_preimage.mpr (hst (Finset.mem_preimage.mp hk))
  refine ⟨H, fun c n ↦ l (H c n), fun c n ↦ l (H c (n + 1)), fun n ↦ decide (a n = 1),
    fun φ ↦ ?_⟩
  obtain ⟨c, hc⟩ := hG fun s ↦ {ι (max (φ s (l s)) (l s + 1))}
  have key {n : ℕ} (hn : {ι (max (φ (H c n) (l (H c n))) (l (H c n) + 1))} ⊆ H c (n + 1)) :
      φ (H c n) (l (H c n)) ≤ l (H c (n + 1)) ∧ l (H c n) + 1 ≤ l (H c (n + 1)) :=
    max_le_iff.mp (hl (Finset.singleton_subset_iff.mp hn))
  refine ⟨c, ?_, ⟨hc.union, hmono c, fun m n hmn ↦ hlm (hmono c hmn), fun n ↦ le_rfl,
    fun k ↦ ?_⟩, fun j k ↦ ?_⟩
  · obtain ⟨n, -, -, hn⟩ := hc.catches 0 0
    exact bot_le.trans_lt ((hc.union _).mp ⟨n + 1, Finset.singleton_subset_iff.mp hn⟩)
  · induction k with
    | zero => exact ⟨0, Nat.zero_le _⟩
    | succ k ih =>
      obtain ⟨m, hm⟩ := ih
      obtain ⟨n, hmn, -, hn⟩ := hc.catches 0 m
      exact ⟨n + 1, (Nat.succ_le_succ (hm.trans (hlm (hmono c hmn)))).trans (key hn).2⟩
  · obtain ⟨n, hkn, hn, hs⟩ := hc.catches (if j then 1 else 0) k
    refine ⟨n, hkn, ?_, (key hs).1⟩
    cases j <;> simp [hn]

/-- **Rule `EG, ~O => ~SA`.** A guess for the functions on the finite sets of countable ordinals and
a Souslin tree give a countably tight compact Hausdorff space which is not sequentially compact. -/
theorem EG_and_not_O_imp_not_SA (h : EscapingGuess) (hO : ¬O) : ¬SA := fun hA ↦ by
  obtain ⟨T⟩ := not_not.mp (mt O_iff.mpr hO)
  obtain ⟨L, hL⟩ := T.exists_levels_isSouslin
  obtain ⟨H, lo, hi, col, hg⟩ := exists_fans h
  obtain ⟨X, _, hc, h2, ht, hn⟩ := exists_compact_countablyTight_not_seqCompact_of_fan
    isBot_bot OmegaOne.countable_Iio (fun _ ↦ OmegaOne.bddAbove_of_countable) hL H lo hi col hg
  exact hn (hA X hc h2 ht)

end TopologyByExample.UniversePrinciple
