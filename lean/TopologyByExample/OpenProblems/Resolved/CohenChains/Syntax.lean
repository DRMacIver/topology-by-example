/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Syntax
import all TopologyByExample.OpenProblems.Resolved.CohenCompacta.Syntax
import TopologyByExample.Forcing.CohenSymmetry.Syntax
import TopologyByExample.Forcing.Definability.PureNotions

/-!
# Splitting finite intersections outside countable supports

A real has a name that reads only countably many rows. A row outside
the supports of a finite family of names splits their intersection
whenever it is infinite. We express this as a sentence using the
membership and colouring relations of the Cohen compacta construction.

This file adapts the Cohen compacta arguments written by Codex (OpenAI's AI model) working
under the direction of Deklan Webster. This file was written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenMeets

open TransitiveModel SmallSplitting

/-- Every real is read by a name that omits all but countably many rows. -/
def Reads (T : Set ZFSet.{u}) (w κ B G : ZFSet.{u}) : Prop :=
  ∀ A ∈ T, A ⊆ w → ∃ F ∈ B, (∀ n ∈ w, n ∈ A ↔ Hit F G n) ∧
    ∃ S ∈ T, HasInjectionIn T S w ∧ ∀ i ∈ κ, i ∉ S → Clean w F w i

/-- Splitting the intersection read from a family of names. -/
def Splits (w e G D i : ZFSet.{u}) : Prop :=
  (∀ m ∈ w, ∃ n ∈ w, m ∈ n ∧ ∀ F ∈ D, Hit F G n) → ∀ m ∈ w,
    (∃ n ∈ w, m ∈ n ∧ (∀ F ∈ D, Hit F G n) ∧ Paint G i n e) ∧
    (∃ n ∈ w, m ∈ n ∧ (∀ F ∈ D, Hit F G n) ∧ ¬ Paint G i n e)

/-- Every finite meet is split by the rows omitted by all its names. -/
def Meets (T : Set ZFSet.{u}) (w e κ B G : ZFSet.{u}) : Prop :=
  ∀ D ∈ T, FiniteAt T w D → D ⊆ B → ∀ i ∈ κ,
    (∀ F ∈ D, Clean w F w i) → Splits w e G D i

/-- There are at least continuum many rows with these properties. -/
def RowsIn (T : Set ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ e ∈ T, e = ∅ ∧
    ∃ V ∈ T, (∀ b ∈ T, b ∈ V ↔ b ⊆ w) ∧
      ∃ κ ∈ T, ∃ B ∈ T, ∃ G ∈ T, HasInjectionIn T V κ ∧ Reads T w κ B G ∧ Meets T w e κ B G

open PureDelta0
open CohenSymmetry (finite_def power_def)

private theorem reads_def (w κ B G : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ Reads T (ρ w) (ρ κ) (ρ B) (ρ G)) :=
  PureFormula.all ((subset 0 (w + 1)).toPureFormula.imp (PureFormula.bex (B + 1)
    ((ball (w + 2) ((mem 0 2).iff (hit_def 1 (G + 3) 0))).toPureFormula.and
      (PureFormula.ex ((PureFormula.hasInjectionIn 0 (w + 3)).and
        (ball (κ + 3) ((mem 0 1).not.imp (clean_def (w + 4) 2 (w + 4) 0))).toPureFormula)))))

private theorem splits_def (w e G D i : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Splits (ρ w) (ρ e) (ρ G) (ρ D) (ρ i)) := by
  have ht := ball (D + 2) (hit_def.{u} 0 (G + 3) 1)
  have hp := paint_def.{u} (G + 2) (i + 2) 0 (e + 2)
  exact (ball w (bex (w + 1) ((mem 1 0).and ht))).imp
    (ball w ((bex (w + 1) ((mem 1 0).and (ht.and hp))).and
      (bex (w + 1) ((mem 1 0).and (ht.and hp.not)))))

private theorem meets_def (w e κ B G : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ Meets T (ρ w) (ρ e) (ρ κ) (ρ B) (ρ G)) :=
  PureFormula.all ((finite_def (w + 1) 0).imp
    ((subset 0 (B + 1)).imp (ball (κ + 1)
      ((ball 1 (clean_def (w + 3) 0 (w + 3) 1)).imp
        (splits_def (w + 2) (e + 2) (G + 2) 1 0)))).toPureFormula)

private theorem rows_def : PureFormula (fun T : Set ZFSet.{u} ↦ fun _ ↦ RowsIn T) :=
  PureFormula.ex ((isOmega 0).toPureFormula.and
    (PureFormula.ex ((isEmpty 0).toPureFormula.and
      (PureFormula.ex ((power_def 2 0).and
        (PureFormula.ex (PureFormula.ex (PureFormula.ex ((PureFormula.hasInjectionIn 3 2).and
          ((reads_def 5 2 1 0).and (meets_def 5 4 2 1 0)))))))))))

/-- A sentence expressing finite-intersection splitting in transitive models. -/
theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ N : Set ZFSet.{0}, ∀ [TransitiveModel N], (Satisfies N φ ↔ RowsIn N) := by
  obtain ⟨φ, hφ⟩ := rows_def.{0}.exists_formula
  exact ⟨_, isSentence_closeAll φ, fun N _ ↦
    realize_closeAll (nonempty (M := N)) φ.freeBound φ (RowsIn N)
      (hφ N trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem N)⟩

end TopologyByExample.Forcing.CohenMeets
