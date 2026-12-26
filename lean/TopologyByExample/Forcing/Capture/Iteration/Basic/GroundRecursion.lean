/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.ForcingFamily
public import TopologyByExample.Forcing.Boolean.Reading.NiceName
import TopologyByExample.Forcing.Boolean.Expressions
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# Recursion across different generic extensions

To produce one table of ground names, prove that the next object
exists in each extension where it is to be used. The maximum principle
gives the next name. Nice names keep all the choices in a common set,
so that the whole sequence can be selected in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingFamily

open TransitiveModel CaptureIteration CaptureFormula TreePoset

variable {M : CTM.{u}} {D T Z i B E : ZFSet.{u}} {Q : ForcingFamily M.carrier D}
  {α : Requirement.{u}}

/-- Every preceding row passes the prescribed test in its own extensions. -/
def Through (Q : ForcingFamily M.carrier D) (α : Requirement.{u}) (T Z B E : ZFSet.{u}) :
    Prop :=
  ∀ j, ∀ hj : j ∈ D, j ∈ E → Q.Accepts α T Z hj (restrict B j) (apply B j)

/-- In every extension by the current poset, some subset of the label set
satisfies the required test. -/
def Possible (Q : ForcingFamily M.carrier D) (α : Requirement.{u}) (T Z : ZFSet.{u})
    (hi : i ∈ D) (B : ZFSet.{u}) : Prop :=
  ∀ G, ∀ hg : IsGeneric (Q.poset i hi) G, ∃ y ∈ (M.extend _ hg).carrier,
    y ⊆ T ∧ α.test (M.extend _ hg).carrier y (ZFSet.pair i Z) B (genericSet (Q.poset i hi) G)

/-- The one-step choice can be made by a ground relation. -/
theorem Possible.choose {hi' : i ∈ D} (h : Q.Possible α T Z hi' B)
    (ht : T ∈ M.carrier) (hz : Z ∈ M.carrier) (hi : i ∈ M.carrier) (hb : B ∈ M.carrier) :
    ∃ R ∈ Q.rows T, Q.Accepts α T Z hi' B R := by
  let P := Q.poset i hi'
  have hu : Uniform.{u} fun _ _ e ↦ e 0 ⊆ e 4 := by uform
  have hw := P.witness (ForcingPoset.Name.env
    [P.checkName (pair_mem hi hz), P.checkName hb, P.genericName, P.checkName ht])
    (fun V _ y e ↦ y ⊆ e 3 ∧ α.test V y (e 0) (e 1) (e 2)) (hu.and α.uniform)
  simp only [ForcingPoset.Name.env_zero, ForcingPoset.Name.env_succ,
    ForcingPoset.Name.eval_checkName, ForcingPoset.Name.eval_genericName] at hw
  obtain ⟨τ, hτ⟩ := hw h
  obtain ⟨a, ha⟩ := τ.exists_nice ht
  refine ⟨a.relation, (mem_powersetIn (prod_mem Q.bound_mem ht)).mpr
    ⟨a.relation_mem, ?_⟩, fun G hg ↦ ?_⟩
  · intro z hz
    obtain ⟨p, hp, y, hy, rfl⟩ := ZFSet.mem_prod.mp (a.relation_subset hz)
    exact ZFSet.pair_mem_prod.mpr ⟨Q.sub i hi' hp, hy⟩
  have he := (a.eval_asName hg).symm.trans
    ((ha G hg).trans (ZFSet.inter_eq_right_of_subset (hτ G hg).1))
  rw [he]
  exact (hτ G hg).2

/-- Construct an internal ground table of names for a family of orders.
At any cut one may assume that every earlier row already passes its
own test in all corresponding generic extensions. -/
theorem construct (Q : ForcingFamily M.carrier D) (hd : D ∈ M.carrier) (ho : D.IsOrdinal)
    (ht : T ∈ M.carrier) (hz : Z ∈ M.carrier)
    (h : ∀ i, ∀ hi : i ∈ D, ∀ B ∈ M.carrier, ZFSet.IsFunc i (Q.rows T) B →
      Q.Through α T Z B i → Q.Possible α T Z hi B) :
    ∃ B ∈ funsIn M.carrier D (Q.rows T), Q.Through α T Z B D := by
  have he : ∅ ∈ Q.rows T := (mem_powersetIn (prod_mem Q.bound_mem ht)).mpr
    ⟨empty_mem _, ZFSet.empty_subset _⟩
  have aux {i B : ZFSet.{u}} (hb : B ∈ M.carrier)
      (hs : ∀ j ∈ i, Q.Step α T Z j (restrict B j) (apply B j)) :
      Q.Through α T Z B i := fun _ hj hj' ↦
    (Q.step_iff ht hz (trans hd hj) hj (restrict_mem hb (trans hd hj))
      (apply_mem hb (trans hd hj))).mp (hs _ hj')
  obtain ⟨B, hb, hs⟩ := exists_ord_seq_of_step hd ho (Q.rows_mem ht) he
    (Q.step_def α ht hz) (by
      intro i hi B hb hf hs
      obtain ⟨R, hr, hR⟩ :=
        (h i hi B hb hf (aux hb hs)).choose ht hz (trans hd hi) hb
      exact ⟨R, hr, (Q.step_iff ht hz (trans hd hi) hi hb (trans (Q.rows_mem ht) hr)).mpr hR⟩)
  exact ⟨B, hb, aux ((mem_funsIn hd (Q.rows_mem ht)).mp hb).1 hs⟩

end TopologyByExample.Forcing.ForcingFamily
