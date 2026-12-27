/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Membership

/-!
# Comparing two set codes without higher-level quantification

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr Forcing Record Order

variable {L A : Type} [LinearOrder L] [WellFoundedLT L] {f : Table L}
    {a : A → L} {v : List (A → Record L)} {x y : A → Record L}

theorem Described.subset (h : Described a v x) (hf : Complete f) (i : A) :
    (f (x i)).value ⊆ lStage (number (a i)) := by
  cases h with
  | earlier _ ht =>
    by_cases hs : Staged (x i)
    · exact isTransitive_lStage _ _ (hf.earlier (ht i) hs)
    rw [of_bot _ (not_not.mp hs), hf.base_row]
    exact fun z hz ↦ (ZFSet.notMem_empty z hz).elim
  | @top k p hp hd =>
    have hh := hf.bounded (a i) k _ (hd.shape i)
    rw [← hd.eq_make i, lStage_succ] at hh
    exact (mem_defPowerset.mp hh).1

theorem Described.eq_val (hx : Described a v x) (hy : Described a v y) (hf : Complete f) :
    Reads (Before f a) v (fun i ↦ (f (x i)).value = (f (y i)).value) := by
  let R (i : A) (z : Record L) :=
    (Staged z ∧ (f z).value ∈ (f (x i)).value) ↔ (Staged z ∧ (f z).value ∈ (f (y i)).value)
  have hr : Reads (Before f a) v (fun i ↦ ∀ z < mark (a i), R i z) := by
    apply read_forall (R := R)
    intro B g u z e hz hl
    exact ((hx.lift e).lower_mem hf hz hl).iff ((hy.lift e).lower_mem hf hz hl)
  apply hr.congr
  intro i
  constructor
  · intro h
    ext t
    by_cases ht : t ∈ lStage (number (a i))
    · obtain ⟨z, hz, hs, rfl⟩ := hf.covers ht
      simpa [R, hs] using h z hz
    exact iff_of_false (fun ht' ↦ ht (hx.subset hf i ht')) (fun ht' ↦ ht (hy.subset hf i ht'))
  · rintro h z _
    simp only [R, h]

theorem Described.mem_val (hx : Described a v x) (hy : Described a v y) (hf : Complete f) :
    Reads (Before f a) v (fun i ↦ (f (x i)).value ∈ (f (y i)).value) := by
  let R (i : A) (z : Record L) :=
    (f (x i)).value = (f z).value ∧ (Staged z ∧ (f z).value ∈ (f (y i)).value)
  have hr : Reads (Before f a) v (fun i ↦ ∃ z < mark (a i), R i z) := by
    apply read_exists (R := R)
    intro B g u z e hz hl
    exact ((hx.lift e).eq_val (.earlier hz hl) hf).and ((hy.lift e).lower_mem hf hz hl)
  apply hr.congr
  intro i
  constructor
  · rintro ⟨z, _, he, _, h⟩
    rwa [he]
  · intro hm
    obtain ⟨z, hz, hs, he⟩ := hf.covers (hy.subset hf i hm)
    exact ⟨z, hz, he.symm, hs, he.symm ▸ hm⟩

end TopologyByExample.Approachability
