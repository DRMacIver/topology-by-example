/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.StepClass
public import TopologyByExample.Theorems.MaltsevCompact.K.StepParam
public import TopologyByExample.Theorems.MaltsevCompact.K.LinearIndex

/-!
# The index of a polynomial clutch

Companion linearization lowers the degree without changing either
the forward solution space or the K class. In degree one the impulse
response gives the desired vector bundle and its Bott formula.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

namespace Poly

variable (T : Poly χ E F)

/-- The forward solutions form an equivariant vector bundle and its Bott
class is the symbol of the polynomial. -/
theorem index {d : ℕ} (h : T.Degree d) {a : Clutch χ E F} (ha : T.Matches a) :
    ∃ P, Nonempty (T.Param P) ∧ symbol a = bott χ (k P) := by
  suffices ∀ n : ℕ, ∀ {E F : Bundle X} (U : Poly χ E F), U.Degree (n + 1) →
      ∀ {b : Clutch χ E F}, U.Matches b →
      ∃ P, Nonempty (U.Param P) ∧ symbol b = bott χ (k P) from
    this d T (h.mono (Nat.le_succ _)) ha
  intro n
  induction n with
  | zero =>
    intro E F U hu b e
    exact U.linear_index hu e
  | succ n ih =>
    intro E F U hu b e
    obtain ⟨c, hc, he⟩ := U.step_clutch e
    obtain ⟨P, ⟨q⟩, hp⟩ := ih U.step (U.step_degree hu) hc
    exact ⟨P, ⟨U.ofStep q⟩, he.symm.trans hp⟩

end Poly

end TopologyByExample.MaltsevCompact.K
