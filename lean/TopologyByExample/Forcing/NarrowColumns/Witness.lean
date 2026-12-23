/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NarrowColumns.Frame
public import TopologyByExample.Forcing.NarrowColumns.Stage
public import TopologyByExample.Forcing.NarrowColumns.Codes
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# Intermediate extensions with enough tests

Reflect the choice of a refinement for each code into one intermediate stage.
The remaining forcing has few compatibility traces on each countable set,
so the shadows of two names fit into one code in this intermediate extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Frame

open TransitiveModel _root_.TopologyByExample.Forcing.SplittingColumns

variable {M : CTM.{u}} (I : Frame M.carrier) {book α : ZFSet.{u}}
  (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
  {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G)

/-- The final extension is contained in a generic extension of each intermediate
stage by a ccc order with few traces on countable sets. -/
theorem exists_stage_quotient (hW : I.W = aleph1In M.carrier)
    (hcc : ∀ α, ∀ hα : α ∈ insert I.L I.L, HasCCC M.carrier (I.poset book hb hbf α hα))
    (hα : α ∈ I.L) :
    let N := M.extend _ (I.isGeneric_stage hb hbf hα hG)
    ∃ (Q : ForcingPoset N.carrier) (H : Set ZFSet.{u}) (hH : IsGeneric Q H),
      HasCCC N.carrier Q ∧ FewTraces N.carrier Q ∧
        (M.extend _ hG).carrier ⊆ (N.extend _ hH).carrier := by
  have hK := I.isGeneric_stage hb hbf hα hG
  have hs := I.L_ord.isTransitive _ hα
  let D := I.restriction hb hbf (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hα) hs
  exact ⟨D.quotient hK, G, D.generic_quotient hK hG (fun _ ↦ Iff.rfl),
    D.hasCCC_quotient hK (hcc _ _),
    I.fewTraces_remainder hb hbf hK hW hcc (ZFSet.mem_insert _ _) hs,
    D.extension_subset hK hG (fun _ ↦ Iff.rfl)⟩

end TopologyByExample.Forcing.Frame

assert_standard_axioms TopologyByExample.Forcing.Frame.exists_stage_quotient
