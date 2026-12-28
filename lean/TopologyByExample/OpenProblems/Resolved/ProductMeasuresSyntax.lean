/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProductMeasuresModel

/-!
# A first-order sentence for finite control

The set of natural numbers is bound as a variable, so that one closed sentence expresses in every
transitive model that every set embeds in a set with finite control.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.FiniteControl

open Forcing Forcing.TransitiveModel Forcing.PureDelta0

private theorem injection_def (a b f : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsInjection (ρ a) (ρ b) (ρ f)) :=
  (isFunc a b f).and (ball a (ball (a + 1) (ball (b + 2)
    ((pair_mem 2 0 (f + 3)).imp ((pair_mem 1 0 (f + 3)).imp (eq 2 1))))))

private theorem finite_def (w a : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ ∃ n ∈ ρ w, HasBijectionIn T n (ρ a)) :=
  PureFormula.bex w (PureFormula.ex ((injection_def 1 (a + 2) 0).and
    ((isFunc 1 (a + 2) 0).and
      (ball (a + 2) (bex 2 (pair_mem 0 1 2))))).toPureFormula)

private theorem finite_iff (T : Set ZFSet.{u}) (a : ZFSet.{u}) :
    (∃ n ∈ ZFSet.omega, HasBijectionIn T n a) ↔ IsFiniteIn T a := by
  constructor
  · rintro ⟨n, hn, h⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨m, h⟩
  · rintro ⟨m, h⟩
    exact ⟨_, zfNat_mem_omega m, h⟩

private theorem hasInjection_def (a b : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ HasInjectionIn T (ρ a) (ρ b)) :=
  PureFormula.ex (injection_def (a + 1) (b + 1) 0).toPureFormula

/-- A triple belongs to a relation, with the pair bound as a variable. -/
private theorem triple_def (x z v t : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ZFSet.pair (ρ x) (ρ z)) (ρ v) ∈ ρ t) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ p ∈ ρ t, ∃ s ∈ p, ∃ a ∈ s,
      p = ZFSet.pair a (ρ v) ∧ a = ZFSet.pair (ρ x) (ρ z)) :=
    bex t (bex 0 (bex 0 ((isPair 0 (v + 3) 2).and (isPair (x + 3) (z + 3) 0))))
  refine h.of_iff fun ρ ↦ ?_
  constructor
  · rintro ⟨p, hp, _, _, a, _, rfl, rfl⟩
    exact hp
  · intro hm
    exact ⟨_, hm, _, ZFSet.mem_pair.mpr (.inr rfl), _, ZFSet.mem_pair.mpr (.inl rfl), rfl, rfl⟩

/-- A quadruple belongs to a relation, with the pairs bound as variables. -/
private theorem quadruple_def (i k x y t : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ZFSet.pair (ρ i) (ρ k)) (ZFSet.pair (ρ x) (ρ y)) ∈ ρ t) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ z ∈ ρ t, ∃ s ∈ z, ∃ a ∈ s, ∃ b ∈ s,
      z = ZFSet.pair a b ∧ a = ZFSet.pair (ρ i) (ρ k) ∧ b = ZFSet.pair (ρ x) (ρ y)) :=
    bex t (bex 0 (bex 0 (bex 1 ((isPair 1 0 3).and
      ((isPair (i + 4) (k + 4) 1).and (isPair (x + 4) (y + 4) 0))))))
  refine h.of_iff fun ρ ↦ ?_
  constructor
  · rintro ⟨z, hz, _, _, a, _, b, _, rfl, rfl, rfl⟩
    exact hz
  · intro hm
    exact ⟨_, hm, _, ZFSet.mem_pair.mpr (.inr rfl), _, ZFSet.mem_pair.mpr (.inl rfl), _,
      ZFSet.mem_pair.mpr (.inr rfl), rfl, rfl, rfl⟩

/-- Some value of the relation at `x` and `z` is at most `m`. -/
private def BoundedAt (w T x z m : ZFSet.{u}) : Prop :=
  ∃ v ∈ w, v ⊆ m ∧ ZFSet.pair (ZFSet.pair x z) v ∈ T

private theorem bounded_def (w T x z m : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ BoundedAt (ρ w) (ρ T) (ρ x) (ρ z) (ρ m)) :=
  bex w ((subset 0 (m + 1)).and (triple_def (x + 1) (z + 1) 0 (T + 1)))

private def TotalAt (N : Set ZFSet.{u}) (w L T : ZFSet.{u}) : Prop :=
  ∀ x ∈ L, ∀ z ∈ N, z ⊆ L → ∃ v ∈ w, ZFSet.pair (ZFSet.pair x z) v ∈ T

private theorem total_def (w L T : ℕ) :
    PureFormula (fun N : Set ZFSet.{u} ↦ fun ρ ↦ TotalAt N (ρ w) (ρ L) (ρ T)) :=
  PureFormula.ball L (PureFormula.all ((subset 0 (L + 2)).imp
    (bex (w + 2) (triple_def 2 1 0 (T + 3)))).toPureFormula)

private def AssignsAt (N : Set ZFSet.{u}) (w L R : ZFSet.{u}) : Prop :=
  ∀ x ∈ L, ∀ k ∈ w, ∃ E ∈ N, ∃ m ∈ w, (∃ n ∈ w, HasBijectionIn N n E) ∧
    ZFSet.pair (ZFSet.pair x k) (ZFSet.pair E m) ∈ R

private theorem assigns_def (w L R : ℕ) :
    PureFormula (fun N : Set ZFSet.{u} ↦ fun ρ ↦ AssignsAt N (ρ w) (ρ L) (ρ R)) :=
  PureFormula.ball L (PureFormula.ball (w + 1) (PureFormula.ex (PureFormula.bex (w + 3)
    ((finite_def (w + 4) 1).and (quadruple_def 3 2 1 0 (R + 4)).toPureFormula))))

/-- The final clause of finite control, for fixed points and bounds. -/
private def RealisedAt (N : Set ZFSet.{u}) (w L T x y k l E m m' : ZFSet.{u}) : Prop :=
  ∀ t ∈ N, t ⊆ L → HasInjectionIn N t l →
    (∀ c ∈ N, c ⊆ t → c ⊆ E → HasInjectionIn N c k) → ∀ a ∈ N, a ⊆ t →
    ∃ z ∈ N, z ⊆ L ∧ (∀ i ∈ t, i ∈ z ↔ i ∈ a) ∧ BoundedAt w T x z m ∧ BoundedAt w T y z m'

private theorem realised_def (w L T x y k l E m m' : ℕ) :
    PureFormula (fun N : Set ZFSet.{u} ↦ fun ρ ↦
      RealisedAt N (ρ w) (ρ L) (ρ T) (ρ x) (ρ y) (ρ k) (ρ l) (ρ E) (ρ m) (ρ m')) :=
  PureFormula.all ((subset 0 (L + 1)).toPureFormula.imp ((hasInjection_def 0 (l + 1)).imp
    ((PureFormula.all ((subset 0 1).toPureFormula.imp ((subset 0 (E + 2)).toPureFormula.imp
      (hasInjection_def 0 (k + 2))))).imp
      (PureFormula.all ((subset 0 1).toPureFormula.imp (PureFormula.ex
        ((subset 0 (L + 3)).and ((ball 2 ((mem 0 1).iff (mem 0 2))).and
          ((bounded_def (w + 3) (T + 3) (x + 3) 0 (m + 3)).and
            (bounded_def (w + 3) (T + 3) (y + 3) 0 (m' + 3))))).toPureFormula))))))

private def ControlledAt (N : Set ZFSet.{u}) (w L : ZFSet.{u}) : Prop :=
  ∀ T ∈ N, TotalAt N w L T → ∃ R ∈ N, AssignsAt N w L R ∧
    ∀ x ∈ L, ∀ y ∈ L, ∀ k ∈ w, ∀ l ∈ w, ∀ E ∈ N, ∀ E' ∈ N, ∀ m ∈ w, ∀ m' ∈ w,
      ZFSet.pair (ZFSet.pair x k) (ZFSet.pair E m) ∈ R →
      ZFSet.pair (ZFSet.pair y l) (ZFSet.pair E' m') ∈ R → m ⊆ l →
      RealisedAt N w L T x y k l E m m'

private theorem controlled_def (w L : ℕ) :
    PureFormula (fun N : Set ZFSet.{u} ↦ fun ρ ↦ ControlledAt N (ρ w) (ρ L)) :=
  PureFormula.all ((total_def (w + 1) (L + 1) 0).imp (PureFormula.ex
    ((assigns_def (w + 2) (L + 2) 0).and
      (PureFormula.ball (L + 2) (PureFormula.ball (L + 3) (PureFormula.ball (w + 4)
        (PureFormula.ball (w + 5) (PureFormula.all (PureFormula.all (PureFormula.ball (w + 8)
          (PureFormula.ball (w + 9) ((quadruple_def 7 5 3 1 8).toPureFormula.imp
            ((quadruple_def 6 4 2 0 8).toPureFormula.imp ((subset 1 4).toPureFormula.imp
              (realised_def (w + 10) (L + 10) 9 7 6 5 4 3 1 0)))))))))))))))

private theorem controlled_iff (N : Set ZFSet.{u}) (L : ZFSet.{u}) :
    ControlledAt N ZFSet.omega L ↔ ControlledIn N L := by
  simp only [ControlledAt, ControlledIn, TotalAt, AssignsAt, RealisedAt, BoundedAt, finite_iff]

private def Expanded (N : Set ZFSet.{u}) : Prop :=
  ∃ w ∈ N, w = ZFSet.omega ∧ ∀ A ∈ N, ∃ L ∈ N, HasInjectionIn N A L ∧ ControlledAt N w L

private theorem expanded_def : PureFormula (fun N : Set ZFSet.{u} ↦ fun _ ↦ Expanded N) :=
  PureFormula.ex ((isOmega 0).toPureFormula.and (PureFormula.all (PureFormula.ex
    ((hasInjection_def 1 0).and (controlled_def 2 0)))))

private theorem expanded_iff (N : Set ZFSet.{u}) [TransitiveModel N] :
    Expanded N ↔ PrincipleIn N := by
  constructor
  · rintro ⟨_, _, rfl, h⟩ A hA
    obtain ⟨L, hL, hAL, hc⟩ := h A hA
    exact ⟨L, hL, hAL, (controlled_iff N L).mp hc⟩
  · intro h
    refine ⟨_, omega_mem, rfl, fun A hA ↦ ?_⟩
    obtain ⟨L, hL, hAL, hc⟩ := h A hA
    exact ⟨L, hL, hAL, (controlled_iff N L).mpr hc⟩

/-- A single closed first-order sentence expresses in every transitive model that every set embeds
in a set with finite control. -/
theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ N : Set ZFSet.{0}, ∀ [TransitiveModel N], (Satisfies N φ ↔ PrincipleIn N) := by
  obtain ⟨φ, hφ⟩ := expanded_def.{0}.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun N _ ↦ ?_⟩
  exact (realize_closeAll (nonempty (M := N)) φ.freeBound φ (Expanded N)
    (hφ N trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem N)).trans (expanded_iff N)

end TopologyByExample.OpenProblems.Resolved.FiniteControl
