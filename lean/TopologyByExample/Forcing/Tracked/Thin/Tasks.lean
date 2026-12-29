/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Thin.Lists
public import TopologyByExample.Forcing.Tracked.Tasks
import TopologyByExample.Forcing.Iteration.CS.Successor
import TopologyByExample.Forcing.PartitionForcing.Slalom

/-!
# Choosing a countable list of neighbourhoods for a P-ideal fusion

Use an elementary submodel containing the choice of representative
decisions for each condition. The model can reach every basic set in
the list while respecting any upper bound for its ideal members.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Thin

open TransitiveModel ThinSets PPointLimit
open FarRelationRows (fst definable_fst fst_mem)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {X I : ZFSet.{u}}
  {D p q : ZFSet.{u}}

/-- A neighbourhood can be met from the elementary submodel while adding
points only from a prescribed almost upper bound. -/
def CanMeet (S : IsPIdeal V X I) (T : Space.{u}) (D K U : ZFSet.{u}) : Prop :=
  ∀ s ∈ S.poset.P, s ∈ K → ∀ c ∈ I, Bounds I (finSubsetsIn V X) K c →
    ∃ t ∈ K, S.poset.Le t s ∧ (∀ i ∈ fst t, i ∉ fst s → i ∈ c) ∧
      ∃ y ∈ T.X, y ∈ K ∧ y ∈ U ∧ ZFSet.pair t y ∈ D

variable (S : IsPIdeal V X I)

private theorem choices (hT : T.Good V) (hC : T.Close V) (hp : p ∈ T.R) (hD : D ∈ V)
    (hl : ∀ s ∈ S.poset.P, T.Reaches S.poset p D s) :
    ∃ g ∈ V, ZFSet.IsFunc S.poset.P
      (ZFSet.prod (aleph1In V) (ZFSet.prod I (cntSubsetsIn V D))) g ∧
      ∀ s ∈ S.poset.P,
        ∃ β ∈ aleph1In V, ∃ c ∈ I, ∃ d ∈ cntSubsetsIn V D,
          apply g s = ZFSet.pair β (ZFSet.pair c d) ∧
          ∀ x ∈ T.X, T.At p β x → Limit T S d s x c := by
  have hP := S.poset.P_mem
  have hL := definable_le S.poset
  have hX := hT.x_mem
  have hB := hT.b_mem
  have hτ := hT.tails_mem
  have hpV := trans hT.r_mem hp
  have hI := S.mem
  have hF := finSubsetsIn_mem S.space
  have hw := aleph1In_mem (M := V)
  have hc := cntSubsetsIn_mem hD
  refine exists_selector_of_definable hP (prod_mem hw (prod_mem hI hc))
    (P := fun s w ↦
      ∃ β ∈ aleph1In V, ∃ c ∈ I, ∃ d ∈ cntSubsetsIn V D,
        w = ZFSet.pair β (ZFSet.pair c d) ∧ ∀ x ∈ T.X, T.At p β x → Limit T S d s x c)
    (by
      unfold Limit Space.At Decision
      zfdef [hL, definable_fst] <;> exact fun _ ↦ fst_mem) fun s hs ↦ ?_
  obtain ⟨β, hβ, c, hc, d, hd, hh⟩ := exists_list S hT hC hp hD hs hl
  exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hβ, ZFSet.pair_mem_prod.mpr ⟨hc, hd⟩⟩,
    β, hβ, c, hc, d, hd, rfl, hh⟩

theorem exists_tasks (hT : T.Good V) (hC : T.Close V) (hp : p ∈ T.R) (hD : D ∈ V)
    (hq : q ∈ S.poset.P) (hl : ∀ s ∈ S.poset.P, T.Reaches S.poset p D s) :
    ∃ θ K, Model V θ K ∧ q ∈ K ∧ S.poset.le ∈ K ∧
      ∃ A ∈ V, IsCountableIn V A ∧ (∀ U ∈ A, CanMeet S T D K U) ∧
      ∀ b ∈ T.B, p ∈ b → ∃ U ∈ A, U ⊆ b := by
  obtain ⟨g, hg, hgf, hgs⟩ := choices S hT hC hp hD hl
  have hqV := trans S.poset.P_mem hq
  obtain ⟨θ, K, hm, hn⟩ := PartitionForcing.exists_model (V := V) (xs := [q, g, S.poset.le])
    (by simp [hqV, hg, S.poset.le_mem])
  have hgK := hn g (by simp)
  obtain ⟨A, hA, hs, hc, hhit, href⟩ := Space.task_family hT hC hp hm.height_mem
  refine ⟨θ, K, hm, hn q (by simp), hn _ (by simp), A, hA, hc,
    fun U hU s hsp hsK c _ hbc ↦ ?_, href⟩
  obtain ⟨x, hx, hxa, hxU⟩ := hhit U hU
  have hv := elemSubmodel_apply_mem hm.mem hm.regular hm.elem.2.2 hgK hsK
    (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hsp)
  obtain ⟨β, hβ, a, ha, d, hd, e, hh⟩ := hgs s hsp
  rw [e] at hv
  obtain ⟨hbK, hv⟩ := hm.unpair hv
  obtain ⟨haK, hdK⟩ := hm.unpair hv
  have hb : β ∈ Model.height V K := ZFSet.mem_inter.mpr ⟨hbK, hβ⟩
  obtain ⟨f, hf, hac⟩ := hbc a ha haK
  obtain ⟨y, hy, hyU, t, -, hts, hty, hnew⟩ :=
    hh x hx (hT.at_mono hb hxa) U (hs hU) hxU f hf
  obtain ⟨-, hsub, hdc⟩ := (mem_cntSubsetsIn hD).mp hd
  obtain ⟨htK, hyK⟩ := hm.unpair (hm.countable_subset hdK hdc hty)
  exact ⟨t, htK, hts, fun i hi hn ↦ hac _ (hnew i hi hn).1 (hnew i hi hn).2,
    y, hy, hyK, hyU, hsub hty⟩

end TopologyByExample.Forcing.Tracked.Thin
