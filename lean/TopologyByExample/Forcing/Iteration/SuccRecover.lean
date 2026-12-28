/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Minimality
public import TopologyByExample.Forcing.Iteration.SuccFilter
public import TopologyByExample.Forcing.Iteration.ValuationGraph

/-!
# Recovering both generics at a successor stage

A common valuation graph makes the comparisons between the
successor filter and the coordinate filter definable by separation.
Minimality then identifies the two models.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CSIterSucc

open TransitiveModel
open CSIter (valuation_graph genericSet_mem)

namespace Stage

variable (s : Stage.{u})

/-- The generic extension at the earlier stage is included in the
generic extension at the successor stage. -/
theorem before_subset_after : s.before.carrier ⊆ s.after.carrier := by
  have h := (csIterInclEmbedding s.M s.S s.lo s.hi
    s.lo_subset).genericExtension_subset s.J
  rw [csIterInclEmbedding_preimage] at h
  exact h

/-- The valuation graph restricted to last coordinate names. -/
def Reads (E p T : ZFSet.{u}) : Prop :=
  ∃ τ ∈ s.Q.B, ZFSet.pair s.α τ ∈ p ∧ ZFSet.pair τ T ∈ E

/-- One graph in the earlier extension suffices to recover all assigned
values of last coordinates. -/
theorem exists_graph :
    ∃ E ∈ s.before.carrier, ∀ p ∈ s.post.P, ∀ T,
      s.Reads E p T ↔ s.α ∈ dom p ∧ T = val s.K (apply p s.α) := by
  have hg : genericSet s.pre s.K ∈ s.before.carrier :=
    genericSet_mem_genericExtension s.pre s.hK.toIsFilter
  have hb : s.Q.B ∈ s.before.carrier := subset_genericExtension s.pre s.hK.one_mem s.Q.B_mem
  obtain ⟨E, hE, he⟩ := valuation_graph hg (fun _ ↦ mem_genericSet s.hK.subset) hb
  refine ⟨E, hE, fun p hp T ↦ ?_⟩
  have hf := ((mem_csIterP s.S s.hi).mp hp).2.1
  constructor
  · rintro ⟨τ, hτ, hpτ, hτT⟩
    rw [apply_eq_of_mem hf hpτ]
    exact ⟨mem_dom.mpr ⟨_, hpτ⟩, (he _ hτ T).mp hτT⟩
  rintro ⟨ha, rfl⟩
  have ht := (s.coord hp ha).1
  exact ⟨_, ht, pair_apply_mem hf ha, (he _ ht _).mpr rfl⟩

/-- The same graph can be read by bounded separation in any
transitive model containing the earlier extension. -/
theorem delta0_reads {N : Set ZFSet.{u}} [TransitiveModel N]
    (hN : s.before.carrier ⊆ N) {E : ZFSet.{u}} (hE : E ∈ s.before.carrier) (p T : ℕ) :
    Delta0Pred N fun ρ ↦ s.Reads E (ρ p) (ρ T) := by
  have hin : s.M.carrier ⊆ N := Set.Subset.trans (subset_genericExtension s.pre s.hK.one_mem) hN
  exact Delta0Pred.bex_const trans (hin s.Q.B_mem)
    (((Delta0Pred.pair_mem trans nonempty 0 1 (p + 2)).spec (hin s.index_mem)).and
      (Delta0Pred.pair_mem_const trans nonempty (hN hE) 0 (T + 1)))

/-- The successor model contains the coordinate filter. -/
theorem H_mem_after :
    genericSet (s.Q.eval s.hK) s.H ∈ s.after.carrier := by
  obtain ⟨E, hE, he⟩ := s.exists_graph
  have hin := s.before_subset_after
  have hJ : genericSet s.post s.J ∈ s.after.carrier :=
    genericSet_mem_genericExtension s.post s.hJ.toIsFilter
  have hd : Definable1 s.after.carrier (fun T ↦ ∃ p ∈ genericSet s.post s.J, s.Reads E p T) :=
    (Delta0Pred.bex_const trans hJ (s.delta0_reads hin hE 0 1)).toDefinable
  refine genericSet_mem s.hH (hin (s.Q.eval s.hK).P_mem) hd fun T _ ↦ ⟨?_, ?_⟩
  · rintro ⟨p, hp, ha, rfl⟩
    exact ⟨p, (mem_genericSet s.hJ.subset).mpr hp, (he _ (s.hJ.subset hp) _).mpr ⟨ha, rfl⟩⟩
  rintro ⟨p, hp, ht⟩
  have hp' := (mem_genericSet s.hJ.subset).mp hp
  obtain ⟨ha, rfl⟩ := (he _ (s.hJ.subset hp') T).mp ht
  exact s.coord_mem hp' ha

/-- The iterated extension by the preceding and coordinate filters
contains the successor filter. -/
theorem J_mem_step : genericSet s.post s.J ∈ s.step.carrier := by
  obtain ⟨E, hE, he⟩ := s.exists_graph
  have hin : s.before.carrier ⊆ s.step.carrier :=
    subset_genericExtension (s.Q.eval s.hK) s.hH.one_mem
  have hm : s.M.carrier ⊆ s.step.carrier :=
    Set.Subset.trans (subset_genericExtension s.pre s.hK.one_mem) hin
  have hH : genericSet (s.Q.eval s.hK) s.H ∈ s.step.carrier :=
    genericSet_mem_genericExtension _ s.hH.toIsFilter
  have hK : genericSet s.pre s.K ∈ s.step.carrier :=
    hin (genericSet_mem_genericExtension _ s.hK.toIsFilter)
  have hd : Definable1 s.step.carrier (fun p ↦
      (∃ q ∈ genericSet s.pre s.K, q = restrict p s.α) ∧
      (s.α ∈ dom p → ∃ T ∈ genericSet (s.Q.eval s.hK) s.H, s.Reads E p T)) :=
    ((Delta0Pred.bex_const trans hK
      ((Delta0Pred.isRestrict trans nonempty 2 0 1).spec (hm s.index_mem))).and
      (((Delta0Pred.mem_dom trans nonempty 0 1).spec (hm s.index_mem)).imp
        (Delta0Pred.bex_const trans hH (s.delta0_reads hin hE 1 0)))).toDefinable
  refine genericSet_mem s.hJ (hm s.post.P_mem) hd fun p hp ↦ ?_
  rw [s.mem_J_iff hp]
  constructor
  · rintro ⟨hk, ht⟩
    exact ⟨⟨_, (mem_genericSet s.hK.subset).mpr hk, rfl⟩, fun ha ↦
      ⟨_, (mem_genericSet s.hH.subset).mpr (ht ha), (he p hp _).mpr ⟨ha, rfl⟩⟩⟩
  rintro ⟨⟨_, hk, rfl⟩, h⟩
  refine ⟨(mem_genericSet s.hK.subset).mp hk, fun ha ↦ ?_⟩
  obtain ⟨T, hT, ht⟩ := h ha
  rw [← ((he p hp T).mp ht).2]
  exact (mem_genericSet s.hH.subset).mp hT

/-- The successor extension is exactly the extension of the earlier model
by the coordinate filter. -/
theorem after_eq_step : s.after.carrier = s.step.carrier := by
  have hin : s.M.carrier ⊆ s.step.carrier :=
    fun _ hx ↦ subset_genericExtension (s.Q.eval s.hK) s.hH.one_mem
      (subset_genericExtension s.pre s.hK.one_mem hx)
  exact Set.Subset.antisymm
    (genericExtension_subset_of_mem s.post s.hJ.subset hin s.J_mem_step)
    (genericExtension_subset_of_mem (s.Q.eval s.hK)
      s.hH.subset s.before_subset_after s.H_mem_after)

end Stage

end TopologyByExample.Forcing.CSIterSucc
