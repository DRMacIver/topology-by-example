/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTreeBounds
import TopologyByExample.Forcing.CaptureHull.Atomic
import TopologyByExample.Forcing.CaptureFinal.Reflect

/-!
# Uniform unbounded forcing formulas

Proves `equality_uniform`, `membership_uniform`, and `forces_uniform`: uniform `ZFFormula`
representations of `Forces P φ p ρ` valid in every transitive model `V` and for every
internal poset `P : ForcingPoset V`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset ZFFormula

/-- Uniform `ZFFormula` for `ForcesEq P p τ₁ τ₂` in any transitive model `V`. -/
theorem equality_uniform : ∃ φ : ZFFormula, ∀ {V : Set ZFSet.{u}} [TransitiveModel V]
    (P : ForcingPoset V) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ V) →
      ρ 0 = P.P → ρ 1 = P.le →
      (Realize V φ ρ ↔ ForcesEq P (ρ 2) (ρ 3) (ρ 4)) := by
  obtain ⟨φ, hφ⟩ := (pureDelta0_isForcesEqApprox.{u}.and CaptureHull.pair_test).toPureFormula.ex
  refine ⟨φ, fun {V} _ P ρ hρ he hl ↦ ?_⟩
  rw [hφ V (fun _ _ hu hv ↦ TransitiveModel.trans hu hv) _ hρ]
  simp only [envCons_zero, envCons_succ, he, hl]
  constructor
  · rintro ⟨F, -, hf, w, -, hw, hp⟩
    have ht := (isForcesEqApprox_iff_pureDelta0 P F).mpr hf
    exact (ht.mem_apply_iff (mem_dom.mpr ⟨_, hw⟩)).mp ((apply_eq_of_mem ht.1 hw).symm ▸ hp)
  intro hp
  obtain ⟨F, hf, hv, hd⟩ := exists_forcesEqApprox_mem P (hρ 3) (hρ 4)
  have hw := pair_apply_mem hv.1 hd
  exact ⟨_, hf, (isForcesEqApprox_iff_pureDelta0 P F).mp hv, _,
    mem_ran.mpr ⟨_, hw⟩, hw, (hv.mem_apply_iff hd).mpr hp⟩

/-- Uniform `ZFFormula` for `ForcesMem P p τ₁ τ₂` in any transitive model `V`. -/
theorem membership_uniform : ∃ φ : ZFFormula, ∀ {V : Set ZFSet.{u}} [TransitiveModel V]
    (P : ForcingPoset V) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ V) →
      ρ 0 = P.P → ρ 1 = P.le →
      (Realize V φ ρ ↔ ForcesMem P (ρ 2) (ρ 3) (ρ 4)) := by
  obtain ⟨ψ, hψ⟩ := equality_uniform.{u}
  have hr : PureFormula (fun T ρ ↦ Realize T ψ ρ) := ⟨ψ, fun _ _ _ _ ↦ Iff.rfl⟩
  let shift : ℕ → ℕ := fun | 0 => 4 | 1 => 5 | 2 => 2 | 3 => 7 | _ => 1
  obtain ⟨φ, hφ⟩ := (PureDelta0.mem 2 0).toPureFormula.and
    (PureFormula.ball 0 ((PureDelta0.pair_mem 0 3 2).toPureFormula.imp
      (PureFormula.bex 1 ((PureDelta0.pair_mem 0 1 3).toPureFormula.and
        (PureFormula.bex_pair_mem 6 ((PureDelta0.mem 0 4).toPureFormula.and
          ((PureDelta0.pair_mem 2 0 5).toPureFormula.and (hr.reindex shift))))))))
  refine ⟨φ, fun {V} _ P ρ hρ he hl ↦ ?_⟩
  rw [hφ V (fun _ _ ha hb ↦ TransitiveModel.trans ha hb) ρ hρ]
  simp only [envCons_zero, envCons_succ, he, hl]
  unfold ForcesMem
  refine and_congr_right fun _ ↦ forall_congr' fun q ↦ imp_congr_right fun hq ↦
    imp_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun hs ↦
      and_congr_right fun _ ↦ exists_congr fun z ↦ exists_congr fun t ↦
        and_congr_right fun hz ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  have hzu : z ∈ V := by
    have h1 := TransitiveModel.trans (hρ 4) hz
    exact TransitiveModel.trans (TransitiveModel.trans h1 (ZFSet.mem_pair.mpr (.inl rfl)))
      (ZFSet.mem_singleton.mpr rfl)
  have htu : t ∈ V := by
    have h1 := TransitiveModel.trans (hρ 4) hz
    exact TransitiveModel.trans (TransitiveModel.trans h1 (ZFSet.mem_pair.mpr (.inr rfl)))
      (ZFSet.mem_pair.mpr (.inr rfl))
  exact hψ P _ (fun i ↦ by
    rw [Function.comp_apply]
    rcases shift i with _ | _ | _ | _ | j
    · exact htu
    · exact hzu
    · exact TransitiveModel.trans P.P_mem hs
    · exact TransitiveModel.trans P.P_mem hq
    exact hρ j) he hl

/-- A `ZFFormula` expressing `IsName (ρ 0) (ρ 1)` in any transitive model `V`. -/
private theorem isName_uniform : ∃ φ : ZFFormula, ∀ {V : Set ZFSet.{u}} [TransitiveModel V]
    (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ V) → (Realize V φ ρ ↔ IsName (ρ 0) (ρ 1)) := by
  obtain ⟨φ, hφ⟩ := CaptureHull.name_test.{u}
  refine ⟨φ, fun {V} _ ρ hρ ↦ ?_⟩
  rw [hφ V (fun _ _ ha hb ↦ TransitiveModel.trans ha hb) ρ hρ]
  constructor
  · rintro ⟨S, -, hx, hs⟩
    exact IsNameSet.isName (fun a ha z hz ↦ by
      obtain ⟨τ, p, he, ht, hp⟩ := hs _ ha _ hz
      exact ⟨τ, ht, p, hp, he⟩) hx
  · intro hn
    obtain ⟨S, hs, hxs, hv⟩ := IsName.exists_nameSet_mem (hρ 0) (hρ 1) hn
    exact ⟨S, hs, hxs, fun a ha z hz ↦ by
      obtain ⟨τ, hτ, p, hp, he⟩ := hv a ha z hz
      exact ⟨τ, p, he, hτ, hp⟩⟩

/-- Uniform `ZFFormula` for `Forces P φ p ρ` in any transitive model `V`. -/
theorem forces_uniform (φ : ZFFormula) : ∃ ψ : ZFFormula, ∀ {V : Set ZFSet.{u}} [TransitiveModel V]
    (P : ForcingPoset V) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ V) →
      ρ 0 = P.P → ρ 1 = P.le →
      (Realize V ψ ρ ↔ Forces P φ (ρ 2) (fun i ↦ ρ (i + 3))) := by
  induction φ with
  | eq i j =>
    obtain ⟨ψ, hψ⟩ := equality_uniform.{u}
    let f : ℕ → ℕ := fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => i + 3 | _ => j + 3
    refine ⟨ψ.reindex f, fun {V} _ P ρ hρ he hl ↦ ?_⟩
    rw [realize_reindex, Forces]
    exact hψ P _ (fun k ↦ hρ (f k)) he hl
  | mem i j =>
    obtain ⟨ψ, hψ⟩ := membership_uniform.{u}
    let f : ℕ → ℕ := fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => i + 3 | _ => j + 3
    refine ⟨ψ.reindex f, fun {V} _ P ρ hρ he hl ↦ ?_⟩
    rw [realize_reindex, Forces]
    exact hψ P _ (fun k ↦ hρ (f k)) he hl
  | and φ₁ φ₂ ih₁ ih₂ =>
    obtain ⟨a, ha⟩ := ih₁
    obtain ⟨b, hb⟩ := ih₂
    refine ⟨a.and b, fun {V} _ P ρ hρ he hl ↦ ?_⟩
    rw [realize_and, Forces, ha P ρ hρ he hl, hb P ρ hρ he hl]
  | not φ ih =>
    obtain ⟨ψ, hψ⟩ := ih
    let f : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 0 | n + 3 => n + 4
    let r : PureFormula (fun T ρ ↦ Realize T ψ ρ) := ⟨ψ, fun _ _ _ _ ↦ Iff.rfl⟩
    obtain ⟨χ, hχ⟩ := (PureDelta0.mem 2 0).toPureFormula.and
      (PureFormula.ball 0 ((PureDelta0.pair_mem 0 3 2).toPureFormula.imp (r.reindex f).not))
    refine ⟨χ, fun {V} _ P ρ hρ he hl ↦ ?_⟩
    rw [hχ V (fun _ _ ha hb ↦ TransitiveModel.trans ha hb) ρ hρ, Forces]
    simp only [envCons_zero, envCons_succ, he, hl]
    refine and_congr_right fun _ ↦ forall_congr' fun q ↦ imp_congr_right fun hq ↦
      imp_congr_right fun _ ↦ not_congr ?_
    exact hψ P _ (fun k ↦ by
      rw [Function.comp_apply]
      rcases f k with _ | j
      · exact TransitiveModel.trans P.P_mem hq
      · exact hρ j) he hl
  | ex φ ih =>
    obtain ⟨ψ, hψ⟩ := ih
    obtain ⟨φN, hN⟩ := isName_uniform.{u}
    let f : ℕ → ℕ := fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 0 | n + 4 => n + 6
    let rn : PureFormula (fun T ρ ↦ Realize T φN ρ) := ⟨φN, fun _ _ _ _ ↦ Iff.rfl⟩
    let rψ : PureFormula (fun T ρ ↦ Realize T ψ ρ) := ⟨ψ, fun _ _ _ _ ↦ Iff.rfl⟩
    let g : ℕ → ℕ := fun | 0 => 3 | _ => 0
    obtain ⟨χ, hχ⟩ := (PureDelta0.mem 2 0).toPureFormula.and
      (PureFormula.ball 0 ((PureDelta0.pair_mem 0 3 2).toPureFormula.imp
        (PureFormula.bex 1 ((PureDelta0.pair_mem 0 1 3).toPureFormula.and
          ((rn.reindex g).and (rψ.reindex f)).ex))))
    refine ⟨χ, fun {V} _ P ρ hρ he hl ↦ ?_⟩
    rw [hχ V (fun _ _ ha hb ↦ TransitiveModel.trans ha hb) ρ hρ, Forces]
    simp only [envCons_zero, envCons_succ, he, hl]
    refine and_congr_right fun _ ↦ forall_congr' fun q ↦ imp_congr_right fun hq ↦
      imp_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun hr ↦
        and_congr_right fun _ ↦ exists_congr fun τ ↦ and_congr_right fun hτ ↦ ?_
    have h1 := hN (fun k ↦ envCons τ (envCons r (envCons q ρ)) (g k)) (fun k ↦ by
      rcases g k with _ | _ | _ | j
      · exact hτ
      · exact TransitiveModel.trans P.P_mem hr
      · exact TransitiveModel.trans P.P_mem hq
      · exact hρ j)
    have h2 := hψ P (fun k ↦ envCons τ (envCons r (envCons q ρ)) (f k)) (fun k ↦ by
      rcases f k with _ | _ | _ | j
      · exact hτ
      · exact TransitiveModel.trans P.P_mem hr
      · exact TransitiveModel.trans P.P_mem hq
      · exact hρ j) he hl
    have hc1 : envCons τ (envCons r (envCons q ρ)) (g 0) = P.P := he
    have hc2 : envCons τ (envCons r (envCons q ρ)) (g 1) = τ := rfl
    have hc3 : (fun i ↦ envCons τ (envCons r (envCons q ρ)) (f (i + 3))) =
        envCons τ (fun i ↦ ρ (i + 3)) := by
      funext i; cases i <;> rfl
    exact and_congr (by rwa [hc1, hc2] at h1) (by
      rw [hc3] at h2
      exact h2)

end TopologyByExample.Forcing.CaptureFinal
