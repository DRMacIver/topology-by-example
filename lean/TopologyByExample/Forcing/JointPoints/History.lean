/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountableCovers
public import TopologyByExample.Forcing.JointPoints.Order

/-!
# Unions of the data of countably many conditions

The labels, active coordinates and commitments in a common extension
are obtained by unions. A promise is restricted to the opens containing
the new entries. We collect these restrictions once we know that each
of them remains a promise.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J A E p r B i α U : ZFSet.{u}}

/-- An internally countable set of conditions. -/
structure History (V : Set ZFSet.{u}) [TransitiveModel V] (I J A : ZFSet.{u}) : Prop where
  /-- The set belongs to the ground. -/
  mem : A ∈ V
  /-- The set is countable. -/
  countable : IsCountableIn V A
  /-- Each element is a condition. -/
  valid : ∀ p ∈ A, Cond V I J p

/-- The union of the indicated sets of values. -/
def collect (A E : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) :=
  ZFSet.sep (fun e ↦ ∃ p ∈ A, R p e) E

/-- All coordinates ever activated. -/
def coords (I A : ZFSet.{u}) := collect A I (fun p i ↦ i ∈ active p)

/-- All labels ever used. -/
def labels (V : Set ZFSet.{u}) [TransitiveModel V] (A : ZFSet.{u}) :=
  collect A (aleph1In V) (fun p α ↦ α ∈ len p)

/-- All commitments ever made. -/
def obligations (J A : ZFSet.{u}) := collect A J (fun p U ↦ U ∈ commits p)

/-- All promises after restricting to the new entries. -/
def later (V : Set ZFSet.{u}) [TransitiveModel V] (I J A r : ZFSet.{u}) :=
  collect A (promises V I J) (fun p B ↦ ∃ P ∈ keep p, B = residual r p P)

namespace History

variable (D : History V I J A)
include D

theorem countable_collect (he : E ∈ V) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable2 V R) (hc : ∀ p ∈ A, IsCountableIn V (ZFSet.sep (R p) E)) :
    collect A E R ∈ ctbl V E := by
  have ha := D.mem
  exact (mem_ctbl he).mpr ⟨sep_mem_of_definable (by zfdef [hd]) he,
    ZFSet.sep_subset, isCountableIn_biUnion ha he D.countable hd hc⟩

theorem mem_coords (hi : I ∈ V) : i ∈ coords I A ↔ ∃ p ∈ A, i ∈ active p := by
  rw [coords, collect, ZFSet.mem_sep, and_iff_right_of_imp]
  rintro ⟨p, hp, h⟩
  exact ((mem_ctbl hi).mp (D.valid p hp).coords).2.1 h

theorem coords_small (hi : I ∈ V) : coords I A ∈ ctbl V I := by
  have hd : Definable2 V (fun p i ↦ i ∈ active p) :=
    .mem' (.var 1) (.app1 def_active (fun _ ↦ active_mem) (.var 0))
  refine D.countable_collect hi hd fun p hp ↦ ?_
  obtain ⟨hv, -, hc⟩ := (mem_ctbl hi).mp (D.valid p hp).coords
  exact isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hi) hv
    (fun _ h ↦ (ZFSet.mem_sep.mp h).2) hc

theorem mem_labels : α ∈ labels V A ↔ ∃ p ∈ A, α ∈ len p := by
  rw [labels, collect, ZFSet.mem_sep, and_iff_right_of_imp]
  rintro ⟨p, hp, h⟩
  exact (D.valid p hp).ordinal h

theorem labels_small : labels V A ∈ aleph1In V := by
  have hd : Definable2 V (fun p α ↦ α ∈ len p) :=
    .mem' (.var 1) (.app1 def_len (fun _ ↦ len_mem) (.var 0))
  have hc : labels V A ∈ ctbl V (aleph1In V) := by
    refine D.countable_collect aleph1In_mem hd fun p hp ↦ ?_
    have ho := (D.valid p hp).ord
    have hl := trans aleph1In_mem ho
    exact isCountableIn_of_subset (sep_mem_of_definable (by zfdef) aleph1In_mem) hl
      (fun _ h ↦ (ZFSet.mem_sep.mp h).2) (isCountableIn_of_mem_aleph1In ho)
  obtain ⟨-, hs, hc⟩ := (mem_ctbl aleph1In_mem).mp hc
  have ho : ZFSet.IsOrdinal (labels V A) := by
    refine ⟨fun α hα β hβ ↦ ?_, fun h h' h'' ↦ isOrdinal_aleph1In.mem_trans' h h' (hs h'')⟩
    obtain ⟨p, hp, h⟩ := D.mem_labels.mp hα
    exact D.mem_labels.mpr ⟨p, hp, mem_aleph1In_trans (D.valid p hp).ord hβ h⟩
  exact (ho.eq_or_mem_of_subset isOrdinal_aleph1In hs).resolve_left fun h ↦
    not_isCountableIn_aleph1In (h ▸ hc)

theorem mem_obligations (H : Ideal V I J) : U ∈ obligations J A ↔ ∃ p ∈ A, U ∈ commits p := by
  rw [obligations, collect, ZFSet.mem_sep, and_iff_right_of_imp]
  rintro ⟨p, hp, h⟩
  exact (D.valid p hp).small_commit H h

theorem obligations_small (H : Ideal V I J) : obligations J A ∈ ctbl V J := by
  have hd : Definable2 V (fun p U ↦ U ∈ commits p) :=
    .mem' (.var 1) (.app1 def_commits (fun _ ↦ commits_mem) (.var 0))
  refine D.countable_collect H.memJ hd fun p hp ↦ ?_
  obtain ⟨hv, -, hc⟩ := (mem_ctbl H.memJ).mp (D.valid p hp).commit
  exact isCountableIn_of_subset (sep_mem_of_definable (by zfdef) H.memJ) hv
    (fun _ h ↦ (ZFSet.mem_sep.mp h).2) hc

theorem later_small (H : Ideal V I J) (hr : r ∈ V)
    (hp : ∀ p ∈ A, ∀ P ∈ keep p, residual r p P ∈ promises V I J) :
    later V I J A r ∈ ctbl V (promises V I J) := by
  have he := promises_mem H.mem H.memJ
  have hd : Definable3 V (fun p P B ↦ B = residual r p P) :=
    .eq' (.var 2) (.sep (P := fun U ρ ↦ Hits r (ρ 0) U) (.var 1)
      (def_hits.app (.const hr) (.var 1) (.var 0)))
  have hd' : Definable2 V (fun p B ↦ ∃ P ∈ keep p, B = residual r p P) :=
    .bex' (.app1 def_keep (fun _ ↦ keep_mem) (.var 0)) (hd.app (.var 1) (.var 0) (.var 2))
  refine D.countable_collect he hd' fun p h ↦ ?_
  obtain ⟨hv, -, hc⟩ := (mem_ctbl he).mp (D.valid p h).pro
  have hm := trans D.mem h
  obtain ⟨f, hf, hff, hf'⟩ := exists_selector_of_definable hv he
    (P := fun P B ↦ B = residual r p P) (by zfdef [hd]) fun _ h' ↦ ⟨_, hp p h _ h', rfl⟩
  refine isCountableIn_of_subset (sep_mem_of_definable (by zfdef [hd']) he)
    (ran_mem hf) (fun B hb ↦ ?_) (isCountableIn_ran hv hc hf hff)
  obtain ⟨-, P, hP, rfl⟩ := ZFSet.mem_sep.mp hb
  exact (in_range hff).mpr ⟨P, hP, (hf' P hP).symm⟩

end History

end TopologyByExample.Forcing.CompactPoints.Joint
