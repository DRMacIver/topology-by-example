/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomEscape.Bits
public import TopologyByExample.Forcing.RandomEscape.Columns
public import TopologyByExample.Forcing.RandomEscape.Order

/-!
# Changing one coordinate in the iterated random extension

For any countable ground-model family of tests there is a countable
set of stages outside which the two first-bit tags can be exchanged
without changing any test or any first-bit tag at another stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel CohenSymmetry

variable {M : CTM.{u}} {I A : ZFSet.{u}}

/-- The full forcing of the iteration. -/
abbrev Book.full (b : Book M) := b.poset (ZFSet.mem_insert _ _)

/-- Countable families of conditions admit a common countable support
for the exchanges of first-bit tags. -/
theorem exists_exchange_support (b : Book M) (h : BitSpec b I)
    (ha : A ∈ cntSubsetsIn M.carrier b.full.P) :
    ∃ S ∈ cntSubsetsIn M.carrier (aleph2In M.carrier), ∀ d ∈ aleph2In M.carrier, d ∉ S →
      ∀ G, IsGeneric b.full G → ∃ H, IsGeneric b.full H ∧
        (∀ p ∈ A, p ∈ G ↔ p ∈ H) ∧
        (tag I d (zfNat 0) ∈ G ↔ tag I d (zfNat 1) ∈ H) ∧
        (tag I d (zfNat 1) ∈ G ↔ tag I d (zfNat 0) ∈ H) ∧
        ∀ i ∈ aleph2In M.carrier, i ≠ d → ∀ v ∈ zfNat 2, tag I i v ∈ G ↔ tag I i v ∈ H := by
  obtain ⟨Y, hy, hr⟩ := exists_hereditary b.e_mem b.enum ha
  refine ⟨_, stages_countable hy, fun d hd hs G hg ↦ ?_⟩
  let c : Change M := ⟨b, d, hd⟩
  have hfull : Stage M (aleph2In M.carrier) := ZFSet.mem_insert _ _
  obtain ⟨H, hh, hc⟩ := (c.order hfull).generic hfull hg
  have eq {p q} (hl : c.Links p q) := hc p hl.left q hl.symm.left hl
  exact ⟨H, hh, fun _ hp ↦ eq (c.fixes_support hy hr hs hp),
    eq (c.tag_flip h), eq (c.tag_flip h).symm,
    fun _ hi hn _ hv ↦ eq (c.tag_fixed h hi hn hv)⟩

end TopologyByExample.Forcing.RandomEscape
