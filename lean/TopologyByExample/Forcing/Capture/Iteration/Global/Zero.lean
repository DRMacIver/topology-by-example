/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Words.Bounds
public import TopologyByExample.Forcing.Capture.Localize.Lists.Interpret
import TopologyByExample.Forcing.Boolean.Atomic

/-!
# Reading the lower word at the empty cut

An iteration at the empty cut has only its top condition.
Thus each Borel word name at this cut can be evaluated in the
ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces CaptureStart CaptureLists
open CaptureIteration CaptureIteration.Plan
open Capture.Trace (Alphabet)

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {X Y H E m f : ZFSet.{u}} {G : Set ZFSet.{u}} {I₀ : C.Iter f ∅}

/-- The trivial forcing adds no sets. -/
theorem zero_sub (hg : IsGeneric I₀.poset G) : (M.extend _ hg).carrier ⊆ M.carrier := by
  refine (hg.extension_of_atom hg.one_mem ?_).subset
  intro p q hp hq
  rw [zero_trivial I₀ _ hp.mem_left, zero_trivial I₀ _ hq.mem_left]
  exact .refl I₀.poset.one_mem_P

private theorem words_of_eq {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {F : ZFSet.{u}} (eq : V = W) (hf : Words V X m Y H F) : Words W X m Y H F := by
  subst W
  exact hf

/-- At the empty cut each name reads a ground Borel word. -/
theorem zero_word (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (ha : Alphabet M.carrier Y H)
    (he : Names I₀.poset X m H E) :
    ∃ F, Words M.carrier X m Y H F ∧ ∀ t ∈ tuples M.carrier X m,
      ∀ j ∈ ZFSet.omega, ∀ y, ZFSet.pair j y ∈ H →
        CaptureEvents.Forces I₀.poset (apply E (ZFSet.pair j y)) ∅ t →
          apply (apply F t) j = y := by
  obtain ⟨G, hg, -⟩ := exists_generic M I₀.poset I₀.poset.one_mem_P
  have eq := Set.Subset.antisymm (zero_sub hg) (subset_genericExtension _ hg.one_mem)
  obtain ⟨F, hf, hh⟩ := he.words hx hm ha hg
  have hw := words_of_eq eq hf
  refine ⟨_, hw, fun t ht _ _ _ hy h ↦ ?_⟩
  exact apply_eq_of_mem (isFunction_of_isFunc (hw.value ha.values ht))
    ((hh _ hy _ ht).mp (h.truth (he.borel _ hy).mem
      (trans (tuples_mem _ hx _ (trans omega_mem hm)) ht) hg hg.one_mem))

end TopologyByExample.Forcing.CaptureWords
