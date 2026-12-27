/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Borel
public import TopologyByExample.Forcing.Capture.Frame.Traces.Positive
public import TopologyByExample.Forcing.Capture.Localize.Recurrence.Approximation
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Borel arrays and their countable approximations

At each coordinate the code is a name over a different forcing order.
The output of the operator only needs to preserve this property and
be monotone on the interpretations at each tuple separately.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureRecurrence

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents CaptureRank

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]
  {X T A B E H z p t m n f α β : ZFSet.{u}}
  {G : Set ZFSet.{u}}
variable {L : Orders M.carrier} {R : Step M.carrier}

/-- Each layer represents a Borel test on the same finite power. -/
def Good (L : Orders M.carrier) (X m A : ZFSet.{u}) : Prop :=
  ∀ n, ∀ hn : n ∈ ZFSet.omega,
    Borel (L.poset n hn) X m (L.layer (tuples M.carrier X m) A n)

/-- The array of codes resulting from the step is Borel. -/
def Preserves (L : Orders M.carrier) (X m : ZFSet.{u}) (R : Step M.carrier) : Prop :=
  ∀ A ∈ M.carrier, Good L X m A → ∀ n, ∀ hn : n ∈ ZFSet.omega,
    Borel (L.poset n hn) X m (R.out A n)

/-- Ordering of states by their interpretations at one parameter. -/
def Below (L : Orders M.carrier) (T A B t : ZFSet.{u}) : Prop :=
  ∀ n, ∀ hn : n ∈ ZFSet.omega, ∀ G, IsGeneric (L.poset n hn) G →
    Happens (L.layer T A n) G t → Happens (L.layer T B n) G t

/-- Each tuple evolves monotonically and independently. -/
def Local (L : Orders M.carrier) (X m : ZFSet.{u}) (R : Step M.carrier) : Prop :=
  ∀ A ∈ M.carrier, Good L X m A → ∀ B ∈ M.carrier, Good L X m B →
    ∀ t ∈ tuples M.carrier X m, Below L (tuples M.carrier X m) A B t →
    ∀ n, ∀ hn : n ∈ ZFSet.omega, ∀ G, IsGeneric (L.poset n hn) G →
      Happens (R.out A n) G t → Happens (R.out B n) G t

/-- The hypotheses for bounded iteration of the operator. -/
structure Laws (L : Orders M.carrier) (X m : ZFSet.{u}) (R : Step M.carrier) : Prop where
  /-- The domain of the powers. -/
  vertices : X ∈ M.carrier
  /-- Finite arity. -/
  arity : m ∈ ZFSet.omega
  /-- The orders have the countable chain condition. -/
  ccc : ∀ n, ∀ hn : n ∈ ZFSet.omega, HasCCC M.carrier (L.poset n hn)
  /-- The extensions have the trace chain condition. -/
  trace : ∀ n, ∀ hn : n ∈ ZFSet.omega, ∀ G, ∀ hg : IsGeneric (L.poset n hn) G,
    TraceCCC (M.extend _ hg).carrier X
  /-- Preservation of Borel tests. -/
  borel : Preserves L X m R
  /-- Local monotonicity. -/
  mono : Local L X m R

namespace Approx

variable (h : Approx L (tuples M.carrier X m) R H)
include h

/-- Each layer at a countable ordinal is a countable union of earlier steps. -/
theorem good (hl : Laws L X m R) (hα : α ∈ aleph1In M.carrier) :
    Good L X m (apply H α) := by
  revert hα
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro hα n hn
    have hαv := trans (aleph1In_mem (M := M.carrier)) hα
    have hnv := trans (omega_mem (M := M.carrier)) hn
    have hb (β) (hβ : β ∈ α) : Borel (L.poset n hn) X m (R.out (apply H β) n) :=
      hl.borel _ (apply_mem h.mem (trans hαv hβ)) (ih _ hβ (smaller hα hβ)) _ hn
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
    apply Borel.union hl.vertices hl.arity (ran_mem hf)
      (isCountableIn_ran hαv (isCountableIn_of_mem_aleph1In hα) hf hff)
    intro E hE
    obtain ⟨β, hβ, rfl⟩ := (CohenSymmetry.range_iff hff).mp hE
    rw [he _ hβ]
    exact hb _ hβ

/-- Output of the operator at any stage. -/
theorem output (hl : Laws L X m R) (hα : α ∈ aleph1In M.carrier) (hn : n ∈ ZFSet.omega) :
    Borel (L.poset n hn) X m (R.out (apply H α) n) :=
  hl.borel _ (apply_mem h.mem (trans aleph1In_mem hα)) (h.good hl hα) _ hn

/-- The recursion on interpretations. -/
theorem interpret (hl : Laws L X m R) (hα : α ∈ aleph1In M.carrier) (hn : n ∈ ZFSet.omega) :
    Happens (L.layer (tuples M.carrier X m) (apply H α) n) G t ↔
      ∃ β ∈ α, Happens (R.out (apply H β) n) G t :=
  h.happens hα hn fun _ hβ ↦ (h.output hl (smaller hα hβ) hn).toCode

end Approx

end TopologyByExample.Forcing.CaptureRecurrence
