/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.Rings
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# Scheduling witnesses for every earlier guess

At each step address the current ordinal and a finite initial segment of the earlier
ordinals. For every applicable guess, a positive pattern already forces the inner
bits of the center. That pattern differs from the center at some coordinate. Putting
these finitely many coordinates into the next support ensures that whole patterns
lie in the ring between the two supports.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube.Binary

open TransitiveModel
open Internal

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {Γ α r B p e m l δ : ZFSet.{u}}

/-- A ring contains all the integer rows of some positive pattern at the indicated
earlier stage, whenever a witness is needed. -/
def Serves (M : Set ZFSet.{u}) [TransitiveModel M] (Γ α r p e m l δ : ZFSet.{u}) : Prop :=
  Reaches M Γ δ α r p → ∃ F ∈ finSubsetsIn M δ, ∃ G ∈ finSubsetsIn M δ, Marked Γ δ p F G ∧
    ∀ n ∈ ZFSet.omega, Reads r n F G → InRing α r e p m l n

derive_zf Serves

/-- Requirements on two successive cut points. -/
def NextCut (M : Set ZFSet.{u}) [TransitiveModel M] (Γ α r B p e m l : ZFSet.{u}) : Prop :=
  m ∈ l ∧ (∃ n ∈ B, m ∈ n ∧ InRing α r e p m l n) ∧
    ∀ δ ∈ insert α (segment α e m), Serves M Γ α r p e m l δ

derive_zf NextCut

theorem subset_of_stage (ho : α.IsOrdinal) (hδ : δ ∈ insert α α) : δ ⊆ α := by
  rcases ZFSet.mem_insert_iff.mp hδ with rfl | h
  · exact subset_rfl
  · exact ho.subset_of_mem h

private theorem serves_onTail (hα : α ∈ M) (ho : α.IsOrdinal)
    (he : IsInjection α ZFSet.omega e) (hm : m ∈ ZFSet.omega) (hδ : δ ∈ insert α α) :
    OnTail ZFSet.omega fun l ↦ Serves M Γ α r p e m l δ := by
  by_cases h : Reaches M Γ δ α r p
  · obtain ⟨F, hF, G, hG, hp, hr⟩ := h _ (segment_mem hα he hm)
    obtain ⟨j, hj, hne⟩ := exists_difference hp.2
    have hδM := trans (insert_mem hα hα) hδ
    have hjα := subset_of_stage ho hδ (subset_of_mem_finSubsetsIn hδM hF hj)
    refine (onTail_mem_segment he hjα).mono fun l _ hjl _ ↦
      ⟨F, hF, G, hG, hp, fun n hn hnf ↦ ⟨hr n hn hnf, fun hnp ↦ ?_⟩⟩
    exact hne ((hnf j hj).symm.trans (hnp j hjl))
  · exact ⟨_, ZFSet.omega_zero, fun _ _ _ h' ↦ (h h').elim⟩

/-- Every finite list of current demands can be met by the next segment. -/
theorem exists_nextCut (hα : α ∈ M) (ho : α.IsOrdinal) (he : IsInjection α ZFSet.omega e)
    (hp : Accumulates M α r B p) (hm : m ∈ ZFSet.omega) :
    ∃ l ∈ ZFSet.omega, NextCut M Γ α r B p e m l := by
  obtain ⟨n, hn, hmn, hnr, hne⟩ := hp _ (segment_mem hα he hm) m hm
  have hj : ∃ j ∈ α, ¬ (n ∈ apply r j ↔ j ∈ p) := by
    by_contra! h
    exact hne h
  obtain ⟨j, hj, hnj⟩ := hj
  have hf : {δ | δ ∈ insert α (segment α e m)}.Finite :=
    ((finite_segment he hm).insert α).subset fun _ h ↦ ZFSet.mem_insert_iff.mp h
  have hall := onTail_finite (P := fun δ l ↦ Serves M Γ α r p e m l δ) subset_rfl hf
    fun δ h ↦ serves_onTail hα ho he hm (ZFSet.mem_insert_iff.mpr
      ((ZFSet.mem_insert_iff.mp h).imp_right fun h ↦ (mem_segment.mp h).1))
  have hm' : OnTail ZFSet.omega fun l ↦ m ∈ l := ⟨m, hm, fun _ _ h ↦ h⟩
  obtain ⟨l, hl, ⟨hml, hjl⟩, hs⟩ :=
    ((hm'.and (onTail_mem_segment he hj) subset_rfl).and hall subset_rfl).exists isInfinite_omega
  exact ⟨l, hl, hml, ⟨n, hn, hmn, hnr, fun h ↦ hnj (h j hjl)⟩, hs⟩

/-- Iterate the finite choices inside the model. -/
theorem exists_schedule (hΓ : Γ ∈ M) (hα : α ∈ M) (ho : α.IsOrdinal) (hr : r ∈ M)
    (hB : B ∈ M) (hp : p ∈ M) (he : e ∈ M) (hi : IsInjection α ZFSet.omega e)
    (ha : Accumulates M α r B p) :
    ∃ c ∈ M, CutPoints c ∧ ∀ i ∈ ZFSet.omega,
      NextCut M Γ α r B p e (apply c i) (apply c (insert i i)) := by
  obtain ⟨c, hc, hf, hz, hs⟩ := exists_sequence_of_definable
    (R := fun _ m l ↦ NextCut M Γ α r B p e m l) (omega_mem (M := M)) ZFSet.omega_zero
    (by in_model) fun _ _ _ hm ↦ exists_nextCut hα ho hi ha hm
  exact ⟨c, hc, ⟨hf, hz, fun i h ↦ (hs i h).1⟩, hs⟩

end TopologyByExample.Forcing.InternalCube.Binary
