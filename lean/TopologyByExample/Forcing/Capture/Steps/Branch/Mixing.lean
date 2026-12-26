/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Entry

/-!
# Mixing tree entries without changing the guide

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides

open CaptureIteration CapturePatterns CaptureVertices
open TreePoset (ctbl ctbl_mem mem_ctbl)
open RandomGuess (checks checks_mem mem_checks)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
variable {Ω π α β γ η ξ k l a b n B C D E F X Y U R S T p q r x y z f m t L J c i j A : ZFSet.{u}}

/-- Consistent instructions for the tree component can be combined
into a single tagged name. -/
theorem Table.mix (H : Table P U X) (hn : n ∈ aleph1In M.carrier)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M.carrier R)
    (hnum : ∀ p ∈ P.P, ∀ e ∈ entries M.carrier true, R p e →
      ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair n ξ)
    (huniq : ∀ p ∈ P.P, ∀ q ∈ P.P, P.Compat p q → ∀ e ∈ entries M.carrier true,
      ∀ e' ∈ entries M.carrier true, R p e → R q e' → e = e') :
    ∃ ξ ∈ aleph1In M.carrier, ∀ p ∈ P.P, ∀ e ∈ entries M.carrier true, R p e →
      ∀ G, IsGeneric P G → p ∈ G → val G (apply X (ZFSet.pair n ξ)) = val G (apply X e) := by
  have L : EntryNames P X true := ⟨H.mem, fun _ he ↦ H.name he⟩
  refine L.mix hn ?_ hR hnum huniq
  intro τ h
  refine H.global hn (a := τ.code) ⟨τ.mem, τ.isName⟩ fun G hg ↦ ?_
  obtain ⟨i, hi, he⟩ := h G hg
  change Valid (M.extend _ hg).carrier (aleph1In M.carrier) (val G U) n (τ.eval hg)
  rw [he]
  exact H.valid hg hn hi

/-- Tree rows support mixing in the iteration. -/
theorem Table.mixes {C : Plan M.carrier true} {I : C.Iter f j} (H : Table I.poset U X)
    (he : apply f j = row M.carrier I.poset.P I.poset.le X true) : Plan.Mixes I := by
  intro n hn A hr hnum huniq
  obtain ⟨ξ, hξ, h⟩ := H.mix hn hr hnum huniq
  have hx := mem_entries.mpr ⟨hn, hξ⟩
  refine ⟨ξ, hξ, fun u hu e he' hat ↦ ?_⟩
  rw [Test, Test, he, H.row_iff hu hx he', H.row_iff hu he' hx]
  exact ⟨fun G hg hug ↦ by rw [h u hu e he' hat G hg hug],
    fun G hg hug ↦ by rw [h u hu e he' hat G hg hug]⟩


end TopologyByExample.Forcing.CaptureBranch
