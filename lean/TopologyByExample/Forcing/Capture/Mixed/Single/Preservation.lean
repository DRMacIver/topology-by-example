/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Single.Limits
public import TopologyByExample.Forcing.Capture.Mixed.TraceLimit.Limit
public import TopologyByExample.Forcing.Capture.Mixed.TraceQuiet.Quiet

/-!
# Simultaneous preservation in the mixed iteration

At each cut the vertical order lifts countable towers, adds no
countable subsets of ground sets and preserves the countable
chain condition of the unused pattern order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages
open NoNewReals (IsChain)

open CaptureNoNew

open CaptureFlow

open CaptureMarks (Quiet Master product_relation_mem)
open CapturePatterns (prod_compat)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {η ν ξ : ℕ → ZFSet.{u}} {m n : ℕ}
  {Λ : Layout M}
  {U : ForcingPoset V}

namespace Layout

/-- The joint conclusions at one cut. -/
structure Complete (Λ : Layout M) (X : ZFSet.{u}) {i} (hi : i ∈ Λ.δ) : Prop where
  transfer : Λ.Transfer X hi
  towers : Λ.TowerLaw X hi
  extension : CaptureNoNew.Law Λ X hi
  preserved : Λ.Preserved hi

/-- Every stage of a guided mixed iteration satisfies all four
induction assertions. -/
theorem Guided.complete (h : Λ.Guided X) (hi : i ∈ Λ.δ) : Λ.Complete X hi := by
  have hc := h.toAccess.toContext
  induction i using ZFSet.inductionOn with
  | h i ih =>
    have ht := h.transfer_at hi fun j hj ↦ (ih _ hj _).preserved
    rcases CaptureStages.split (Λ.ord.mem hi) with rfl | ⟨j, rfl, -⟩ | hl
    · have hv := law_zero Λ X hi
      refine ⟨ht, ?_, hv, fun {_} hg ↦ quiet_of_law hc hv hg, fun {_} hg ↦ ?_⟩
      · intro G hg j hj hs θ T S _ _ _
        have he : j = ∅ := ZFSet.ext fun _ ↦ ⟨fun h ↦ hs h, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
        subst j
        rw [old_here]
        exact interval_refl _ _
      have he : Λ.order hg = start (Λ.world hg).carrier :=
        record_inj ((Λ.live hg).code.symm.trans (Λ.at_zero (Λ.empty hg)).code)
      rw [he]
      exact start_keeps (h.ccc_at hg)
    · have hj := ZFSet.mem_insert j j
      have hu := ih j hj (Λ.ord.mem_trans hj hi)
      exact ⟨ht, h.tower_successor hi hu.preserved hu.towers hu.transfer ht,
        law_succ hi hu.transfer hu.extension hu.towers (h.transfer_next hi hu.preserved)
          (h.marked hu.preserved) (fun _ hg ↦ hu.preserved.quiet hg),
        h.advance hi hu.preserved⟩
    have hh : History Λ X hi := ⟨h, ht, fun _ hj ha ↦ by
      have h' := ih _ hj ha
      exact ⟨h'.transfer, h'.towers, h'.preserved⟩⟩
    have hv := law_limit hl ht (h.bounded h.unions hi) fun _ hj ha ↦ by
      have h' := ih _ hj ha
      exact ⟨h'.transfer, h'.extension, h'.towers⟩
    exact ⟨ht, hh.tower_limit hl, hv, fun {_} hg ↦ quiet_of_law hc hv hg,
      fun {_} hg ↦ (hh.joint_limit hl hg).keeps⟩

/-- No new countable sets, and preservation of the remaining patterns. -/
theorem Guided.preserved (h : Λ.Guided X) (hi : i ∈ Λ.δ) : Λ.Preserved hi :=
  (h.complete hi).preserved

end Layout

end TopologyByExample.Forcing.CaptureMixed
