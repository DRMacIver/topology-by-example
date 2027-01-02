/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingRules

/-!
# Soundness of first-order deduction for forcing

An arbitrary theory of open or closed formulas may be used. A forcing
proof of its axioms at p suffices to replay every derivation at p.
The proof is by induction on the derivation, with no generic filter,
countability requirement, or maximal principle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open MembershipModel

namespace NameModel

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P}
  {p q r : P.Condition} {φ ψ : ZFFormula} {ρ σ : Nat → S.Name}

variable {T U : ZFFormula → Prop}

theorem ForcesTheory.mono (h : S.ForcesTheory p T) (hle : P.le q p) : S.ForcesTheory q T :=
  fun φ hφ => (h φ hφ).mono hle

/-- Replay a first-order proof at one condition. -/
theorem ForcesTheory.sound (h : S.ForcesTheory p T) (d : Provable T φ) : S.Forces p φ := by
  induction d with
  | ax ha => exact h _ ha
  | mp _ _ ih ik => exact ih.mp ik
  | propK _ _ =>
    intro ρ
    exact force_imp.mpr fun _ _ ha => force_imp.mpr fun _ hr _ => ha.mono hr
  | propS _ _ _ =>
    intro ρ
    refine force_imp.mpr fun q _ h₁ => force_imp.mpr fun r hr h₂ =>
      force_imp.mpr fun s hs h₃ => ?_
    exact ((h₁.mono (P.trans hs hr)).mp h₃).mp ((h₂.mono hs).mp h₃)
  | propContra _ _ =>
    intro ρ
    refine force_imp.mpr fun q _ h₁ => force_imp.mpr fun r hr h₂ => ?_
    exact force_not_not.mp fun s hs hn =>
      (h₂.mono hs).conflict ((h₁.mono (P.trans hs hr)).mp hn)
  | andIntro _ _ =>
    intro ρ
    exact force_imp.mpr fun _ _ ha => force_imp.mpr fun _ hr hb => ⟨ha.mono hr, hb⟩
  | andElimL _ _ => exact fun _ => force_imp.mpr (fun _ _ ha => ha.1)
  | andElimR _ _ => exact fun _ => force_imp.mpr (fun _ _ ha => ha.2)
  | exIntro _ k =>
    exact fun _ => force_imp.mpr fun _ _ ha => ((force_subst0 k).mp ha).ex_intro
  | exElim _ ih =>
    intro ρ
    refine force_imp.mpr fun q hq he => he.ex_elim fun r hr x hx => ?_
    exact (force_shift_one x).mp (((ih (cons x ρ)).mono (P.trans hr hq)).mp hx)
  | eqRefl i => exact fun ρ => S.eq_refl p (ρ i)
  | eqSymm _ _ => exact fun _ => force_imp.mpr (fun _ _ ha => S.eq_symm ha)
  | eqTrans _ _ _ =>
    exact fun _ => force_imp.mpr fun _ _ ha => force_imp.mpr fun _ hr hb =>
      S.eq_trans (ha.mono hr) hb
  | eqMem _ _ _ _ =>
    intro ρ
    exact force_imp.mpr fun _ _ ha => force_imp.mpr fun _ hr hb =>
      force_imp.mpr fun _ hs hc => S.subst_mem (ha.mono (P.trans hs hr)) (hb.mono hs) hc

/-- Change the list of axioms by supplying derivations for the new assumptions. -/
theorem ForcesTheory.replay (h : S.ForcesTheory p T) (k : ∀ φ, U φ → Provable T φ) :
    S.ForcesTheory p U := fun φ hφ => h.sound (k φ hφ)

theorem ForcesTheory.not_provable (h : S.ForcesTheory p T) (hn : ¬ S.Forces p φ) :
    ¬ Provable T φ := fun d => hn (h.sound d)

theorem ForcesTheory.consistent (h : S.ForcesTheory p T) : ¬ Provable T bot :=
  h.not_provable fun hn => (h.sound (.eqRefl 0)).conflict hn

theorem ForcesTheory.independent (h : S.ForcesTheory p T) (ha : P.le q p) (hb : P.le r p)
    (hf : S.Forces q φ) (hn : S.Forces r (.not φ)) :
    (¬ Provable T φ) ∧ ¬ Provable T (.not φ) :=
  ⟨fun d => ((h.mono hb).sound d).conflict hn, fun d => hf.conflict ((h.mono ha).sound d)⟩

end NameModel

end TopologyByExample.Forcing
