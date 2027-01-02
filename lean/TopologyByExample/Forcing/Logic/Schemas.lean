/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Parameters

/-!
# Axiom schemas as operations on definable relations

Each characterization works in both directions, with no hypotheses
on membership. The variables bound by a schema range over the model
and the predicates can use parameters. Uniqueness is required for
Replacement and is not assumed for Collection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

/-- Universal closure preserves validity. -/
theorem Holds.allN {M : MembershipModel.{u}} {φ : ZFFormula} (h : M.Holds φ) (n : Nat) :
    M.Holds (φ.allN n) := by
  induction n with
  | zero => exact h
  | succ n ih => exact fun ρ => (M.eval_all _ ρ).mpr fun _ => ih _

theorem Holds.body {φ : ZFFormula} {n : Nat} (h : M.Holds (φ.allN n)) :
    M.Holds φ := by
  induction n with
  | zero => exact h
  | succ n ih =>
    apply ih
    intro ρ
    have := (M.eval_all _ _).mp (h (fun i => ρ (i+1))) (ρ 0)
    exact (M.eval_congr fun i _ => by cases i <;> rfl).mp this

/-- The predicates that can be separated are definable in the model. -/
def Separates (M : MembershipModel.{u}) : Prop :=
  ∀ a P, M.ClassDef P → M.Rep (fun x => M.mem x a ∧ P x)

/-- Collection bounds witnesses by a single object of the model. -/
def Collects (M : MembershipModel.{u}) : Prop :=
  ∀ a R, M.RelDef R → (∀ x, M.mem x a → ∃ y, R x y) →
    ∃ b, ∀ x, M.mem x a → ∃ y, M.mem y b ∧ R x y

/-- The exact range of an internally definable function is a set. -/
def Replaces (M : MembershipModel.{u}) : Prop :=
  ∀ a R, M.RelDef R → (∀ x, M.mem x a → ∃ y, R x y ∧ ∀ z, R x z → z = y) →
    M.Rep (fun y => ∃ x, M.mem x a ∧ R x y)

theorem holds_separation (h : M.Separates) (φ : ZFFormula) (n : Nat) :
    M.Holds (zfcSeparation φ n) := by
  unfold zfcSeparation
  apply Holds.allN
  intro ρ
  rw [eval_all]
  intro a
  obtain ⟨b, hb⟩ := h a _ (.of_eval φ ρ)
  refine ⟨b, ?_⟩
  rw [eval_all]
  intro x
  rw [eval_iff, eval_and, eval_reindex]
  exact (hb x).trans (and_congr_right fun _ => M.eval_congr fun i _ => by cases i <;> rfl)

theorem holds_collection (hM : M.Collects) (φ : ZFFormula) (n : Nat) :
    M.Holds (zfcCollection φ n) := by
  unfold zfcCollection
  apply Holds.allN
  intro ρ
  rw [eval_all]
  intro a
  rw [eval_imp, eval_ball]
  intro h
  let R := fun x y => M.eval φ (cons x (cons y ρ))
  have hh : ∀ x, M.mem x a → ∃ y, R x y := by
    intro x hx
    obtain ⟨y, hy⟩ := h x hx
    rw [eval_reindex] at hy
    exact ⟨y, (M.eval_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mp hy⟩
  obtain ⟨b, hb⟩ := hM a R (.of_eval φ ρ) hh
  refine ⟨b, ?_⟩
  rw [eval_ball]
  intro x hx
  obtain ⟨y, hy, hr⟩ := hb x hx
  rw [eval_bex]
  refine ⟨y, hy, ?_⟩
  rw [eval_reindex]
  exact (M.eval_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mpr hr

theorem holds_replacement (hM : M.Replaces) (φ : ZFFormula) (n : Nat) :
    M.Holds (functionalReplacement φ n) := by
  unfold functionalReplacement
  apply Holds.allN
  intro ρ
  rw [eval_all]
  intro a
  rw [eval_imp, eval_ball]
  intro h
  let R := fun x y => M.eval φ (cons x (cons y ρ))
  have hh : ∀ x, M.mem x a → ∃ y, R x y ∧ ∀ z, R x z → z = y := by
    intro x hx
    obtain ⟨y, hy, hu⟩ := h x hx
    rw [eval_reindex] at hy
    refine ⟨y, (M.eval_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mp hy, ?_⟩
    intro z hz
    rw [eval_all] at hu
    specialize hu z
    rw [eval_imp, eval_reindex] at hu
    exact hu ((M.eval_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mpr hz)
  obtain ⟨b, hb⟩ := hM a R (.of_eval φ ρ) hh
  refine ⟨b, ?_⟩
  rw [eval_all]
  intro y
  rw [eval_iff, eval_bex]
  refine (hb y).trans (exists_congr fun x => and_congr_right fun _ => ?_)
  rw [eval_reindex]
  exact M.eval_congr fun i _ => by rcases i with _ | _ | i <;> rfl

theorem profile_separation : M.profile .separation ↔ M.Separates := by
  constructor
  · intro h a P hd
    obtain ⟨φ, ρ, he⟩ := hd.formula
    have hs := h _ ⟨φ, φ.freeBound, Nat.le_succ _, rfl⟩
    unfold zfcSeparation at hs
    obtain ⟨b, hb⟩ := (M.eval_all _ _).mp (hs.body ρ) a
    refine ⟨b, fun x => ?_⟩
    have hr := (M.eval_all _ _).mp hb x
    rw [eval_iff, eval_mem, eval_and, eval_mem, eval_reindex] at hr
    refine hr.trans (and_congr Iff.rfl (Iff.trans (M.eval_congr ?_) (he x)))
    intro i _
    cases i <;> rfl
  · rintro h _ ⟨φ, n, _, rfl⟩
    exact holds_separation h φ n

theorem profile_collection : M.profile .collection ↔ M.Collects := by
  constructor
  · intro h a R hd hex
    obtain ⟨φ, ρ, he⟩ := hd.formula
    have hs := h _ ⟨φ, φ.freeBound, Nat.le_add_right _ 2, rfl⟩
    unfold zfcCollection at hs
    have hr := (M.eval_all _ _).mp (hs.body ρ) a
    rw [eval_imp, eval_ball] at hr
    obtain ⟨b, hb⟩ := hr fun x hx => by
      obtain ⟨y, hy⟩ := hex x hx
      refine ⟨y, ?_⟩
      rw [eval_reindex]
      exact (M.eval_congr fun i _ => by rcases i with _ | _ | _ <;> rfl).mpr ((he x y).mpr hy)
    rw [eval_ball] at hb
    refine ⟨b, fun x hx => ?_⟩
    obtain ⟨y, hy, ht⟩ := hb x hx
    rw [eval_reindex] at ht
    exact ⟨y, hy, (he x y).mp
      ((M.eval_congr fun i _ => by rcases i with _ | _ | _ <;> rfl).mp ht)⟩
  · rintro h _ ⟨φ, n, _, rfl⟩
    exact holds_collection h φ n

theorem profile_replacement : M.profile .replacement ↔ M.Replaces := by
  constructor
  · intro h a R hd hex
    obtain ⟨φ, ρ, he⟩ := hd.formula
    have hs := h _ ⟨φ, φ.freeBound, Nat.le_add_right _ 2, rfl⟩
    unfold functionalReplacement at hs
    have hr := (M.eval_all _ _).mp (hs.body ρ) a
    rw [eval_imp, eval_ball] at hr
    obtain ⟨b, hb⟩ := hr fun x hx => by
      obtain ⟨y, hy, hu⟩ := hex x hx
      refine ⟨y, ?_, ?_⟩
      · rw [eval_reindex]
        exact (M.eval_congr fun i _ => by rcases i with _ | _ | _ <;> rfl).mpr ((he x y).mpr hy)
      rw [eval_all]
      intro z
      rw [eval_imp, eval_reindex]
      intro hz
      exact hu z ((he x z).mp ((M.eval_congr fun i _ => by rcases i with _ | _ | _ <;> rfl).mp hz))
    rw [eval_all] at hb
    refine ⟨b, fun y => ?_⟩
    specialize hb y
    rw [eval_iff, eval_mem, eval_bex] at hb
    refine hb.trans (exists_congr fun x => and_congr_right fun _ => ?_)
    rw [eval_reindex]
    exact Iff.trans (M.eval_congr fun i _ => by rcases i with _ | _ | _ <;> rfl) (he x y)
  · rintro h _ ⟨φ, n, _, rfl⟩
    exact holds_replacement h φ n

/-- No other named axiom is needed for this implication. -/
theorem Replaces.of_collects (hs : M.Separates) (hc : M.Collects) : M.Replaces := by
  intro a R hd hex
  obtain ⟨b, hb⟩ := hc a R hd (fun x hx =>
    let ⟨y, hy, _⟩ := hex x hx
    ⟨y, hy⟩)
  have hr : M.ClassDef (fun y => ∃ x, M.mem x a ∧ R x y) := by
    apply Form.ex
    exact (Form.mem .last (.param a)).and (hd.app .last (.prev .only))
  refine (hs b _ hr).congr fun y => ⟨And.right, fun hy => ⟨?_, hy⟩⟩
  obtain ⟨x, hx, hxy⟩ := hy
  obtain ⟨z, hz, hz'⟩ := hb x hx
  obtain ⟨w, _, hu⟩ := hex x hx
  exact (hu z hz' |>.trans (hu y hxy).symm) ▸ hz

theorem profile_replacement_of_collection (hs : M.profile .separation)
    (hc : M.profile .collection) :
    M.profile .replacement :=
  profile_replacement.mpr (.of_collects (profile_separation.mp hs) (profile_collection.mp hc))

end TopologyByExample.Forcing.MembershipModel
