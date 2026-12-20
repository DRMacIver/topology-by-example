/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer036
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# Trivial actions on the Stone–Čech remainder under PFA

Under PFA every autohomeomorphism of the remainder is induced by a bijection
between cofinite sets. Thus it preserves each Rudin–Keisler class, and every
sequence of sets admits a common upper bound modulo finite sets on which the
autohomeomorphism is trivial.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TrivialRemainderActions

open BetaNatAndUltrafilters Opit1SetTheoretic SpmAndArxivSurveys
open Solutions.PfaOca.AutConjugacy Solutions.PfaOca.Consequences

variable (h : SetTheory.PFA)

include h

private theorem mapBelow (g : BetaNatRemainder ≃ₜ BetaNatRemainder) (p : BetaNatRemainder) :
    IsRudinKeislerBelow (g p).val p.val := by
  obtain ⟨A, B, e, ha, _, he⟩ := trivial_of_pfa h g
  exact ⟨_, (val_apply_eq_map e ha he p).symm⟩

/-- TBE-OP-0193 has false premise under PFA. -/
theorem simple : NontrivialAutohomeoImpliesAutSimple := by
  rintro ⟨g, hg⟩
  exact (hg (trivial_of_pfa h g)).elim

/-- TBE-OP-1740 holds for every map under PFA. -/
theorem weak : WeaklyOneTrivialImpliesTrivial :=
  fun g _ => trivial_of_pfa h g

/-- TBE-OP-2144 requires a nontrivial map. -/
theorem prime : ¬ NontrivialAutohomeoWithFinitePrimeIdeals := by
  rintro ⟨⟨g, hg⟩, _⟩
  exact hg (trivial_of_pfa h g)

/-- TBE-OP-2155 requires a nontrivial generator. -/
theorem generators : ¬ HartVanMillFiniteNonzeroGeneratorsAutBetaNatOverTriv := by
  rintro ⟨F, _, ⟨g, _, hg⟩, _⟩
  exact hg (trivial_of_pfa h g)

/-- TBE-OP-2559 has false premise since every map is trivial on a cofinite set. -/
theorem totally : HartVanMillTotallyNontrivialImpliesAutSimple := by
  rintro ⟨g, hg⟩
  obtain ⟨A, B, e, ha, _, he⟩ := trivial_of_pfa h g
  have hi : A.Infinite := by
    intro hf
    exact infinite_univ (α := ℕ) (by simpa using hf.union ha)
  exact (hg A hi ⟨extend e, injOn_extend e, fun U _ => val_apply_eq_map e ha he U⟩).elim

/-- TBE-OP-3011 requires a nontrivial map. -/
theorem cardinal : ¬ HartVanMillAllAutohomeosWeaklyKappaTrivial := by
  rintro ⟨κ, _, _, ⟨g, hg⟩, _⟩
  exact hg (trivial_of_pfa h g)

/-- TBE-OP-3733 holds since a cofinite set bounds every family modulo finite sets. -/
theorem ideal : SomewhereTrivialImpliesTrivialityIdealPIdeal := by
  intro _ g S _
  obtain ⟨A, B, e, ha, _, he⟩ := trivial_of_pfa h g
  exact ⟨A, fun n => ha.subset (fun _ hx => hx.2),
    extend e, injOn_extend e, fun U _ => val_apply_eq_map e ha he U⟩

/-- TBE-OP-4250 requires a nontrivial map. -/
theorem allWeak : ¬ HartVanMillAllAutohomeosKappaWeaklyTrivial := by
  rintro ⟨⟨g, hg⟩, _⟩
  exact hg (trivial_of_pfa h g)

/-- TBE-OP-4506 requires a nontrivial map. -/
theorem quasi : ¬ HartVanMillAllAutohomeosKappaQuasiTrivial := by
  rintro ⟨⟨g, hg⟩, _⟩
  exact hg (trivial_of_pfa h g)

/-- TBE-OP-4617 requires some map to move points outside their Rudin–Keisler class. -/
theorem proper : ¬ HartVanMillWeaklyTrivialProperInQuasiTrivial := by
  rintro ⟨κ, hκ, _, _, _, g, hg⟩
  have he : {p : BetaNatRemainder | ¬ (IsRudinKeislerBelow p.val (g p).val ∧
      IsRudinKeislerBelow (g p).val p.val)} = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    exact fun p hn => hn ⟨by simpa using mapBelow h g.symm (g p), mapBelow h g p⟩
  rw [he, Cardinal.mk_eq_zero] at hg
  exact Cardinal.aleph0_pos.not_ge (hκ.trans hg)

end TopologyByExample.OpenProblems.Resolved.TrivialRemainderActions
