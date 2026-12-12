/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Forcing.Examples.NSVGammaNModel
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Cuts

/-!
# Countable unions of basic intervals of cuts

A countable set of coordinates determines only countably many basic intervals. The complement
of their union is the intersection of the corresponding open complements.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]
variable {L X T a b : ZFSet.{0}} {r : ZFSet.{0} → ZFSet.{0} → Prop}

/-- If a countable set of coordinates supplies basic neighbourhoods covering an open set, its
complement is an internal countable intersection of opens. -/
theorem CutSystem.gdelta_of_countable (s : CutSystem M L X T a b r) {U E : ZFSet.{0}}
    (hu : U ∈ T) (he : E ∈ M) (hes : E ⊆ L) (hec : IsCountableIn M E)
    (hcov : ∀ d ∈ U, ∃ i ∈ E, ∃ j ∈ E, i ∈ d ∧ j ∉ d ∧
      ∀ e ∈ X, i ∈ e → j ∉ e → e ∈ U) :
    ∃ F ∈ M, F ⊆ T ∧ IsCountableIn M F ∧ ∀ p ∈ X, p ∉ U ↔ ∀ V ∈ F, p ∈ V := by
  let Good : ZFSet.{0} → ZFSet.{0} → Prop := fun i j ↦ ∀ d ∈ X, i ∈ d → j ∉ d → d ∈ U
  have hGood : Definable2 M Good := DefinablePred.ball_const trans s.hx
    ((DefinablePred.mem nonempty 1 0).imp ((DefinablePred.mem nonempty 2 0).not.imp
      (DefinablePred.mem_const (trans s.ht hu) 0)))
  let P := ZFSet.pairSep Good E E
  have hP : P ∈ M := pairSep_mem hGood he he
  have hPc : IsCountableIn M P := isCountableIn_of_subset hP (prod_mem he he) (by
    intro p hp
    obtain ⟨i, hi, j, hj, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩) (isCountableIn_prod he he hec hec)
  let R : ZFSet.{0} → ZFSet.{0} → Prop := fun p V ↦
    ∃ i ∈ E, ∃ j ∈ E, p = ZFSet.pair i j ∧ ∀ d ∈ X, d ∈ V ↔ i ∉ d ∨ j ∈ d
  have hR : Definable2 M R := (Delta0Pred.bex_const trans he
    (Delta0Pred.bex_const trans he ((Delta0Pred.isPair trans nonempty 1 0 2).and
      (Delta0Pred.ball_const trans s.hx ((Delta0Pred.mem nonempty 0 4).iff
        ((Delta0Pred.mem nonempty 2 0).not.or (Delta0Pred.mem nonempty 1 0))))))).toDefinable
  have hex : ∀ p ∈ P, ∃ V ∈ T, R p V := by
    intro p hp
    obtain ⟨i, hi, j, hj, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
    have hi' := s.neg i (hes hi)
    have hj' := s.pos j (hes hj)
    let D : ZFSet.{0} := {ZFSet.sep (fun d ↦ i ∉ d) X, ZFSet.sep (fun d ↦ j ∈ d) X}
    have hD : D ∈ M := upair_mem (trans s.ht hi') (trans s.ht hj')
    have hDT : D ⊆ T := fun _ h ↦ (ZFSet.mem_pair.mp h).elim
      (fun h' ↦ h'.symm ▸ hi') (fun h' ↦ h'.symm ▸ hj')
    refine ⟨ZFSet.sUnion D, union_open s.top hD hDT, i, hi, j, hj, rfl, fun d hd ↦ ?_⟩
    constructor
    · intro h
      obtain ⟨W, hw, hdW⟩ := ZFSet.mem_sUnion.mp h
      rcases ZFSet.mem_pair.mp hw with rfl | rfl
      · exact Or.inl (ZFSet.mem_sep.mp hdW).2
      · exact Or.inr (ZFSet.mem_sep.mp hdW).2
    · intro h
      rcases h with h | h
      · exact ZFSet.mem_sUnion.mpr ⟨ZFSet.sep (fun d ↦ i ∉ d) X,
          ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.mem_sep.mpr ⟨hd, h⟩⟩
      · exact ZFSet.mem_sUnion.mpr ⟨ZFSet.sep (fun d ↦ j ∈ d) X,
          ZFSet.mem_pair.mpr (Or.inr rfl), ZFSet.mem_sep.mpr ⟨hd, h⟩⟩
  obtain ⟨F, hf, hFT, hFc, hhit, hall⟩ := selectCountable hP s.ht hPc hR hex
  refine ⟨F, hf, hFT, hFc, fun d hd ↦ ⟨?_, ?_⟩⟩
  · intro hn V hv
    obtain ⟨p, hp, i, _, j, _, rfl, hV⟩ := hall V hv
    obtain ⟨k, _, l, _, heq, hG⟩ := ZFSet.mem_pairSep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact (hV d hd).mpr (or_iff_not_imp_left.mpr fun hi ↦ by
      by_contra hj
      exact hn (hG d hd (of_not_not hi) hj))
  · intro h hu'
    obtain ⟨i, hi, j, hj, hdi, hdj, hG⟩ := hcov d hu'
    have hp : ZFSet.pair i j ∈ P := ZFSet.mem_pairSep.mpr ⟨i, hi, j, hj, rfl, hG⟩
    obtain ⟨V, hv, k, _, l, _, heq, hV⟩ := hhit _ hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ((hV d hd).mp (h V hv)).elim (fun hn ↦ hn hdi) hdj

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
