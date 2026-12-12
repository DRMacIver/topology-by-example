/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals

/-!
# Chains with upper bounds for their countable subsets

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing

private theorem surjectionToRange {M : Set ZFSet.{0}} {B A f : ZFSet.{0}}
    (hfM : f ∈ M) (hf : ZFSet.IsFunc B A f) : HasSurjectionIn M B (ran f) := by
  have hdom := dom_eq_of_isFunc hf
  refine ⟨f, hfM, hdom ▸ (isFunction_of_isFunc hf).isFunc_dom_ran, ?_⟩
  intro y hy
  obtain ⟨x, hxy⟩ := mem_ran.mp hy
  exact ⟨x, (ZFSet.pair_mem_prod.mp (hf.1 hxy)).1, hxy⟩

/-- The least indices of the preimages of a countable part of the range of an `ω₁`-sequence
are strictly bounded in `ω₁`, all internally to the model. -/
private theorem boundedPreimages {M : Set ZFSet.{0}} [TransitiveModel M] {A C f : ZFSet.{0}}
    (hfM : f ∈ M) (hf : ZFSet.IsFunc (aleph1In M) A f) (hCM : C ∈ M) (hC : C ⊆ ran f)
    (hCount : IsCountableIn M C) :
    ∃ α ∈ aleph1In M, ∀ x ∈ C, ∃ β ∈ α, ZFSet.pair β x ∈ f := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hκOrd := isOrdinal_aleph1In (M := M)
  let first (β : ZFSet.{0}) : Prop :=
    ∃ x ∈ C, ZFSet.pair β x ∈ f ∧ ∀ γ ∈ β, ZFSet.pair γ x ∉ f
  let I := ZFSet.sep first (aleph1In M)
  have hIM : I ∈ M := by
    have hFirst : Definable1 M first :=
      Delta0Pred.toDefinable <| Delta0Pred.bex_const hTrans hCM
        ((Delta0Pred.pair_mem_const hTrans hNe hfM 1 0).and
          (Delta0Pred.ball hTrans 1 (Delta0Pred.pair_mem_const hTrans hNe hfM 0 1).not))
    exact TransitiveModel.sep_mem_of_definable hFirst aleph1In_mem
  have hIsub : I ⊆ aleph1In M := ZFSet.sep_subset
  have hFirstMem {β x : ZFSet.{0}} (hβ : β ∈ I) (hβx : ZFSet.pair β x ∈ f) :
      x ∈ C ∧ ∀ γ ∈ β, ZFSet.pair γ x ∉ f := by
    obtain ⟨y, hy, hβy, hmin⟩ := (ZFSet.mem_sep.mp hβ).2
    rw [(isFunction_of_isFunc hf).2 β y x hβy hβx] at hy hmin
    exact ⟨hy, hmin⟩
  have hRestrict : ZFSet.IsFunc I C (restrict f I) := by
    refine ⟨fun p hp => ?_, fun β hβ => ?_⟩
    · obtain ⟨hpf, β, hβ, x, rfl⟩ := mem_restrict.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hβ, (hFirstMem hβ hpf).1⟩
    · obtain ⟨x, _, hβx, _⟩ := (ZFSet.mem_sep.mp hβ).2
      exact ⟨x, pair_mem_restrict.mpr ⟨hβx, hβ⟩, fun y hy =>
        (isFunction_of_isFunc hf).2 β y x (pair_mem_restrict.mp hy).1 hβx⟩
  have hInj : HasInjectionIn M I C := by
    refine ⟨restrict f I, restrict_mem hfM hIM, hRestrict, ?_⟩
    intro β hβ γ hγ x _ hβx hγx
    have hp := (pair_mem_restrict.mp hβx).1
    have hq := (pair_mem_restrict.mp hγx).1
    rcases (hκOrd.mem (hIsub hβ)).mem_trichotomous (hκOrd.mem (hIsub hγ)) with h | h | h
    · exact ((hFirstMem hγ hq).2 β h hp).elim
    · exact h
    · exact ((hFirstMem hβ hp).2 γ h hq).elim
  have hICount := isCountableIn_of_hasInjectionIn hIM hCM hInj hCount
  obtain ⟨α, hα, hBound⟩ := exists_bound_of_isCountableIn_aleph1 hIM hIsub hICount
  refine ⟨α, hα, fun x hx => ?_⟩
  obtain ⟨β, hβx⟩ := mem_ran.mp (hC hx)
  obtain ⟨γ, hγx, hmin⟩ := ZFSet.mem_wf.has_min {γ | ZFSet.pair γ x ∈ f} ⟨β, hβx⟩
  have hγκ : γ ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (hf.1 hγx)).1
  have hγI : γ ∈ I := ZFSet.mem_sep.mpr ⟨hγκ, x, hx, hγx, fun δ hδ hp => hmin δ hp hδ⟩
  exact ⟨γ, hBound γ hγI, hγx⟩

/-- If every internally countable part of `A` has an `R`-upper bound in `A`, there is an
internal `R`-chain of size at most `ω₁` with the same upper-bound property. -/
theorem longChain {M : Set ZFSet.{0}} [TransitiveModel M] {A : ZFSet.{0}}
    (hA : A ∈ M) {R : ZFSet.{0} → ZFSet.{0} → Prop} (hR : Definable2 M R)
    (step : ∀ C ∈ M, C ⊆ A → IsCountableIn M C → ∃ y ∈ A, ∀ x ∈ C, R x y) :
    ∃ D ∈ M, D ⊆ A ∧ HasInjectionIn M D (aleph1In M) ∧
      (∀ C ∈ M, C ⊆ D → IsCountableIn M C → ∃ y ∈ D, ∀ x ∈ C, R x y) ∧
      ∀ x ∈ D, ∀ y ∈ D, x ≠ y → R x y ∨ R y x := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hκOrd := isOrdinal_aleph1In (M := M)
  have hκM := aleph1In_mem (M := M)
  let advance (α r y : ZFSet.{0}) : Prop :=
    ∀ x ∈ A, (∃ β ∈ α, ZFSet.pair β x ∈ r) → R x y
  have hAdvance : Definable3 M advance :=
    DefinablePred.ball_const hTrans hA
      ((DefinablePred.bex hTrans 1 (Delta0Pred.pair_mem hTrans hNe 0 1 3).toDefinable).imp
        (hR.reindex (fun | 0 => 0 | 1 => 3 | n => n)))
  have hRanSub {B r : ZFSet.{0}} (hr : ZFSet.IsFunc B A r) : ran r ⊆ A := by
    intro x hx
    obtain ⟨β, hβx⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hr.1 hβx)).2
  obtain ⟨a₀, ha₀, _⟩ :=
    step ∅ (TransitiveModel.empty_mem M) (ZFSet.empty_subset _) isCountableIn_empty
  obtain ⟨f, hf, hseq⟩ := exists_ord_seq_of_step hκM hκOrd hA ha₀ hAdvance
    (fun α hα r hrM hr _ => by
      have hRngCount := isCountableIn_of_hasSurjectionIn (ran_mem hrM) (hTrans hκM hα)
        (surjectionToRange hrM hr) (isCountableIn_of_mem_aleph1In hα)
      obtain ⟨y, hy, hUpper⟩ := step (ran r) (ran_mem hrM) (hRanSub hr) hRngCount
      exact ⟨y, hy, fun x _ ⟨β, _, hβx⟩ => hUpper x (mem_ran.mpr ⟨β, hβx⟩)⟩)
  obtain ⟨hfM, hf⟩ := (TransitiveModel.mem_funsIn hκM hA).mp hf
  have hDM := ran_mem hfM
  have hSub := hRanSub hf
  have hBefore {β α x : ZFSet.{0}} (hα : α ∈ aleph1In M) (hβα : β ∈ α)
      (hβx : ZFSet.pair β x ∈ f) : R x (apply f α) :=
    hseq α hα x ((ZFSet.pair_mem_prod.mp (hf.1 hβx)).2)
      ⟨β, hβα, pair_mem_restrict.mpr ⟨hβx, hβα⟩⟩
  refine ⟨ran f, hDM, hSub,
    hasInjectionIn_of_hasSurjectionIn hDM hκM (surjectionToRange hfM hf), ?_, ?_⟩
  · intro C hCM hC hCount
    obtain ⟨α, hα, hBound⟩ := boundedPreimages hfM hf hCM hC hCount
    have hαf := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hα)
    refine ⟨apply f α, mem_ran.mpr ⟨α, hαf⟩, fun x hx => ?_⟩
    obtain ⟨β, hβα, hβx⟩ := hBound x hx
    exact hBefore hα hβα hβx
  · intro x hx y hy hxy
    obtain ⟨β, hβx⟩ := mem_ran.mp hx
    obtain ⟨α, hαy⟩ := mem_ran.mp hy
    have hβ := (ZFSet.pair_mem_prod.mp (hf.1 hβx)).1
    have hα := (ZFSet.pair_mem_prod.mp (hf.1 hαy)).1
    have hfn := isFunction_of_isFunc hf
    rcases (hκOrd.mem hβ).mem_trichotomous (hκOrd.mem hα) with h | rfl | h
    · exact Or.inl (apply_eq_of_mem hfn hαy ▸ hBefore hα h hβx)
    · exact (hxy (hfn.2 β x y hβx hαy)).elim
    · exact Or.inr (apply_eq_of_mem hfn hβx ▸ hBefore hβ h hαy)

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
