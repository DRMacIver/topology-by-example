/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.PreserveLimit
public import TopologyByExample.Forcing.Capture.Steps.Wide.EarlierRows

/-!
# Reducing preservation on a wide iteration to individual steps

The induction is over initial segments of a single comparison book.
The hypothesis on a step can use the conclusions for every shorter
prefix. The vertex and trace data are required only in the ground
model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CaptureTraces CapturePatterns CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {C : Plan M.carrier true} {G : Set ZFSet.{u}}
  {D f X δ : ZFSet.{u}}

/-- Induct along any interval starting at the empty cut. -/
theorem Preserved.of_steps (hx : Full M.carrier X)
    (hp : ∀ i, ∀ I : C.Iter f i, i ⊆ δ → Presentation I X)
    (hs : ∀ i, ∀ I : C.Iter f (insert i i), insert i i ⊆ δ → Presentation I X →
      (∀ j, ∀ hj : j ∈ insert i i, Preserved (I.stage _ hj) X) → Preserved I X) :
    ∀ i, ∀ I : C.Iter f i, i ⊆ δ → Preserved I X := by
  intro i
  induction i using ZFSet.inductionOn with
  | h i ih =>
    intro I hi
    have p := hp _ I hi
    have hprev : ∀ j, ∀ hj : j ∈ i, Preserved (I.stage _ hj) X :=
      fun _ hj ↦ ih _ hj _ (fun _ h ↦ hi (I.ord.isTransitive _ hj h))
    rcases ZFSet.isOrdinal_empty.eq_or_mem_of_subset I.ord (ZFSet.empty_subset _) with e | h₀
    · subst i
      exact Preserved.zero p hx
    by_cases he : ∃ j, i = insert j j
    · obtain ⟨j, rfl⟩ := he
      exact hs _ I hi p hprev
    refine Preserved.limit p h₀ ?_ hprev
    intro j hj
    have hsub : insert j j ⊆ i := fun _ hk ↦ (ZFSet.mem_insert_iff.mp hk).elim
      (fun e ↦ e ▸ hj) (fun hk ↦ I.ord.isTransitive _ hj hk)
    exact ((ZFSet.isOrdinal_succ (I.ord.mem hj)).eq_or_mem_of_subset I.ord hsub).resolve_left
      fun e ↦ he ⟨_, e.symm⟩

/-- A book constructed in the corresponding restricted preparations requires only
ground trace properties and the successor argument. -/
theorem EarlierRows.preserved {hd : D ∈ M.carrier} {hg : IsGeneric (prep hd true) G}
    (h : EarlierRows hg f δ) (ho : D.IsOrdinal) (hx : X ∈ M.carrier) (ht : Full M.carrier X)
    (hs : ∀ i, ∀ I : (widePlan hg ho).Iter f (insert i i), insert i i ⊆ δ → Presentation I X →
      (∀ j, ∀ hj : j ∈ insert i i, Preserved (I.stage _ hj) X) → Preserved I X) :
    ∀ i, ∀ I : (widePlan hg ho).Iter f i, i ⊆ δ → Preserved I X :=
  Preserved.of_steps (full_prepared ht hx hg) (fun _ I hi ↦ h.presentation I hi hx) hs

end TopologyByExample.Forcing.CaptureWide
