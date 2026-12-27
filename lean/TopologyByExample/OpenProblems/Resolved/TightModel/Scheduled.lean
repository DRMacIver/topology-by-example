/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Spec
public import TopologyByExample.OpenProblems.Resolved.TightModel.Size
public import TopologyByExample.OpenProblems.Resolved.TightModel.Specification
import TopologyByExample.Forcing.Iteration.Iterand.SmallNames
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.SequentialModels.SizeBound

/-!
# The actual prefixes are answered and have size at most ℵ₂

The table bounds every available pool before decoding its argument.
Use induction on the stage for these bounds, then a second induction
on cardinality using the chain condition.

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

/-- The scheduled pool is the one chosen by the table or the Mathias pool. -/
theorem either_pool (hp : ZFSet.pair (request α C L) (ZFSet.pair F U) ∈ d₀.graph)
    (hy : ZFSet.pair (t.pick α C) (record B σ τ) ∈ F)
    (hu : U = (mathiasIterSpec M).stageB α C L) :
    (d₀.run t).stageB α C L = B ∨ (d₀.run t).stageB α C L = U := by
  by_cases h : α ∈ evens (aleph2In M.carrier)
  · left
    simp only [run, alternate, mix, ite_eq_left h]
    exact d₀.hit t hp hy
  right
  simp only [run, alternate, mix, ite_eq_right h]
  exact hu.symm

/-- Every request made by the iteration is answered. -/
theorem answered (ha : α ∈ aleph2In M.carrier) :
    request α (csIterP M (d₀.run t) α) (csIterLe M (d₀.run t) α) ∈ dom d₀.graph ∧
    reservoir (d₀.run t) α ⊆ level (aleph2In M.carrier) (bundle_def φ hΩ) α := by
  induction α using ZFSet.inductionOn with
  | h α ih =>
    have ham := trans aleph2In_mem ha
    let A := csIterPoset M (d₀.run t) (ZFSet.mem_insert_of_mem _ ha)
    have hx : request α A.P A.le ∈ StageChoice.inputs M.carrier (aleph2In M.carrier)
        (wfRecGraph (grow (aleph2In M.carrier) (bundle_def φ hΩ)) α) := by
      refine input_of_bounded aleph2In_mem _ ha A.P_mem A.le_mem A.le_subset ?_ isOrdinal_aleph2In
      intro p hp z hz
      obtain ⟨_, hf, hd, _, hu⟩ := (mem_csIterP_raw (d₀.run t) ham).mp hp
      obtain ⟨i, y, rfl⟩ := hf.1 _ hz
      have hi := mem_dom.mpr ⟨_, hz⟩
      have hj := hd hi
      have hy := (hu _ hi).1
      rw [apply_eq_of_mem hf hz] at hy
      exact ⟨i, hj, y, (ih i hj (isOrdinal_aleph2In.isTransitive _ ha hj)).2 hy, rfl⟩
    have hd := d₀.domain _ (inputs_mono aleph2In_mem _ ha isOrdinal_aleph2In hx)
      (bundle_exists φ hΩ ham A rfl)
    refine ⟨hd, ?_⟩
    obtain ⟨F, _, U, _, B, _, σ, _, τ, _, hp, hy, he, _⟩ := d₀.find t hd
    have ht := level_trans (aleph2In M.carrier) (bundle_def φ hΩ) α
    obtain ⟨hf, hu⟩ := pair_parts ht (d₀.bounded aleph2In_mem ha hx hp)
    change (d₀.run t).stageB α A.P A.le ⊆ _
    rcases d₀.either_pool t hp hy he with h | h
    · rw [h]
      exact ht _ (pair_parts ht (pair_parts ht (ht _ hf hy)).2).1
    rw [h]
    exact ht _ hu

/-- All prefixes, including the entire iteration, have size at most ℵ₂. -/
theorem size (hc : GCHIn M.carrier)
    (ha : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    HasInjectionIn M.carrier (csIterP M (d₀.run t) α) (aleph2In M.carrier) := by
  have hcc := (d₀.pic t).aleph2CC (gchIn_implies_chIn hc)
  refine iteration_size (d₀.run t) hc ?_ ha
  intro β hb hs
  obtain ⟨_, _, _, _, _, _, _, _, _, _, hp, hy, he, hx, hn, hr⟩ :=
    d₀.find t (d₀.answered t hb).1
  unfold reservoir
  rcases d₀.either_pool t hp hy he with h | h
  · rw [h]
    have hcc' := csIter_stage_hasAleph2CC (d₀.run t) hcc (ZFSet.mem_insert_of_mem _ hb)
    exact hr.size rfl hx hn hc hcc' hs
  rw [h, he]
  let A := csIterPoset M (d₀.run t) (ZFSet.mem_insert_of_mem _ hb)
  have hC := Iterand.checkN_mem (M := M.carrier) (finSeqs_mem_of_mem omega_mem)
  have h1 := Iterand.hasInjectionIn_checkN_finSeqs M.carrier
  exact hasInjectionIn_pool hc A hC (hasInjectionIn_trans hC aleph1In_mem aleph2In_mem h1
    (hasInjectionIn_of_subset aleph1In_mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)))
    hs (laverNiceB_mem A.P_mem A.le_mem)
    fun τ (hτ : τ ∈ Iterand.niceN M.carrier (Iterand.checkN (finSeqs ZFSet.omega)) A.P A.le) ↦
      ⟨((Iterand.mem_powN A.P_mem hC).mp (ZFSet.mem_sep.mp hτ).1).2,
        Iterand.niceN_card (csIter_stage_hasAleph2CC (d₀.run t) hcc _) hC h1 hτ⟩

/-- At even stages the chosen order is used, for every preceding generic. -/
theorem placed (ha : α ∈ aleph2In M.carrier) (he : α ∈ evens (aleph2In M.carrier))
    (hg : IsGeneric (csIterPoset M (d₀.run t) (ZFSet.mem_insert_of_mem _ ha)) G) :
    let Q := (csIterStageQ M (d₀.run t) ha).eval hg
    Q.one = ∅ ∧ Chosen φ (M.extend _ hg).carrier (aleph2In M.carrier)
      (val G (t.pick α (csIterP M (d₀.run t) α))) Q.P Q.le := by
  let Q := csIterStageQ M (d₀.run t) ha
  have hd := (d₀.answered t ha).1
  obtain ⟨_, _, _, _, _, _, σ, _, τ, _, hp, hy, _, hx, hn, hr⟩ := d₀.find t hd
  have he₁ : Q.qP = σ := by
    unfold Q
    rw [csIterStageQ_QP]
    simp only [run, alternate, mix, ite_eq_left he]
    exact d₀.hit t hp hy
  have he₂ : Q.qLe = τ := by
    unfold Q
    rw [csIterStageQ_Qle]
    simp only [run, alternate, mix, ite_eq_left he]
    exact d₀.hit t hp hy
  have he₃ : Q.qOne = ∅ := by
    unfold Q
    rw [csIterStageQ_Qone]
    simp only [run, alternate, mix, ite_eq_left he]
    exact ite_eq_left hd
  exact ⟨by rw [Q.eval_one, he₃, val_empty], hr.property rfl hx hn Q he₁ he₂ hg⟩

end Portfolio

end TopologyByExample.Forcing.TightIteration
