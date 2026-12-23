/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureHull.Names

/-!
# Atomic forcing formulas uniform over the universes

We use the recursive equality approximations for names. The size
hypothesis places a suitable approximation in the ambient structure
on each side of the comparison.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureHull

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J J' I₀ I₁ : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration CaptureSymmetry ZFFormula

variable {M' : CTM.{u}} {Λ : Layout M} {κ : ZFSet.{u}}

/-- An order small enough for its forcing relation to be read in the structure. -/
structure Fits (P : ForcingPoset V) (θ : ZFSet.{u}) : Prop extends Size V θ where
  points : P.P ∈ space V θ
  order : P.le ∈ space V θ
  power : powersetIn V P.P ∈ space V θ

/-- The coordinates of a pair in the structure are in the structure. -/
theorem Size.unpair (h : Size V θ) (hp : ZFSet.pair x y ∈ space V θ) :
    x ∈ space V θ ∧ y ∈ space V θ :=
  ⟨h.down (h.down hp (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl),
    h.down (h.down hp (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl))⟩

/-- The formula testing whether a pair is assigned a value containing
the condition in an equality approximation. -/
theorem pair_test : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    ∃ w ∈ ran (ρ 0), ZFSet.pair (ZFSet.pair (ρ 4) (ρ 5)) w ∈ ρ 0 ∧ ρ 3 ∈ w := by
  have hv : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.pair (ZFSet.pair (ρ 5) (ρ 6)) (ρ 0) ∈ ρ 1 := by
    refine (PureDelta0.bex_pair_mem 1
      ((PureDelta0.isPair 7 8 1).and (PureDelta0.eq 0 2))).of_iff fun ρ ↦ ?_
    change (∃ u v, ZFSet.pair u v ∈ ρ 1 ∧ u = ZFSet.pair (ρ 5) (ρ 6) ∧ v = ρ 0) ↔ _
    exact ⟨fun ⟨_, _, h, e, e'⟩ ↦ by rwa [e, e'] at h, fun h ↦ ⟨_, _, h, rfl, rfl⟩⟩
  exact .bex_ran 0 (hv.and (PureDelta0.mem 4 0))

/-- A common formula for equality forcing. -/
theorem equality : ∃ φ : ZFFormula, ∀ {V : Set ZFSet.{u}} [TransitiveModel V]
    (P : ForcingPoset V) {θ}, Fits P θ → ∀ ρ, (∀ i, ρ i ∈ space V θ) →
      ρ 0 = P.P → ρ 1 = P.le →
      (Realize (space V θ) φ ρ ↔ ForcesEq P (ρ 2) (ρ 3) (ρ 4)) := by
  obtain ⟨φ, hφ⟩ := (pureDelta0_isForcesEqApprox.{u}.and pair_test).toPureFormula.ex
  refine ⟨φ, fun P θ h ρ hρ he hl ↦ ?_⟩
  rw [hφ _ (fun _ _ hu hv ↦ h.down hu hv) _ hρ]
  simp only [envCons_zero, envCons_succ, he, hl]
  constructor
  · rintro ⟨F, -, hf, w, -, hw, hp⟩
    have ht := (isForcesEqApprox_iff_pureDelta0 P F).mpr hf
    exact (ht.mem_apply_iff (mem_dom.mpr ⟨_, hw⟩)).mp ((apply_eq_of_mem ht.1 hw).symm ▸ hp)
  intro hp
  obtain ⟨F, hf, hv, hd⟩ := exists_forcesEqApprox_mem_heredCardLtIn
    h.mem h.regular h.omega P h.power (hρ 3) (hρ 4)
  have hw := pair_apply_mem hv.1 hd
  exact ⟨_, hf, (isForcesEqApprox_iff_pureDelta0 P F).mp hv, _,
    mem_ran.mpr ⟨_, hw⟩, hw, (hv.mem_apply_iff hd).mpr hp⟩

/-- A common formula for membership forcing. -/
theorem membership : ∃ φ : ZFFormula, ∀ {V : Set ZFSet.{u}} [TransitiveModel V]
    (P : ForcingPoset V) {θ}, Fits P θ → ∀ ρ, (∀ i, ρ i ∈ space V θ) →
      ρ 0 = P.P → ρ 1 = P.le →
      (Realize (space V θ) φ ρ ↔ ForcesMem P (ρ 2) (ρ 3) (ρ 4)) := by
  obtain ⟨ψ, hψ⟩ := equality.{u}
  have hr : PureFormula (fun T ρ ↦ Realize T ψ ρ) := ⟨ψ, fun _ _ _ _ ↦ Iff.rfl⟩
  let shift : ℕ → ℕ := fun | 0 => 4 | 1 => 5 | 2 => 2 | 3 => 7 | _ => 1
  obtain ⟨φ, hφ⟩ := (PureDelta0.mem 2 0).toPureFormula.and
    (PureFormula.ball 0 ((PureDelta0.pair_mem 0 3 2).toPureFormula.imp
      (PureFormula.bex 1 ((PureDelta0.pair_mem 0 1 3).toPureFormula.and
        (PureFormula.bex_pair_mem 6 ((PureDelta0.mem 0 4).toPureFormula.and
          ((PureDelta0.pair_mem 2 0 5).toPureFormula.and (hr.reindex shift))))))))
  refine ⟨φ, fun P θ h ρ hρ he hl ↦ ?_⟩
  rw [hφ _ (fun _ _ hu hv ↦ h.down hu hv) _ hρ]
  simp only [envCons_zero, envCons_succ, he, hl]
  unfold ForcesMem
  refine and_congr_right fun _ ↦ forall_congr' fun q ↦ imp_congr_right fun hq ↦
    imp_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun hs ↦
      and_congr_right fun _ ↦ exists_congr fun z ↦ exists_congr fun t ↦
        and_congr_right fun hz ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  have hu := h.unpair (h.down (hρ 4) hz)
  exact hψ P h _ (fun i ↦ by
    rw [Function.comp_apply]
    rcases shift i with _ | _ | _ | _ | j
    · exact hu.2
    · exact hu.1
    · exact h.down h.points hs
    · exact h.down h.points hq
    exact hρ j) he hl

end TopologyByExample.Forcing.CaptureHull
