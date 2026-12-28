/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Rates.Master
public import TopologyByExample.Forcing.TestSystems.Protect
import TopologyByExample.Forcing.MeasuredTrees.Tables

/-!
# Measured trees preserve systems with light tails

The measure estimates apply to an arbitrary single row and an arbitrary
sequence of its readers in a good submodel. The master-condition argument
takes care of all rows, and merging gives the one-step property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess
open Forcing.CreatureQSet

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {N θ A X ρ R O J z : ZFSet.{u}} {W M : CTM.{u}} {T : TestSystem.{u}}

theorem ratedRows_mem (Q : ForcingPoset V) (hA : A ∈ V) (hR : R ∈ V) (hN : N ∈ V) :
    ZFSet.sep (RatedRow Q A R) N ∈ V := by
  have hp := Q.P_mem
  have hl := Q.le_mem
  have ho := omega_mem (M := V)
  have hj := prod_mem hp (prod_mem ho hA)
  have he : RatedRow Q A R = fun X ↦ ∃ ρ ∈ R, TableB Q.P Q.le
      (ZFSet.prod Q.P (ZFSet.prod ZFSet.omega A)) ZFSet.omega A ρ X := by
    ext
    simp only [RatedRow, tableB_iff]
  rw [he]
  exact sep_mem_of_definable (by unfold TableB; zfdef) hN

theorem oneStepR_of_light {hw : M.carrier ⊆ W.carrier} (hi : T.IsIn W.carrier)
    (ha : T.A ⊆ ZFSet.omega) (hb : T.B = ∅) (hj : EventuallyMerges T R O J)
    (hz : ∀ θ N, PPointLimit.Model W.carrier θ N → z ∈ N → primSet ∈ N ∧ O ∈ N ∧ J ∈ N)
    (ht : ∀ θ N, ArithModel W.carrier θ N → (measured hw).P ∈ N → R ∈ N → GoodR T R N →
      ∀ ρ ∈ R, ∀ K : Rows N (measured hw) (fun m a ↦ ZFSet.pair (zfNat m) (zfNat a) ∈ ρ),
        K.LightTail (nums T.bad)) : OneStepR W T R (measured hw) z := by
  refine oneStepR_of_protectRows hi hb hj hz ?_
  intro θ N h hQ _ hR hg _ r hr hf X hX c
  obtain ⟨g⟩ := Numbering.exists_of_model h.model
    (ratedRows_mem (measured hw) hi.A (h.model.trans hR) h.model.elem.1) ZFSet.sep_subset
    (ZFSet.mem_sep.mpr (hX 0))
  have hrow (i) : ∃ ρ ∈ R, Table (measured hw) ZFSet.omega T.A ρ (g.x i) :=
    (ZFSet.mem_sep.mp (g.hit i)).2
  choose ρ hρ hρ' using hrow
  let K i : Rows N (measured hw) (fun m a ↦ ZFSet.pair (zfNat m) (zfNat a) ∈ ρ i) :=
    Rows.of_table ha (ZFSet.mem_sep.mp (g.hit i)).1 (hρ' i) (fun _ _ h ↦ h)
  have hbad := hi.bad
  have hba : Ar (reals W.carrier) fun a ↦ a ∈ nums T.bad :=
    ar_mem (mem_reals (P := fun x ↦ x ∈ T.bad) (by zfdef) fun _ ↦ Iff.rfl)
  have ht' (i) := ht θ N h hQ.carrier hR hg _ (hρ i) (K i)
  choose j hj' using fun i ↦ g.surj (ZFSet.mem_sep.mpr (hX i))
  obtain ⟨l, p, hn, hpr, hp⟩ := Rows.initial K _ ht' h hQ.carrier hQ.order hr hf
    ((List.range c).map j)
  obtain ⟨q, hqp, hgen, hstart, hrest⟩ := Rows.master_of_light K _ h hQ g
    (fun _ _ _ _ _ ↦ Iff.rfl) hba ht' hn hpr.mem_left hp
  have hsafe (i k) (h : Rows.Protects K (nums T.bad) q i k) :
      Secure (measured hw) T (g.x i) k q := by
    intro m hm w hw a ha'
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp (ha ((hρ' i).mem ha').2.2)
    exact h m hm w hw a ha'
  refine ⟨l, q, hqp.trans hpr, hgen, fun e he ↦ ?_, fun Y hy ht u hu ↦ ?_⟩
  · rw [← hj' e]
    exact hsafe _ _ (hstart (j e,l) (List.mem_map.mpr ⟨_, List.mem_map.mpr
      ⟨e, List.mem_range.mpr he, rfl⟩, rfl⟩))
  obtain ⟨i, rfl⟩ := g.surj (ZFSet.mem_sep.mpr ⟨hy, ht⟩)
  obtain ⟨k, hk⟩ := hrest i
  exact ⟨u, .refl hu.mem_left, k, fun m hm w hw ↦ hsafe i k hk m hm w (hw.trans hu)⟩

end TopologyByExample.MeasuredTrees
