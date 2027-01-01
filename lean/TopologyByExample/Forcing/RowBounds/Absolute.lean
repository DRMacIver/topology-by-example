/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Poset
public import TopologyByExample.Forcing.Boolean.Lift

/-!
# Absoluteness of the comparison order

The model-independent finite table test makes the exchange of
forcing factors possible.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

noncomputable section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]

/-- An old table of lists defines the same order in every larger model
with the same second uncountable ordinal. -/
theorem System.absolute (S : System V) (hs : V ⊆ W)
    (hk : aleph2In W = aleph2In V) :
    ∃ T : System W, T.e = S.e ∧ T.poset = S.poset.lift hs := by
  have h : S.e ∈ funsIn W (ZFSet.prod (aleph2In W) ZFSet.omega) (aleph2In W) := by
    rw [hk]
    have hw := hs aleph2In_mem
    have hv := ((mem_funsIn (prod_mem aleph2In_mem omega_mem) aleph2In_mem).mp S.indexed).2
    exact (mem_funsIn (prod_mem hw omega_mem) hw).mpr ⟨hs S.e_mem, hv⟩
  let T : System W := ⟨S.e, h⟩
  have he : T.poset.P = S.poset.P := by
    ext p
    rw [T.mem_iff, S.mem_iff, hk]
  exact ⟨T, rfl, ForcingPoset.ext he
    (congrArg (fun X ↦ ZFSet.pairSep (fun p q ↦ q ⊆ p) X X) he) rfl⟩

theorem PrincipleIn.transfer (he : W = V) (h : PrincipleIn V) : PrincipleIn W := by
  subst W
  exact h

end TopologyByExample.Forcing.RowBounds

end
