/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Easton.CCC
public import TopologyByExample.Forcing.Cichon.Easton.Transport
public import TopologyByExample.Forcing.Cichon.Reflection.SameReals
public import TopologyByExample.Forcing.Cichon.System.Exchange

/-!
# Easton's lemma for two ground forcings

First force with a ccc order and then with an old closed order.
Interchange the two actual filters. The closed forcing preserves the
countable chain condition, so short sequence preservation transports
through the common generic for the ccc order. In particular an old
countably closed order adds no reals after ccc forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IsGeneric

open Reflection ZFSet

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {κ : ZFSet.{u}}

/-- An old order closed below κ adds no sequences of length below κ
after a ccc extension. The cutoff can be any ordinal above ω. -/
theorem easton_sequences (hg : IsGeneric P G) (hh : IsGeneric (Q.over hg.base_subset) H)
    (hP : HasCCC M.carrier P) (hQ : ClosedBelow Q κ)
    (hk : κ ∈ M.carrier) (ho : κ.IsOrdinal) (hw : omega ∈ κ) :
    ShortSequences (M.extend P hg).carrier ((M.extend P hg).extend _ hh).carrier κ := by
  rw [hg.extend_swap hh]
  exact (hQ.sequences hk ho hh.ground).over ho hw
    (hh.ground.over_ccc (hQ.sigma hw) hP) (hg.swap hh)

/-- An old countably closed order adds no reals after ccc forcing. -/
theorem easton (hg : IsGeneric P G) (hh : IsGeneric (Q.over hg.base_subset) H)
    (hP : HasCCC M.carrier P) (hQ : IsSigmaClosed M.carrier Q) :
    SameReals (M.extend P hg).carrier ((M.extend P hg).extend _ hh).carrier :=
  (hg.easton_sequences hh hP hQ.closedBelow aleph1In_mem isOrdinal_aleph1In
    omega_mem_aleph1In).reals omega_mem_aleph1In

end TopologyByExample.Forcing.IsGeneric
