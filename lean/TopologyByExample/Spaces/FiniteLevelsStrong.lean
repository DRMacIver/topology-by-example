/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsBinary
public import TopologyByExample.Spaces.FiniteLevelsExtend
public import TopologyByExample.Theorems.CompleteProperties

/-!
# Clopen separation in every band of finite subsets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

variable {D : Type} [Uncountable D] {k n : ℕ}

/-- Every continuous real map on a band admits a continuous binary
map respecting its fibres over zero and one. -/
theorem binary {f : Point D k n → ℝ} (hf : Continuous f) :
    ∃ g : Point D k n → Bool, Continuous g ∧ ∀ x, Binary.Compatible (f x) (g x) := by
  classical
  let p (s : Finset D) := if hs : k ≤ s.card ∧ s.card ≤ n then f ⟨s, hs.1, hs.2⟩ else 0
  have hp (x : Point D k n) : p x.val = f x := dite_eq_left ⟨x.lower, x.upper⟩
  have he : ∃ q : Finset D → ℝ, Controlled 0 n (n - k) q ∧
      ∀ x : Point D k n, q x.val = f x := by
    rcases lt_or_ge k n with h | h
    · have hq : Controlled k n (n - k) p := Controlled.of_continuous (by simpa only [hp] using hf)
      obtain ⟨q, hc, he⟩ := hq.extend (by omega) (by omega)
      exact ⟨q, hc, fun x ↦ (he x.val x.lower).trans (hp x)⟩
    refine ⟨p, ?_, hp⟩
    intro s _ _ U hu
    refine ⟨∅, fun t ht _ hr _ ↦ ?_⟩
    rw [← Finset.eq_of_subset_of_card_le ht (by omega)]
    exact mem_of_mem_nhds hu
  obtain ⟨q, hq, he⟩ := he
  obtain ⟨g, hg, hs⟩ := Binary.separator hq
  refine ⟨fun x ↦ g x.val, hg.continuous (Nat.zero_le _) le_rfl (by omega), fun x ↦ ?_⟩
  rw [← he x]
  exact hs _ x.upper

theorem strong : StronglyZeroDimensionalSpace (Point D k n) := by
  refine ⟨fun A B ha hb hd ↦ ?_⟩
  obtain ⟨a, ha, rfl⟩ := ha
  obtain ⟨b, hb, rfl⟩ := hb
  have hp (x : Point D k n) : 0 < |a x| + |b x| := by
    by_cases he : a x = 0
    · exact add_pos_of_nonneg_of_pos (abs_nonneg _) (abs_pos.mpr (disjoint_left.mp hd he))
    exact add_pos_of_pos_of_nonneg (abs_pos.mpr he) (abs_nonneg _)
  obtain ⟨g, hg, hs⟩ := binary (ha.abs.div (ha.abs.add hb.abs) fun x ↦ (hp x).ne')
  refine ⟨g ⁻¹' {false}, (isClopen_discrete _).preimage hg, ?_, ?_⟩
  · intro x hx
    change a x = 0 at hx
    change g x = false
    have h := hs x
    cases hgx : g x
    · rfl
    exact (h (by simp [hgx, hx])).elim
  intro x hx
  change b x = 0 at hx
  change g x ≠ false
  intro he
  have h := hs x
  exact h (by simp [he, hx, div_self (abs_ne_zero.mpr (disjoint_left.mp hd.symm hx))])

end Point

end TopologyByExample.FiniteLevels
