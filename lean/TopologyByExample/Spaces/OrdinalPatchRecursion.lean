/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchBasic

/-!
# Extending a coherent initial segment

The label table and the patches are constructed in two recursions.
In either case admissibility of an entry depends only on earlier entries.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.Construction

theorem recursion {X : OmegaOne → Type} (d : ∀ a, X a)
    (P : (∀ a, X a) → ∀ a, X a → Prop)
    (congr : ∀ {F G a x}, (∀ b < a, F b = G b) → P F a x → P G a x)
    (step : ∀ F a, (∀ b < a, P F b (F b)) → ∃ x, P F a x) :
    ∃ F, ∀ a, P F a (F a) := by
  classical
  have hex (a) (F : ∀ a, X a) : ∃ x, (∀ b < a, P F b (F b)) → P F a x := by
    by_cases h : ∀ b < a, P F b (F b)
    · obtain ⟨x, hx⟩ := step F a h
      exact ⟨x, fun _ ↦ hx⟩
    exact ⟨d a, fun he ↦ (h he).elim⟩
  choose f hf using hex
  let nextEntry (a) (g : ∀ b, b < a → X b) : X a :=
    f a (fun b ↦ if h : b < a then g b h else d b)
  let F : ∀ a, X a := wellFounded_lt.fix nextEntry
  refine ⟨F, fun a ↦ ?_⟩
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    let G (b) : X b := if _ : b < a then F b else d b
    have he (b) (hb : b < a) : G b = F b := dite_eq_left hb
    have hg (b) (hb : b < a) : P G b (G b) := by
      rw [he b hb]
      exact congr (fun c hc ↦ (he c (hc.trans hb)).symm) (ih b hb)
    have ha : F a = f a G := WellFounded.fix_eq _ _ _
    rw [ha]
    exact congr he (hf a G hg)

end TopologyByExample.OrdinalPatches.Construction
