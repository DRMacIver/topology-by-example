/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition

/-!
# Predicates defined by formulas without parameters

A predicate which is given by one formula without parameters in all transitive classes is definable
in every transitive model. For the forcing of equality and of membership there are formulas which
work for all posets of all transitive models.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section CSIteration

/-- Every `PureFormula` predicate yields a parameter-free `DefinablePred M`. -/
theorem PureFormula.toDefinablePred {M : Set ZFSet.{u}} [TransitiveModel M]
    {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hP : PureFormula P) :
    DefinablePred M (P M) := by
  obtain ⟨φ, hφ⟩ := hP
  refine ⟨φ.reindex (fun n => 2 * n), fun _ => ∅, fun _ => TransitiveModel.empty_mem M,
    fun ρ hρ => ?_⟩
  rw [realize_reindex]
  have hcomp : interleave ρ (fun _ => ∅) ∘ (fun n => 2 * n) = ρ :=
    funext fun n => interleave_even ρ (fun _ => ∅) n
  rw [hcomp]
  exact (hφ M (TransitiveModel.trans (M := M)) ρ hρ).symm

/-- `DefinablePred` combinator: bounded existential over `ran (ρ k)`. -/
theorem DefinablePred.bex_ran_ {M : Set ZFSet.{u}} [TransitiveModel M] (k : ℕ)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∃ x ∈ ran (ρ k), P (envCons x ρ)) :=
  have hTrans := TransitiveModel.trans (M := M)
  (DefinablePred.ex ((PureDelta0.mem_ran 0 (k + 1)).toPureFormula.toDefinablePred.and hP)).of_iff
    fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨x, _, hx, hPx⟩ => ⟨x, hx, hPx⟩,
        fun ⟨x, hx, hPx⟩ => ⟨x, hTrans (ran_mem (hρ k)) hx, hx, hPx⟩⟩

/-- `DefinablePred` combinator: bounded universal over `ran (ρ k)`. -/
theorem DefinablePred.ball_ran_ {M : Set ZFSet.{u}} [TransitiveModel M] (k : ℕ)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∀ x ∈ ran (ρ k), P (envCons x ρ)) :=
  (DefinablePred.bex_ran_ k hP.not).not.of_iff fun _ _ => by simp only [mem_ran, not_exists,
      not_and, not_not, forall_exists_index]

/-- `DefinablePred` combinator: bounded universal over `dom (ρ k)`. -/
theorem DefinablePred.ball_dom_ {M : Set ZFSet.{u}} [TransitiveModel M] (k : ℕ)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∀ x ∈ dom (ρ k), P (envCons x ρ)) :=
  have hTrans := TransitiveModel.trans (M := M)
  (DefinablePred.all ((PureDelta0.mem_dom 0 (k + 1)).toPureFormula.toDefinablePred.imp hP)).of_iff
    fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun h x hx => h x (hTrans (dom_mem (hρ k)) hx) hx, fun h x _ hx => h x hx⟩

/-- `DefinablePred` combinator: existential pair decomposition of `ρ k`. -/
theorem DefinablePred.bex_pair_ {M : Set ZFSet.{u}} [TransitiveModel M] (k : ℕ)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∃ a b, ρ k = ZFSet.pair a b ∧ P (envCons b (envCons a ρ))) :=
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  (DefinablePred.ex (DefinablePred.ex
    ((Delta0Pred.isPair hTrans hNe 1 0 (k + 2)).toDefinable.and hP))).of_iff fun ρ hρ => by
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨a, _, b, _, hEq, h⟩ => ⟨a, b, hEq, h⟩,
     fun ⟨a, b, hEq, h⟩ => ⟨a, hTrans (hTrans (hEq ▸ hρ k) (ZFSet.mem_pair.mpr (Or.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl),
       b, hTrans (hTrans (hEq ▸ hρ k) (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl)), hEq, h⟩⟩

/-- `DefinablePred` combinator: universal pair decomposition of `ρ k`. -/
theorem DefinablePred.ball_pair_ {M : Set ZFSet.{u}} [TransitiveModel M] (k : ℕ)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∀ a b, ρ k = ZFSet.pair a b → P (envCons b (envCons a ρ))) :=
  (DefinablePred.bex_pair_ k hP.not).not.of_iff fun _ _ => by simp only [not_exists, not_and,
      not_not]

/-- Parameter-free `ZFFormula` expressing `ForcesEq poset p a b` over any `[TransitiveModel M]`
uniformly in `poset.P, poset.le` (indices: `0=P, 1=le, 2=p, 3=a, 4=b`). -/
theorem exists_formula_forcesEq_model :
    ∃ φ : ZFFormula, ∀ {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
      {p a b : ZFSet.{u}}, p ∈ M → a ∈ M → b ∈ M → ∀ (ρ : ℕ → ZFSet.{u}),
      ρ 0 = poset.P → ρ 1 = poset.le → ρ 2 = p → ρ 3 = a → ρ 4 = b → (∀ i, ρ i ∈ M) →
      (Realize M φ ρ ↔ ForcesEq poset p a b) := by
  have hPairInF : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ w ∈ ran (ρ 0), ZFSet.pair (ZFSet.pair (ρ 4) (ρ 5)) w ∈ ρ 0 ∧ ρ 3 ∈ w) :=
    PureDelta0.bex_ran 0
      (((PureDelta0.bex_pair_mem 1
          ((PureDelta0.isPair 7 8 1).and (PureDelta0.eq 0 2))).of_iff fun ρ =>
          ⟨fun ⟨u, v, huv, hu, hv⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hv; rw [hu, hv] at huv; exact huv,
           fun h => ⟨ZFSet.pair (ρ 5) (ρ 6), ρ 0, h, rfl, rfl⟩⟩).and
        (PureDelta0.mem 4 0))
  obtain ⟨φ, hφ⟩ := ((pureDelta0_isForcesEqApprox.reindex
    (fun | 0 => 0 | 1 => 1 | _ => 2)).and hPairInF).toPureFormula.ex
  refine ⟨φ, fun {M} _ poset {p a b} _ ha hb ρ h0 h1 h2 h3 h4 hρM => ?_⟩
  rw [hφ M (TransitiveModel.trans (M := M)) ρ hρM]
  simp only [Function.comp_apply, envCons_zero, envCons_succ, h0, h1, h2, h3, h4]
  constructor
  · rintro ⟨F, _, hApproxRaw, w, _, habw, hpw⟩
    have hApprox : IsForcesEqApprox poset F :=
      (isForcesEqApprox_iff_pureDelta0 poset F).mpr hApproxRaw
    have hdom : ZFSet.pair a b ∈ dom F := mem_dom.mpr ⟨w, habw⟩
    exact (hApprox.mem_apply_iff hdom).mp ((apply_eq_of_mem hApprox.1 habw).symm ▸ hpw)
  · intro hFEq
    obtain ⟨F, hFM, hApprox, habF⟩ := exists_forcesEqApprox_mem poset ha hb
    refine ⟨F, hFM, (isForcesEqApprox_iff_pureDelta0 poset F).mp hApprox,
      apply F (ZFSet.pair a b), mem_ran.mpr ⟨_, pair_apply_mem hApprox.1 habF⟩,
      pair_apply_mem hApprox.1 habF, (hApprox.mem_apply_iff habF).mpr hFEq⟩

/-- Parameter-free `ZFFormula` expressing `ForcesMem poset p σ τ` over any `[TransitiveModel M]`
uniformly in `poset.P, poset.le` (indices: `0=P, 1=le, 2=p, 3=σ, 4=τ`). -/
theorem exists_formula_forcesMem_model :
    ∃ φ : ZFFormula, ∀ {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
      {p σ τ : ZFSet.{u}}, p ∈ M → σ ∈ M → τ ∈ M → ∀ (ρ : ℕ → ZFSet.{u}),
      ρ 0 = poset.P → ρ 1 = poset.le → ρ 2 = p → ρ 3 = σ → ρ 4 = τ → (∀ i, ρ i ∈ M) →
      (Realize M φ ρ ↔ ForcesMem poset p σ τ) := by
  obtain ⟨φEq, hφEq⟩ := exists_formula_forcesEq_model.{u}
  have hPF_eq : PureFormula (fun T ρ => Realize T φEq ρ) := ⟨φEq, fun _ _ _ _ => Iff.rfl⟩
  let sh : ℕ → ℕ := fun | 0 => 4 | 1 => 5 | 2 => 2 | 3 => 7 | _ => 1
  obtain ⟨φM, hφM⟩ := (PureDelta0.mem 2 0).toPureFormula.and
    (PureFormula.ball 0 ((PureDelta0.pair_mem 0 3 2).toPureFormula.imp
      (PureFormula.bex 1 ((PureDelta0.pair_mem 0 1 3).toPureFormula.and
        (PureFormula.bex_pair_mem 6 ((PureDelta0.mem 0 4).toPureFormula.and
          ((PureDelta0.pair_mem 2 0 5).toPureFormula.and (hPF_eq.reindex sh))))))))
  refine ⟨φM, fun {M} _ poset {p σ τ} _ hσ hτ ρ h0 h1 h2 h3 h4 hρM => ?_⟩
  have hTrans := TransitiveModel.trans (M := M)
  rw [hφM M hTrans ρ hρM]
  simp only [envCons_zero, envCons_succ, h0, h1, h2, h4]
  unfold ForcesMem
  refine and_congr_right fun _ => forall_congr' fun q => imp_congr_right fun _ =>
    imp_congr_right fun _ => exists_congr fun r => and_congr_right fun hr =>
    and_congr_right fun _ => exists_congr fun η => exists_congr fun t =>
    and_congr_right fun hηt => and_congr_right fun _ => and_congr_right fun _ => ?_
  have hrM : r ∈ M := hTrans poset.P_mem hr
  have hηM : η ∈ M :=
    hTrans (hTrans (hTrans hτ hηt) (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
  exact hφEq poset hrM hσ hηM _ (by simp [sh, h0]) (by simp [sh, h1]) rfl (by simp [sh, h3]) rfl
    fun k => by
      rcases k with _ | _ | _ | _ | _ <;>
        simp [sh, h0, h1, h3, poset.P_mem, poset.le_mem, hrM, hσ, hηM]

/-- Uniform forcing of equality inside `M`, valid for all sets `P, le, p, a, b`. -/
def UniformForcesEq (M : Set ZFSet.{u}) (P le p a b : ZFSet.{u}) : Prop :=
  Realize M (Classical.choose exists_formula_forcesEq_model.{u})
    (fun | 0 => P | 1 => le | 2 => p | 3 => a | _ => b)

/-- Uniform forcing of membership inside `M`, valid for all sets `P, le, p, σ, τ`. -/
def UniformForcesMem (M : Set ZFSet.{u}) (P le p σ τ : ZFSet.{u}) : Prop :=
  Realize M (Classical.choose exists_formula_forcesMem_model.{u})
    (fun | 0 => P | 1 => le | 2 => p | 3 => σ | _ => τ)

theorem uniformForcesEq_iff_forcesEq {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {p a b : ZFSet.{u}} (hp : p ∈ M) (ha : a ∈ M) (hb : b ∈ M) :
    UniformForcesEq M poset.P poset.le p a b ↔ ForcesEq poset p a b :=
  Classical.choose_spec exists_formula_forcesEq_model.{u} poset hp ha hb _
    rfl rfl rfl rfl rfl fun i => by
      rcases i with _ | _ | _ | _ | _ <;>
        first | exact poset.P_mem | exact poset.le_mem | exact hp | exact ha | exact hb

theorem uniformForcesMem_iff_forcesMem {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {p σ τ : ZFSet.{u}} (hp : p ∈ M) (hσ : σ ∈ M) (hτ : τ ∈ M) :
    UniformForcesMem M poset.P poset.le p σ τ ↔ ForcesMem poset p σ τ :=
  Classical.choose_spec exists_formula_forcesMem_model.{u} poset hp hσ hτ _
    rfl rfl rfl rfl rfl fun i => by
      rcases i with _ | _ | _ | _ | _ <;>
        first | exact poset.P_mem | exact poset.le_mem | exact hp | exact hσ | exact hτ

theorem definable5_uniformForcesEq {M : Set ZFSet.{u}} [TransitiveModel M] :
    DefinablePred M (fun ρ => UniformForcesEq M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  let φ := Classical.choose exists_formula_forcesEq_model.{u}
  have hPF : PureFormula (fun T ρ => Realize T φ ρ) := ⟨φ, fun _ _ _ _ => Iff.rfl⟩
  exact (hPF.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | _ => 4)).toDefinablePred.of_iff
    fun ρ _ => by
      have hEq : ρ ∘ (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | _ => 4) =
          (fun | 0 => ρ 0 | 1 => ρ 1 | 2 => ρ 2 | 3 => ρ 3 | _ => ρ 4) := by
        funext i; rcases i with _ | _ | _ | _ | _ <;> rfl
      change Realize M φ _ ↔ Realize M φ _
      exact Iff.of_eq (congrArg (Realize M φ) hEq)

theorem definable5_uniformForcesMem {M : Set ZFSet.{u}} [TransitiveModel M] :
    DefinablePred M (fun ρ => UniformForcesMem M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  let φ := Classical.choose exists_formula_forcesMem_model.{u}
  have hPF : PureFormula (fun T ρ => Realize T φ ρ) := ⟨φ, fun _ _ _ _ => Iff.rfl⟩
  exact (hPF.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | _ => 4)).toDefinablePred.of_iff
    fun ρ _ => by
      have hEq : ρ ∘ (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | _ => 4) =
          (fun | 0 => ρ 0 | 1 => ρ 1 | 2 => ρ 2 | 3 => ρ 3 | _ => ρ 4) := by
        funext i; rcases i with _ | _ | _ | _ | _ <;> rfl
      change Realize M φ _ ↔ Realize M φ _
      exact Iff.of_eq (congrArg (Realize M φ) hEq)

end CSIteration

end TopologyByExample.Forcing
