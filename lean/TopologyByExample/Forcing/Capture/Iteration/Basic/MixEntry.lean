/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.EntryNames

/-!
# Mixing entries at a prescribed guide

An instruction may prescribe an entry on each of several regions of
the prefix order. If intersecting regions give identical entries and
all entries have the same guide, one entry works simultaneously on all
regions, including when there are none.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

open CapturePatterns

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}
variable {m U X n : ZFSet.{u}}

namespace Table

variable {wide : Bool} (L : Table P m U X wide)
include L

/-- A single tag gives the requested entries on each of the specified regions. -/
theorem mix (hn : n ∈ CapturePatterns.letters M.carrier wide)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M.carrier R)
    (hnum : ∀ p ∈ P.P, ∀ e ∈ entries M.carrier wide, R p e →
      ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair n ξ)
    (huniq : ∀ p ∈ P.P, ∀ q ∈ P.P, P.Compat p q → ∀ e ∈ entries M.carrier wide,
      ∀ e' ∈ entries M.carrier wide, R p e → R q e' → e = e') :
    ∃ ξ ∈ aleph1In M.carrier, ∀ p ∈ P.P, ∀ e ∈ entries M.carrier wide, R p e →
      ∀ G, IsGeneric P G → p ∈ G → val G (apply X (ZFSet.pair n ξ)) = val G (apply X e) := by
  have H : EntryNames P X wide := ⟨L.mem, fun _ he ↦ L.name he⟩
  refine H.mix hn ?_ hR hnum huniq
  intro τ h
  obtain ⟨c, hc, hgc, hcv⟩ :=
    L.fan.normalize L.top (L.numbering.stem_at n) (a := τ.code) ⟨τ.mem, τ.isName⟩ fun G hg ↦ by
      obtain ⟨i, hi, he⟩ := h G hg
      change τ.eval hg ∈ (L.fan.system hg).poset.P ∧ (L.fan.system hg).Stem (τ.eval hg) (apply m n)
      rw [he]
      exact L.tree hg hn hi
  obtain ⟨i, hi, h⟩ := L.indexes.2.2 n hn c hc hgc
  exact ⟨i, hi, fun G hg ↦ by rw [h]; exact hcv G hg⟩

end Table

end TopologyByExample.Forcing.CaptureIteration
