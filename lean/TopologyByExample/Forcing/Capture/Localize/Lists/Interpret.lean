/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Lists.Names
public import TopologyByExample.Forcing.Capture.Frame.Traces.Letters
public import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Capture.Frame.Events.Borel

/-!
# Interpreting names for Borel words

The generic filter gives a definable table of letters. The partition
property of the name assembles the entire table into a Borel word in
the generic extension, with an exact description of its graph.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLists.Names

open TransitiveModel CaptureTraces CaptureEvents
open Capture.Trace (Alphabet)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {X m Y H E : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The generic interpretation of a name is a Borel word on the full power. -/
theorem words (he : Names P X m H E) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (ha : Alphabet M.carrier Y H) (hg : IsGeneric P G) :
    ∃ F, Words (M.extend _ hg).carrier X m Y H F ∧ ∀ a ∈ H, ∀ t ∈ tuples M.carrier X m,
      Happens (apply E a) G t ↔ a ∈ apply F t := by
  let V := (M.extend _ hg).carrier
  have hv : M.carrier ⊆ V := subset_genericExtension _ hg.one_mem
  have hev := hv he.mem
  have hgv : genericSet P G ∈ V := genericSet_mem_genericExtension P hg.toIsFilter
  let R t j y := Happens (apply E (ZFSet.pair j y)) G t
  have hd : Definable3 V R := by
    have h : Definable3 V (fun t j y ↦ ∃ p ∈ genericSet P G, At (apply E (ZFSet.pair j y)) p t) :=
      by zfdef [def_at]
    exact h.of_iff fun _ _ ↦ by simp only [mem_genericSet hg.subset, R, Happens]
  have hp : ∀ t ∈ tuples V X m, ∀ j ∈ ZFSet.omega, ∃! y, ZFSet.pair j y ∈ H ∧ R t j y := by
    rw [tuples_ext hv hx hm]
    exact he.reads _ hg
  obtain ⟨F, hf, hh⟩ := Words.of_letters (hv hx) hm (hv ha.values) (hv ha.mem) ha.sub hd
    (fun _ _ _ hy ↦ (he.borel _ hy).happens hx hm hg) hp
  refine ⟨_, hf, fun a h t ht ↦ ?_⟩
  obtain ⟨j, hj, y, -, rfl⟩ := ZFSet.mem_prod.mp (ha.sub h)
  have ht' : t ∈ tuples V X m := by rwa [tuples_ext hv hx hm]
  have hu := hf.value (hv ha.values) ht'
  refine ⟨fun hy ↦ hh _ ht' _ hj _ h hy ▸ pair_apply_mem_of_isFunc hu hj, fun h' ↦ ?_⟩
  obtain ⟨z, ⟨hz, hz'⟩, -⟩ := hp _ ht' _ hj
  rwa [(apply_eq_of_mem (isFunction_of_isFunc hu) h').symm.trans (hh _ ht' _ hj _ hz hz')]

end TopologyByExample.Forcing.CaptureLists.Names
