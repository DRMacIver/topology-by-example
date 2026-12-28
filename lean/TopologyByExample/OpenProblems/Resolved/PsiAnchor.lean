/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.PsiResidue
public import TopologyByExample.OpenProblems.Resolved.PsiCover
import Mathlib.Tactic.Linarith

/-!
# The first compact piece

Choose an approximant on the distinguished compact set H. Retain the
rest of the target as a continuous function vanishing on H. Clipping
the difference at the prescribed tolerance keeps the resulting change
uniformly small, also outside H.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology
open Cardinal hiding univ
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Resolved.PsiLift

variable {X : Type} [TopologicalSpace X]

/-- A uniformly dense family indexed by the choice of a function on H
and a residual function. Only countably many points of H are needed
to recover the first index. -/
public theorem initial_family [NormalSpace X] [T2Space X]
    (h : TkachukCpCompactUniformlyPsiSeparable) (H : Piece X) :
    ∃ (B : Type) (f : B × Residue H.val → CpSpace X) (T : B → Set X),
      (∀ d, (T d).Countable) ∧ (∀ d, T d ⊆ H.val) ∧
      (∀ p q, EqOn (f p).val (f q).val (T p.1) → p.1 = q.1) ∧
      (∀ p q, p.1 = q.1 → EqOn (f p).val (f q).val H.val) ∧
      ∀ (g : CpSpace X) (δ : ℝ), 0 < δ →
        ∃ p, ∀ x, |(f p).val x - g.val x| ≤ δ := by
  obtain ⟨P, he⟩ := local_data (fun _ : Unit ↦ H.val) (fun _ ↦ H.property) h
  have hH : P.H () = H.val := congrFun he ()
  let a := P.eval ()
  let f (p : P.D () × Residue H.val) : CpSpace X :=
    ⟨fun x ↦ (a p.1).val x + p.2.val.val x, (a p.1).property.add p.2.val.property⟩
  have onH (p) (x) (hx : x ∈ H.val) : (f p).val x = (a p.1).val x :=
    (congrArg ((a p.1).val x + ·) (p.2.property x hx)).trans (add_zero _)
  refine ⟨P.D (), f, P.tests (), P.tests_countable (),
    fun d ↦ (P.tests_sub () d).trans hH.subset, ?_, ?_, ?_⟩
  · intro p q heq
    apply P.detect () p.1 q.1
    intro x hx
    have hx' := hH.subset (P.tests_sub () p.1 hx)
    exact (onH p x hx').symm.trans ((heq hx).trans (onH q x hx'))
  · intro p q hp x hx
    exact (onH p x hx).trans ((congrArg (fun d ↦ (a d).val x) hp).trans (onH q x hx).symm)
  intro g δ hδ
  obtain ⟨d, hd⟩ := P.approx () g δ hδ
  let u (x : X) := g.val x - (a d).val x
  have hu : Continuous u := g.property.sub (a d).property
  let c (x : X) := max (-δ) (min δ (u x))
  have hc : Continuous c := continuous_const.max (continuous_const.min hu)
  let v : CpSpace X := ⟨fun x ↦ u x - c x, hu.sub hc⟩
  have hz (x : X) (hx : x ∈ H.val) : v.val x = 0 := by
    have h' : |u x| ≤ δ := hd x (hH.symm.subset hx)
    change u x - max (-δ) (min δ (u x)) = 0
    rw [min_eq_right (abs_le.mp h').2, max_eq_right (abs_le.mp h').1, sub_self]
  refine ⟨⟨d, v, hz⟩, fun x ↦ ?_⟩
  have h₁ : -δ ≤ c x := le_max_left _ _
  have h₂ : c x ≤ δ := max_le (by linarith) (min_le_left _ _)
  change |(a d).val x + (g.val x - (a d).val x - c x) - g.val x| ≤ δ
  rw [abs_le]
  constructor <;> linarith

end TopologyByExample.OpenProblems.Resolved.PsiLift
