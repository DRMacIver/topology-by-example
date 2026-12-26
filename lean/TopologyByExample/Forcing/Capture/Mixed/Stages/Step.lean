/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Canonical.Recipe
public import TopologyByExample.Forcing.Capture.Mixed.Threads.Detection

/-!
# Successors of the vertical chain

Use actual conditions and names for the two-step order. Saturating
that order permits literal inclusions of the old conditions and
retains the original generic extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStages

open TransitiveModel TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}

variable {P : ForcingPoset M.carrier} {R : ForcedPosetData M P}

/-- The old condition with trivial second part. -/
def first (R : ForcedPosetData M P) (p : ZFSet.{u}) := ZFSet.pair p R.qOne

/-- The two-step presentation, with its separative preorder. -/
abbrev target (R : ForcedPosetData M P) := saturated (twoStepPoset M P R)

/-- Equip the saturated order with additional representatives of the old conditions. -/
theorem present (R : ForcedPosetData M P) (hi : i ∈ M.carrier) (hf : Fresh P.P i) :
    Tags P (target R) i (first R) := by
  refine ⟨hi, hf, ?_, fun _ hp ↦ pair_one_mem_twoStepP hp, rfl⟩
  have hp := P.P_mem
  have ho := R.Q_one_mem
  unfold first
  zfdef

/-- The usual complete embedding on old conditions. -/
theorem first_eq (R : ForcedPosetData M P) (hp : p ∈ P.P) :
    first R p = apply (twoStepFstEmbedding M P R).fn p := (twoStepFstEmbedding_apply hp).symm

/-- Old comparisons persist. -/
theorem first_le (R : ForcedPosetData M P) (hl : P.Le p q) :
    (twoStepPoset M P R).Le (first R p) (first R q) := by
  rw [first_eq R hl.mem_left, first_eq R hl.mem_right]
  exact (twoStepFstEmbedding M P R).mono _ hl.mem_left _ hl.mem_right hl

/-- Old compatibility is reflected. -/
theorem first_compat (hp : p ∈ P.P) (hq : q ∈ P.P)
    (hc : (target R).Compat (first R p) (first R q)) :
    P.Compat p q := by
  rw [sat_compat, first_eq R hp, first_eq R hq] at hc
  exact Classical.byContradiction fun hn ↦
    (twoStepFstEmbedding M P R).incompat _ hp _ hq hn hc

/-- The order on the old part is precisely the old order. -/
theorem first_iff (R : ForcedPosetData M P) (hn : Normal P) (hp : p ∈ P.P) (hq : q ∈ P.P) :
    (target R).Le (first R p) (first R q) ↔ P.Le p q := by
  refine ⟨fun h ↦ hn ⟨hp, hq, fun r hr hl ↦ first_compat (R := R) hr hq ?_⟩,
    fun hl ↦ sat_le.mpr (below (first_le R hl))⟩
  have hv := (first_le R hl)
  exact sat_compat.mpr ((sat_le.mp h).2.2 _ hv.mem_left hv)

/-- Every successor is a complete extension of the preceding cut. -/
theorem cut (R : ForcedPosetData M P) (hi : i ∈ M.carrier) (hf : Fresh P.P i) (hn : Normal P) :
    Cut P (present R hi hf).poset := by
  refine (present R hi hf).cut (.refl P) (fun _ hp _ hq ↦ first_iff R hn hp hq)
    (fun _ hp _ hq hc ↦ first_compat hp hq hc) ?_
  intro a ha
  obtain ⟨p, hp, hv⟩ := (twoStepFstEmbedding M P R).reduction _ ha
  exact ⟨p, hp, fun _ hq hl ↦ sat_compat.mpr (by rw [first_eq R hq]; exact hv _ hq hl)⟩

/-- Successor orders are separative. -/
theorem normal (R : ForcedPosetData M P) (hi : i ∈ M.carrier) (hf : Fresh P.P i) :
    Normal (present R hi hf).poset := (present R hi hf).normal (sat_normal _)

/-- A generic for the tagged order can be read as an ordinary two-step generic. -/
theorem generic (hi : i ∈ M.carrier) (hf : Fresh P.P i)
    (hg : IsGeneric (present R hi hf).poset G) :
    IsGeneric (twoStepPoset M P R) ((present R hi hf).dense.image G) :=
  sat_generic.mp ((present R hi hf).dense.image_generic hg)

/-- The order change preserves the entire extension. -/
theorem extension (hi : i ∈ M.carrier) (hf : Fresh P.P i)
    (hg : IsGeneric (present R hi hf).poset G) :
    (M.extend _ hg).carrier = (M.extend _ (generic hi hf hg)).carrier :=
  (present R hi hf).dense.extension hg

end TopologyByExample.Forcing.CaptureStages
