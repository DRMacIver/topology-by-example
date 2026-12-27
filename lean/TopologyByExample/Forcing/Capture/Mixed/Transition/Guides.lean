/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Bounds.Long
public import TopologyByExample.Forcing.Capture.Mixed.TraceStep.Successor
public import TopologyByExample.Forcing.Capture.Mixed.Transfer.Across
public import TopologyByExample.Forcing.Capture.Mixed.Transition.Control
public import TopologyByExample.Forcing.Capture.Mixed.Transition.Marking

/-!
# Hypotheses and consequences of horizontal control

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages CaptureLift

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q : ForcingPoset M.carrier} {R : ForcedPosetData M P} {G J H : Set ZFSet.{u}}
  {A B C D E F I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {t₀ : Presented R i}

open CaptureMarks

namespace Layout

variable {L : Layout M}

/-- The horizontal hypotheses used for the mixed iteration. -/
structure Guided (L : Layout M) (X : ZFSet.{u}) : Prop extends L.Access X where
  /-- Use the simultaneous marking recipe. -/
  rule : L.recipe = markAll
  /-- The horizontal unions at long limits are direct. -/
  unions : L.Continuous
  /-- The patterns are ccc before the iteration. -/
  ccc_before : ∀ {i} (hi : i ∈ L.δ), HasCCC M.carrier (L.pat hi)
  /-- The patterns add no countable sets before the iteration. -/
  quiet_before : ∀ {i} (hi : i ∈ L.δ), Quiet (L.pat hi)
  /-- They remain ccc after the relevant horizontal iteration. -/
  ccc_at : ∀ {i} {hi : i ∈ L.δ} {G}, ∀ hg : IsGeneric (L.hor hi) G,
    HasCCC (L.world hg).carrier (L.patternsAt hg)
  /-- They still add no countable sets. -/
  quiet_at : ∀ {i} {hi : i ∈ L.δ} {G}, ∀ hg : IsGeneric (L.hor hi) G, Quiet (L.patternsAt hg)
  /-- Ccc of the remaining patterns controls the whole later quotient,
  even in a further extension. -/
  controls : ∀ {j i} (hj : j ∈ L.δ) (hi : i ∈ L.δ), ∀ hs : j ⊆ i,
    ∀ {G}, ∀ hg : IsGeneric (L.hor hj) G,
    ∀ (W : Set ZFSet.{u}) [TransitiveModel W], ∀ hw : (L.world hg).carrier ⊆ W,
      HasCCC W (later (L.patternsAt hg) hw) →
      HasCCC W (prodPoset (later (quotient (L.cut hj hi hs) hg) hw)
        (later (L.pat hi) (Set.Subset.trans (subset_genericExtension _ hg.one_mem) hw)))

/-- What is needed about each completed vertical forcing. -/
structure Preserved (L : Layout M) {i : ZFSet.{u}} (hi : i ∈ L.δ) : Prop where
  /-- No countable sets added. -/
  quiet : ∀ {G}, ∀ hg : IsGeneric (L.hor hi) G, Quiet (L.order hg)
  /-- Preservation of the guide order. -/
  keeps : ∀ {G}, ∀ hg : IsGeneric (L.hor hi) G, Keeps (L.order hg) (L.patternsAt hg)

namespace Guided

variable (h : L.Guided X)
include h

/-- Any forcing preserving the pattern ccc keeps the quotient and the
later patterns jointly ccc. -/
theorem product {hj : j ∈ L.δ} (hi : i ∈ L.δ) (hs : j ⊆ i)
    (hg : IsGeneric (L.hor hj) G) {P : ForcingPoset (L.world hg).carrier}
    (hc : Keeps P (L.patternsAt hg)) :
    Keeps P (prodPoset (quotient (L.cut hj hi hs) hg) (later (L.pat hi)
      (subset_genericExtension _ hg.one_mem))) := by
  intro J hv A ha hd
  exact h.controls hj hi hs hg ((L.world hg).extend P hv).carrier
    (subset_genericExtension _ hv.one_mem) (hc J hv) A ha hd

/-- The old vertical forcing adds no countable sets at the later cut. -/
theorem old_quiet {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G)
    {hj : j ∈ L.δ} (hs : j ⊆ i) (hf : L.Preserved hj) :
    Quiet (L.old hg hj hs) := by
  have hu := (L.cut hj hi hs).generic hg
  rw [L.old_eq]
  exact quiet_across _ hg (hf.quiet hu) (h.product hi hs hu (hf.keeps hu)).left

/-- The old vertical forcing preserves ccc of the remaining patterns. -/
theorem old_keeps {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G)
    {hj : j ∈ L.δ} (hs : j ⊆ i) (hf : L.Preserved hj) :
    Keeps (L.old hg hj hs) (L.patternsAt hg) := by
  have hu := (L.cut hj hi hs).generic hg
  rw [L.old_eq]
  exact keeps_across _ hg (h.product hi hs hu (hf.keeps hu))

/-- Ordinary transfer holds at each cut with all earlier preservation results. -/
theorem transfer_at (hi : i ∈ L.δ)
    (hf : ∀ j, ∀ hj : j ∈ i, L.Preserved (L.ord.mem_trans hj hi)) : L.Transfer X hi := by
  refine h.transfer fun G hg j hj hj' ↦ ?_
  have hs := (L.ord.mem hi).subset_of_mem hj'
  have hu := (L.cut hj hi hs).generic hg
  exact ⟨preserves_one ((hf _ hj').quiet hu), (h.product hi hs hu ((hf _ hj').keeps hu)).left⟩

/-- The successor data have the marking interpretation. -/
theorem marked {hi : i ∈ L.δ} (hf : L.Preserved hi) : CaptureNoNew.Marked L hi := by
  intro G hg
  obtain ⟨R, hr⟩ := L.total.uses (P := L.order hg) (L.live hg).top (L.patternsAt hg)
  refine ⟨_, hr, ?_⟩
  rw [h.rule] at hr
  exact marking_data hr (L.live hg).top (hf.quiet hg) (h.quiet_at hg) (hf.keeps hg)

end Guided

end Layout

end TopologyByExample.Forcing.CaptureMixed
