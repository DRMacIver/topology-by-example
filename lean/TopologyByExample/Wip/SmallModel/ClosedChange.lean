/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Models.ChangeTables
public import TopologyByExample.Forcing.Boolean.Elementary.Model

/-!
# Closure of an elementary model under changes of basis

One parameter suffices for both arithmetic operations, for every
row and all input arrays from the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Program

open TransitiveModel Capture.Trace Language Elementary

variable {M : CTM.{u}} {D W S B : ZFSet.{u}}
  {w : Reindex.{u}} {m : Language.{u}} [Numerical m]
  {Q : ForcingFamily M.carrier D}

/-- The two output arrays can be taken in any elementary submodel
containing the input arrays and a single fixed parameter. -/
theorem ChangeTables.parameter (T : ChangeTables Q S B W w)
    (hs : Stored M.carrier S B) (he : entries S ∈ B) :
    ∃ d ∈ M.carrier, ∀ θ N, ElemModel M.carrier θ N → d ∈ N →
      ∀ A ∈ W, A ∈ N → ∀ F ∈ W, F ∈ N → ∀ r,
        ∃ U ∈ N, ∃ V ∈ N, ∀ i, ∀ hi : i ∈ D,
          Changed (Q.poset i hi) S B w r (apply A i) (apply F i) (apply U i) (apply V i) := by
  refine ⟨_, pair_mem (pair_mem T.labels_mem T.cuts_mem)
    (pair_mem T.token_mem (pair_mem hs.domain (trans hs.tests he))), ?_⟩
  intro θ N h hd A ha ha' F hf hf' r
  obtain ⟨ht, hs⟩ := h.unpair hd
  obtain ⟨hu, hv⟩ := h.unpair ht
  obtain ⟨hk, he⟩ := h.unpair hs
  have hx := h.pair (h.pair ha' hf') (h.pair (h.pair hk (h.omega_sub (zfNat_mem_omega r))) he)
  exact ⟨_, h.lookup hu hx, _, h.lookup hv hx, T.change _ ha _ hf r⟩

/-- Any compiled substitution admits such a parameter. -/
theorem closed_change (hw : Known w) (hs : Stored M.carrier m.space m.tests)
    (hc : ∃ a : Selection.{u}, ∃ k ∈ M.carrier, a.Computes k w)
    (Q : ForcingFamily M.carrier D) (hd : D ∈ M.carrier) (hW : W ∈ M.carrier) :
    ∃ d ∈ M.carrier, ∀ θ N, ElemModel M.carrier θ N → d ∈ N →
      ∀ A ∈ W, A ∈ N → ∀ F ∈ W, F ∈ N → ∀ r,
        ∃ U ∈ N, ∃ V ∈ N, ∀ i, ∀ hi : i ∈ D,
          Changed (Q.poset i hi) m.space m.tests w r
            (apply A i) (apply F i) (apply U i) (apply V i) := by
  obtain ⟨a, k, hk, ha⟩ := hc
  obtain ⟨T⟩ := ha.tables hw hs hk Q hd hW
  exact T.parameter hs (entries_test m)

end TopologyByExample.Forcing.CaptureSmall.Program
