/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsStep
public import TopologyByExample.Theorems.Consolidated.FreeBoolean
import Mathlib.Tactic

/-!
# Perturbing reduced words in a Boolean group

Cancellation of two equal letters is a greedy deletion of cost zero. Thus
reducing a perturbed word preserves the displacement bound and never increases
the remaining budget. Subsequent greedy deletions compare the costs on the two
reduced words.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.Pairing


open Multiset FreeBoolean
namespace Gauge

variable {X : Type} {D : Gauge X} {s t m : Multiset X} {r e : ℝ}

/-- Interpret a word in the free Boolean group. -/
def word (s : Multiset X) : FreeBoolean X := (s.map ι).prod

/-- Juxtaposition of words represents multiplication. -/
@[simp] theorem word_add (s t : Multiset X) : word (s + t) = word s * word t := by
  simp [word]

/-- The empty word represents the identity. -/
@[simp] theorem word_zero : word (0 : Multiset X) = 1 := rfl

/-- Prepending a letter multiplies by its generator. -/
@[simp] theorem word_cons (x : X) (s : Multiset X) : word (x ::ₘ s) = ι x * word s := by
  simp [word]

/-- A reduced word evaluates to the element with this support. -/
@[simp] theorem word_support (g : FreeBoolean X) : word (support g).val = g :=
  ofFinset_support _

/-- The support of a word with distinct letters. -/
theorem reduced (h : t.Nodup) : (support (word t)).val = t :=
  congrArg Finset.val (support_ofFinset ⟨t, h⟩)

/-- After reduction the word is still a small perturbation. -/
theorem Moves.reduce (h : D.Moves s r t e) (hs : s.Nodup) (hr : D.Safe s r) :
    ∃ b ≤ e, D.Moves s r (support (word t)).val b := by
  generalize ht : t.card = n
  induction n using Nat.strong_induction_on generalizing t e with
  | ind n ih =>
    by_cases hn : t.Nodup
    · rw [reduced hn]
      exact ⟨e, le_rfl, h⟩
    rw [nodup_iff_ne_cons_cons] at hn
    push Not at hn
    obtain ⟨x, u, rfl⟩ := hn
    rcases h.split hs hr with ⟨h', -⟩ | ⟨-, k⟩
    · exact (nodup_iff_ne_cons_cons.mp h' x u rfl).elim
    obtain ⟨b, hb, he⟩ := k x x u rfl (fun a b _ _ ↦ by rw [D.self]; exact D.wn a b)
    obtain ⟨c, hc, hm⟩ := ih u.card (by simp [← ht]) hb rfl
    rw [D.self, zero_div, add_zero] at he
    rw [word_cons, word_cons, ← mul_assoc, FreeBoolean.mul_self, one_mul]
    exact ⟨c, hc.trans he, hm⟩


/-- Small perturbations cannot shorten the reduced word. -/
theorem Moves.card_le (h : D.Moves s r t e) : s.card ≤ t.card := by
  obtain ⟨f, m, rfl, -⟩ := h
  simp

/-- Every greedy cost after perturbation dominates an old cost. -/
theorem Moves.down (h : D.Moves s r t e) (hs : s.Nodup) (hr : D.Safe s r)
    {c : ℝ} (hc : D.Sweep t c) : ∃ d ≤ c, D.Sweep s d := by
  induction hc generalizing e with
  | nil =>
    rcases h.split hs hr with ⟨-, -, k⟩ | ⟨⟨a, b, v, hv⟩, -⟩
    · exact ⟨0, le_rfl, (k _).mp .nil⟩
    · exact (cons_ne_zero hv.symm).elim
  | @pair x y u c hl hc ih =>
    rcases h.split hs hr with ⟨-, -, k⟩ | ⟨-, k⟩
    · exact ⟨_, le_rfl, (k _).mp (.pair x y hl hc)⟩
    obtain ⟨b, hb, -⟩ := k x y u rfl hl
    obtain ⟨d, hd, hd'⟩ := ih hb
    exact ⟨d, hd.trans (le_add_of_nonneg_left (D.wn _ _)), hd'⟩

/-- Every old greedy cost can still be achieved up to eight times the budget. -/
theorem Moves.up (h : D.Moves s r t e) (hs : s.Nodup) (hr : D.Safe s r)
    {c : ℝ} (hc : D.Sweep s c) : ∃ d ≤ c + 8 * e, D.Sweep t d := by
  generalize ht : t.card = n
  induction n using Nat.strong_induction_on generalizing t e with
  | ind n ih =>
    rcases h.split hs hr with ⟨-, rfl, k⟩ | ⟨⟨a, b, v, rfl⟩, k⟩
    · exact ⟨c, by simp, (k _).mpr hc⟩
    obtain ⟨x, y, u, hu, hl⟩ := greedy D a b v
    obtain ⟨b', hb, he⟩ := k x y u hu hl
    obtain ⟨d, hd, hd'⟩  := ih u.card (by
      have := congrArg Multiset.card hu
      simp only [card_cons] at this ht
      omega) hb rfl
    rw [hu] at hl ⊢
    exact ⟨D.w x y + d, by linarith, .pair x y hl hd'⟩


/-- Small group elements are represented by short matchings. -/
def ball (D : Gauge X) (r : ℝ) : Set (FreeBoolean X) :=
  {g | ∃ m e, D.Noise m e ∧ word m = g ∧ e < r}

/-- A clopen candidate defined on reduced words. -/
def cut (D : Gauge X) (r : ℝ) : Set (FreeBoolean X) :=
  {g | ∃ c < r, D.Sweep (support g).val c}

/-- A reduced word with small cost is short. -/
theorem cut_subset (D : Gauge X) (r : ℝ) : D.cut r ⊆ D.ball r := by
  rintro g ⟨c, hc, hs⟩
  obtain ⟨e, he, hm⟩ := hs.noise
  exact ⟨_, e, hm, word_support g, he.trans_lt hc⟩

/-- Translate a small matching and reduce it. -/
theorem perturb {g k : FreeBoolean X} (hr : D.Safe (support g).val r)
    (hk : k ∈ D.ball r) : ∃ b < r, D.Moves (support g).val r (support (g * k)).val b := by
  obtain ⟨m, e, hn, rfl, he⟩ := hk
  obtain ⟨b, hb, h⟩ := (hn.moves he.le _).reduce (support g).nodup hr
  rw [word_add, word_support] at h
  exact ⟨b, hb.trans_lt he, h⟩

/-- A sufficiently short matching gives a small greedy cost. -/
theorem ball_subset (D : Gauge X) (r : ℝ) : D.ball (r / 8) ⊆ D.cut r := by
  intro g hg
  have hs : D.Safe (support (1 : FreeBoolean X)).val (r / 8) := by simp [Safe]
  obtain ⟨b, hb, hm⟩ := perturb hs hg
  rw [one_mul] at hm
  obtain ⟨c, hc, ht⟩ := hm.up (support _).nodup hs (c := 0) .nil
  exact ⟨c, by linarith, ht⟩

end Gauge
end TopologyByExample.OpenProblems.Resolved.Pairing
