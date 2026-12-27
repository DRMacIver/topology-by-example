/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Rank.Successor
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Composition
public import TopologyByExample.Forcing.Capture.Iteration.Pure.TreeValue
public import TopologyByExample.Forcing.Capture.Iteration.Succ.Pull
public import TopologyByExample.Forcing.Capture.Iteration.Succ.Read
public import TopologyByExample.Forcing.Model.Elements

/-!
# Borel measurability of the pure projection at a successor

Freeze the tail of the later cut and pass to the final forcing
of trees. The prescribed guide reads the stem of the tree. The
Borel rank theorem for pure truth now applies in the prefix model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSucc

open TransitiveModel CaptureTraces CaptureIteration CapturePatterns
open CaptureStart CaptureEvents

variable {M : CTM.{u}} {C : Plan M.carrier} {G H K : Set ZFSet.{u}}
  {X i m n E F Y L f a s t u U : ZFSet.{u}}

open CaptureIteration.Plan

variable {J : C.Iter f (insert i i)} (L : Link J a U Y)

/-- The witnesses for a fixed pattern form a Borel test in the prefix extension. -/
theorem witness_test (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (hG : IsGeneric J.prev.poset G)
    (ht : TraceCCC (M.extend _ hG).carrier X) (hl : CaptureRank.Limits (L.system hG) X m)
    (he : Borel J.augmented X m E) (hs : C.Pattern i s) :
    Test (M.extend _ hG).carrier X m (J.Witness i G s E) := by
  have h₁ : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hT := tuples_mem _ hx _ (trans omega_mem hm)
  obtain ⟨F, hf, hh⟩ := read_supported hc hx hm he (hs.tail J.prev.mem J.mem (subset_insert_self i))
  obtain ⟨n, hn, hsn⟩ := hs.value J.last_mem (ZFSet.mem_irrefl i)
  have h := CaptureRank.successor (h₁ hx) hm ht hl (pull_borel L hx hm hG hf)
    (L.table.numbering.stem hn)
  refine h.of_iff fun t ht ↦ ?_
  rw [tuples_ext h₁ hx hm] at ht
  rw [L.value_iff hG hs.fn hn hsn hT ht hf.toCode]
  unfold Iter.Witness
  simp only [hh t ht]

/-- Borel pure projection from a successor cut to its immediate predecessor. -/
theorem successor (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (ht : ∀ G, ∀ hG : IsGeneric J.prev.poset G, TraceCCC (M.extend _ hG).carrier X)
    (hl : ∀ G, ∀ hG : IsGeneric J.prev.poset G, CaptureRank.Limits (L.system hG) X m)
    (he : Borel J.augmented X m E) :
    Borel J.prev.augmented X m (C.rho f i (insert i i) (tuples M.carrier X m) E) := by
  have hT := tuples_mem _ hx _ (trans omega_mem hm)
  refine Borel.of_happens (J.prev.rho_code J hT he.mem) hx hm fun K hK ↦ ?_
  obtain ⟨G, H, hG, hH, rfl⟩ := Product.exists_eq_joint hK
  have hf := joint_fixed hc hG (second_generic hG hH hK)
  have hw := witness_test L hc hx hm hG (ht _ hG) (hl _ hG) he (pattern_of_generic hH)
  have h₁ : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  refine (test_up hf.sub (h₁ hx) hm hw).of_iff fun t ht ↦ ?_
  rw [tuples_ext (h₁.trans hf.sub) hx hm] at ht
  exact (J.prev.happens_rho J (subset_insert_self i) hG hH ht).symm

end TopologyByExample.Forcing.CaptureSucc
