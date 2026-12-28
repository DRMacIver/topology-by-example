/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Recurrence.Changes
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Recurrence without a chain condition on the augmented orders

The Borel arrays of the recurrence require only that the operator
preserves Borel names. Its increments are then a disjoint family
which can be analysed one pattern at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open CaptureRecurrence TransitiveModel CaptureVertices CaptureTraces CaptureEvents CaptureRank

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]
  {X E H z p t m n f α β : ZFSet.{u}}
  {G : Set ZFSet.{u}}
variable {L : Orders M.carrier} {R : Step M.carrier}

/-- A Borel-preserving recurrence and its approximations. -/
structure Regular (L : Orders M.carrier) (X m : ZFSet.{u}) (R : Step M.carrier)
    (H : ZFSet.{u}) : Prop extends Approx L (tuples M.carrier X m) R H where
  /-- The parameters are tuples of vertices. -/
  vertices : X ∈ M.carrier
  /-- Finite arity. -/
  arity : m ∈ ZFSet.omega
  /-- The output at each coordinate is a Borel name. -/
  borel : Preserves L X m R

namespace Regular

variable (h : Regular L X m R H)
include h

/-- Each layer at a countable ordinal is a countable union of earlier steps. -/
theorem good (hα : α ∈ aleph1In M.carrier) :
    Good L X m (apply H α) := by
  revert hα
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro hα n hn
    have hαv := trans (aleph1In_mem (M := M.carrier)) hα
    have hnv := trans (omega_mem (M := M.carrier)) hn
    have hb (β) (hβ : β ∈ α) : Borel (L.poset n hn) X m (R.out (apply H β) n) :=
      h.borel _ (apply_mem h.mem (trans hαv hβ)) (ih _ hβ (smaller hα hβ)) _ hn
    have hd : Definable2 M.carrier fun β E ↦ E = R.out (apply H β) n := by
      zfdef [h.def_step]
    have hv := prod_mem (L.poset n hn).P_mem h.params
    obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable hαv (powersetIn_mem hv) hd
      fun _ hβ ↦ ⟨_, (mem_powersetIn hv).mpr ⟨(hb _ hβ).mem, (hb _ hβ).sub⟩, rfl⟩
    have eq : L.layer (tuples M.carrier X m) (apply H α) n = ZFSet.sUnion (ran f) := by
      ext z
      rw [ZFSet.mem_sUnion]
      constructor
      · intro hz
        obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp
          (show z ∈ ZFSet.prod (L.pool n) (tuples M.carrier X m) from Filling.pairSep_subset hz)
        rw [L.eq _ hn] at hp
        obtain ⟨β, hβ, ha⟩ := (h.iff _ hα _ hn _ hp _ ht).mp hz
        exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff hβ⟩, by rw [he _ hβ]; exact ha⟩
      · rintro ⟨E, hE, he'⟩
        obtain ⟨β, hβ, rfl⟩ := (CohenSymmetry.range_iff hff).mp hE
        rw [he _ hβ] at he'
        exact h.add hα hβ hn (hb _ hβ).toCode he'
    rw [eq]
    apply Borel.union h.vertices h.arity (ran_mem hf)
      (isCountableIn_ran hαv (isCountableIn_of_mem_aleph1In hα) hf hff)
    intro E hE
    obtain ⟨β, hβ, rfl⟩ := (CohenSymmetry.range_iff hff).mp hE
    rw [he _ hβ]
    exact hb _ hβ

/-- Output of the operator at any stage. -/
theorem output (hα : α ∈ aleph1In M.carrier) (hn : n ∈ ZFSet.omega) :
    Borel (L.poset n hn) X m (R.out (apply H α) n) :=
  h.borel _ (apply_mem h.mem (trans aleph1In_mem hα)) (h.good hα) _ hn

/-- The recursion on interpretations. -/
theorem interpret (hα : α ∈ aleph1In M.carrier) (hn : n ∈ ZFSet.omega) :
    Happens (L.layer (tuples M.carrier X m) (apply H α) n) G t ↔
      ∃ β ∈ α, Happens (R.out (apply H β) n) G t :=
  h.happens hα hn fun _ hβ ↦ (h.output (smaller hα hβ) hn).toCode

/-- Increments are Borel names. -/
theorem borel_increment (hα : α ∈ aleph1In M.carrier) (hn : n ∈ ZFSet.omega) :
    Borel (L.poset n hn) X m (increment L (tuples M.carrier X m) R H α n) := by
  rw [increment, L.difference_eq hn]
  exact (h.output hα hn).diff (h.good hα n hn) h.vertices h.arity

/-- Reading an increment in a generic filter. -/
theorem change (hα : α ∈ aleph1In M.carrier) (hn : n ∈ ZFSet.omega)
    (hg : IsGeneric (L.poset n hn) G) (ht : t ∈ tuples M.carrier X m) :
    Happens (increment L (tuples M.carrier X m) R H α n) G t ↔
      Happens (R.out (apply H α) n) G t ∧
      ¬ Happens (L.layer (tuples M.carrier X m) (apply H α) n) G t := by
  have he := (h.good hα n hn).toCode
  rw [increment, L.difference_eq hn, happens_inter (h.output hα hn).toCode
    (opposite_code _ h.params he.mem) hg.toIsFilter, happens_opposite h.params he hg ht]

/-- Changes at different stages are disjoint for each cut. -/
theorem disjoint (hn : n ∈ ZFSet.omega) (hg : IsGeneric (L.poset n hn) G)
    (hα : α ∈ aleph1In M.carrier) (hβ : β ∈ aleph1In M.carrier)
    (ht : t ∈ tuples M.carrier X m)
    (ha : Happens (increment L (tuples M.carrier X m) R H α n) G t)
    (hb : Happens (increment L (tuples M.carrier X m) R H β n) G t) : α = β := by
  obtain ⟨ha, ha'⟩ := (h.change hα hn hg ht).mp ha
  obtain ⟨hb, hb'⟩ := (h.change hβ hn hg ht).mp hb
  rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous (isOrdinal_aleph1In.mem hβ)
    with e | e | e
  · exact (hb' ((h.interpret hβ hn).mpr ⟨_, e, ha⟩)).elim
  · exact e
  · exact (ha' ((h.interpret hα hn).mpr ⟨_, e, hb⟩)).elim

end Regular

end TopologyByExample.Forcing.CaptureProjection
