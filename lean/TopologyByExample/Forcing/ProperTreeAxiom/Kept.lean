/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Forces.Formula
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily
import TopologyByExample.Forcing.Boolean.Minimality

/-!
# Posets which keep a property of a set

Let `φ` be a formula and let `W` be a set. A poset keeps `φ` at `W` if `φ(W)` holds in all its
generic extensions. We show that this is a property of the poset which is given by a formula, the
same one for all countable transitive models. Hence it can be forced by the stages of an iteration.

We call `φ` *iterable* if it passes to extensions by countable support iterations of proper posets
which keep it step by step, and passes down to smaller models with the same `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

/-- The formula `φ` holds at `W` in `N`. -/
def Holds (φ : ZFFormula) (N : Set ZFSet.{u}) (W : ZFSet.{u}) : Prop :=
  Realize N φ (envCons W fun _ ↦ ∅)

/-- The formula `φ` holds at `W` in all generic extensions by `Q`. -/
def Keeps (φ : ZFFormula) (W : ZFSet.{u}) (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), Holds φ (N.extend Q hH).carrier W

/-- A property which countable support iterations of proper posets preserve if each iterand does,
and which passes down to models with the same `ω₁`. -/
structure IsIterable (φ : ZFFormula) : Prop where
  /-- Iterations of proper posets preserve the property if each iterand does. -/
  iterate : ∀ (M : CTM.{u}) (κ : ZFSet.{u}) (S : CSIterSpec M κ) (W : ZFSet.{u}),
    W ∈ M.carrier → Holds φ M.carrier W → CSIterAllProper M S →
    (∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem κ hγ)) K) H
      (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H), Holds φ (M.extend _ hK).carrier W →
        Holds φ ((M.extend _ hK).extend _ hH).carrier W) →
    ∀ β (hβ : β ∈ insert κ κ) G (hG : IsGeneric (csIterPoset M S hβ) G),
      Holds φ (M.extend _ hG).carrier W
  /-- The property passes down to models with the same `ω₁`. -/
  down : ∀ (N N' : CTM.{u}) (W : ZFSet.{u}), N.carrier ⊆ N'.carrier →
    aleph1In N'.carrier = aleph1In N.carrier → W ∈ N.carrier → Holds φ N'.carrier W →
      Holds φ N.carrier W

/-- Satisfaction of a formula at some of the variables is given by a formula. -/
theorem PureFormula.realize (φ : ZFFormula) (f : ℕ → ℕ) :
    PureFormula fun (T : Set ZFSet.{u}) ρ ↦ Realize T φ (ρ ∘ f) :=
  ⟨φ.reindex f, fun T _ ρ _ ↦ realize_reindex T f φ ρ⟩

/-- The statement that a poset keeps `φ` at `W`, in terms of the forcing relation. The last
variable is the empty set. -/
def ForcesAt (φ : ZFFormula) (T : Set ZFSet.{u}) (P le one W e : ZFSet.{u}) : Prop :=
  ∃ τ ∈ T, (∃ f ∈ T, IsCheckApprox one f ∧ W ∈ dom f ∧ ZFSet.pair W τ ∈ f) ∧
    Realize T (forcesF φ) (envCons P (envCons le (envCons one (envCons τ fun _ ↦ e))))

theorem forcesAt_def (φ : ZFFormula) : PureFormula fun (T : Set ZFSet.{u}) ρ ↦
    ForcesAt φ T (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  refine (((pureFormula_isCheck.reindex (fun | 0 => 3 | 1 => 4 | _ => 0)).and
    (PureFormula.realize (forcesF φ)
      (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 0 | _ => 5))).ex).of_iff fun T _ ρ _ ↦ ?_
  refine exists_congr fun τ ↦ and_congr_right fun _ ↦ and_congr Iff.rfl ?_
  refine iff_of_eq (congrArg _ (funext fun i ↦ ?_))
  rcases i with _ | _ | _ | _ | i <;> rfl

/-- The formula saying that the poset given by the first three variables keeps `φ` at the fourth
variable. -/
def keepF (φ : ZFFormula) : ZFFormula := (forcesAt_def.{u} φ).exists_formula.choose

theorem realize_keepF (φ : ZFFormula) {T : Set ZFSet.{u}} [TransitiveModel T]
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ T) :
    Realize T (keepF.{u} φ) ρ ↔ ForcesAt φ T (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) :=
  (forcesAt_def φ).exists_formula.choose_spec T TransitiveModel.trans ρ hρ

theorem exists_isCheck_iff {T : Set ZFSet.{u}} [TransitiveModel T] {o x y : ZFSet.{u}}
    (ho : o ∈ T) (hx : x ∈ T) :
    (∃ f ∈ T, IsCheckApprox o f ∧ x ∈ dom f ∧ ZFSet.pair x y ∈ f) ↔ y = check o x := by
  constructor
  · rintro ⟨f, -, hf, hx, hy⟩
    exact (apply_eq_of_mem hf.1 hy).symm.trans (hf.apply_eq hx)
  · rintro rfl
    obtain ⟨θ, hθ, hr, h1, hp⟩ := exists_regular_uncountable_cardinal_with (pair_mem ho hx)
    have ht := heredCardLtIn_isTransitive hθ hr.1
    have h {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ heredCardLtIn T θ) :
        a ∈ heredCardLtIn T θ ∧ b ∈ heredCardLtIn T θ := by
      have hs := ht _ h (ZFSet.mem_pair.mpr (Or.inr rfl) : ({a, b} : ZFSet.{u}) ∈ ZFSet.pair a b)
      exact ⟨ht _ hs (ZFSet.mem_pair.mpr (Or.inl rfl)), ht _ hs (ZFSet.mem_pair.mpr (Or.inr rfl))⟩
    obtain ⟨f, hf, h⟩ := exists_checkApprox_mem_heredCardLtIn hθ hr
      (hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1) (h hp).1 (h hp).2
    exact ⟨f, ((mem_heredCardLtIn hθ hr.1).mp hf).1, h⟩

variable {φ : ZFFormula} {W : ZFSet.{u}}

/-- A poset keeps a property if and only if the forcing relation says so. -/
theorem forcesAt_iff (N : CTM.{u}) (Q : ForcingPoset N.carrier) (hW : W ∈ N.carrier) :
    ForcesAt φ N.carrier Q.P Q.le Q.one W ∅ ↔ Keeps φ W N Q := by
  have hc := check_mem Q.one_mem hW
  have h0 := TransitiveModel.empty_mem N.carrier
  have hm (i : ℕ) : envCons (check Q.one W) (fun _ ↦ ∅) i ∈ N.carrier := by
    cases i <;> assumption
  have hn (i : ℕ) : IsName Q.P (envCons (check Q.one W) (fun _ ↦ ∅) i) := by
    cases i
    · exact isName_check Q.one_mem_P W
    · exact isName_empty Q.P
  have key : Realize N.carrier (forcesF φ) (envCons Q.P (envCons Q.le (envCons Q.one
      (envCons (check Q.one W) fun _ ↦ ∅)))) ↔ Keeps φ W N Q := by
    rw [realize_forcesF Q φ hm, forces_iff_forall_generic N Q φ Q.one_mem_P hm hn]
    refine forall_congr' fun H ↦ forall_congr' fun hH ↦ ?_
    have he : val H ∘ envCons (check Q.one W) (fun _ ↦ ∅) = envCons W fun _ ↦ ∅ := by
      funext i
      cases i
      · exact val_check hH.one_mem W
      · exact val_empty H
    rw [he]
    exact forall_prop_of_true hH.one_mem
  rw [← key]
  constructor
  · rintro ⟨τ, -, h, hr⟩
    rwa [(exists_isCheck_iff Q.one_mem hW).mp h] at hr
  · exact fun h ↦ ⟨_, hc, (exists_isCheck_iff Q.one_mem hW).mpr rfl, h⟩

/-- Generic extensions by a trivial poset are trivial. -/
theorem extend_eq_of_trivial (N : CTM.{u}) (Q : ForcingPoset N.carrier) (hQ : Q.P = {∅})
    {H : Set ZFSet.{u}} (hH : IsGeneric Q H) : (N.extend Q hH).carrier = N.carrier := by
  refine (genericExtension_subset_of_mem Q hH.subset subset_rfl ?_).antisymm
    (subset_genericExtension Q hH.one_mem)
  have : genericSet Q H = Q.P := by
    ext x
    rw [mem_genericSet hH.subset]
    refine ⟨fun h ↦ hH.subset h, fun h ↦ ?_⟩
    have h1 := Q.one_mem_P
    rw [hQ, ZFSet.mem_singleton] at h h1
    exact h.trans h1.symm ▸ hH.one_mem
  exact this ▸ Q.P_mem

/-- A trivial poset keeps every property which holds. -/
theorem keeps_of_trivial (N : CTM.{u}) (Q : ForcingPoset N.carrier) (hQ : Q.P = {∅})
    (h : Holds φ N.carrier W) : Keeps φ W N Q := fun H hH ↦ by
  rwa [extend_eq_of_trivial N Q hQ hH]

end TopologyByExample.Forcing
