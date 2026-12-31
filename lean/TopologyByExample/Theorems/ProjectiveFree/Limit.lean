/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.ProjectiveFree.Stage

/-!
# The limit step of the free tree construction

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.

Codex (OpenAI's AI model), working under the direction of David R. MacIver,
extracted and reorganized this argument for the main library.
-/

public section

open Set Order

namespace TopologyByExample.OpenProblems.Resolved.FreeTree

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

/-- Meet the countably many height and pair requirements at a limit level. -/
theorem exists_limit {f : Ω₁ → Row} (S : Set (Node × Node)) {α : Ω₁}
    (h0 : ∀ β, ¬ β ⋖ α) (h1 : ∃ β, β < α)
    (hi : ∀ β < α, ∀ γ < β, ∀ n, ∃ m, Agree γ (f β n) (f γ m))
    (he : ∀ β < α, ∀ γ < β, ∀ m, ∃ n, Agree γ (f β n) (f γ m)) : ∃ d, Stage S f α d := by
  classical
  let Nd : Type := {u : Node // u.1 < α}
  have hcα : Countable (Iio α) := inferInstance
  have hc : Countable Nd := by
    refine Function.Injective.countable (f := fun u : Nd =>
      ((⟨u.val.1, u.property⟩, u.val.2) : Iio α × ℕ)) fun u v h => Subtype.ext ?_
    exact Prod.ext (congrArg (fun p => p.1.val) h) (congrArg (fun p => p.2) h)
  obtain ⟨β₀, hβ₀⟩ := h1
  have : Nonempty Nd := ⟨⟨(β₀, 0), hβ₀⟩⟩
  have : Nonempty (Iio α) := ⟨⟨β₀, hβ₀⟩⟩
  obtain ⟨t, ht⟩ := exists_surjective_nat Nd
  obtain ⟨τ, hτ⟩ := exists_surjective_nat (Iio α ⊕ ℕ × ℕ)
  let Met : Iio α ⊕ ℕ × ℕ → (ℕ → Nd) → Prop
    | .inl β, q => ∀ i, β.val ≤ (q i).val.1
    | .inr (i, j), q => i ≠ j → (∃ p ∈ S, Le f p.1 (q i).val ∧ Le f p.2 (q j).val) ∨
        ∀ p ∈ S, ∀ u' v' : Node, u'.1 < α → v'.1 < α → Le f (q i).val u' → Le f (q j).val v' →
          Le f p.1 u' → ¬ Le f p.2 v'
  have hstep (a : Iio α ⊕ ℕ × ℕ) (p : ℕ → Nd) :
      ∃ q : ℕ → Nd, (∀ i, Le f (p i).val (q i).val) ∧ Met a q := by
    rcases a with β | ⟨i, j⟩
    · have h2 (u : Nd) : ∃ v : Nd, Le f u.val v.val ∧ β.val ≤ v.val.1 := by
        rcases le_or_gt β.val u.val.1 with h | h
        · exact ⟨u, .refl _, h⟩
        · obtain ⟨n, hn⟩ := he β.val β.property _ h u.val.2
          exact ⟨⟨(β.val, n), β.property⟩, ⟨h.le, hn⟩, le_rfl⟩
      choose g hg hg' using h2
      exact ⟨fun i => g (p i), fun i => hg _, fun i => hg' _⟩
    · by_cases h2 : ∃ r ∈ S, ∃ u' v' : Nd, Le f (p i).val u'.val ∧ Le f (p j).val v'.val ∧
          Le f r.1 u'.val ∧ Le f r.2 v'.val
      · obtain ⟨r, hr, u', v', h3, h4, h5, h6⟩ := h2
        refine ⟨Function.update (Function.update p i u') j v', fun k => ?_, fun hij =>
          .inl ⟨r, hr, ?_, ?_⟩⟩
        · by_cases hkj : k = j
          · subst hkj
            rwa [Function.update_self]
          · rw [Function.update_of_ne hkj]
            by_cases hki : k = i
            · subst hki
              rwa [Function.update_self]
            · rw [Function.update_of_ne hki]
              exact .refl _
        · rwa [Function.update_of_ne hij, Function.update_self]
        · rwa [Function.update_self]
      · refine ⟨p, fun k => .refl _, fun _ => .inr fun r hr u' v' hu' hv' h3 h4 h5 h6 => h2 ?_⟩
        exact ⟨r, hr, ⟨u', hu'⟩, ⟨v', hv'⟩, h3, h4, h5, h6⟩
  choose next hnext hmet using hstep
  let P : ℕ → ℕ → Nd := Nat.rec t fun n p => next (τ n) p
  have hP (n : ℕ) (i : ℕ) : Le f (P n i).val (P (n + 1) i).val := hnext (τ n) (P n) i
  have hmono (i : ℕ) {m n : ℕ} (hmn : m ≤ n) : Le f (P m i).val (P n i).val := by
    induction n, hmn using Nat.le_induction with
    | base => exact .refl _
    | succ n _ ih => exact ih.trans (hP n i)
  have hlevel (i : ℕ) (γ : Ω₁) : ∃ n, γ < α → γ < (P n i).val.1 := by
    by_cases hγ : γ < α
    · obtain ⟨β, hγβ, hβ⟩ : ∃ β, γ < β ∧ β < α := by
        by_contra! h
        exact h0 γ ⟨hγ, fun β h2 h3 => (h β h2).not_gt h3⟩
      obtain ⟨n, hn⟩ := hτ (.inl ⟨β, hβ⟩)
      have h2 := hmet (τ n) (P n)
      rw [hn] at h2
      refine ⟨n + 1, fun _ => hγβ.trans_le ?_⟩
      change β ≤ (next (τ n) (P n) i).val.1
      rw [hn]
      exact h2 i
    · exact ⟨0, fun h => absurd h hγ⟩
  choose N hN using hlevel
  let d : Row := fun i γ => f (P (N i γ) i).val.1 (P (N i γ) i).val.2 γ
  have hd (n i : ℕ) : On f (P n i).val (d i) := by
    intro γ hγ
    have h2 := hN i γ (hγ.trans (P n i).property)
    rcases le_total n (N i γ) with h | h
    · exact (hmono i h).2 γ hγ
    · exact ((hmono i h).2 γ h2).symm
  refine ⟨d, fun i β hβ => ?_, fun β hβ m => ?_, fun β hβ => (h0 β hβ).elim, fun _ _ i j hij => ?_⟩
  · have h2 := hN i β hβ
    obtain ⟨m, hm⟩ := hi _ (P (N i β) i).property β h2 (P (N i β) i).val.2
    exact ⟨m, ((hd (N i β) i).mono h2.le).trans hm⟩
  · obtain ⟨i, hi⟩ := ht ⟨(β, m), hβ⟩
    refine ⟨i, ?_⟩
    have h2 := hd 0 i
    change On f (t i).val (d i) at h2
    rw [hi] at h2
    exact h2
  · obtain ⟨n, hn⟩ := hτ (.inr (i, j))
    have h2 := hmet (τ n) (P n)
    rw [hn] at h2
    have h3 : next (.inr (i, j)) (P n) = P (n + 1) := by
      change _ = next (τ n) (P n)
      rw [hn]
    rw [h3] at h2
    rcases h2 hij with ⟨p, hp, h4, h5⟩ | h4
    · exact .inl ⟨p, hp, ⟨h4.1.trans_lt (P (n + 1) i).property,
        h5.1.trans_lt (P (n + 1) j).property⟩,
        h4.on (hd (n + 1) i), h5.on (hd (n + 1) j)⟩
    · exact .inr ⟨(P (n + 1) i).val, (P (n + 1) j).val, ⟨(P (n + 1) i).property,
        (P (n + 1) j).property⟩,
        ⟨hd (n + 1) i, hd (n + 1) j⟩, h4⟩

end TopologyByExample.OpenProblems.Resolved.FreeTree
