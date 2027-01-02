/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.NaturalNumbers
public import TopologyByExample.Forcing.Logic.Selectors

/-!
# Weak choice principles in arbitrary membership structures

Use the model's least inductive set for indexing, and its definable
relations as possible inputs. These equivalences allow proofs about
CC, choice for sets of reals and DC to pass between the first-order
sentences and their mathematical formulations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

/-- A dependent sequence with specified first term. -/
structure Path (M : MembershipModel.{u}) (w a : M.Domain) (R : M.Domain → M.Domain → Prop)
    (x : M.Domain) (F : M.Domain → M.Domain → Prop) : Prop where
  func : M.FunctionOn w F
  target : ∀ n, M.mem n w → ∀ y, F n y → M.mem y a
  start : ∃ e, M.mem e w ∧ M.IsZero e ∧ F e x
  step : ∀ n, M.mem n w → ∃ k, M.mem k w ∧ M.Next n k ∧
    ∃ y, M.mem y a ∧ ∃ z, M.mem z a ∧ F n y ∧ F k z ∧ R y z

/-- Dependent choice with the given index set. -/
def Paths (M : MembershipModel.{u}) (w : M.Domain) : Prop :=
  ∀ a R, M.RelDef R → M.Total a a R → ∀ x, M.mem x a → ∃ F, M.Path w a R x F

/-- Subsets of the model's natural numbers are the reals here. -/
def Real (M : MembershipModel.{u}) (w x : M.Domain) : Prop := ∀ n, M.mem n x → M.mem n w

variable [M.Has .pairing] [M.Has .extensionality] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]
variable {w : M.Domain}

theorem Naturals.profile_countable (hw : M.Naturals w) :
    M.profile .countableChoice ↔ ∀ b, M.SelectsOn w b := by
  rw [M.profile_countableChoice, M.holds_iff (φ := countableChoice) rfl (fun _ => w)]
  simp only [countableChoice, eval_ex, eval_and, eval_isNaturalNumbers, eval_all,
    eval_choiceOn, cons_zero, cons_succ]
  exact ⟨fun ⟨u, hu, h⟩ => hu.unique hw ▸ h, fun h => ⟨w, hw, h⟩⟩

theorem Naturals.profile_real (hw : M.Naturals w) :
    M.profile .realChoice ↔ ∀ b, (∀ x, M.mem x b → M.Real w x) → M.SelectsOn w b := by
  rw [M.profile_realChoice, M.holds_iff (φ := countableRealChoice) rfl (fun _ => w)]
  simp only [countableRealChoice, subset, eval_ex, eval_and, eval_isNaturalNumbers, eval_all,
    eval_imp, eval_ball, eval_mem, eval_choiceOn, cons_zero, cons_succ]
  constructor
  · rintro ⟨u, hu, h⟩
    obtain rfl := hu.unique hw
    exact h
  · exact fun h => ⟨w, hw, h⟩

theorem eval_path (i j k l : Nat) (ρ : Nat → M.Domain) :
    M.eval (.ex (walk (i+1) (j+1) (k+1) (l+1) 0)) ρ ↔
      ∃ F, M.Path (ρ i) (ρ j) (fun x y => M.mem (M.pair x y) (ρ k)) (ρ l) F := by
  simp only [walk, eval_ex, eval_and, eval_isFunc, eval_bex, eval_ball, eval_edge,
    eval_isEmpty, eval_isSucc, cons_succ, cons_zero]
  constructor
  · rintro ⟨g, hg, hs, ht⟩
    exact ⟨_, hg.functionOn, fun _ _ _ h => hg.target h, hs, ht⟩
  · rintro ⟨F, hf⟩
    obtain ⟨g, hg, he⟩ := hf.func.graph hf.target
    refine ⟨g, hg, ?_, ?_⟩
    · obtain ⟨e, hem, hz, hs⟩ := hf.start
      exact ⟨e, hem, hz, (he e hem _).mpr hs⟩
    · intro n hn
      obtain ⟨m, hm, hnm, x, hx, y, hy, hnx, hmy, ht⟩ := hf.step n hn
      exact ⟨m, hm, hnm, x, hx, y, hy, (he n hn _).mpr hnx, (he m hm _).mpr hmy, ht⟩

omit [M.Has .pairing] [M.Has .extensionality] [M.Has .union] [M.Has .powerset]
  [M.Has .separation] in
theorem Path.change {a x : M.Domain} {R S F : M.Domain → M.Domain → Prop}
    (h : M.Path w a R x F)
    (he : ∀ y z, M.mem y a → M.mem z a → R y z → S y z) : M.Path w a S x F where
  func := h.func
  target := h.target
  start := h.start
  step n hn := by
    obtain ⟨k, hk, hnk, y, hy, z, hz, hny, hkz, ht⟩ := h.step n hn
    exact ⟨k, hk, hnk, y, hy, z, hz, hny, hkz, he y z hy hz ht⟩

theorem Naturals.profile_paths (hw : M.Naturals w) :
    M.profile .dependentChoice ↔ M.Paths w := by
  rw [M.profile_dependentChoice, M.holds_iff (φ := dependentChoice) rfl (fun _ => w)]
  simp only [dependentChoice, eval_ex, eval_and, eval_isNaturalNumbers, eval_all,
    eval_imp, eval_totalOn, eval_ball, cons_zero, cons_succ]
  constructor
  · rintro ⟨u, hu, h⟩
    obtain rfl := hu.unique hw
    intro a R hd ht x hx
    obtain ⟨r, hr⟩ := hd.code a a
    have he := h a r (fun y hy => by
      obtain ⟨z, hz, hrz⟩ := ht y hy
      exact ⟨z, hz, (hr.edge _ _).mpr ⟨hy, hz, hrz⟩⟩) x hx
    let ρ := cons x (cons r (cons a (cons u (fun _ => u))))
    obtain ⟨F, hf⟩ := (eval_path 3 2 1 0 ρ).mp he
    exact ⟨F, hf.change fun y z _ _ he => ((hr.edge y z).mp he).2.2⟩
  · intro h
    refine ⟨w, hw, fun a r ht x hx => ?_⟩
    let ρ := cons x (cons r (cons a (cons w (fun _ => w))))
    exact (eval_path 3 2 1 0 ρ).mpr (h a _ (.edge r) ht x hx)

end TopologyByExample.Forcing.MembershipModel
