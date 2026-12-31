/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.ProjectiveFree.Rows

/-!
# Stage conditions for a free Souslin tree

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

/-- The conditions on the rows `d` of level `α`, given the earlier levels and a set of pairs. -/
structure Stage (S : Set (Node × Node)) (f : Ω₁ → Row) (α : Ω₁) (d : Row) : Prop where
  /-- All earlier restrictions are nodes. -/
  initial : ∀ n, ∀ β < α, ∃ m, Agree β (d n) (f β m)
  /-- All earlier nodes have an extension. -/
  extend : ∀ β < α, ∀ m, ∃ n, Agree β (d n) (f β m)
  /-- At a successor level, realize all possible next letters. -/
  split : ∀ β, β ⋖ α → ∀ m k, ∃ n, Agree β (d n) (f β m) ∧ d n β = k
  /-- At a limit, each pair of new rows meets or avoids the prescribed family. -/
  generic : (∀ β, ¬ β ⋖ α) → (∃ β, β < α) → ∀ i j, i ≠ j →
    (∃ p ∈ S, (p.1.1 < α ∧ p.2.1 < α) ∧ On f p.1 (d i) ∧ On f p.2 (d j)) ∨
    ∃ u v : Node, (u.1 < α ∧ v.1 < α) ∧ (On f u (d i) ∧ On f v (d j)) ∧
      ∀ p ∈ S, ∀ u' v' : Node, u'.1 < α → v'.1 < α → Le f u u' → Le f v v' →
        Le f p.1 u' → ¬ Le f p.2 v'

private theorem On.congr {f f' : Ω₁ → Row} {u : Node} {x : Ω₁ → ℤ} (h : On f u x)
    (hf : f u.1 = f' u.1) : On f' u x := by
  rw [On, ← hf]
  exact h

private theorem Le.congr {f f' : Ω₁ → Row} {u v : Node} (h : Le f u v) (hu : f u.1 = f' u.1)
    (hv : f v.1 = f' v.1) : Le f' u v := by
  refine ⟨h.1, ?_⟩
  rw [← hv]
  exact h.2.congr hu

/-- The requirements only depend on earlier values. -/
theorem Stage.congr {S : Set (Node × Node)} {f f' : Ω₁ → Row} {α : Ω₁} {d : Row}
    (hf : ∀ β < α, f β = f' β) (h : Stage S f α d) : Stage S f' α d where
  initial n β hβ := hf β hβ ▸ h.initial n β hβ
  extend β hβ m := hf β hβ ▸ h.extend β hβ m
  split β hβ m k := hf β hβ.lt ▸ h.split β hβ m k
  generic h1 h2 i j hij := by
    rcases h.generic h1 h2 i j hij with ⟨p, hp, h3, h4, h5⟩ | ⟨u, v, h3, h4, h5⟩
    · exact .inl ⟨p, hp, h3, h4.congr (hf _ h3.1), h5.congr (hf _ h3.2)⟩
    · refine .inr ⟨u, v, h3, ⟨h4.1.congr (hf _ h3.1), h4.2.congr (hf _ h3.2)⟩,
        fun p hp u' v' hu' hv' h6 h7 h8 h9 => ?_⟩
      exact h5 p hp u' v' hu' hv' (h6.congr (hf _ h3.1).symm (hf _ hu').symm)
        (h7.congr (hf _ h3.2).symm (hf _ hv').symm)
        (h8.congr (hf _ (h8.1.trans_lt hu')).symm (hf _ hu').symm)
        (h9.congr (hf _ (h9.1.trans_lt hv')).symm (hf _ hv').symm)

/-- Successor rows append all possible integers. -/
theorem exists_successor {f : Ω₁ → Row} {S : Set (Node × Node)} {α β : Ω₁} (h : β ⋖ α)
    (hi : ∀ γ < β, ∀ n, ∃ m, Agree γ (f β n) (f γ m))
    (he : ∀ γ < β, ∀ m, ∃ n, Agree γ (f β n) (f γ m)) : ∃ d, Stage S f α d := by
  classical
  obtain ⟨e⟩ : Nonempty (ℕ ≃ ℕ × ℤ) := inferInstance
  let d : Row := fun n γ => if γ = β then (e n).2 else f β (e n).1 γ
  have hle {γ : Ω₁} (hγ : γ < α) : γ ≤ β := not_lt.mp fun h' => h.2 h' hγ
  have hd (n : ℕ) : Agree β (d n) (f β (e n).1) := fun γ hγ => ite_eq_right hγ.ne
  refine ⟨d, fun n γ hγ => ?_, fun γ hγ m => ?_, fun γ hγ m k => ?_, fun h' => (h' β h).elim⟩
  · rcases (hle hγ).eq_or_lt with rfl | hγ
    · exact ⟨_, hd n⟩
    · obtain ⟨m, hm⟩ := hi γ hγ (e n).1
      exact ⟨m, ((hd n).mono hγ.le).trans hm⟩
  · rcases (hle hγ).eq_or_lt with rfl | hγ
    · refine ⟨e.symm (m, 0), ?_⟩
      have := hd (e.symm (m, 0))
      rwa [e.apply_symm_apply] at this
    · obtain ⟨n, hn⟩ := he γ hγ m
      refine ⟨e.symm (n, 0), ?_⟩
      have := hd (e.symm (n, 0))
      rw [e.apply_symm_apply] at this
      exact (this.mono hγ.le).trans hn
  · obtain rfl : γ = β := (hle hγ.lt).eq_of_not_lt fun h' => hγ.2 h' h.lt
    refine ⟨e.symm (m, k), ?_, ?_⟩
    · have := hd (e.symm (m, k))
      rwa [e.apply_symm_apply] at this
    · simp only [d, ite_true, e.apply_symm_apply]

end TopologyByExample.OpenProblems.Resolved.FreeTree
