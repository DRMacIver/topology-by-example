/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.WeakForcing

/-!
# Reasoning at and below a condition

Implication and bounded quantification test every strengthening.
Only when the premise has been forced can one apply modus ponens
at the original condition.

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

theorem force_imp : S.force p (φ.imp ψ) ρ ↔
    ∀ q, P.le q p → S.force q φ ρ → S.force q ψ ρ := by
  constructor
  · intro h q hq hf
    apply Classical.byContradiction
    intro hn
    obtain ⟨r, hr, hk⟩ := below_not hn
    exact h r (P.trans hr hq) ⟨hf.mono hr, hk⟩
  exact fun h q hq hh => (h q hq hh.1).conflict hh.2

theorem force.mp (h : S.force p (φ.imp ψ) ρ) (k : S.force p φ ρ) : S.force p ψ ρ :=
  force_imp.mp h p (P.refl p) k

theorem Forces.mp (h : S.Forces p (φ.imp ψ)) (k : S.Forces p φ) : S.Forces p ψ :=
  fun ρ => (h ρ).mp (k ρ)

/-- Contraposition keeps the assignment fixed, so open formulas are allowed. -/
theorem force.mt (h : S.force p (φ.imp ψ) ρ) (k : S.force p ψ.not ρ) :
    S.force p φ.not ρ := fun q hq hf => k q hq ((h.mono hq).mp hf)

theorem Forces.mt (h : S.Forces p (φ.imp ψ)) (k : S.Forces p ψ.not) : S.Forces p φ.not :=
  fun ρ => (h ρ).mt (k ρ)

theorem force_iff : S.force p (φ.iff ψ) ρ ↔
    ∀ q, P.le q p → (S.force q φ ρ ↔ S.force q ψ ρ) := by
  constructor
  · exact fun h q hq => ⟨force_imp.mp h.1 q hq, force_imp.mp h.2 q hq⟩
  exact fun h => ⟨force_imp.mpr (fun q hq => (h q hq).mp), force_imp.mpr
    (fun q hq => (h q hq).mpr)⟩

theorem force_or : S.force p (φ.or ψ) ρ ↔
    P.DenseBelow p (fun q => S.force q φ ρ ∨ S.force q ψ ρ) := by
  constructor
  · intro h q hq
    apply Classical.byContradiction
    intro hn
    exact h q hq ⟨fun r hr hf => hn ⟨r, hr, .inl hf⟩, fun r hr hf => hn ⟨r, hr, .inr hf⟩⟩
  intro h q hq hh
  obtain ⟨r, hr, hf | hf⟩ := h q hq
  · exact hh.1 r hr hf
  exact hh.2 r hr hf

theorem force_not_not : S.force p (.not (.not φ)) ρ ↔ S.force p φ ρ := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro hn
    obtain ⟨q, hq, hf⟩ := below_not hn
    exact h q hq hf
  exact fun h q hq => (h.mono hq).conflict

theorem force.ex_intro {x : S.Name} (h : S.force p φ (cons x ρ)) :
    S.force p (.ex φ) ρ :=
  fun q hq => ⟨q, P.refl q, x, h.mono hq⟩

/-- Eliminate a forced existential by proving the goal for every local witness. -/
theorem force.ex_elim (h : S.force p (.ex φ) ρ)
    (k : ∀ q, P.le q p → ∀ x, S.force q φ (cons x ρ) → S.force q ψ ρ) : S.force p ψ ρ := by
  refine .of_dense ?_
  exact ForcingOrder.DenseBelow.map h (fun q hq ⟨x, hx⟩ => k q hq x hx)

theorem force_all : S.force p φ.all ρ ↔ ∀ x, S.force p φ (cons x ρ) := by
  constructor
  · intro h x
    apply Classical.byContradiction
    intro hn
    obtain ⟨q, hq, hf⟩ := below_not hn
    exact h q hq hf.ex_intro
  intro h q hq hf
  obtain ⟨r, hr, x, hn⟩ := hf q (P.refl q)
  exact ((h x).mono (P.trans hr hq)).conflict hn

theorem force_ball (i : Nat) : S.force p (ball i φ) ρ ↔
    ∀ q, P.le q p → ∀ x, S.mem q x (ρ i) → S.force q φ (cons x ρ) := by
  constructor
  · intro h q hq x hm
    apply Classical.byContradiction
    intro hn
    obtain ⟨r, hr, hf⟩ := below_not hn
    have ha : S.force r (.and (.mem 0 (i + 1)) (.not φ)) (cons x ρ) :=
      ⟨(S.regular_mem x (ρ i)).mono hm hr, hf⟩
    exact h r (P.trans hr hq) ha.ex_intro
  intro h q hq hf
  obtain ⟨r, hr, x, hm, hn⟩ := hf q (P.refl q)
  exact (h r (P.trans hr hq) x hm).conflict hn

theorem forces_not (h : φ.IsSentence) :
    S.Forces p (.not φ) ↔ ∀ q, P.le q p → ¬ S.Forces q φ :=
  ⟨fun k _ hq hf => hf.conflict (k.mono hq), fun k ρ q hq hf =>
    k q hq ((forces_iff h ρ).mpr hf)⟩

theorem forces_imp (h : φ.IsSentence) :
    S.Forces p (φ.imp ψ) ↔ ∀ q, P.le q p → S.Forces q φ → S.Forces q ψ :=
  ⟨fun k _ hq hf => (k.mono hq).mp hf, fun k ρ =>
    force_imp.mpr (fun q hq hf => k q hq ((forces_iff h ρ).mpr hf) ρ)⟩

theorem forces_or (h : φ.IsSentence) (k : ψ.IsSentence) :
    S.Forces p (φ.or ψ) ↔ P.DenseBelow p (fun q => S.Forces q φ ∨ S.Forces q ψ) := by
  constructor
  · intro hf
    obtain ⟨x⟩ := S.nonempty
    exact (force_or.mp (hf (fun _ => x))).map fun _ _ hd =>
      hd.imp (forces_iff h _).mpr (forces_iff k _).mpr
  exact fun hd ρ => force_or.mpr (hd.map fun _ _ hf => hf.imp (· ρ) (· ρ))

end NameModel

end TopologyByExample.Forcing
