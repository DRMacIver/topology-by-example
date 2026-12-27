/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxBaire
public import TopologyByExample.Spaces.BranchBoxOmitted

/-!
# The neighbourhoods of a sequence of blanks

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

variable {A : Set Branch}

/-- Use the chosen branch where indicated, leaving a blank everywhere else. -/
def chooseWord (b : A) (M : ℕ) (p : ℕ → Prop) (n : ℕ) : Word := by
  classical
  exact if M ≤ n ∧ p n then word b n else blank n

theorem tests_chooseWord (b : A) (M : ℕ) (p : ℕ → Prop) (n : ℕ) :
    ((pack A (chooseWord b M p) 0).coord n).tests b ↔ M ≤ n ∧ p n := by
  classical
  change chooseWord b M p n = word b n ↔ _
  simp [chooseWord, never]

/-- All binary patterns of answers at high levels can be realised
simultaneously for a suitably chosen test. -/
theorem free_test (h : A.Infinite) {U : Set (Space A)} (hu : U ∈ 𝓝 (pack A blank 0)) :
    ∃ (b : A) (M : ℕ), ∀ p, pack A (chooseWord b M p) 0 ∈ U := by
  classical
  have := h.to_subtype
  obtain ⟨N, F, hf, hs⟩ := Space.basis.mp hu
  obtain ⟨b, hb⟩ := hf.exists_notMem
  obtain ⟨M, hn, he⟩ := fresh hf hb N
  refine ⟨b, M, fun p ↦ hs _ fun n ↦ ?_⟩
  simp only [Space.coord, pack, UniformFun.toFun_ofFun, chooseWord]
  split
  · next hp =>
    refine ⟨rfl, fun hm ↦ (Nat.not_lt.mpr (hn.trans hp.1) hm).elim, ?_⟩
    exact fun a ha ↦ iff_of_false (never _ _) (fun hw ↦ he a ha (earlier hp.1 hw))
  · exact Letter.agrees.refl _ _ _

/-- No continuous image of Baire space contains a neighbourhood of the
blank sequence. -/
theorem no_image (h : A.Infinite) {f : Branch → Space A} (hf : Continuous f) :
    range f ∉ 𝓝 (pack A blank 0) := by
  intro hu
  obtain ⟨b, M, hb⟩ := free_test h hu
  obtain ⟨d, hd⟩ := exists_dense_seq Branch
  let p (n : ℕ) := ¬((f (d (n - M))).coord n).tests b
  let y := pack A (chooseWord b M p) 0
  obtain ⟨t, ht⟩ := hb p
  have ho := (Space.clopen y 0 (finite_singleton b)).isOpen
  obtain ⟨_, hz, i, rfl⟩ := hd.inter_open_nonempty _ (ho.preimage hf)
    ⟨t, by rw [mem_preimage, ht]; exact Space.agree.refl _ _ _⟩
  have hh := (hz (i + M)).2.2 b (mem_singleton _)
  rw [show y = _ from (rfl : y = pack A (chooseWord b M p) 0),
    tests_chooseWord, and_iff_right (Nat.le_add_left M i)] at hh
  simp [p] at hh

end TopologyByExample.BranchBox
