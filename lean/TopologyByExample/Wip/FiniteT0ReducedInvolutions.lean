/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.MapSearchCode

/-!
# Certifying commutativity by checking squares

If every automorphism squares to the identity, so does every product of two
automorphisms. Thus the two factors commute. Checking this criterion takes
one pass through the accepted maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.MapSearch

/-- Whether each accepted map squares to the identity. -/
def Problem.acceptedInvolutions (P : Problem) : Bool :=
  P.accepted.all fun g ↦ natAll (fun i ↦ Nat.beq (getL g (getL g i)) i) P.n

namespace Code

open Problem

theorem orderAutomorphismsCommute_of_involutions {c : Code} {P : Problem}
    (hm : P.Matches c = true) {tokens : List ℕ} (h : P.run P.degreeState tokens = true)
    (hs : P.strict = true) (hi : P.acceptedInvolutions = true) :
    OrderAutomorphismsCommute c.Space := by
  have square (σ : Equiv.Perm c.Space) (hσ : PreservesOrder σ) (a : c.Space) : σ (σ a) = a := by
    obtain ⟨g, hg, he⟩ := exists_accepted_of_run h (isModel_of_matches hm) hs rfl hσ
    have := natAll_sound (List.all_eq_true.mp hi g hg) (codeEquiv hm a) (codeEquiv hm a).isLt
    rw [Nat.beq_eq, ← he, ← he, Fin.val_inj, Equiv.apply_eq_iff_eq] at this
    exact this
  intro σ τ hσ hτ a
  have hστ : PreservesOrder (τ.trans σ) := fun x y ↦ (hσ _ _).trans (hτ x y)
  have hprod : σ (τ (σ (τ (τ a)))) = τ a := square _ hστ (τ a)
  rw [square τ hτ] at hprod
  exact σ.injective (by rw [square σ hσ, hprod])

end Code

end TopologyByExample.FinitePoset.MapSearch
