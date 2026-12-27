/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteReplay
import all TopologyByExample.Theorems.PointGames

/-!
# Winning a product play coordinate by coordinate

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.WideDiscrete

namespace Turns

variable {I : Type*} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

variable (B : Boxes Y) (R : Rules Y)
  (p : ℕ → Move (∀ i, Y i))

/-- The play in a factor started at global round j. -/
def localPlay (i : I) (j : ℕ) (n : ℕ) := B.turn i (p (j + n))

theorem replay_eq (i : I) (j n : ℕ) :
    replay B R (past p (j + n)) (p (j + n)) n i =
      R.play i n (past (localPlay B p i j) n) (localPlay B p i j n) := by
  have he : (fun a : Fin n ↦ B.turn i
      (read (past p (j + n)) (p (j + n)) (j + n - n + a))) =
      past (localPlay B p i j) n := by
    funext a
    rw [Nat.add_sub_cancel, read_play p (by omega)]
    rfl
  rw [replay, he]
  rfl

variable (hp : ∀ n, (p n).2 ∈ 𝓝 (p n).1)
  (hr : ∀ n, (p (n + 1)).2 ⊆ reply B R n (past p n) (p n))

include hp hr in
/-- Inserting an arbitrary point on one side of the next rectangle
shows that the projected moves form a legal play. -/
theorem compatible (i : I) (j : ℕ) (hi : i ∈ B.used (p j)) (n : ℕ) :
    (localPlay B p i j (n + 1)).2 ⊆
      R.play i n (past (localPlay B p i j) n) (localPlay B p i j n) := by
  classical
  intro x hx
  let y := update (p (j + n + 1)).1 i x
  have hy : y ∈ (p (j + n + 1)).2 := by
    apply B.fits _ (hp _)
    intro k
    by_cases h : k = i
    · subst k
      rw [show y i = x from update_self ..]
      exact hx
    rw [show y k = (p (j + n + 1)).1 k from update_of_ne h ..]
    exact mem_of_mem_nhds (B.mem _ (hp _) _)
  have h := mem_iInter₂.mp (hr (j + n) hy) n (Finset.mem_range.mpr (by omega))
  have hi' : i ∈ B.used (read (past p (j + n)) (p (j + n)) (j + n - n)) := by
    rwa [Nat.add_sub_cancel, read_play p (by omega)]
  have ha : y i ∈ replay B R (past p (j + n)) (p (j + n)) n i :=
    mem_iInter₂.mp h i hi'
  rwa [replay_eq, show y i = x from update_self ..] at ha

include hp hr in
theorem common (i : I) : ∃ x, ∀ n, x ∈ B.side (p n) i := by
  classical
  by_cases he : ∃ n, i ∈ B.used (p n)
  · let j := Nat.find he
    obtain ⟨x, hx⟩ := R.win i (localPlay B p i j) (fun n ↦ B.mem _ (hp _) i)
      (compatible B R p hp hr i j (Nat.find_spec he))
    refine ⟨x, fun n ↦ ?_⟩
    rcases lt_or_ge n j with hn | hn
    · rw [B.free _ _ (Nat.find_min he hn)]
      exact mem_univ _
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
    exact hx k
  exact ⟨(p 0).1 i, fun n ↦ by rw [B.free _ _ (not_exists.mp he n)]; exact mem_univ _⟩

/-- An arbitrary product of strongly Choquet spaces is strongly Choquet. -/
theorem strong (h : ∀ i, StronglyChoquetSpace (Y i)) :
    StronglyChoquetSpace (∀ i, Y i) := by
  obtain ⟨b⟩ := boxes Y
  obtain ⟨r⟩ := rules h
  refine ⟨reply b r, legal b r, fun q hq hs ↦ ?_⟩
  choose x hx using common b r q hq hs
  exact ⟨x, fun n ↦ b.fits _ (hq n) x fun i ↦ hx i n⟩

end Turns

end TopologyByExample.WideDiscrete
