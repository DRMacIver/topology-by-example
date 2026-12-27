/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Statement
import TopologyByExample.Forcing.CohenSymmetry.Syntax
import TopologyByExample.Forcing.Definability.PureNotions

/-!
# A sentence expressing simultaneous splitting

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

universe u

namespace TopologyByExample.Forcing.SmallSplitting

open PureDelta0

/-- A nested ordered pair in a relation is a bounded test. -/
public theorem entry_def (p i n b : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Entry (ρ p) (ρ i) (ρ n) (ρ b)) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ z ∈ ρ p, ∃ u ∈ z, ∃ t ∈ u,
      t = ZFSet.pair (ρ i) (ρ n) ∧ z = ZFSet.pair t (ρ b)) :=
    bex p (bex 0 (bex 0 ((isPair (i + 3) (n + 3) 0).and (isPair 0 (b + 3) 2))))
  refine h.of_iff fun ρ ↦ ?_
  constructor
  · rintro ⟨z, hz, _, _, t, _, rfl, rfl⟩
    exact hz
  · intro hm
    let v := ZFSet.pair (ρ i) (ρ n)
    exact ⟨_, hm, {v}, ZFSet.mem_pair.mpr (.inl rfl), v, ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩

private theorem hit_def (F G x : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Hit (ρ F) (ρ G) (ρ x)) :=
  bex_ran F ((pair_mem (x + 1) 0 (F + 1)).and (bex 0 (mem 0 (G + 2))))

private theorem clean_def (w F L i : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Clean (ρ w) (ρ F) (ρ L) (ρ i)) :=
  ball L (ball_ran (F + 1) ((pair_mem 1 0 (F + 2)).imp
    (ball 0 (ball (w + 3) (ball_ran 1 (entry_def 2 (i + 5) 1 0).not)))))

private theorem capture_def (w κ B G P L : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Capture (ρ w) (ρ κ) (ρ B) (ρ G) (ρ P) (ρ L)) :=
  bex B ((ball (L + 1) ((mem 0 (P + 2)).iff (hit_def 1 (G + 2) 0))).and
    (ball (κ + 1) ((mem 0 (L + 2)).not.imp (clean_def (w + 2) 1 (L + 2) 0))))

private theorem image_def (G F L R n : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ImageAt (ρ G) (ρ F) (ρ L) (ρ R) (ρ n)) :=
  bex L ((pair_mem 0 (n + 1) (R + 1)).and (hit_def (F + 1) (G + 1) 0))

private theorem paint_def (G i n e : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Paint (ρ G) (ρ i) (ρ n) (ρ e)) :=
  bex G (entry_def 0 (i + 1) (n + 1) (e + 1))

private theorem split_def (w e G F L R i : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Split (ρ w) (ρ e) (ρ G) (ρ F) (ρ L) (ρ R) (ρ i)) := by
  have him := image_def.{u} (G + 2) (F + 2) (L + 2) (R + 2) 0
  have hp := paint_def.{u} (G + 2) (i + 2) 0 (e + 2)
  exact (ball w (bex (w + 1) ((mem 1 0).and him))).imp
    (ball w ((bex (w + 1) ((mem 1 0).and (him.and hp))).and
      (bex (w + 1) ((mem 1 0).and (him.and hp.not)))))

open CohenSymmetry (finite_def power_def)

private theorem covers_def (w κ E : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ Covers T (ρ w) (ρ κ) (ρ E)) :=
  PureFormula.all ((finite_def (w + 1) 0).imp
    ((subset 0 (κ + 1)).imp (ball (w + 1) (pair_mem 1 0 (E + 2)))).toPureFormula)

private theorem closed_def (w κ H L : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ Closed T (ρ w) (ρ κ) (ρ H) (ρ L)) :=
  PureFormula.all ((finite_def (w + 1) 0).imp
    ((subset 0 (L + 1)).imp (ball (w + 1) (ball (κ + 2)
      ((entry_def (H + 3) 2 1 0).imp (mem 0 (L + 3)))))).toPureFormula)

private theorem select_def (w κ E D B G : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      Select T (ρ w) (ρ κ) (ρ E) (ρ D) (ρ B) (ρ G)) := by
  have h := capture_def.{u} (w + 4) (κ + 4) (B + 4) (G + 4)
  exact PureFormula.all (PureFormula.all ((subset 1 (κ + 2)).toPureFormula.imp
    ((subset 0 (κ + 2)).toPureFormula.imp (PureFormula.all
      ((isFunc (E + 3) (κ + 3) 0).toPureFormula.imp
        (PureFormula.bex (D + 3) ((subset 0 (κ + 4)).toPureFormula.and
          ((PureFormula.hasInjectionIn 0 (w + 4)).and ((closed_def (w + 4) (κ + 4) 1 0).and
            ((h 3 0).and (h 2 0)).toPureFormula)))))))))

private theorem uniform_def (w e κ D B G : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      Uniform T (ρ w) (ρ e) (ρ κ) (ρ D) (ρ B) (ρ G)) :=
  PureFormula.all ((ball 0 (bex (κ + 2) (bex (w + 3) (isPair 1 0 2)))).toPureFormula.imp
    ((PureFormula.hasInjectionIn 0 (w + 1)).imp (PureFormula.ex ((PureFormula.hasInjectionIn 0 (w +
      2)).and
      (ball (D + 2) (ball (B + 3) (ball (κ + 4) ((mem 0 2).not.imp ((mem 0 3).not.imp
        ((clean_def (w + 5) 1 2 0).imp
          (split_def (w + 5) (e + 5) (G + 5) 1 2 4 0))))))).toPureFormula))))

private theorem principle_def : PureFormula (fun T : Set ZFSet.{u} ↦ fun _ ↦ Principle T) :=
  PureFormula.ex ((isOmega 0).toPureFormula.and
    (PureFormula.ex ((isEmpty 0).toPureFormula.and
      (PureFormula.ex ((power_def 2 0).and
        (PureFormula.ex (PureFormula.ex (PureFormula.ex (PureFormula.ex (PureFormula.ex
          ((PureFormula.hasInjectionIn 4 5).and ((PureFormula.hasInjectionIn 5 4).and
            ((covers_def 7 4 3).and ((select_def 7 4 3 2 1 0).and
              (uniform_def 7 6 4 2 1 0)))))))))))))))

open TransitiveModel

/-- Simultaneous splitting in any transitive model is expressed by one sentence. -/
public theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ N : Set ZFSet.{0}, ∀ [TransitiveModel N], (Satisfies N φ ↔ Principle N) := by
  obtain ⟨φ, hφ⟩ := principle_def.{0}.exists_formula
  exact ⟨_, isSentence_closeAll φ, fun N _ ↦
    realize_closeAll (nonempty (M := N)) φ.freeBound φ (Principle N)
      (hφ N trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem N)⟩

end TopologyByExample.Forcing.SmallSplitting
