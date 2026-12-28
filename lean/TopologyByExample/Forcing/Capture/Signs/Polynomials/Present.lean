/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Recursion
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Inspect

/-!
# An internal presentation of positivity

A subset of the letters is positive exactly when the finite certificate test
succeeds with arbitrarily many prescribed signs. We record also the formula for
one countable ordinal to bound the exceptions for a whole family of requests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

variable {L x Y a g z ξ : ZFSet.{u}}

namespace Data

variable (h : Data V L x Y)

include h in
theorem big_def (hs : S ∈ V) (hd : Domain S) {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hg : Definable3 V G) : Definable2 V fun z a ↦ Big L (G z a) := by
  have hω := omega_mem (M := V)
  have hL := h.letters.mem
  have he : Definable2 V fun z a ↦ Often S L (G z a) := by
    unfold Often Candidate Uses Ticket.bundle
    zfdef [catalog_def (V := V), hg]
  exact he.of_iff fun _ _ ↦ often_iff hd h.letters

include h in
theorem presents (hs : S ∈ V) (hd : Domain S) : ∃ I, Presents V (PositiveFor V L x Y) I := by
  let P (R : ZFSet.{u}) := PositiveFor V L x Y fun l ↦ l ∈ R
  have hω := omega_mem (M := V)
  have hA := pool_mem (aleph1In_mem (M := V))
  have hp : Definable1 V P := by
    have hg : Definable3 V (fun R a l ↦ l ∈ R ∧ Mask L x Y a l) := by zfdef [h.mask_def]
    unfold P PositiveFor
    zfdef [h.big_def hs hd hg]
  refine ⟨ZFSet.sep P (powersetIn V ZFSet.omega), sep_mem_of_definable hp (powersetIn_mem hω),
    fun R hr ↦ ?_⟩
  rw [ZFSet.mem_sep, and_iff_right ((mem_powersetIn hω).mpr ⟨hr, ZFSet.sep_subset⟩)]
  exact ⟨fun hp ↦ hp.mono h.letters (fun _ hl he ↦ ZFSet.mem_sep.mpr ⟨hl, he⟩),
    fun hp ↦ PositiveFor.mono hp h.letters fun _ _ he ↦ (ZFSet.mem_sep.mp he).2⟩

/-- Largeness at a parameter after a finite prescription. -/
def Rich (L x Y g z a : ZFSet.{u}) : Prop :=
  Big L fun l ↦ row g z l ∧ Mask L x Y a l

include h in
theorem rich_def (hs : S ∈ V) (hd : Domain S) (hg : g ∈ V) :
    Definable2 V (Rich L x Y g) :=
  h.big_def hs hd (G := fun z a l ↦ row g z l ∧ Mask L x Y a l)
    (by unfold row; zfdef [h.mask_def])

/-- A bound for the exceptional coordinates used by extending a prescription. -/
def Tail (V : Set ZFSet.{u}) [TransitiveModel V] (S L x Y g a ξ : ZFSet.{u}) : Prop :=
  ∀ b ∈ pool (aleph1In V), (∀ α ∈ b, α ∈ a ∨ ξ ⊆ α) →
    ∀ z ∈ S, Rich L x Y g z a → Rich L x Y g z b

include h in
theorem tail_def (hs : S ∈ V) (hd : Domain S) (hg : g ∈ V) :
    Definable2 V (Tail V S L x Y g) := by
  have hA := pool_mem (aleph1In_mem (M := V))
  unfold Tail
  zfdef [h.rich_def hs hd hg]

include h in
theorem rich_test (F : Frame V S X B) (hs : Stored V S B) (hg : g ∈ B) (ha : a ∈ V) :
    Unary S B (fun z ↦ Rich L x Y g z a) := by
  have ht := F.alg
  have hω := omega_mem (M := V)
  let A := ZFSet.sep (Mask L x Y a) ZFSet.omega
  have hd : A ∈ V := sep_mem_of_definable (by zfdef [h.mask_def]) hω
  have hA := hs.real ht hd ZFSet.sep_subset
  have ht' : Binary S B fun z l ↦ row g z l ∧ l ∈ A := by trace_def ht [binary_row ht hg]
  have he := big_test F hs h.letters ht'
  refine Read.of_iff ht.toDomain he fun _ _ ↦ ?_
  exact ⟨fun hr ↦ hr.mono h.letters fun _ _ hh ↦ ⟨hh.1, (ZFSet.mem_sep.mp hh.2).2⟩,
    fun hr ↦ Big.mono hr h.letters fun _ hl hh ↦ ⟨hh.1, ZFSet.mem_sep.mpr ⟨hl, hh.2⟩⟩⟩

end Data

end TopologyByExample.Forcing.CaptureSmall
