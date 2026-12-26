/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UnseparatedSteps.Basic
public import TopologyByExample.Forcing.TightnessKept.Internal
import TopologyByExample.Forcing.InternalForms.Alephs
import TopologyByExample.Forcing.InternalForms.Codes

/-!
# Two classes of steps of a tower in a transitive model

We state for a transitive model of ZFC that every increasing `ω₁`-tower has two classes of steps
with disjoint intervals which no set of natural numbers separates. We express this by a closed
sentence of set theory, and we show that in the universe of all sets the statement has its usual
meaning.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The step of `A` from `α` to `β` is almost contained in `W`. -/
@[expose] def StepIn (A α β W : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → ZFSet.pair β n ∈ A ∧ ZFSet.pair α n ∉ A → n ∈ W

/-- The step of `A` from `α` to `β` is almost disjoint from `W`. -/
@[expose] def StepOut (A α β W : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → ZFSet.pair β n ∈ A ∧ ZFSet.pair α n ∉ A → n ∉ W

/-- The sets `S` and `T` contain pairs `α < β` of members of `o`, and the intervals `(α, β]` for
pairs in `S` are disjoint from those for pairs in `T`. -/
@[expose] def AreClasses (o S T : ZFSet.{u}) : Prop :=
  (∀ α ∈ o, ∀ β ∈ o, ZFSet.pair α β ∈ S → α ∈ β) ∧
    (∀ α ∈ o, ∀ β ∈ o, ZFSet.pair α β ∈ T → α ∈ β) ∧
    ∀ α ∈ o, ∀ β ∈ o, ∀ γ ∈ o, ∀ δ ∈ o, ZFSet.pair α β ∈ S → ZFSet.pair γ δ ∈ T →
      γ ∉ β ∨ α ∉ δ

/-- The set `W` separates the steps of `A` for the pairs in `S` from those for the pairs in
`T`. -/
@[expose] def SeparatesSteps (o A S T W : ZFSet.{u}) : Prop :=
  (∀ α ∈ o, ∀ β ∈ o, ZFSet.pair α β ∈ S → StepIn A α β W) ∧
    ∀ α ∈ o, ∀ β ∈ o, ZFSet.pair α β ∈ T → StepOut A α β W

/-- In the model `M` every increasing `ω₁`-tower has two classes of steps with disjoint intervals
which no set separates. -/
@[expose] def UnseparatedStepsIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ A ∈ M, IsIncreasingTowerOn (aleph1In M) A → ∃ S ∈ M, ∃ T ∈ M,
    AreClasses (aleph1In M) S T ∧ ∀ W ∈ M, ¬ SeparatesSteps (aleph1In M) A S T W

section Syntax

open PureDelta0

private theorem areClasses_def (o S T : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ AreClasses (ρ o) (ρ S) (ρ T)) :=
  (ball o (ball (o + 1) ((pair_mem 1 0 (S + 2)).imp (mem 1 0)))).and
    ((ball o (ball (o + 1) ((pair_mem 1 0 (T + 2)).imp (mem 1 0)))).and
      (ball o (ball (o + 1) (ball (o + 2) (ball (o + 3) ((pair_mem 3 2 (S + 4)).imp
        ((pair_mem 1 0 (T + 4)).imp ((mem 1 2).not.or (mem 3 0).not))))))))

private def SepAt (w o A S T W : ZFSet.{u}) : Prop :=
  (∀ α ∈ o, ∀ β ∈ o, ZFSet.pair α β ∈ S → ∃ k ∈ w, ∀ n ∈ w, k ∈ n →
      ZFSet.pair β n ∈ A ∧ ZFSet.pair α n ∉ A → n ∈ W) ∧
    ∀ α ∈ o, ∀ β ∈ o, ZFSet.pair α β ∈ T → ∃ k ∈ w, ∀ n ∈ w, k ∈ n →
      ZFSet.pair β n ∈ A ∧ ZFSet.pair α n ∉ A → n ∉ W

private theorem sepAt_def (w o A S T W : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    SepAt (ρ w) (ρ o) (ρ A) (ρ S) (ρ T) (ρ W)) :=
  (ball o (ball (o + 1) ((pair_mem 1 0 (S + 2)).imp (bex (w + 2) (ball (w + 3) ((mem 1 0).imp
      (((pair_mem 2 0 (A + 4)).and (pair_mem 3 0 (A + 4)).not).imp (mem 0 (W + 4))))))))).and
    (ball o (ball (o + 1) ((pair_mem 1 0 (T + 2)).imp (bex (w + 2) (ball (w + 3) ((mem 1 0).imp
      (((pair_mem 2 0 (A + 4)).and (pair_mem 3 0 (A + 4)).not).imp (mem 0 (W + 4)).not)))))))

private def Classes (M : Set ZFSet.{u}) (_ o _ w : ZFSet.{u}) : Prop :=
  ∀ A ∈ M, TowerAt w o A → ∃ S ∈ M, ∃ T ∈ M, AreClasses o S T ∧ ∀ W ∈ M, ¬ SepAt w o A S T W

private theorem classes_def : PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦
    Classes M (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
  .all ((towerAt_def 4 2 0).toPureFormula.imp (.ex (.ex ((areClasses_def 4 1 0).toPureFormula.and
    (.all (sepAt_def 7 5 3 2 1 0).not.toPureFormula)))))

/-- A closed sentence says in every transitive model that increasing `ω₁`-towers have two classes
of steps which no set separates. -/
theorem UnseparatedStepsIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ UnseparatedStepsIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph2 classes_def
  exact ⟨φ, h, fun M _ ↦ hφ M⟩

end Syntax

section Universe

open Set Cardinal UniverseCode CompactHausdorff OrdinalCombinatorics

private noncomputable abbrev W : UniverseCode OmegaOne (aleph1In (univ : Set ZFSet.{0})) :=
  UniverseCode.ord aleph1In_univ

private noncomputable abbrev V := (univ : Set ZFSet.{0})

/-- In the universe of all sets the internal statement says that increasing `ω₁`-towers have two
classes of steps which no set separates. -/
theorem UnseparatedStepsIn.univ_iff :
    UnseparatedStepsIn (Set.univ : Set ZFSet.{0}) ↔ UnseparatedSteps := by
  refine W.all_rel_iff nat fun A ↦ imp_congr tower_iff (W.ex_rel_iff W fun S ↦
    W.ex_rel_iff W fun T ↦ ?_)
  have hall {P : ZFSet.{0} → ZFSet.{0} → Prop} :
      (∀ α ∈ aleph1In V, ∀ β ∈ aleph1In V, P α β) ↔ ∀ α β, P (W.enc α) (W.enc β) :=
    W.all_iff.trans (forall_congr' fun _ ↦ W.all_iff)
  have hlt {R : ZFSet.{0}} : (∀ α ∈ aleph1In V, ∀ β ∈ aleph1In V, ZFSet.pair α β ∈ R → α ∈ β) ↔
      ∀ α β, β ∈ W.rel W R α → α < β :=
    hall.trans (forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦ ord_mem_ord)
  have hd : (∀ α ∈ aleph1In V, ∀ β ∈ aleph1In V, ∀ γ ∈ aleph1In V, ∀ δ ∈ aleph1In V,
      ZFSet.pair α β ∈ S → ZFSet.pair γ δ ∈ T → γ ∉ β ∨ α ∉ δ) ↔
        ∀ α β γ δ, β ∈ W.rel W S α → δ ∈ W.rel W T γ → β ≤ γ ∨ δ ≤ α :=
    hall.trans (forall₂_congr fun _ _ ↦ hall.trans (forall₂_congr fun _ _ ↦
      imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
        or_congr ((not_congr ord_mem_ord).trans not_lt) ((not_congr ord_mem_ord).trans not_lt)))
  have hw : (∀ Z ∈ V, ¬ SeparatesSteps (aleph1In V) A S T Z) ↔ ∀ Z : Set ℕ,
      ¬((∀ α β, β ∈ W.rel W S α → ((W.rel nat A β \ W.rel nat A α) \ Z).Finite) ∧
        ∀ α β, β ∈ W.rel W T α → ((W.rel nat A β \ W.rel nat A α) ∩ Z).Finite) := by
    refine nat.all_preim_iff fun Z ↦ not_congr (and_congr ?_ ?_)
    · exact hall.trans (forall₂_congr fun α β ↦ imp_congr_right fun _ ↦ nat_almost_imp_iff)
    · refine hall.trans (forall₂_congr fun α β ↦ imp_congr_right fun _ ↦ nat_almost_imp_iff.trans
        (iff_of_eq (congrArg Set.Finite (Set.ext fun n ↦ ?_))))
      exact and_congr_right fun _ ↦ not_not
  exact (and_congr (and_congr hlt (and_congr hlt hd)) hw).trans (by simp only [and_assoc])

end Universe

end TopologyByExample.Forcing
