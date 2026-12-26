/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.Segment
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.TransferLimit

/-!
# An internal comparison at all cuts

For a real-valued field on the augmented orders use a family of
events to express one upper bound. The field need only be defined
externally. Composing transfer through a middle cut uses the event
at that cut to keep the pattern fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel CaptureEvents ForcingPoset Filter

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j k δ f s : ZFSet.{u}} {I : C.Iter f i} {J : C.Iter f j} {N : C.Iter f k}
  {K : C.Iter f δ} {b c : ℝ}

/-- A scalar at each augmented point. -/
abbrev Values (C : Plan M.carrier wide) (f : ZFSet.{u}) :=
  ∀ {i}, (I : C.Iter f i) → I.augmented.Generics → ℝ

/-- Open codes reading one bound on these values, indexed by all cuts. -/
structure BoundCode (K : C.Iter f δ) (v : Values C f) (b : ℝ) where
  /-- The codes as a function of the cut. -/
  atCut : ZFSet.{u} → ZFSet.{u}
  mem : ∀ i ∈ M.carrier, atCut i ∈ M.carrier
  defn : Definable2 M.carrier fun A i ↦ A = atCut i
  code : ∀ {i} (I : C.Iter f i), i ⊆ δ → Code I.augmented {∅} (atCut i)
  read : ∀ {i} (I : C.Iter f i), i ⊆ δ → ∀ x, Happens (atCut i) x.val ∅ ↔ v I x ≤ b

namespace BoundCode

variable {v : Values C f} (D : BoundCode K v b)

/-- Restrict to the strict initial segment below a given cut. -/
def below (J : C.Iter f j) (hj : j ⊆ δ) : CutEvents J {∅} where
  atCut := D.atCut
  mem := D.mem
  defn := D.defn
  code i hi := D.code (J.stage i hi) (fun _ e ↦ hj (J.ord.isTransitive _ hi e))

/-- The numerical assertion at a single bound is transfer of its events. -/
theorem upper_iff (a : Segment I J s) (hj : j ⊆ δ) :
    a.Upper (v I) (v J) b ↔ Transfers I J s (D.atCut i) (D.atCut j) ∅ :=
  a.upper_iff (singleton_mem (empty_mem _)) (ZFSet.mem_singleton.mpr rfl)
    (D.code I fun _ h ↦ hj (a.sub h)) (D.code J hj) (D.read I fun _ h ↦ hj (a.sub h))
    (D.read J hj)

include D in
/-- Transfer the bound through an intermediate cut with the same assignment. -/
theorem comp (a : Segment I J s) (l : Segment I N s) (r : Segment N J s) (hj : j ⊆ δ)
    (hl : l.Upper (v I) (v N) b) (hr : r.Upper (v N) (v J) b) :
    a.Upper (v I) (v J) b := by
  have hk : k ⊆ δ := fun _ h ↦ hj (r.sub h)
  exact (D.upper_iff a hj).mpr (((D.upper_iff l hk).mp hl).comp ((D.upper_iff r hj).mp hr)
    l.sub r.sub r.pattern l.sound (singleton_mem (empty_mem _)) (ZFSet.mem_singleton.mpr rfl)
    (D.code N hk) (D.code J hj).mem)

include D in
theorem refl (a : Segment I I s) (hi : i ⊆ δ) :
    a.Upper (v I) (v I) b :=
  (D.upper_iff a hi).mpr (Transfers.refl _)

/-- The projected event at a lower point is the eventual inequality. -/
theorem eventually_iff (a : Segment I J s) (hj : j ⊆ δ) (x : I.poset.Generics) :
    (∀ᶠ y in a.filter x, v J y ≤ b) ↔ J.Witness i x.val s (D.atCut j) ∅ := by
  simp_rw [← D.read J hj]
  exact a.answers.eventually_pattern a.sub a.pattern (a.sound.cut a.sub) x
    (singleton_mem (empty_mem _)) (ZFSet.mem_singleton.mpr rfl) (D.code J hj)

/-- The unprojected event is the inequality at the prescribed assignment. -/
theorem seen_iff (hs : C.Pattern i s) (hc : C.Sound f i) (hi : i ⊆ δ)
    (x : I.poset.Generics) :
    I.Seen s (D.atCut i) x.val ∅ ↔ v I (hs.point hc x) ≤ b :=
  (I.seen_joint x.property hs hc (empty_mem _) (D.code I hi)).trans (D.read I hi (hs.point hc x))

end BoundCode

end TopologyByExample.Forcing.CaptureIteration.Plan
