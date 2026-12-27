/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCharacter.Support

/-!
# Making every decision in a record at once

Walk down a countable chain of regions in the record and take its intersection.
If an option survives there, the corresponding positive decision supplies recorded
labels in every open set meeting the intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PfaCharacter

open Set Topology TopologicalSpace OrdinalCombinatorics CompactHausdorff

variable {X : Type} [TopologicalSpace X]

/-- Every available option can be realized locally from the record. -/
def Answers (A : Record X) (G : Region X) : Prop :=
  ∀ R ∈ tests A, ∀ n, Available R n G → Large R (n + 1) G ∧
    ∀ W, IsOpen W → (G.val ∩ W).Nonempty →
      ∃ y ∈ labels A, y.x ∈ W ∧ G ≤ y.future ∧ Large (after R y) n G

theorem answer_of_decided {R : Set (List (Label X))} {n : ℕ} {G B : Region X}
    {A : Record X} {S : Set (Label X)} (hs : S ⊆ labels A) (hd : Decided R n B S)
    (hg : G ≤ B) (hv : Available R n G) : Large R (n + 1) G ∧
    ∀ W, IsOpen W → (G.val ∩ W).Nonempty →
      ∃ y ∈ labels A, y.x ∈ W ∧ G ≤ y.future ∧ Large (after R y) n G := by
  obtain ⟨hl, hc, hh⟩ := hd (hv.mono hg)
  refine ⟨hl.mono hg, ?_⟩
  rintro W ho ⟨x, hx, hxw⟩
  have h : x ∈ closure (Label.x '' S) := hc ((show G.val ⊆ B.val from hg) hx)
  obtain ⟨_, hw, y, hy, rfl⟩ := mem_closure_iff.1 h W ho hxw
  exact ⟨y, hs hy, hw, hg.trans (hh y hy).1, (hh y hy).2.mono hg⟩

variable [CompactSpace X]

theorem Supports.answers {A : Record X} (h : Supports A A) (ha : A.Countable)
    {E} (he : E ∈ regions A) : ∃ G ≤ E, Answers A G := by
  classical
  cases isEmpty_or_nonempty (tests A) with
  | inl hn =>
    exact ⟨E, le_rfl, fun R hr ↦ (hn.false ⟨R, hr⟩).elim⟩
  | inr hn =>
    have : Countable (tests A) := count_tests ha
    obtain ⟨e, he'⟩ := exists_surjective_nat (tests A × ℕ)
    have step (i : ℕ) (B : regions A) : ∃ Q : regions A, Q.val ≤ B.val ∧
        ∃ S ⊆ labels A, Decided (e i).1.val (e i).2 Q.val S := by
      obtain ⟨Q, hq, hk, hh⟩ := h.choices B.val B.property _ (e i).1.property (e i).2
      exact ⟨⟨Q, hq⟩, hk, hh⟩
    choose f hf hd using step
    let B (i : ℕ) : regions A := Nat.rec ⟨E, he⟩ f i
    have hb : Antitone (fun i ↦ (B i).val) :=
      antitone_nat_of_succ_le fun i ↦ hf i (B i)
    obtain ⟨G, hg⟩ := Region.lower _ hb
    refine ⟨G, hg 0, fun R hr n ↦ ?_⟩
    obtain ⟨i, hi⟩ := he' (⟨R, hr⟩, n)
    have hdec : ∃ S ⊆ labels A, Decided R n (B (i + 1)).val S := by
      have ht := hd i (B i)
      rw [hi] at ht
      exact ht
    obtain ⟨S, hs, hS⟩ := hdec
    exact answer_of_decided hs hS (hg (i + 1))

end TopologyByExample.PfaCharacter
