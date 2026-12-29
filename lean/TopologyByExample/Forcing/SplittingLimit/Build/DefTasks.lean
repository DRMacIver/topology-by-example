/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Stage

/-!
# Definability of the tasks in a step

The tests quantify over sets in the model. A successful tree test records
the requests corresponding to one suitable path through the tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {T g : ZFSet.{u}}

theorem definable_split :
    Definable3 V fun a c S ↦ SplitTask (treeOf S) a c := by
  unfold SplitTask treeOf
  zfdef

theorem definable_listed :
    Definable3 V fun a c S ↦ Listed V (treeOf S) (registry S) a c := by
  unfold Listed decode Protects treeOf registry
  zfdef

theorem definable_logged :
    Definable3 V fun a D S ↦ Logged V (treeOf S) (registry S) a D (requestsOf S) := by
  unfold Logged treeOf registry requestsOf
  zfdef

theorem definable_selected :
    Definable3 V fun a c S ↦ fst c ∈ a →
      Selected V (treeOf S) (registry S) a (fst c) (snd c) (requestsOf S) := by
  unfold Selected Logged treeOf registry requestsOf
  zfdef [definable1_isCountableIn]

theorem definable_traced :
    Definable3 V fun a c S ↦ fst c ∈ a →
      Traced V (treeOf S) a (fst c) (snd c) (requestsOf S) := by
  unfold Traced sampleRequest samples treeOf requestsOf
  zfdef [definable1_isCountableIn]

theorem definable_returning :
    Definable3 V fun a c S ↦ Returning V (treeOf S) (registry S) a c (requestsOf S) := by
  have hp : powersetIn V (levels V) ∈ V := powersetIn_mem levels_mem
  unfold Returning ByRanks returnRequest familyRequest series chart tailOf
    treeOf registry requestsOf
  zfdef

theorem definable_done (ht : T ∈ V) (hg : g ∈ V) :
    Definable2 V fun a S ↦ Done V a (apply T a) (apply g a) S := by
  let a := DefTerm.var (V := V) 0
  let s := DefTerm.var (V := V) 1
  let d := DefTerm.apply (.const ht) a
  let c := DefTerm.apply (.const hg) a
  have hp := (definable_split.app a c s).and ((definable_listed.app a c s).and
    ((definable_logged.app a d s).and ((definable_selected.app a c s).and
      ((definable_traced.app a c s).and (definable_returning.app a c s)))))
  refine hp.of_iff fun _ _ ↦ ?_
  constructor
  · rintro ⟨hs, hl, hf, ht, hu, hr⟩
    exact ⟨hs, hl, hf, ht, hu, hr⟩
  exact fun h ↦ ⟨h.split, h.listed, h.tests.fixed, h.tests.select,
    h.tests.trace, h.tests.recur⟩

end TopologyByExample.Forcing.SplittingLimit.Build
