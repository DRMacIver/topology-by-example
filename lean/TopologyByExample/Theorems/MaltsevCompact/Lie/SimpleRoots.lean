/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.JointWeights
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Integrality
public import Mathlib.Algebra.Module.Submodule.Union
import Mathlib.Tactic.Linarith

/-!
# Positive and simple roots

A regular element chooses signs for the roots. The difference of
two distinct indivisible positive roots cannot occur. Testing the
commutator with a lowering vector therefore gives the required
off-diagonal inequalities.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

namespace Cartan

variable {S : Closed ι} {T : Cartan S}

variable {α β : T.Weight}

theorem IsRoot.neg (ha : T.IsRoot α) : T.IsRoot (-α) := by
  obtain ⟨ha, E, he, h⟩ := ha
  exact h.adjoint.root (neg_ne_zero.mpr ha) (by simpa using he)

/-- An element outside every root kernel. -/
def Regular (d : T.space) : Prop := ∀ α : T.Weight, T.IsRoot α → α d ≠ 0

theorem exists_regular (T : Cartan S) : ∃ d : T.space, T.Regular d := by
  let I := {α : T.Weight // T.IsRoot α}
  have : Finite I := T.finite_roots
  obtain ⟨d, hd⟩ := Module.Dual.exists_forall_ne_zero_of_forall_exists (fun i : I ↦ i.val)
    (fun i ↦ show ∃ x, i.val x ≠ 0 from by
      by_contra! h
      exact i.property.1 (LinearMap.ext h))
  exact ⟨d, fun α ha ↦ hd ⟨α, ha⟩⟩

variable {d : T.space}

/-- Positivity relative to a regular element. -/
def Positive (d : T.space) (α : T.Weight) := T.IsRoot α ∧ 0 < α d

/-- A positive root which does not decompose into two positive roots. -/
def Simple (d : T.space) (α : T.Weight) :=
  Positive d α ∧ ∀ β γ, Positive d β → Positive d γ → α ≠ β + γ

theorem Simple.root (ha : Simple d α) : T.IsRoot α := ha.1.1

theorem Simple.no_sub (ha : Simple d α) (hb : Simple d β) (hd : Regular d) :
    ¬ T.IsRoot (α - β) := by
  intro h
  rcases (hd _ h).lt_or_gt with hneg | hpos
  · apply hb.2 α (-(α - β)) ha.1 ⟨h.neg, by rw [LinearMap.neg_apply]; exact neg_pos.mpr hneg⟩
    rw [← sub_eq_add_neg, sub_sub_cancel]
  · exact ha.2 (α - β) β ⟨h, hpos⟩ hb.1 (sub_add_cancel _ _).symm

theorem Simple.lower (ha : Simple d α) (hb : Simple d β) (hd : Regular d)
    (hne : α ≠ β) (p : Triple α) (q : Triple β) : ⁅q.eᴴ, p.e⁆ = (0 : Mat ι) := by
  have h := q.weight.adjoint.comm p.weight
  rw [add_comm,← sub_eq_add_neg] at h
  exact h.zero_of_not_root (sub_ne_zero.mpr hne) (ha.no_sub hb hd)

theorem Simple.nonpos (ha : Simple d α) (hb : Simple d β) (hd : Regular d)
    (hne : α ≠ β) (p : Triple α) (q : Triple β) : α q.h ≤ 0 :=
  q.nonpos p.weight p.e_ne (ha.lower hb hd hne p q)

theorem Regular.test (hd : Regular d) {Z : T.space}
    (P : ℝ → Prop) (hadd : ∀ x y, P x → P y → P (x + y)) (hnegation : ∀ x, P x → P (-x))
    (hz : ∀ α : T.Weight, Simple d α → P (α Z)) : ∀ α : T.Weight, T.IsRoot α → P (α Z) := by
  let C := {α : T.Weight | Positive d α ∧ ¬ P (α Z)}
  have hn : ¬ C.Nonempty := by
    intro h
    have hf : C.Finite := T.finite_roots.subset (fun _ ha ↦ ha.1.1)
    obtain ⟨α,⟨ha, he⟩, hm⟩ := Set.exists_min_image C (fun α ↦ α d) hf h
    apply he
    apply hz α
    refine ⟨ha, fun β γ hb hc e ↦ ?_⟩
    have e₁ : α d = β d + γ d := by rw [e, LinearMap.add_apply]
    have hs (δ : T.Weight) (hδ : Positive d δ) (hle : δ d < α d) : P (δ Z) :=
      Classical.byContradiction fun hn ↦ hle.not_ge (hm δ ⟨hδ, hn⟩)
    apply he
    rw [e, LinearMap.add_apply]
    exact hadd _ _ (hs β hb (by linarith [hc.2])) (hs γ hc (by linarith [hb.2]))
  intro α ha
  by_contra e
  apply hn
  rcases (hd α ha).lt_or_gt with hneg | hpos
  · exact ⟨-α,⟨ha.neg, by rw [LinearMap.neg_apply]; exact neg_pos.mpr hneg⟩,
      fun h ↦ e (by simpa only [LinearMap.neg_apply, neg_neg] using hnegation _ h)⟩
  · exact ⟨α,⟨ha, hpos⟩, e⟩

end Cartan

end TopologyByExample.MaltsevCompact.Lie
