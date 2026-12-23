/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.InternalForms.Codes
public import TopologyByExample.Theorems.BorelGuesses.Principle
import TopologyByExample.Axioms.Independence.Club
import TopologyByExample.Forcing.InternalForms.Alephs
import TopologyByExample.Forcing.LindelofCones.Syntax
import TopologyByExample.Theorems.BorelGuesses.Evaluation

/-!
# The principle that Borel guesses are missed in a transitive model

A sequence of `ω₁` Borel sets of reals is given by a relation `C` on `ω₁` and a function `f` from
`ω₁` to `ω₁`. The relation is a system of equations, which determines a set `v` of countable
ordinals from the set of its finite members, and the `γ`-th Borel set consists of the reals for
which `f γ` belongs to `v`. In this form the principle that Borel guesses are missed makes sense in
every transitive model. We express it by a closed sentence of set theory, and we show that in the
universe of all sets it is the original principle.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PureDelta0

/-- The set `v` solves the equations given by the relation `C`: each member `a` of `W` outside `w`
belongs to `v` if and only if some member `c` of `a` with `(c, a)` in `C` does not belong to
`v`. -/
@[expose] def SolvesEquations (W w C v : ZFSet.{u}) : Prop :=
  ∀ a ∈ W, a ∉ w → (a ∈ v ↔ ∃ c ∈ a, ZFSet.pair c a ∈ C ∧ c ∉ v)

/-- **Borel guesses are missed** in the model `M`. For each relation `C` and each function `f` from
`ω₁` to `ω₁` there is a set `A` of countable ordinals such that, for each solution `v` of the
equations given by `C`, some `γ` belongs to just one of the set `A` and the preimage of `v` under
`f`. -/
@[expose] def BorelGuessesMissedIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ C ∈ M, ∀ f ∈ M, ZFSet.IsFunc (aleph1In M) (aleph1In M) f → ∃ A ∈ M, A ⊆ aleph1In M ∧
    ∀ v ∈ M, v ⊆ aleph1In M → SolvesEquations (aleph1In M) ZFSet.omega C v →
      ∃ γ ∈ aleph1In M, ∃ δ ∈ aleph1In M, ZFSet.pair γ δ ∈ f ∧ ¬ (γ ∈ A ↔ δ ∈ v)

private theorem solvesEquations_def (W w C v : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ SolvesEquations (ρ W) (ρ w) (ρ C) (ρ v)) :=
  ball W ((mem 0 (w + 1)).not.imp ((mem 0 (v + 1)).iff
    (bex 0 ((pair_mem 0 1 (C + 2)).and (mem 0 (v + 2)).not))))

/-- A closed sentence expresses in each transitive model that Borel guesses are missed. -/
theorem BorelGuessesMissedIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ BorelGuessesMissedIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph1
    (P := fun T W w ↦ ∀ C ∈ T, ∀ f ∈ T, ZFSet.IsFunc W W f → ∃ A ∈ T, A ⊆ W ∧
      ∀ v ∈ T, v ⊆ W → SolvesEquations W w C v →
        ∃ γ ∈ W, ∃ δ ∈ W, ZFSet.pair γ δ ∈ f ∧ ¬ (γ ∈ A ↔ δ ∈ v))
    (.all (.all ((isFunc 2 2 0).toPureFormula.imp (.ex ((subset 0 3).toPureFormula.and
      (.all ((subset 0 4).imp ((solvesEquations_def 4 5 3 0).imp (bex 4 (bex 5
        ((pair_mem 1 0 4).and ((mem 1 3).iff (mem 0 2)).not))))).toPureFormula))))))
  exact ⟨φ, h, fun M _ ↦ hφ M⟩

/-! ### The interpretation in the universe -/

open Set OrdinalCombinatorics UniverseCode

private noncomputable def codeW : UniverseCode OmegaOne (aleph1In (univ : Set ZFSet.{0})) :=
  ord (o := omegaOneOrd) aleph1In_univ_eq_omegaOneOrd

/-- In the universe of all sets the internal principle says that Borel guesses are missed. -/
theorem borelGuessesMissedIn_univ_iff :
    BorelGuessesMissedIn (univ : Set ZFSet.{0}) ↔ BorelGuessesMissed := by
  -- the finite ordinals
  have hfin (n : ℕ) : ∃ a : OmegaOne, codeW.enc a = zfNat n :=
    (codeW.mem_iff _).mp (omega_subset_aleph1In (zfNat_mem_omega n))
  choose F hF using hfin
  have hFi : Function.Injective F := fun m n h ↦
    zfNat_injective ((hF m).symm.trans ((congrArg codeW.enc h).trans (hF n)))
  have hFr (a : OmegaOne) : codeW.enc a ∈ ZFSet.omega ↔ a ∈ range F := by
    rw [mem_omega_iff]
    constructor
    · rintro ⟨n, hn⟩
      exact ⟨n, codeW.inj ((hF n).trans hn.symm)⟩
    · rintro ⟨n, rfl⟩
      exact ⟨n, hF n⟩
  rw [BorelGuesses.borelGuessesMissed_iff hFi, BorelGuessesMissedIn]
  have hsol (C : ZFSet.{0}) (v : Set OmegaOne) :
      SolvesEquations (aleph1In univ) ZFSet.omega C (codeW.subsetCode v) ↔
        BorelGuesses.IsSolution (range F) (fun c a ↦ a ∈ codeW.rel codeW C c) v := by
    refine codeW.all_iff.trans (forall_congr' fun a ↦ imp_congr (hFr a).not
      (iff_congr codeW.enc_mem (ex_mem_ord.trans (exists_congr fun c ↦
        and_congr_right fun _ ↦ and_congr Iff.rfl (not_congr codeW.enc_mem)))))
  have hC (Q : (OmegaOne → OmegaOne → Prop) → Prop) :
      (∀ C, Q C) ↔ ∀ C : OmegaOne → Set OmegaOne, Q fun c a ↦ a ∈ C c :=
    ⟨fun h C ↦ h _, fun h C ↦ h fun c ↦ {a | C c a}⟩
  rw [hC]
  refine codeW.all_rel_iff codeW (Q := fun C ↦ ∀ f : OmegaOne → OmegaOne, ∃ A : Set OmegaOne,
    ∀ v, BorelGuesses.IsSolution (range F) (fun c a ↦ a ∈ C c) v →
      ∃ γ, ¬ (γ ∈ A ↔ f γ ∈ v)) fun C ↦ ?_
  refine (forall_congr' fun f ↦ forall_prop_of_true (mem_univ f)).trans
    ((codeW.all_graph_iff codeW).trans (forall_congr' fun f ↦ ?_))
  refine codeW.ex_sub_iff.trans (exists_congr fun A ↦ ?_)
  refine codeW.all_sub_iff.trans (forall_congr' fun v ↦ imp_congr (hsol C v) ?_)
  refine codeW.ex_iff.trans (exists_congr fun γ ↦ codeW.ex_iff.trans ?_)
  simp only [pair_mem_graph, enc_mem, exists_eq_left']

end TopologyByExample.Forcing
