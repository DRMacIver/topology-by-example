/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Numbering
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# The incidence and bit tables of a nice matrix name

Number the conditions occurring in one row and its supporting coordinates.
One table records which conditions witness each entry. A second records
the bit assignments of these conditions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ D F W S P i d p x m b : ZFSet.{u}}

/-- Definability of a bit assignment, or equivalently a nested pair in a relation. -/
theorem bit_def (p i m b : ℕ) :
    DefinablePred M (fun ρ ↦ Bit (ρ p) (ρ i) (ρ m) (ρ b)) := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have h : DefinablePred M (fun ρ ↦ ∃ u ∈ M,
      u = ZFSet.pair (ρ i) (ρ m) ∧ ZFSet.pair u (ρ b) ∈ ρ p) :=
    DefinablePred.ex ((Delta0Pred.isPair ht hn (i + 1) (m + 1) 0).toDefinable.and
      (Delta0Pred.pair_mem ht hn 0 (b + 1) (p + 1)).toDefinable)
  exact h.of_iff fun ρ hρ ↦ ⟨fun ⟨_, _, rfl, hb⟩ ↦ hb,
    fun hb ↦ ⟨_, pair_mem (hρ i) (hρ m), rfl, hb⟩⟩

/-- p is one of the witnesses for entry d at row i of the name F. -/
def Hit (F i d p : ZFSet.{u}) : Prop :=
  ∃ A ∈ ran F, ZFSet.pair (ZFSet.pair i d) A ∈ F ∧ p ∈ A

/-- Incidence is definable with F as a parameter. -/
theorem hit_def (hf : F ∈ M) : Definable3 M (Hit F) :=
  DefinablePred.bex_const trans (ran_mem hf)
    (((bit_def 0 2 3 1).spec hf).and (DefinablePred.mem nonempty 3 0))

/-- For a function, witnesses are exactly the members of the indicated antichain. -/
theorem hit_iff {B : ZFSet.{u}} (hf : ZFSet.IsFunc (ZFSet.prod κ D) B F) (hi : i ∈ κ)
    (hd : d ∈ D) : Hit F i d p ↔ p ∈ apply F (ZFSet.pair i d) := by
  constructor
  · rintro ⟨A, _, h, ha⟩
    rwa [apply_eq_of_mem (isFunction_of_isFunc hf) h]
  have hg := pair_apply_mem_of_isFunc hf (ZFSet.pair_mem_prod.mpr ⟨hi, hd⟩)
  exact fun h ↦ ⟨_, mem_ran.mpr ⟨_, hg⟩, hg, h⟩

/-- A witness for an entry occurs among the witnesses of its row. -/
theorem Hit.row_mem (h : Hit F i d p) (hd : d ∈ D) : p ∈ witnesses (row F D i) := by
  obtain ⟨A, _, ha, hp⟩ := h
  exact ZFSet.mem_sUnion.mpr ⟨A, mem_ran.mpr ⟨_, pair_mem_restrict.mpr
    ⟨ha, ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hd⟩⟩⟩, hp⟩

/-- Every coordinate of a witness occurs in the row support. -/
theorem Hit.on_support (h : Hit F i d p) (hd : d ∈ D) (hb : Bit p x m b) :
    x ∈ support (row F D i) := mem_coordinates.mpr ⟨p, h.row_mem hd, m, b, hb⟩

/-- Incidence of witness number n with entry d in row i. -/
def Incidence (P F W i d n : ZFSet.{u}) : Prop :=
  ∃ p ∈ P, Tag W i p n ∧ Hit F i d p

/-- Bit b at position m on numbered coordinate k in condition number n. -/
def Assignment (κ P W S i n k m b : ZFSet.{u}) : Prop :=
  ∃ p ∈ P, ∃ x ∈ κ, Tag W i p n ∧ Tag S i x k ∧ Bit p x m b

/-- The incidence table of each row is definable. -/
theorem incidence_def (hp : P ∈ M) (hf : F ∈ M) (hw : W ∈ M) :
    Definable3 M (Incidence P F W) :=
  DefinablePred.bex_const trans hp
    (((tag_def hw).reindex (fun | 0 => 1 | 1 => 0 | _ => 3)).and
      ((hit_def hf).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)))

/-- The assignment table of each row is definable. -/
theorem assignment_def (hk : κ ∈ M) (hp : P ∈ M) (hw : W ∈ M) (hs : S ∈ M) :
    DefinablePred M (fun ρ ↦ Assignment κ P W S (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) :=
  DefinablePred.bex_const trans hp (DefinablePred.bex_const trans hk
    (((tag_def hw).reindex (fun | 0 => 2 | 1 => 1 | _ => 3)).and
      (((tag_def hs).reindex (fun | 0 => 2 | 1 => 0 | _ => 4)).and (bit_def 1 0 5 6))))

end TopologyByExample.Forcing.CohenSymmetry
