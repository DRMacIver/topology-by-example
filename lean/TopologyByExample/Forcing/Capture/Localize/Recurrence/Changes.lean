/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Rank.Pull
public import TopologyByExample.Forcing.Capture.Localize.Recurrence.Arrays

/-!
# Boolean differences of consecutive approximations

A tuple is active if an application of the operator adds it in some
generic extension at some cut. Although the recurrence uses literal
unions, inactivity must be measured modulo forcing equivalence. In
particular a witness at an earlier rank rules out change at a later
rank in the same extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureRecurrence

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents CaptureRank

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]
  {I X T A B C D E F H K x y z p q r t m n l s f α β γ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- The new part of an output, coded on the individual order. -/
def increment (L : Orders V) (T : ZFSet.{u}) (R : Step V) (H α n : ZFSet.{u}) :=
  L.difference T n (R.out (apply H α) n) (L.layer T (apply H α) n)

/-- There is a possible change at this index and tuple. -/
def Moves (L : Orders V) (T : ZFSet.{u}) (R : Step V) (H n α t : ZFSet.{u}) : Prop :=
  ∃ p ∈ L.pool n, At (increment L T R H α n) p t

/-- There is a possible change somewhere at the tuple. -/
def Active (L : Orders V) (T : ZFSet.{u}) (R : Step V) (H α t : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, Moves L T R H n α t

namespace Approx

section

variable {L : Orders V} {R : Step V} (h : Approx L T R H)
include h

/-- The increments are uniformly definable. -/
theorem def_increment : Definable3 V fun Y α n ↦ Y = increment L T R H α n := by
  have ht := h.params
  have hh := h.mem
  have hd : Definable3 V fun Y α n ↦ Y = L.layer T (apply H α) n := by
    zfdef [L.def_layer ht, def_app, app_mem]
  exact L.def_diff ht h.def_step (fun _ hα ↦ R.mem _ (apply_mem hh hα)) hd
    (fun _ hα ↦ L.layer_mem ht _ (apply_mem hh hα))

/-- The increments are internal. -/
theorem increment_mem : ∀ α ∈ V, ∀ n ∈ V, increment L T R H α n ∈ V := by
  intro α hα n hn
  have hv := apply_mem h.mem hα
  exact L.diff_mem h.params (R.mem _ hv _ hn) (L.layer_mem h.params _ hv _ hn) hn

/-- Possibility of a change is definable uniformly in the index. -/
theorem def_moves : Definable3 V (Moves L T R H) := by
  unfold Moves
  zfdef [L.def_pool, L.mem, h.def_increment, h.increment_mem, def_at]

/-- Activity is internal. -/
theorem def_active : Definable2 V (Active L T R H) := by
  unfold Active
  zfdef [h.def_moves]

end

variable {L : Orders M.carrier} {R : Step M.carrier}

variable (h : Approx L (tuples M.carrier X m) R H) (hl : Laws L X m R)
include h hl

/-- Increments are Borel names. -/
theorem borel_increment (hα : α ∈ aleph1In M.carrier) (hn : n ∈ ZFSet.omega) :
    Borel (L.poset n hn) X m (increment L (tuples M.carrier X m) R H α n) := by
  rw [increment, L.difference_eq hn]
  exact (h.output hl hα hn).diff (h.good hl hα n hn) hl.vertices hl.arity

/-- Reading an increment in a generic filter. -/
theorem change (hα : α ∈ aleph1In M.carrier) (hn : n ∈ ZFSet.omega)
    (hg : IsGeneric (L.poset n hn) G) (ht : t ∈ tuples M.carrier X m) :
    Happens (increment L (tuples M.carrier X m) R H α n) G t ↔
      Happens (R.out (apply H α) n) G t ∧
      ¬ Happens (L.layer (tuples M.carrier X m) (apply H α) n) G t := by
  have he := (h.good hl hα n hn).toCode
  rw [increment, L.difference_eq hn, happens_inter (h.output hl hα hn).toCode
    (opposite_code _ h.params he.mem) hg.toIsFilter, happens_opposite h.params he hg ht]

/-- Changes at different stages are disjoint for each cut. -/
theorem disjoint (hn : n ∈ ZFSet.omega) (hg : IsGeneric (L.poset n hn) G)
    (hα : α ∈ aleph1In M.carrier) (hβ : β ∈ aleph1In M.carrier)
    (ht : t ∈ tuples M.carrier X m)
    (ha : Happens (increment L (tuples M.carrier X m) R H α n) G t)
    (hb : Happens (increment L (tuples M.carrier X m) R H β n) G t) : α = β := by
  obtain ⟨ha, ha'⟩ := (h.change hl hα hn hg ht).mp ha
  obtain ⟨hb, hb'⟩ := (h.change hl hβ hn hg ht).mp hb
  rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous (isOrdinal_aleph1In.mem hβ)
    with e | e | e
  · exact (hb' ((h.interpret hl hβ hn).mpr ⟨_, e, ha⟩)).elim
  · exact e
  · exact (ha' ((h.interpret hl hα hn).mpr ⟨_, e, hb⟩)).elim

/-- For a fixed cut, even after substitution, changes are eventually possible
only on a thin set of tuples. -/
theorem thin_moves (hn : n ∈ ZFSet.omega) (hl' : l ∈ ZFSet.omega) (hf : Map M.carrier X m l f) :
    EventuallyThin M.carrier X l fun α t ↦ Moves L (tuples M.carrier X m) R H n α (apply f t) := by
  have hnv := trans (omega_mem (M := M.carrier)) hn
  let a α := increment L (tuples M.carrier X m) R H α n
  have hd : Definable2 M.carrier fun Y α ↦ Y = a α := by unfold a; zfdef [h.def_increment]
  unfold Moves
  rw [L.eq _ hn]
  exact hf.thin hl.vertices hl.arity hl' (hl.ccc n hn) (hl.trace n hn) hd
    (fun _ hα ↦ h.increment_mem _ hα _ hnv) (fun _ hα ↦ h.borel_increment hl hα hn)
    fun _ hg _ hα _ hβ _ ht ↦ h.disjoint hl hn hg hα hβ ht

/-- Eventually all possible changes at all cuts are confined to a thin set. -/
theorem thin_active (hl' : l ∈ ZFSet.omega) (hf : Map M.carrier X m l f) :
    EventuallyThin M.carrier X l fun α t ↦ Active L (tuples M.carrier X m) R H α (apply f t) := by
  have hfv := hf.mem
  have hd : Definable3 M.carrier fun n α t ↦
      Moves L (tuples M.carrier X m) R H n α (apply f t) := by
    zfdef [h.def_moves, def_app, app_mem]
  exact CaptureRank.union hl.vertices (trans omega_mem hl') omega_mem isCountableIn_omega
    hd fun _ hn ↦ h.thin_moves hl hn hl' hf

end Approx

end TopologyByExample.Forcing.CaptureRecurrence
