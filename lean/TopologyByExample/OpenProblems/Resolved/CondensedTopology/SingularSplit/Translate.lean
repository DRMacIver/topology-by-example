/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CohenReal
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.Elements

/-!
# Defining simultaneous translations of names

To lift the Cohen flips through a second forcing, one needs a single
ground relation describing the effect of all flips on names. A witness
relates each pair of names to all its corresponding subnames.
Witnesses are closed under unions, so the collection axiom suffices to
construct a witness recursively for every name.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P Q : ForcingPoset V}
  {σ τ R S f : ZFSet.{u}}

namespace Translate

/-- A relation satisfying the recursion at one pair of names. -/
def Step (P : ForcingPoset V) (f R a b : ZFSet.{u}) : Prop :=
  (∀ z ∈ b, ∃ x ∈ V, ∃ p ∈ P.P, ZFSet.pair x p ∈ a ∧
    ∃ y ∈ V, ZFSet.pair x y ∈ R ∧ z = ZFSet.pair y (apply f p)) ∧
  (∀ x ∈ V, ∀ p ∈ P.P, ZFSet.pair x p ∈ a →
    ∃ y ∈ V, ZFSet.pair x y ∈ R ∧ ZFSet.pair y (apply f p) ∈ b)

/-- A witness at every pair in the relation. -/
def Witness (P : ForcingPoset V) (f R : ZFSet.{u}) : Prop :=
  ∀ a ∈ V, ∀ b ∈ V, ZFSet.pair a b ∈ R → Step P f R a b

/-- A ground test that the name τ is the translate of σ along f. -/
def Rel (P : ForcingPoset V) (f σ τ : ZFSet.{u}) : Prop :=
  ∃ R ∈ V, Witness P f R ∧ ZFSet.pair σ τ ∈ R

theorem def_witness (P : ForcingPoset V) : Definable2 V (Witness P) := by
  have hP := P.P_mem
  unfold Witness Step
  zfdef

theorem def_rel (P : ForcingPoset V) : Definable3 V (Rel P) := by
  unfold Rel
  zfdef [def_witness P]

theorem Step.mono {a b : ZFSet.{u}} (h : Step P f R a b) (hs : R ⊆ S) : Step P f S a b := by
  constructor
  · intro z hz
    obtain ⟨x, hx, p, hp, hxp, y, hy, hr, he⟩ := h.1 z hz
    exact ⟨x, hx, p, hp, hxp, y, hy, hs hr, he⟩
  intro x hx p hp hxp
  obtain ⟨y, hy, hr, he⟩ := h.2 x hx p hp hxp
  exact ⟨y, hy, hs hr, he⟩

theorem unique (i : CompleteEmbedding P Q) (hσ : σ ∈ V) (hτ : τ ∈ V)
    (h : Rel P i.fn σ τ) : τ = i.mapName σ := by
  obtain ⟨R, _, hR, hr⟩ := h
  induction ht : σ.rank using WellFoundedLT.induction generalizing σ τ with
  | ind α ih =>
    have h := hR σ hσ τ hτ hr
    ext z
    rw [i.mem_mapName]
    constructor
    · intro hz
      obtain ⟨x, hx, p, hp, hxp, y, hy, hxy, rfl⟩ := h.1 z hz
      have he := ih x.rank (ht ▸ rank_lt_of_mem_dom (mem_dom.2 ⟨p, hxp⟩)) hx hy hxy rfl
      exact ⟨x, p, hxp, hp, by rw [he]⟩
    rintro ⟨x, p, hxp, hp, rfl⟩
    have hx := (of_pair_mem (trans hσ hxp)).1
    obtain ⟨y, hy, hxy, he⟩ := h.2 x hx p hp hxp
    rwa [← ih x.rank (ht ▸ rank_lt_of_mem_dom (mem_dom.2 ⟨p, hxp⟩)) hx hy hxy rfl]

theorem exists_rel (i : CompleteEmbedding P Q) (hσ : σ ∈ V) : Rel P i.fn σ (i.mapName σ) := by
  induction ht : σ.rank using WellFoundedLT.induction generalizing σ with
  | ind α ih =>
    have hi := i.fn_mem
    let D (x R : ZFSet.{u}) := Witness P i.fn R ∧ ∃ y ∈ V, ZFSet.pair x y ∈ R
    have hd : Definable2 V D := by unfold D; zfdef [def_witness P]
    have hx : ∀ x ∈ dom σ, ∃ R ∈ V, D x R := by
      intro x hx
      have hm := trans (dom_mem hσ) hx
      obtain ⟨R, hR, hw, hr⟩ := ih x.rank (ht ▸ rank_lt_of_mem_dom hx) hm rfl
      exact ⟨R, hR, hw, _, i.mapName_mem hm, hr⟩
    obtain ⟨B, hB, h⟩ := collection_of_definable hd (dom_mem hσ) hx
    let U := ZFSet.sUnion (ZFSet.sep (Witness P i.fn) B)
    have hU : U ∈ V := sUnion_mem (sep_mem_of_definable (by zfdef [def_witness P]) hB)
    have hw : Witness P i.fn U := by
      intro a ha b hb hr
      obtain ⟨R, hR, hz⟩ := ZFSet.mem_sUnion.1 hr
      exact ((ZFSet.mem_sep.1 hR).2 a ha b hb hz).mono fun _ hv ↦
        ZFSet.mem_sUnion.2 ⟨R, hR, hv⟩
    have hs (x) (hx : x ∈ dom σ) : ZFSet.pair x (i.mapName x) ∈ U := by
      obtain ⟨R, hR, hW, y, hy, hr⟩ := h x hx
      rw [← unique i (trans (dom_mem hσ) hx) hy ⟨R, trans hB hR, hW, hr⟩]
      exact ZFSet.mem_sUnion.2 ⟨R, ZFSet.mem_sep.2 ⟨hR, hW⟩, hr⟩
    refine ⟨_, insert_mem (pair_mem hσ (i.mapName_mem hσ)) hU, ?_, ZFSet.mem_insert _ _⟩
    intro a ha b hb hr
    rcases ZFSet.mem_insert_iff.1 hr with he | hu
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he
      refine Step.mono (R := U) ?_ (fun _ hz ↦ ZFSet.mem_insert_of_mem _ hz)
      constructor
      · intro z hz
        obtain ⟨x, p, hxp, hp, rfl⟩ := i.mem_mapName.1 hz
        have hm := (of_pair_mem (trans ha hxp)).1
        exact ⟨x, hm, p, hp, hxp, _, i.mapName_mem hm, hs x (mem_dom.2 ⟨p, hxp⟩), rfl⟩
      intro x hm p hp hxp
      exact ⟨_, i.mapName_mem hm, hs x (mem_dom.2 ⟨p, hxp⟩),
        i.mem_mapName.2 ⟨x, p, hxp, hp, rfl⟩⟩
    exact (hw a ha b hb hu).mono fun _ hz ↦ ZFSet.mem_insert_of_mem _ hz

theorem rel_iff (i : CompleteEmbedding P Q) (hσ : σ ∈ V) (hτ : τ ∈ V) :
    Rel P i.fn σ τ ↔ τ = i.mapName σ :=
  ⟨unique i hσ hτ, fun h ↦ h.symm ▸ exists_rel i hσ⟩

end Translate

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel
