/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.FSRandom.Syntax

/-!
# A random stage of a finite support iteration

A stage consists of a name for the order and a table enumerating all tree names,
with the zero index reserved for the largest condition. The defining relation is
first-order over the ground model.

This argument was written by Gemini (Google's AI model) under the direction of
David R. MacIver. Codex (OpenAI's AI model) derived definability from the term
for a stage domain under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `FSRandomStageWith M α leα F e` asserts that `e : ω₁^M \ {∅} ↠ fsRndTreeNames M α` witnesses
`FSRandomStage M α leα F`. -/
def FSRandomStageWith (M : Set ZFSet.{u}) [TransitiveModel M]
    (α leα F e : ZFSet.{u}) : Prop :=
  α ∈ aleph2In M ∧ F ∈ fsNicePreorders M ∧
    ZFSet.IsFunc (aleph1In M) (fsRndTreeNames M α) e ∧
    (∀ τ ∈ fsRndTreeNames M α, ∃ ξ ∈ aleph1In M, ξ ≠ ∅ ∧ ZFSet.pair ξ τ ∈ e) ∧
    ∀ p ∈ fsDomain M α, ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
      FSNameMem (fsDomain M α) leα F p ξ η ↔ fsRndEffSub M α leα e p ξ η

/-- `FSRandomStage M α leα F` asserts that `α ∈ ω₂^M`, `F ∈ fsNicePreorders M`, and there exists
a surjection `e : ω₁^M \ {∅} ↠ fsRndTreeNames M α` in `M` such that `FSNameMem` of `F` equals
`fsRndEffSub` for `e`. -/
def FSRandomStage (M : Set ZFSet.{u}) [TransitiveModel M]
    (α leα F : ZFSet.{u}) : Prop :=
  α ∈ aleph2In M ∧ F ∈ fsNicePreorders M ∧
    ∃ e ∈ M, ZFSet.IsFunc (aleph1In M) (fsRndTreeNames M α) e ∧
      (∀ τ ∈ fsRndTreeNames M α, ∃ ξ ∈ aleph1In M, ξ ≠ ∅ ∧ ZFSet.pair ξ τ ∈ e) ∧
      ∀ p ∈ fsDomain M α, ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
        FSNameMem (fsDomain M α) leα F p ξ η ↔ fsRndEffSub M α leα e p ξ η

/-- A tree name remains a tree name at every later stage. -/
theorem fsRndTreeNames_mono {α β : ZFSet.{u}} (hα : α ∈ M) (hβ : β ∈ M) (hαβ : α ⊆ β) :
    fsRndTreeNames M α ⊆ fsRndTreeNames M β := by
  intro τ hτ
  obtain ⟨hτM, hf⟩ := (TransitiveModel.mem_funsIn rndBinSeqs_mem
    (cntSubsetsIn_mem (fsDomain_mem hα))).mp hτ
  refine (TransitiveModel.mem_funsIn rndBinSeqs_mem (cntSubsetsIn_mem (fsDomain_mem hβ))).mpr
    ⟨hτM, isFunc_mono hf (fun t ht ↦ ?_)⟩
  obtain ⟨htM, hsub, hc⟩ := (mem_cntSubsetsIn (fsDomain_mem hα)).mp ht
  exact (mem_cntSubsetsIn (fsDomain_mem hβ)).mpr
    ⟨htM, fun _ hp ↦ fsDomain_mono hα hβ hαβ (hsub hp), hc⟩

/-- The order on the names is defined uniformly in the stage and enumeration. -/
theorem definable_fsRandomStageWith {α l F e : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hα : DefTerm M α) (hl : DefTerm M l) (hF : DefTerm M F) (he : DefTerm M e) :
    DefinablePred M (fun ρ ↦ FSRandomStageWith M (α ρ) (l ρ) (F ρ) (e ρ)) := by
  have h1 := DefTerm.const (aleph1In_mem (M := M))
  have hN := defTerm_fsRndTreeNames hα
  unfold FSRandomStageWith
  refine .and (.mem' hα (.const aleph2In_mem))
    (.and (.mem' hF (.const fsNicePreorders_mem))
      (.and (.isFunc' h1 hN he) (.and (.ball' hN (.bex' h1 ?_))
        (.ball' (defTerm_fsDomain hα) (.ball' h1 (.ball' h1 (.iff ?_ ?_)))))))
  · exact .and (.not (.eq' (.var 0) (.const (TransitiveModel.empty_mem M))))
      (.mem' (.pair (.var 0) (.var 1)) (he.lift 2))
  · exact definable_nameMem (defTerm_fsDomain (hα.lift 3)) (hl.lift 3) (hF.lift 3)
      (.var 2) (.var 1) (.var 0)
  · exact definable_fsRndEffSub (hα.lift 3) (hl.lift 3) (he.lift 3) (.var 2) (.var 1) (.var 0)

/-- `FSRandomStage M` is `Definable3 M`. -/
theorem definable3_fsRandomStage : Definable3 M (FSRandomStage M) :=
  (definable_fsRandomStageWith (M := M) (.var 1) (.var 2) (.var 3) (.var 0)).ex.of_iff
    fun _ _ => by
    simp only [envCons_zero, envCons_succ, FSRandomStageWith, FSRandomStage]
    exact ⟨fun ⟨e, heM, hα, hF, hRest⟩ => ⟨hα, hF, e, heM, hRest⟩,
      fun ⟨hα, hF, e, heM, hRest⟩ => ⟨e, heM, hα, hF, hRest⟩⟩

end TopologyByExample.Forcing
