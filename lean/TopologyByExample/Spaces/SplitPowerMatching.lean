/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerProducts
public import TopologyByExample.Spaces.SplitPowerTimes

/-!
# Countable dense homogeneity for powers of split Cantor compacta

The countable set of bases used by the matches can be closed under
tail equivalence before scheduling the cuts. This gives a product
form of the split compactum construction of Hernández-Gutiérrez,
Hrušák and van Mill.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open OpenProblems.Solutions.TbeOp0149

variable {Y : Set Cantor}

theorem schedulable (hs : TailSaturated Y) (hy : NoEventuallyConst Y) (hl : LambdaPrime Y) :
    (bits Y).Schedulable := by
  intro S hS
  let C := ⋃ p ∈ S, {x | TailEq x (base p)}
  have hc : C.Countable := hS.biUnion fun p _ ↦ countable_tailClass _
  let H : Set (Space Y) := base ⁻¹' C
  have hm : S ⊆ H := fun p hp ↦ mem_iUnion₂.mpr ⟨p, hp, TailEq.refl _⟩
  have ha : BaseSat H := by
    intro p q hpq hp
    obtain ⟨r, hr, ht⟩ := mem_iUnion₂.mp (show base p ∈ C from hp)
    exact mem_iUnion₂.mpr ⟨r, hr, hpq.symm.trans ht⟩
  obtain ⟨t, ht⟩ := times hl hc
  exact ⟨H, t, hm, rich hs hy ha, ht⟩

/-- Every finite or countably infinite power of the split compactum
over a saturated λ′-set is countable dense homogeneous. -/
theorem cdh (hs : TailSaturated Y) (hy : NoEventuallyConst Y) (hl : LambdaPrime Y)
    (I : Type) [Countable I] : CountableDenseHomogeneousSpace (I → Space Y) := by
  exact (schedulable hs hy hl).cdh I

end TopologyByExample.SplitPower
