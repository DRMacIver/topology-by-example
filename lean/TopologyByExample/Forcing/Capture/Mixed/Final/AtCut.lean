/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.VStageReflect
public import TopologyByExample.Forcing.Capture.Mixed.Final.BridgeFins
public import TopologyByExample.Forcing.Capture.Mixed.Stages.Recursion
public import TopologyByExample.Forcing.Capture.Mixed.Canonical.Recursion
public import TopologyByExample.Forcing.Capture.Mixed.Canonical.Selection
public import TopologyByExample.Forcing.Internal.HTheta

/-!
# The value of a recipe at a stage, as a formula

A recipe defines a sequence by recursion on the stages. `IsAtCut` says, by a formula with the two
tables and the stage as parameters, that a set is the value at that stage: some function on a
transitive set satisfies the recursion and takes this value. The formula is the same in all
transitive models (`isAtCut_uniform`), and it defines the value (`isAtCut_iff`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel Elementary CaptureStages CaptureCanonical CaptureFormula
  TreePoset ZFFormula FormulaMeta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K : ZFSet.{u}}

/-- A single uniform relation characterizing `c = atCut Φ he ht i`. -/
def IsAtCut (Φ : Recipe.{u}) (V : Set ZFSet.{u}) [TransitiveModel V]
    (E T i c : ZFSet.{u}) : Prop :=
  ∃ g ∈ V, IsFunction g ∧ (∀ x ∈ dom g, ∀ y ∈ x, y ∈ dom g) ∧
    i ∈ dom g ∧ apply g i = c ∧
    ∀ x ∈ dom g,
      Select V (Rule Φ V E T x
        (ZFSet.sep (fun p ↦ ∃ y ∈ x, ∃ w ∈ V, p = ZFSet.pair y w) g)) (apply g x)

/-- `IsAtCut Φ` is a uniform formula independent of `V`. -/
theorem isAtCut_uniform (Φ : Recipe.{u}) :
    TreePoset.Uniform.{u} fun V _ ρ ↦ IsAtCut Φ V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have hSel : TreePoset.Uniform.{u} fun V _ ρ ↦
      Select V (Rule Φ V (ρ 0) (ρ 1) (ρ 2) (ρ 3)) (ρ 4) :=
    (CaptureCanonical.selection (S := fun V _ ρ ↦ Rule Φ V (ρ 1) (ρ 2) (ρ 3) (ρ 4))
      ((rule Φ).reindex (fun | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 5 | _ => 0))).reindex
      (fun | 0 => 4 | 1 => 0 | 2 => 1 | 3 => 2 | _ => 3)
  have hTr : TreePoset.Uniform.{u} fun _ _ ρ ↦ ∀ x ∈ dom (ρ 0), ∀ y ∈ x, y ∈ dom (ρ 0) :=
    CaptureFormula.ball (CaptureFormula.Term.domain (.var 0))
      (CaptureFormula.ball (.var 0)
        (CaptureFormula.mem (.var 0) (CaptureFormula.Term.domain (.var 2))))
  have hIn : TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ 3 ∈ dom (ρ 0) :=
    CaptureFormula.mem (.var 3) (CaptureFormula.Term.domain (.var 0))
  have hAp : TreePoset.Uniform.{u} fun _ _ ρ ↦ apply (ρ 0) (ρ 3) = ρ 4 :=
    CaptureFormula.eq (CaptureFormula.Term.value (.var 0) (.var 3)) (.var 4)
  have hSep : TreePoset.Uniform.{u} fun V _ ρ ↦
      ∀ p ∈ V, p ∈ ρ 0 ↔ p ∈ ρ 2 ∧ ∃ y ∈ ρ 1, ∃ w ∈ V, p = ZFSet.pair y w :=
    CaptureFormula.all ((CaptureFormula.mem (.var 0) (.var 1)).iff
      ((CaptureFormula.mem (.var 0) (.var 3)).and
        (CaptureFormula.bex (.var 2) (TreePoset.Uniform.ex
          (CaptureFormula.eq (.var 2) (CaptureFormula.Term.pair (.var 1) (.var 0)))))))
  have hSelAp : TreePoset.Uniform.{u} fun V _ ρ ↦
      Select V (Rule Φ V (ρ 3) (ρ 4) (ρ 1) (ρ 0)) (apply (ρ 2) (ρ 1)) :=
    (TreePoset.Uniform.ex
      ((CaptureFormula.eq (.var 0) (CaptureFormula.Term.value (.var 3) (.var 2))).and
        (hSel.reindex (fun | 0 => 4 | 1 => 5 | 2 => 2 | 3 => 1 | _ => 0)))).of_iff
      fun _ _ ρ hρ ↦ by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun ⟨_, _, hw, hs⟩ ↦ by rwa [hw] at hs,
          fun hs ↦ ⟨apply (ρ 2) (ρ 1), apply_mem (hρ 2) (hρ 1), rfl, hs⟩⟩
  have hBody : TreePoset.Uniform.{u} fun V _ ρ ↦
      ρ 0 ∈ dom (ρ 1) →
        ∃ s ∈ V, (∀ p ∈ V, p ∈ s ↔ p ∈ ρ 1 ∧ ∃ y ∈ ρ 0, ∃ w ∈ V, p = ZFSet.pair y w) ∧
          Select V (Rule Φ V (ρ 2) (ρ 3) (ρ 0) s) (apply (ρ 1) (ρ 0)) :=
    ((CaptureFormula.mem (.var 0) (CaptureFormula.Term.domain (.var 1))).not.or
      (TreePoset.Uniform.ex
        ((hSep.reindex fun | 0 => 0 | 1 => 1 | _ => 2).and hSelAp))).of_iff
      fun _ _ _ _ ↦ by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, imp_iff_not_or]
  have hAll : TreePoset.Uniform.{u} fun V _ ρ ↦
      ∀ x ∈ V, x ∈ dom (ρ 0) →
        ∃ s ∈ V, (∀ p ∈ V, p ∈ s ↔ p ∈ ρ 0 ∧ ∃ y ∈ x, ∃ w ∈ V, p = ZFSet.pair y w) ∧
          Select V (Rule Φ V (ρ 1) (ρ 2) x s) (apply (ρ 0) x) :=
    (TreePoset.Uniform.ex hBody.not).not.of_iff fun _ _ _ _ ↦ by
      simp only [envCons_zero, envCons_succ, not_exists, not_and, not_not]
  refine (TreePoset.Uniform.ex (CaptureCanonical.function.and
    (hTr.and (hIn.and (hAp.and hAll))))).of_iff
    fun V _ ρ _ ↦ exists_congr fun g ↦ and_congr_right fun hgV ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦
        ⟨fun h x hx ↦ by
            obtain ⟨s, hsV, hsiff, hsel⟩ := h x (trans (dom_mem hgV) hx) hx
            have : s = ZFSet.sep (fun p ↦ ∃ y ∈ x, ∃ w ∈ V, p = ZFSet.pair y w) g :=
              ZFSet.ext fun p ↦ by
                by_cases hp : p ∈ V
                · exact (hsiff p hp).trans
                    (ZFSet.mem_sep (p := fun p ↦ ∃ y ∈ x, ∃ w ∈ V, p = ZFSet.pair y w)).symm
                · exact ⟨fun h' ↦ (hp (trans hsV h')).elim,
                    fun h' ↦ (hp (trans hgV (ZFSet.mem_sep.mp h').1)).elim⟩
            exact this ▸ hsel,
         fun h x _ hx ↦ by
            have hsep_mem : ZFSet.sep (fun p ↦ ∃ y ∈ x, ∃ w ∈ V, p = ZFSet.pair y w) g ∈ V :=
              sep_mem_of_definable ((DefinablePred.bex_const trans (trans (dom_mem hgV) hx)
                (DefinablePred.ex (Delta0Pred.isPair trans nonempty 1 0 2).toDefinable)).of_iff
                fun _ _ ↦ by simp only [envCons_zero, envCons_succ]) hgV
            exact ⟨_, hsep_mem, fun _ _ ↦ ZFSet.mem_sep, h x hx⟩⟩

private theorem insert_tc_trans {x y z : ZFSet.{u}}
    (hy : y ∈ insert x (tc x)) (hz : z ∈ y) : z ∈ insert x (tc x) :=
  ZFSet.mem_insert_of_mem _ ((ZFSet.mem_insert_iff.mp hy).elim
    (fun he ↦ subset_tc x (he ▸ hz)) fun h ↦ isTransitive_tc x _ h hz)

/-- For every `i ∈ V`, `IsAtCut Φ V E T i c` holds iff `c = atCut Φ he ht i`. -/
theorem isAtCut_iff (Φ : Recipe.{u}) {E T i c : ZFSet.{u}}
    (he : E ∈ V) (ht : T ∈ V) (hi : i ∈ V) :
    IsAtCut Φ V E T i c ↔ c = atCut Φ he ht i := by
  constructor
  · rintro ⟨g, hgV, hgfn, hgtr, hid, happi, hrec⟩
    have hval : ∀ x, x ∈ dom g → apply g x = atCut Φ he ht x := fun x ↦ by
      induction x using ZFSet.inductionOn with
      | h x ih =>
        intro hxd
        have htab : ZFSet.sep (fun p ↦ ∃ y ∈ x, ∃ w ∈ V, p = ZFSet.pair y w) g =
            table Φ he ht x := ZFSet.ext fun p ↦ by
          rw [ZFSet.mem_sep, table, mem_wfRecGraph]
          exact ⟨fun ⟨hpg, y, hyx, _, _, hp⟩ ↦ hp ▸ ⟨y, hyx, congrArg (ZFSet.pair y)
                ((apply_eq_of_mem hgfn (hp ▸ hpg)).symm.trans (ih y hyx (hgtr x hxd y hyx)))⟩,
            fun ⟨y, hyx, hp⟩ ↦ hp ▸
              ⟨by change ZFSet.pair y (atCut Φ he ht y) ∈ g
                  rw [← ih y hyx (hgtr x hxd y hyx)]; exact pair_apply_mem hgfn (hgtr x hxd y hyx),
                y, hyx, atCut Φ he ht y,
                by rw [← ih y hyx (hgtr x hxd y hyx)]
                   exact apply_mem hgV (trans (dom_mem hgV) (hgtr x hxd y hyx)),
                rfl⟩⟩
        have hs1 := hrec x hxd; rw [htab] at hs1
        change apply g x = wfRec (step Φ he ht) x; rw [wfRec_eq]
        exact Select.unique (apply_mem hgV (trans (dom_mem hgV) hxd))
          (step_mem Φ he ht x (trans (dom_mem hgV) hxd) _
            (table_mem Φ he ht (trans (dom_mem hgV) hxd)))
          hs1
          (step_spec Φ he ht (trans (dom_mem hgV) hxd)
            (table_mem Φ he ht (trans (dom_mem hgV) hxd))).2
    exact happi.symm.trans (hval i hid)
  · rintro rfl
    let t := insert i (tc i); have htV := TransitiveModel.insert_mem hi (tc_mem hi)
    have hfn := csIter_isFunction_wfRecGraph (step Φ he ht) t
    have hdom : ∀ x, x ∈ dom (wfRecGraph (step Φ he ht) t) ↔ x ∈ t := fun x ↦ by
      rw [mem_dom]
      exact ⟨fun ⟨_, hv⟩ ↦ let ⟨_, hx', hp⟩ := mem_wfRecGraph.mp hv; (ZFSet.pair_inj.mp hp).1 ▸ hx',
        fun hx ↦ ⟨atCut Φ he ht x, mem_wfRecGraph.mpr ⟨x, hx, rfl⟩⟩⟩
    refine ⟨wfRecGraph (step Φ he ht) t, wfRecGraph_mem (step_mem Φ he ht) (step_def Φ he ht) htV,
      hfn, fun _ hxd _ hyx ↦ (hdom _).mpr (insert_tc_trans ((hdom _).mp hxd) hyx),
      (hdom i).mpr (ZFSet.mem_insert _ _),
      apply_eq_of_mem hfn (mem_wfRecGraph.mpr ⟨i, ZFSet.mem_insert _ _, rfl⟩), fun x hxd ↦ ?_⟩
    have hxt := (hdom x).mp hxd; have hxV := trans htV hxt
    have htab : ZFSet.sep (fun p ↦ ∃ y ∈ x, ∃ w ∈ V, p = ZFSet.pair y w)
        (wfRecGraph (step Φ he ht) t) = table Φ he ht x := ZFSet.ext fun p ↦ by
      rw [ZFSet.mem_sep, mem_wfRecGraph, table, mem_wfRecGraph]
      exact ⟨fun ⟨⟨_, _, hp⟩, y, hyx, _, _, e⟩ ↦ by
          rw [e] at hp ⊢; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨y, hyx, rfl⟩,
        fun ⟨y, hyx, e⟩ ↦ e ▸ ⟨⟨y, insert_tc_trans hxt hyx, rfl⟩, y, hyx, atCut Φ he ht y,
          atCut_mem Φ he ht (trans htV (insert_tc_trans hxt hyx)), rfl⟩⟩
    rw [htab, apply_eq_of_mem hfn (mem_wfRecGraph.mpr ⟨x, hxt, rfl⟩)]
    change Select V (Rule Φ V E T x (table Φ he ht x)) (wfRec (step Φ he ht) x); rw [wfRec_eq]
    exact (step_spec Φ he ht hxV (table_mem Φ he ht hxV)).2

end TopologyByExample.Forcing.CaptureFinal
