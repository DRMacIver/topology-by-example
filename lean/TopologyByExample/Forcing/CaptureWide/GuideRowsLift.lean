/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureIteration.GuideRows
public import TopologyByExample.Forcing.CaptureWide.FanGround
public import TopologyByExample.Forcing.CaptureWide.TreeGround

/-!
# Preserving the interpretation of named guide rows

The table of sets indexed by guides keeps its interpretation in
the larger extension. The fan case uses equality on all nodes and
the tree case uses equality of the region orders. In the cone case
the table itself is already the panel of guides.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel CaptureStart CaptureFrame CaptureTraces

variable {M N V W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
  [TransitiveModel V] [TransitiveModel W] {X S Ω U A m : ZFSet.{u}}
  {F : CaptureFan.System V} {J : CaptureFan.System W}

omit [TransitiveModel V] [TransitiveModel W] in
/-- A numbering of the finite sequences works in any larger model. -/
theorem Numbering.mono (n : Numbering V m) (h : V ⊆ W) : Numbering W m :=
  ⟨h n.mem, n.fn, n.onto⟩

namespace GuideRows

/-- The old table still recognizes exactly the conditions at each assigned stem. -/
theorem fan_lift (g : GuideRows Ω A fun d p ↦ p ∈ F.poset.P ∧ F.Stem p (apply m d))
    (k : FixedCounts V W) (e : ∀ t ∈ finSeqs ZFSet.omega, J.fan t = F.fan t) :
    GuideRows Ω A fun d p ↦ p ∈ J.poset.P ∧ J.Stem p (apply m d) := by
  have he : J.poset.P = F.poset.P := congrArg ForcingPoset.P (CaptureFan.System.poset_eq k e)
  intro d hd p
  rw [g hd, he]
  exact and_congr_right fun hp ↦ (CaptureFan.System.stem_iff e (F.mem_trees.mp hp).1.2.1).symm

/-- Choose the lifted fan, keeping the old guide assignment, all filters,
and their discrepancy estimates. -/
theorem fan_system (g : GuideRows Ω A fun d p ↦ p ∈ F.poset.P ∧ F.Stem p (apply m d))
    (h : FixedCounts M N) (k : FixedCounts V W) (b : Base V X S) (hs : Sections V X)
    (hn : ∀ t ∈ finSeqs ZFSet.omega, Capture.Trace.NodeFilter M V S (tests V X S) (F.fan t)) :
    ∃ J : CaptureFan.System W, (∀ t ∈ finSeqs ZFSet.omega, J.fan t = F.fan t) ∧
      GuideRows Ω A (fun d p ↦ p ∈ J.poset.P ∧ J.Stem p (apply m d)) ∧
      ∀ t ∈ finSeqs ZFSet.omega, Capture.Trace.NodeFilter N W S (tests W X S) (J.fan t) := by
  obtain ⟨J, e⟩ := F.exists_lift k
  refine ⟨J, e, g.fan_lift k e, fun t ht ↦ ?_⟩
  rw [e _ ht]
  exact (hn _ ht).lift h k b hs

/-- The old table still recognizes exactly the regions marked by the tree guides. -/
theorem tree_lift (g : GuideRows Ω A (CaptureBranch.Valid V Ω U))
    (d : CaptureBranch.Data V Ω U) (k : FixedCounts V W) :
    GuideRows Ω A (CaptureBranch.Valid W Ω U) :=
  fun _ hd _ ↦ (g hd).trans (d.valid_iff k).symm

end GuideRows

end TopologyByExample.Forcing.CaptureIteration
