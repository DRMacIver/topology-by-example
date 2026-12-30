/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Theorems.SouslinPowers.Tasks
import TopologyByExample.Theorems.ProjectiveFree.Recursion

/-!
# Constructing the rows at a limit

Each earlier node is the starting point of one branch. A
countable sequence of tasks makes the branches cofinal in the
level and handles all finite tuples, including repetitions.

The original argument for pairs was written by Claude Opus 5.6 (Anthropic's AI model)
working under the direction of Deklan Webster.

Codex (OpenAI's AI model), working under the direction of David R. MacIver,
adapted that argument here to arbitrary finite tuples.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectivePowers

open Order

open OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {f : Ω → Row} {n : ℕ}

/-- At a nonzero limit, the countable tasks can all be satisfied. -/
theorem limit_step (S : ∀ n, Set (Fin n → Node)) {a : Ω}
    (h₀ : ∀ b, ¬ b ⋖ a) (h₁ : ∃ b, b < a)
    (hi : ∀ b < a, ∀ c < b, ∀ n, ∃ k, Agree c (f b n) (f c k))
    (he : ∀ b < a, ∀ c < b, ∀ k, ∃ m, Agree c (f b m) (f c k)) :
    ∃ d, Step S f a d := by
  classical
  have : Countable (Prior a) := by
    refine Injective.countable (f := fun u : Prior a ↦
      ((⟨u.val.1,u.property⟩,u.val.2) : Iio a × ℕ)) fun u v h ↦ Subtype.ext ?_
    exact Prod.ext (congrArg (fun p ↦ p.1.val) h) (congrArg (fun p ↦ p.2) h)
  obtain ⟨b₀,hb₀⟩ := h₁
  have : Nonempty (Prior a) := ⟨⟨(b₀,0),hb₀⟩⟩
  have : Nonempty (Task a) := ⟨.inl ⟨b₀,hb₀⟩⟩
  obtain ⟨s,hs⟩ := exists_surjective_nat (Prior a)
  obtain ⟨τ,hτ⟩ := exists_surjective_nat (Task a)
  choose next hnext hmet using meet_task S he
  let P : ℕ → ℕ → Prior a := Nat.rec s fun n p ↦ next (τ n) p
  have hP (n i : ℕ) : Le f (P n i).val (P (n + 1) i).val := hnext (τ n) (P n) i
  have hm (i : ℕ) {m n : ℕ} (h : m ≤ n) : Le f (P m i).val (P n i).val := by
    induction n, h using Nat.le_induction with
    | base => exact Le.refl _
    | succ n _ ih => exact ih.trans (hP n i)
  have hall (t : Task a) : ∃ n, Met S f t (P n) := by
    obtain ⟨n,rfl⟩ := hτ t
    exact ⟨n+1,hmet _ _⟩
  have level (i : ℕ) (c : Ω) : ∃ n, c < a → c < (P n i).val.1 := by
    by_cases hc : c < a
    · obtain ⟨b,hcb,hb⟩ : ∃ b, c < b ∧ b < a := by
        by_contra! h
        exact h₀ c ⟨hc,fun b h' hb ↦ (h b h').not_gt hb⟩
      obtain ⟨n,hn⟩ := hall (.inl ⟨b,hb⟩)
      exact ⟨n,fun _ ↦ hcb.trans_le (hn i)⟩
    exact ⟨0,fun h ↦ (hc h).elim⟩
  choose N hN using level
  let d : Row := fun i c ↦ f (P (N i c) i).val.1 (P (N i c) i).val.2 c
  have hd (n i : ℕ) : On f (P n i).val (d i) := by
    intro c hc
    have h := hN i c (hc.trans (P n i).property)
    rcases le_total n (N i c) with h' | h'
    · exact (hm i h').2 c hc
    exact ((hm i h').2 c h).symm
  refine ⟨d,fun i b hb ↦ ?_,fun b hb m ↦ ?_,fun b hb ↦ (h₀ b hb).elim,fun _ _ n π ↦ ?_⟩
  · have h := hN i b hb
    obtain ⟨m,h'⟩ := hi _ (P (N i b) i).property b h (P (N i b) i).val.2
    exact ⟨m,((hd (N i b) i).mono h.le).trans h'⟩
  · obtain ⟨i,h⟩ := hs ⟨(b,m),hb⟩
    have h' := hd 0 i
    change On f (s i).val (d i) at h'
    rw [h] at h'
    exact ⟨i,h'⟩
  obtain ⟨m,h⟩ := hall (.inr ⟨n,π⟩)
  rcases h with ⟨p,hp,hl⟩ | hn
  · exact .inl ⟨p,hp,fun i ↦ ⟨(hl i).1.trans_lt (P m (π i)).property,
      (hl i).on (hd m (π i))⟩⟩
  exact .inr ⟨select (P m) π,fun i ↦ ⟨(P m (π i)).property,hd m (π i)⟩,hn⟩

/-- Recursively construct all levels for a given sequence of guesses. -/
theorem system (S : Ω → ∀ n, Set (Fin n → Node)) :
    ∃ f : Ω → Row, ∀ a, Step (S a) f a (f a) := by
  refine OpenProblems.Resolved.LadderSystem.exists_rec (fun f a d ↦ Step (S a) f a d)
    (fun _ _ _ _ h H ↦ H.congr h) fun f a ih ↦ ?_
  by_cases h : ∃ b, b ⋖ a
  · obtain ⟨b,hb⟩ := h
    obtain ⟨d,hd⟩ := exists_successor (S := ∅) hb
      (fun c hc n ↦ (ih b hb.lt).initial n c hc) (ih b hb.lt).extend
    exact ⟨d,hd.initial,hd.extend,hd.split,fun h' ↦ (h' b hb).elim⟩
  push Not at h
  by_cases h₁ : ∃ b, b < a
  · exact limit_step _ h h₁ (fun b hb c hc n ↦ (ih b hb).initial n c hc)
      fun b hb ↦ (ih b hb).extend
  exact ⟨fun _ _ ↦ 0,fun _ b hb ↦ (h₁ ⟨b,hb⟩).elim,fun b hb ↦ (h₁ ⟨b,hb⟩).elim,
    fun b hb ↦ (h b hb).elim,fun _ h₂ ↦ (h₁ h₂).elim⟩

end TopologyByExample.ProjectivePowers
