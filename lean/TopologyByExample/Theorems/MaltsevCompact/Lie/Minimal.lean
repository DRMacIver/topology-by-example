/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Increments

/-!
# Minimizing chord energy at fixed length

Keep the product fixed, together with the block traces of the sum of
the local logarithms. For fixed length these data and the chord energy
form a compact set, so one may minimize the energy. Every tail of a
minimizer has the same property for its own constraints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

namespace IncrementChart

variable {S : Closed ι} (D : IncrementChart S)

/-- Attainable products, sums of logarithms, and energies at a fixed length. -/
def records (n : ℕ) : Set (Mat ι × Mat ι × ℝ) :=
  {p | ∃ l : List (Mat ι), l.length = n ∧ D.Allowed l ∧ p = (l.prod, total l, energy l)}

/-- Prefix a single increment to the recorded data. -/
def prepend (p : Mat ι × Mat ι × Mat ι × ℝ) : Mat ι × Mat ι × ℝ :=
  (p.1 * p.2.1, localLog p.1 + p.2.2.1, cost p.1 + p.2.2.2)

theorem records_succ (n : ℕ) :
    D.records (n + 1) = prepend '' (D.U ×ˢ D.records n) := by
  ext p
  constructor
  · rintro ⟨l,h,ha,rfl⟩
    cases l with
    | nil => simp at h
    | cons g l =>
      obtain ⟨hg,hl⟩ := D.allowed_cons.mp ha
      exact ⟨(g,l.prod,total l,energy l),⟨hg,l,Nat.succ.inj h,hl,rfl⟩,
        by simp [prepend,total_cons,energy_cons]⟩
  · rintro ⟨⟨g,q⟩,⟨hg,l,hl,ha,rfl⟩,rfl⟩
    exact ⟨g :: l,by simp [hl],D.allowed_cons.mpr ⟨hg,ha⟩,
      by simp [prepend,total_cons,energy_cons]⟩

theorem records_compact (n : ℕ) : IsCompact (D.records n) := by
  induction n with
  | zero =>
    have h : D.records 0 = {(1,0,0)} := by
      ext p
      simp [records,Allowed,total_nil,energy_nil]
    rw [h]
    exact isCompact_singleton
  | succ n ih =>
    rw [D.records_succ]
    refine (D.compact.prod ih).image_of_continuousOn ?_
    intro p hp
    exact ((continuousAt_fst.mul continuousAt_snd.fst).prodMk
      ((((D.cont p.1 hp.1.2).comp continuousAt_fst).add continuousAt_snd.snd.fst).prodMk
        ((continuous_cost.continuousAt.comp continuousAt_fst).add
          continuousAt_snd.snd.snd))).continuousWithinAt

/-- A list with minimum energy under the product and trace constraints. -/
structure Minimal (l : List (Mat ι)) : Prop where
  allowed : D.Allowed l
  least : ∀ k : List (Mat ι), D.Allowed k → k.length = l.length → k.prod = l.prod →
    (∀ B : Block S, B.tr (total k) = B.tr (total l)) → energy l ≤ energy k

theorem minimum {l : List (Mat ι)} (hl : D.Allowed l) :
    ∃ k : List (Mat ι), D.Minimal k ∧ k.prod = l.prod ∧
      (∀ B : Block S, B.tr (total k) = B.tr (total l)) ∧ energy k ≤ energy l := by
  let T := {p : Mat ι × Mat ι × ℝ | p.1 = l.prod ∧ ∀ B : Block S, B.tr p.2.1 = B.tr (total l)}
  have hc : IsClosed T := by
    have ha : IsClosed {p : Mat ι × Mat ι × ℝ | p.1 = l.prod} :=
      isClosed_eq continuous_fst continuous_const
    refine ha.inter (s₂ := {p | ∀ B : Block S, B.tr p.2.1 = B.tr (total l)}) ?_
    rw [ofPred_forall]
    exact isClosed_iInter fun B ↦ isClosed_eq (B.continuous_tr.comp continuous_snd.fst)
      continuous_const
  have hm : (l.prod,total l,energy l) ∈ D.records l.length ∩ T :=
    ⟨⟨l,rfl,hl,rfl⟩,rfl,fun _ ↦ rfl⟩
  obtain ⟨p,⟨⟨k,hk,ha,rfl⟩,he,ht⟩,hmin⟩ :=
    ((D.records_compact _).inter_right hc).exists_isMinOn ⟨_,hm⟩
      continuous_snd.snd.continuousOn
  refine ⟨k,⟨ha,?_⟩,he,ht,hmin hm⟩
  intro j hj hjk ep et
  exact hmin (show (j.prod,total j,energy j) ∈ D.records l.length ∩ T from
    ⟨⟨j,hjk.trans hk,hj,rfl⟩,ep.trans he, fun B ↦ (et B).trans (ht B)⟩)

variable {D}

theorem Minimal.tail {g : Mat ι} {l : List (Mat ι)} (h : D.Minimal (g :: l)) : D.Minimal l := by
  obtain ⟨hg,hl⟩ := D.allowed_cons.mp h.allowed
  refine ⟨hl,fun k hk he hp ht ↦ ?_⟩
  have e := h.least (g :: k) (D.allowed_cons.mpr ⟨hg,hk⟩) (by simp [he]) (by simp [hp])
    (fun B ↦ by rw [total_cons,total_cons,B.tr_add,B.tr_add,ht])
  rw [energy_cons,energy_cons] at e
  exact le_of_add_le_add_left e

end IncrementChart

end TopologyByExample.MaltsevCompact.Lie
