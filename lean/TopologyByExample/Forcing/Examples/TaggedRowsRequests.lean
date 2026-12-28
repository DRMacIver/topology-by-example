/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.TaggedRowsFormulas
public import TopologyByExample.Forcing.Definability.PureNotions

/-!
# Formulas for density requirements on countable assignments

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.TaggedRows

open _root_.TopologyByExample.Forcing.ThinBranch

open PureDelta0

theorem refutes_def (w I D P L Z q : ℕ) : PureFormula (fun T : Set ZFSet.{0} ↦ fun ρ ↦
    Refutes T (ρ w) (ρ I) (ρ D) (ρ P) (ρ L) (ρ Z) (ρ q)) :=
  PureFormula.bex D (PureFormula.all ((subset 0 (I + 2)).toPureFormula.imp
    ((PureFormula.hasInjectionIn 0 (w + 2)).imp (PureFormula.ex
      ((dense_def (P + 3) (L + 3) 0).and (ball 0
        ((compatible_def (P + 4) (L + 4) (q + 4) 0).imp (bex (I + 4)
          ((mem 0 3).not.and (assignment_def (Z + 5) 1 4 0)))))).toPureFormula))))

theorem copies_def (I D P L B q R S : ℕ) : PureFormula (fun T : Set ZFSet.{0} ↦ fun ρ ↦
    Copies T (ρ I) (ρ D) (ρ P) (ρ L) (ρ B) (ρ q) (ρ R) (ρ S)) :=
  PureFormula.ball D (PureFormula.ex
    ((dense_def (P + 2) (L + 2) 0).and (ball 0
      ((compatible_def (P + 3) (L + 3) (q + 3) 0).imp
        (bex (R + 3) (bex (I + 4) (ball (P + 5)
          ((pair_mem 0 3 (L + 6)).imp (ball (S + 6)
            ((assignment_def (B + 7) 1 6 0).iff
              ((assignment_def (B + 7) 1 3 0).and (mem 0 2))))))))))).toPureFormula)

theorem capturing_def (w I D P L B : ℕ) : PureFormula (fun T : Set ZFSet.{0} ↦ fun ρ ↦
    Capturing T (ρ w) (ρ I) (ρ D) (ρ P) (ρ L) (ρ B)) :=
  PureFormula.all (PureFormula.ex ((dense_def (P + 2) (L + 2) 0).toPureFormula.and
    (PureFormula.ball 0
      ((refutes_def (w + 3) (I + 3) (D + 3) (P + 3) (L + 3) 2 0).or
        (PureFormula.ex ((subset 0 (D + 4)).toPureFormula.and
          ((PureFormula.hasInjectionIn 0 (w + 4)).and
            (PureFormula.ex ((subset 0 (I + 5)).toPureFormula.and
              ((PureFormula.hasInjectionIn 0 (w + 5)).and
                ((controlled_def (I + 5) (P + 5) (L + 5) 4 2 1 0).toPureFormula.and
                  (copies_def (I + 5) (D + 5) (P + 5) (L + 5) (B + 5) 2 1 0))))))))))))

end TopologyByExample.Forcing.TaggedRows
