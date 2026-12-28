/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapWordGlue
import Mathlib.Tactic

/-!
# Two moving cubes representing the suspension of the common axis

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

/-- Two square parameters and the suspension time. -/
abbrev Params := (Bool → Box) × I

/-- Forget dead letters. -/
def project (w : Params) := (join (p (w.1 false)) (p (w.1 true)),w.2)

/-- Parameter projection to words and time. -/
theorem project_cont : Continuous project :=
  (cjoin.comp ((cp.comp ((continuous_apply false).comp continuous_fst)).prodMk
    (cp.comp ((continuous_apply true).comp continuous_fst)))).prodMk continuous_snd

/-- The parameters give the quotient topology. -/
theorem quotient_project : IsQuotientMap project := by
  apply project_cont.isClosedMap.isQuotientMap project_cont
  rintro ⟨⟨_,⟨⟨_,x,rfl⟩,⟨_,y,rfl⟩⟩,rfl⟩,t⟩
  exact ⟨(fun i ↦ cond i y x,t),rfl⟩

/-- Coordinates centered on the pulse belonging to slot i. -/
def loc (i : Bool) (w : Params) : Fin 3 → ℝ :=
  ![(w.1 i).1 - (1/2 : ℝ), (w.1 i).2 - (1/2 : ℝ),
    4 * ((w.2 : ℝ) - 1/2) + cond i (-weight (w.1 (!i))) (weight (w.1 (!i)))]

/-- A closed pulse in parameter space. -/
def live (i : Bool) : Set Params := {w | ∀ k, |loc i w k| ≤ 1/4}

/-- The open pulse in parameter space. -/
def core (i : Bool) : Set Params := {w | ∀ k, |loc i w k| < 1/4}

/-- Continuous coordinates before the quotient. -/
theorem loc_cont (i : Bool) (k : Fin 3) : Continuous fun w ↦ loc i w k := by
  fin_cases k <;> cases i <;> dsimp [loc,weight,cond] <;> fun_prop

/-- The pulse is closed. -/
theorem live_closed (i : Bool) : IsClosed (live i) := by
  simp only [live,ofPred_forall]
  exact isClosed_iInter fun k ↦ isClosed_le (loc_cont i k).abs continuous_const

/-- The pulse interior is open. -/
theorem core_open (i : Bool) : IsOpen (core i) := by
  simp only [core,ofPred_forall]
  exact isOpen_iInter_of_finite fun k ↦ isOpen_lt (loc_cont i k).abs continuous_const

/-- An interior point is in the closed pulse. -/
theorem core_sub (i : Bool) : core i ⊆ live i := fun _ h k ↦ (h k).le

/-- On a pulse, the corresponding letter has unit weight. -/
theorem live_one {w : Params} {i : Bool} (hw : w ∈ live i) : weight (w.1 i) = 1 := by
  have h₁ : |((w.1 i).1 : ℝ) - 1/2| ≤ 1/4 := hw 0
  have h₂ : |((w.1 i).2 : ℝ) - 1/2| ≤ 1/4 := hw 1
  unfold weight
  apply min_eq_left
  rw [← div_le_iff₀' (by norm_num : (0 : ℝ) < 4)]
  rw [abs_le] at h₁ h₂
  exact le_min (le_min (by linarith) (by linarith)) (le_min (by linarith) (by linarith))

/-- Two live letters occupy different time windows. -/
theorem unique_slot {w : Params} {i k : Bool} (hi : w ∈ live i) (hk : w ∈ live k) : i = k := by
  have a := abs_le.mp (hi 2)
  have b := abs_le.mp (hk 2)
  have e := live_one hi
  have f := live_one hk
  cases i <;> cases k <;> first | rfl | simp [loc,e,f] at a b; linarith

private theorem weight_of_eq {x y : Box} (e : p x = p y) : weight x = weight y :=
  congrArg (fun s : S ↦ s.val.1) e

private theorem eq_of_unit {x y : Box} (h : weight x = 1) (e : p x = p y) : x = y := by
  have h' := (weight_of_eq e).symm.trans h
  have he : mark x = mark y := congrArg Subtype.val e
  replace he : (x.1 : ℝ) = y.1 ∧ (x.2 : ℝ) = y.2 := by simpa [mark,h,h'] using he
  exact Prod.ext (Subtype.ext he.1) (Subtype.ext he.2)

private theorem recover {x y u v : Box} (e : join (p x) (p y) = join (p u) (p v)) :
    (p x = p u ∧ p y = p v) ∨ (p x = p v ∧ p y = p u ∧ weight x * weight y = 0) := by
  have h : word (p x,p y) = word (p u,p v) := congrArg Subtype.val e
  have h₀ := congrArg Prod.fst h
  have h₁ : weight x * weight y = weight u * weight v := congrArg (fun a ↦ a.2.1) h
  by_cases hn : weight x * weight y = 0
  · have hm := h₁.symm.trans hn
    change (p x).val + (p y).val = (p u).val + (p v).val at h₀
    rcases mul_eq_zero.mp hn with hx|hy <;> rcases mul_eq_zero.mp hm with hu|hv
    · rw [weight_zero _ hx,weight_zero _ hu,zero_add,zero_add] at h₀
      exact .inl ⟨Subtype.ext ((weight_zero _ hx).trans (weight_zero _ hu).symm),Subtype.ext h₀⟩
    · rw [weight_zero _ hx,weight_zero _ hv,zero_add,add_zero] at h₀
      exact .inr ⟨Subtype.ext ((weight_zero _ hx).trans (weight_zero _ hv).symm),Subtype.ext h₀,hn⟩
    · rw [weight_zero _ hy,weight_zero _ hu,add_zero,zero_add] at h₀
      exact .inr ⟨Subtype.ext h₀,Subtype.ext ((weight_zero _ hy).trans (weight_zero _ hu).symm),hn⟩
    · rw [weight_zero _ hy,weight_zero _ hv,add_zero,add_zero] at h₀
      exact .inl ⟨Subtype.ext h₀,Subtype.ext ((weight_zero _ hy).trans (weight_zero _ hv).symm)⟩
  · have ha : (weight x * weight y) • (p x).val = (weight u * weight v) • (p u).val :=
      congrArg (fun a ↦ a.2.2.1) h
    have hb : (weight x * weight y) • (p y).val = (weight u * weight v) • (p v).val :=
      congrArg (fun a ↦ a.2.2.2) h
    rw [← h₁] at ha hb
    exact .inl ⟨Subtype.ext (smul_right_injective _ hn ha),
      Subtype.ext (smul_right_injective _ hn hb)⟩

/-- Moving a lone letter between slots preserves its coordinates. -/
theorem transfer {w w' : Params} {i : Bool} (hi : w ∈ live i) (e : project w = project w') :
    ∃ k, loc i w = loc k w' := by
  have ht : w.2 = w'.2 := congrArg (fun x : Z × I ↦ x.2) e
  have hu := live_one hi
  rcases recover (congrArg Prod.fst e) with ⟨hx,hy⟩|⟨hx,hy,hz⟩
  · refine ⟨i,?_⟩
    cases i
    · simp [loc,eq_of_unit hu hx,weight_of_eq hy,ht]
    · simp [loc,eq_of_unit hu hy,weight_of_eq hx,ht]
  · refine ⟨!i,?_⟩
    cases i
    · rw [hu,one_mul] at hz
      simp [loc,eq_of_unit hu hx,ht,hz,(weight_of_eq hy).symm.trans hz]
    · rw [hu,mul_one] at hz
      simp [loc,eq_of_unit hu hy,ht,hz,(weight_of_eq hx).symm.trans hz]

end TopologyByExample.OpenProblems.Resolved.GapProduct
