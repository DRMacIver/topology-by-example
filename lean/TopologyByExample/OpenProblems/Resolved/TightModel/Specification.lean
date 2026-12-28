/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.ProperIteration.Iterands
public import TopologyByExample.OpenProblems.Resolved.TightModel.Lookup
public import TopologyByExample.OpenProblems.Resolved.TightModel.ResponseEval

/-!
# Countable support iteration with selected parameters

The alternating iteration has the chosen order at every even
stage and Mathias forcing at every odd stage. Both satisfy the
isomorphism condition over arbitrary prefixes.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageChoice

variable {ξ η z u v d e y α β γ Ω F U D : ZFSet.{u}} {φ : ZFFormula}

namespace Portfolio

variable {hΩ : Ω ∈ M.carrier} (d₀ : Portfolio φ hΩ) (t : Target M Ω)
  {i : StageChoice.Field} {g : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}


/-- The selected field has a definable graph. -/
theorem get_def (i : StageChoice.Field)
    (hg : DefinablePred M.carrier fun ρ ↦ ρ 3 = g (ρ 0) (ρ 1) (ρ 2)) :
    DefinablePred M.carrier fun ρ ↦ ρ 3 = d₀.get t i g (ρ 0) (ρ 1) (ρ 2) := by
  have hm := d₀.mem
  have hd : DefinablePred M.carrier fun ρ ↦
      (request (ρ 0) (ρ 1) (ρ 2) ∉ dom d₀.graph ∧ ρ 3 = g (ρ 0) (ρ 1) (ρ 2)) ∨
      ∃ F ∈ M.carrier, ∃ U ∈ M.carrier, ∃ B ∈ M.carrier, ∃ σ ∈ M.carrier, ∃ τ ∈ M.carrier,
      ∃ ξ ∈ M.carrier, ξ = t.pick (ρ 0) (ρ 1) ∧
        ZFSet.pair (request (ρ 0) (ρ 1) (ρ 2)) (ZFSet.pair F U) ∈ d₀.graph ∧
        ZFSet.pair ξ (record B σ τ) ∈ F ∧ ρ 3 = i.get B σ τ := by
    unfold request record
    cases i <;> simp only [Field.get] <;> zfdef [hg, t.graph]
  refine hd.of_iff fun ρ _ ↦ ⟨?_, ?_⟩
  · rintro (⟨h, he⟩ | ⟨_, _, _, _, _, _, _, _, _, _, _, _, rfl, h, hy, he⟩)
    · exact he.trans (d₀.miss t h).symm
    exact he.trans (d₀.hit t h hy).symm
  intro he
  by_cases h : request (ρ 0) (ρ 1) (ρ 2) ∈ dom d₀.graph
  · obtain ⟨_, hf, _, hu, _, hb, _, hs, _, ht, hp, hy, _, hx, _⟩ := d₀.find t h
    exact .inr ⟨_, hf, _, hu, _, hb, _, hs, _, ht, _, hx, rfl, hp, hy, he.trans (d₀.hit t hp hy)⟩
  exact .inl ⟨h, he.trans (d₀.miss t h)⟩

open Classical in
/-- The specification before interleaving Mathias forcing. -/
def iter : CSIterSpec M (aleph2In M.carrier) where
  κ_mem := aleph2In_mem
  κ_ord := isOrdinal_aleph2In
  stageB := d₀.get t .pool (mathiasIterSpec M).stageB
  stageQP := d₀.get t .carrier (mathiasIterSpec M).stageQP
  stageQle := d₀.get t .order (mathiasIterSpec M).stageQle
  stageQone := fun α C L ↦ if request α C L ∈ dom d₀.graph then ∅
    else (mathiasIterSpec M).stageQone α C L
  stageB_mem := d₀.get_mem t _ (mathiasIterSpec M).stageB_mem
  stageQP_mem := d₀.get_mem t _ (mathiasIterSpec M).stageQP_mem
  stageQle_mem := d₀.get_mem t _ (mathiasIterSpec M).stageQle_mem
  stageQone_mem := fun _ _ _ ha hc hl ↦ by
    split
    · exact empty_mem _
    exact (mathiasIterSpec M).stageQone_mem _ _ _ ha hc hl
  stageB_def := d₀.get_def t _ (mathiasIterSpec M).stageB_def
  stageQP_def := d₀.get_def t _ (mathiasIterSpec M).stageQP_def
  stageQle_def := d₀.get_def t _ (mathiasIterSpec M).stageQle_def
  stage_forced := by
    intro α ha A ho
    split
    next h =>
      obtain ⟨_, _, _, _, _, _, _, _, _, _, hp, hy, _, hx, hn, hr⟩ := d₀.find t h
      rw [d₀.hit t hp hy, d₀.hit t hp hy, d₀.hit t hp hy]
      exact hr.forced ho hx hn
    next h =>
      rw [d₀.miss t h, d₀.miss t h, d₀.miss t h]
      exact (mathiasIterSpec M).stage_forced α ha A ho

/-- The isomorphism condition holds independently of the prefix. -/
theorem supplies : Supplies (d₀.iter t) fun N Q ↦ IsPicIn N.carrier Q := by
  intro α ha A ho Q h₁ h₂ h₃ K hk
  unfold iter at h₁ h₂ h₃
  dsimp only at h₁ h₂ h₃
  by_cases h : request α A.P A.le ∈ dom d₀.graph
  · obtain ⟨_, _, _, _, _, _, _, _, _, _, hp, hy, _, hx, hn, hr⟩ := d₀.find t h
    rw [d₀.hit t hp hy] at h₁ h₂
    exact (pic_iff _).mp (hr.property ho hx hn Q h₁ h₂ hk).2.1
  rw [d₀.miss t h] at h₁ h₂
  rw [ite_eq_right h] at h₃
  rw [supplies_mathias _ ha A ho Q h₁ h₂ h₃ K hk]
  exact isPicIn_mathias

/-- The full iteration. -/
abbrev run := alternate (d₀.iter t) (mathiasIterSpec M)

/-- All iterands in the scheduled iteration satisfy PIC. -/
theorem pic : AllPic (d₀.run t) :=
  allPic_alternate (d₀.supplies t) (supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias)

end Portfolio

end TopologyByExample.Forcing.TightIteration
