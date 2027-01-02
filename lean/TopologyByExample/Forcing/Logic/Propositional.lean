/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Deduction

/-!
# Propositional rules derived in the project calculus

These lemmas only combine existing Hilbert rules. In particular,
temporary open hypotheses appear to the left of an implication.
Existential elimination will never discharge a free variable that is
still present in an assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open ZFFormula

variable {T : ZFFormula → Prop} {p q r : ZFFormula}


namespace Provable

theorem weaken (h : Provable T q) (p : ZFFormula) : Provable T (p.imp q) :=
  .mp (.propK _ _) h

theorem under (h : Provable T (p.imp (q.imp r))) (k : Provable T (p.imp q)) :
    Provable T (p.imp r) :=
  .mp (.mp (.propS p q r) h) k

theorem chain (h : Provable T (p.imp q)) (k : Provable T (q.imp r)) :
    Provable T (p.imp r) :=
  (k.weaken p).under h

theorem self (p : ZFFormula) : Provable T (p.imp p) :=
  under (.propK p (p.imp p)) (.propK p p)

theorem conj (h : Provable T (p.imp q)) (k : Provable T (p.imp r)) :
    Provable T (p.imp (q.and r)) :=
  (h.chain (.andIntro q r)).under k

/-- Discharge the second half of a conjunction. -/
theorem curry (h : Provable T ((p.and q).imp r)) : Provable T (p.imp (q.imp r)) :=
  chain (.andIntro p q) (.mp (.propS q (p.and q) r) (h.weaken q))

theorem flip (h : Provable T ((p.and q).imp r)) : Provable T (q.imp (p.imp r)) :=
  (chain (conj (.andElimR q p) (.andElimL q p)) h).curry

theorem absurd (h : Provable T (p.imp q)) (k : Provable T (p.imp q.not)) :
    Provable T (p.imp r) :=
  ((k.chain (.propK _ r.not)).chain (.propContra r q)).under h

theorem reductio (h : Provable T (p.not.imp bot)) : Provable T p :=
  .mp (.mp (.propContra p top) h) (.eqRefl 0)

theorem by_cases (h : Provable T ((p.and q.not).imp bot)) : Provable T (p.imp q) :=
  (h.curry.chain (.propContra q top)).under ((eqRefl 0).weaken p)

end Provable

namespace Henkin

/-- The finite condition p is consistent with the theory T. -/
def Viable (T : ZFFormula → Prop) (p : ZFFormula) : Prop := ¬ Provable T (p.imp bot)

theorem Viable.alt (h : Viable T p) (hn : ¬ Viable T (p.and q)) : Viable T (p.and q.not) :=
  fun k => h (((Provable.self p).conj k.by_cases).chain (Classical.not_not.mp hn))

theorem Viable.compatible (h : Viable T p) (k : Provable T (p.imp q)) :
    ¬ Provable T (p.imp q.not) := fun n => h (k.absurd n)

end Henkin

end TopologyByExample.Forcing
