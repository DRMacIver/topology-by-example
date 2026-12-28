/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.PsiAnchor
import all TopologyByExample.OpenProblems.Resolved.PsiCode
import Mathlib.Tactic.Linarith

/-!
# Recovering the initial function and its residual code

A small constant shift stores four data at a distinguished point.
They are the unshifted value, the precision, the real portion of the
residual code, and the stamp required to read the sequence of labels.
Once the shift has been undone, the initial tests recover the function
on H. The remaining probes recover the residual and thus the whole
approximant.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology
open Cardinal hiding univ
open TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Resolved.PsiLabels

namespace TopologyByExample.OpenProblems.Resolved.PsiLift

variable {X I : Type} [TopologicalSpace X]

/-- A sequence recorder that fixes H yields a uniformly dense subspace
of countable pseudocharacter. -/
public theorem decode [NormalSpace X] [T2Space X] (x₀ : X)
    (h : TkachukCpCompactUniformlyPsiSeparable) (H : Piece X)
    (c : Residue H.val ↪ (ℕ → I) × ℝ)
    (out : CpSpace X → {ε : ℝ // 0 < ε} → (ℕ → I) → CpSpace X)
    (stamp : CpSpace X → {ε : ℝ // 0 < ε} → (ℕ → I) → ℝ)
    (probe : CpSpace X → {ε : ℝ // 0 < ε} → (ℕ → I) → Set X)
    (ho : ∀ f ε p x, |(out f ε p).val x - f.val x| < ε.val)
    (hh : ∀ f ε p, EqOn (out f ε p).val f.val H.val)
    (hp : ∀ f ε p, (probe f ε p).Countable)
    (hr : ∀ f ε p g η q, EqOn f.val g.val H.val → stamp f ε p = stamp g η q →
      EqOn (out f ε p).val (out g η q).val (probe f ε p) → p = q) :
    IsUniformlyPsiSeparable X := by
  classical
  obtain ⟨B, f, T, ht, htH, hd, hs, ha⟩ := initial_family h H
  obtain ⟨tag, htag, hnear⟩ := PsiLabels.tags
  let L := B × Residue H.val
  let tol (n : ℕ) : {ε : ℝ // 0 < ε} := ⟨err n, Nat.one_div_pos_of_nat⟩
  let g (p : L) (n : ℕ) := out (f p) (tol n) (c p.2).1
  let v (p : L) (n : ℕ) : Signal :=
    ((g p n).val x₀, n, (c p.2).2, fun _ ↦ stamp (f p) (tol n) (c p.2).1)
  let u (p : L) (n : ℕ) : CpSpace X :=
    ⟨fun x ↦ (g p n).val x + (tag (v p n) - (g p n).val x₀),
      (g p n).property.add continuous_const⟩
  have hu (p n) : (u p n).val x₀ = tag (v p n) := by simp [u]
  let D := {w | ∃ p n, w = u p n}
  refine ⟨D, ?_, PsiLabels.character D ?_⟩
  · intro r ε he
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show 0 < ε / 3 by positivity)
    obtain ⟨p, hpr⟩ := ha r (err n) Nat.one_div_pos_of_nat
    refine ⟨u p n, ⟨p, n, rfl⟩, fun x ↦ ?_⟩
    have h₁ : (g p n).val x₀ < tag (v p n) := (hnear (v p n)).1
    have h₂ : tag (v p n) < (g p n).val x₀ + err n := (hnear (v p n)).2
    have hg : |(g p n).val x - (f p).val x| < err n := ho (f p) (tol n) (c p.2).1 x
    have hb := abs_le.mp (hpr x)
    change err n < ε / 3 at hn
    change |(g p n).val x + (tag (v p n) - (g p n).val x₀) - r.val x| < ε
    rw [abs_lt] at hg ⊢
    constructor <;> linarith
  · rintro _ ⟨p, n, rfl⟩
    let U := probe (f p) (tol n) (c p.2).1
    refine ⟨insert x₀ (T p.1 ∪ U), ((ht _).union (hp _ _ _)).insert _, ?_⟩
    rintro _ ⟨q, m, rfl⟩ htest
    have h₀ := htest x₀ (mem_insert _ _)
    rw [hu, hu] at h₀
    have hv := htag h₀
    have hnm : n = m := congrArg (fun w : Signal ↦ w.2.1) hv
    subst m
    have hval : (g p n).val x₀ = (g q n).val x₀ := congrArg Prod.fst hv
    have heq : EqOn (g p n).val (g q n).val (T p.1 ∪ U) := by
      intro x hx
      have hx' := htest x (Or.inr hx)
      change (g p n).val x + (tag (v p n) - (g p n).val x₀) =
        (g q n).val x + (tag (v q n) - (g q n).val x₀) at hx'
      rw [h₀, hval] at hx'
      exact add_right_cancel hx'
    have hfirst : p.1 = q.1 := by
      apply hd p q
      intro x hx
      have hx' := htH p.1 hx
      exact (hh (f p) (tol n) (c p.2).1 hx').symm.trans
        ((heq (Or.inl hx)).trans (hh (f q) (tol n) (c q.2).1 hx'))
    have hst : stamp (f p) (tol n) (c p.2).1 = stamp (f q) (tol n) (c q.2).1 :=
      congrArg (fun w : Signal ↦ w.2.2.2 0) hv
    have hcode : (c p.2).1 = (c q.2).1 :=
      hr _ _ _ _ _ _ (hs p q hfirst) hst (fun _ hx ↦ heq (Or.inr hx))
    have hsecond : p.2 = q.2 :=
      c.injective (Prod.ext hcode (congrArg (fun w : Signal ↦ w.2.2.1) hv))
    rw [show p = q from Prod.ext hfirst hsecond]

end TopologyByExample.OpenProblems.Resolved.PsiLift
