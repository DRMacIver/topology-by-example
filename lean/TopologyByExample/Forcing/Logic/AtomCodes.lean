/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Nonregular
public import TopologyByExample.Forcing.Logic.SetAlgebra

/-!
# Disjoint labels for reversible self-singletons

For each object x we will exchange two pairs of columns. The first
exchange makes atom x its own singleton. The second records which x
belongs to that atom. Tags distinguish the two sources from all the
targets. The code of x itself is fixed because it contains the empty
set and none of the exchanged columns do.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

namespace AtomCoding

variable [M.Has .pairing] [M.Has .separation]
variable {x y z p q r : M.Domain}


/-- A code with a built-in marker. -/
abbrev code (x : M.Domain) := M.upair M.empty x

/-- Two distinct singleton tags, neither containing the empty set. -/
abbrev tagA (M : MembershipModel.{u}) [M.Has .pairing] [M.Has .separation] :=
  M.single (M.single M.empty)

/-- The second tag distinguishes the record from the associated atom. -/
abbrev tagR (M : MembershipModel.{u}) [M.Has .pairing] [M.Has .separation] := M.single (tagA M)

/-- A label awaiting its self-singleton extension. -/
abbrev atom (x : M.Domain) := M.upair (tagA M) (code x)

/-- The column which will receive the old contents of the atom. -/
abbrev former (x : M.Domain) := M.single (atom x)

/-- A label which will remember the origin of the new atom. -/
abbrev record (x : M.Domain) := M.upair (tagR M) (code x)

theorem empty_code (x : M.Domain) : M.empty ∈ code x := (mem_upair _ _ _).mpr (.inl rfl)

theorem code_ne_empty : code x ≠ M.empty := fun e => not_mem_empty (e ▸ empty_code x)

theorem code_inj (h : code x = code y) : x = y := by
  have hx : x ∈ code y := h ▸ (show x ∈ code x from (mem_upair _ _ _).mpr (.inr rfl))
  have hy : y ∈ code x := h.symm ▸ (show y ∈ code y from (mem_upair _ _ _).mpr (.inr rfl))
  rcases (mem_upair _ _ _).mp hx with e | e
  · exact e.trans (((mem_upair _ _ _).mp hy).elim id (fun h => h.trans e)).symm
  exact e

theorem empty_not_tagA : M.empty ∉ tagA M :=
  fun h => single_ne_empty ((mem_single _ _).mp h).symm

theorem empty_not_tagR : M.empty ∉ tagR M :=
  fun h => single_ne_empty ((mem_single _ _).mp h).symm

theorem tags_ne : tagA M ≠ tagR M := by
  intro h
  exact single_ne_empty (single_injective (single_injective h)).symm

theorem code_ne_tagA : code x ≠ tagA M :=
  fun h => empty_not_tagA (h ▸ empty_code x)

theorem code_ne_tagR : code x ≠ tagR M :=
  fun h => empty_not_tagR (h ▸ empty_code x)

omit [M.Has .separation] in
theorem upair_ne_single {a b c : M.Domain} (h : b ≠ a) : M.upair a b ≠ M.single c := by
  intro eq
  have hs (x) := (mem_upair a b x).symm.trans (eq ▸ mem_single c x)
  exact h (((hs b).mp (.inr rfl)).trans ((hs a).mp (.inl rfl)).symm)

theorem atom_ne_single : atom x ≠ M.single y := upair_ne_single code_ne_tagA
theorem record_ne_single : record x ≠ M.single y := upair_ne_single code_ne_tagR

theorem empty_not_atom : M.empty ∉ atom x := fun h =>
  ((mem_upair _ _ _).mp h).elim (fun e => single_ne_empty e.symm) (fun e => code_ne_empty e.symm)

theorem empty_not_record : M.empty ∉ record x := fun h =>
  ((mem_upair _ _ _).mp h).elim (fun e => single_ne_empty e.symm) (fun e => code_ne_empty e.symm)

theorem code_atom (x : M.Domain) : code x ∈ atom x := (mem_upair _ _ _).mpr (.inr rfl)
theorem code_record (x : M.Domain) : code x ∈ record x := (mem_upair _ _ _).mpr (.inr rfl)

theorem atom_ne_empty : atom x ≠ M.empty :=
  fun h => not_mem_empty (h ▸ code_atom x)

theorem record_ne_empty : record x ≠ M.empty :=
  fun h => not_mem_empty (h ▸ code_record x)

theorem code_ne_atom : code x ≠ atom y := fun h => empty_not_atom (h ▸ empty_code x)
theorem code_ne_record : code x ≠ record y := fun h => empty_not_record (h ▸ empty_code x)

theorem atom_inj (e : atom x = atom y) : x = y :=
  code_inj (((mem_upair _ _ _).mp (show code x ∈ atom y from e ▸ code_atom x)).resolve_left
    code_ne_tagA)

theorem record_inj (e : record x = record y) : x = y :=
  code_inj (((mem_upair _ _ _).mp (show code x ∈ record y from e ▸ code_record x)).resolve_left
    code_ne_tagR)

theorem atom_ne_record : atom x ≠ record y := by
  intro e
  have h : tagA M ∈ record y := e ▸ (show tagA M ∈ atom x from (mem_upair _ _ _).mpr (.inl rfl))
  exact code_ne_tagA (((mem_upair _ _ _).mp h).resolve_left tags_ne).symm

end AtomCoding

end TopologyByExample.Forcing.MembershipModel
