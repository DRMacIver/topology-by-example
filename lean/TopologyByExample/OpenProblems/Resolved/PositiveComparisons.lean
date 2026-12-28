/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.PositiveArity
public import TopologyByExample.OpenProblems.ContinuaAndDimension
public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer073
import TopologyByExample.OpenProblems.Resolved.Basic
import all TopologyByExample.OpenProblems.Resolved.WeakCClosedFamilies
import TopologyByExample.Theorems.EverySubsetGDeltaDimension

/-!
# Positive closed systems and the existing dimension questions

Use one binary test for each system to identify the compact product and
light-map questions with their ordinary weak-dimension versions. The
question about passing from weak m-C to m-C for every fixed m reduces
to the successive open-cover hierarchy beginning at two.

The proof uses the comparisons in Lucas Wiman's `CoverTests` and
Deklan Webster's lemmas on compact spaces and ultranormality.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.PositiveArity

open Opit2Ch57To70 NonemptyClosedFamilies CoverTests

variable {X : Type} [TopologicalSpace X]

open RecentProgress2 ContinuaAndDimension

/-- TBE-OP-11579 is the usual compact property C question. -/
theorem op11579 : NonemptyClosedFamilies.compactMetric ↔
    PolTorunczykWeaklyInfiniteDimCompactHasPropertyC := by
  constructor
  · intro h X t hc hm hw
    exact propertyC_iff_isCSpace.mpr (opit_C_iff.mp (h X hc hm (weakC_iff.mpr hw)))
  · intro h X t hc hm hw
    exact opit_C_iff.mpr (propertyC_iff_isCSpace.mp (h X hc hm (weakC_iff.mp hw)))

/-- TBE-OP-11581 is the usual product question. -/
theorem op11581 : NonemptyClosedFamilies.product ↔ ProductWeaklyInfiniteDimCompacta := by
  constructor
  · intro h X Y tx ty hx hm hy hn wx wy
    exact weak_iff_partitions.mp (weakC_iff.mp (h X Y hx hm hy hn
      (weakC_iff.mpr (weak_iff_partitions.mpr wx)) (weakC_iff.mpr (weak_iff_partitions.mpr wy))))
  · intro h X Y tx ty hx hm hy hn wx wy
    exact weakC_iff.mpr (weak_iff_partitions.mpr (h X Y hx hm hy hn
      (weak_iff_partitions.mp (weakC_iff.mp wx)) (weak_iff_partitions.mp (weakC_iff.mp wy))))

/-- Testing the product at bound three already suffices. -/
theorem op11586 : boundedProduct ↔ ProductWeaklyInfiniteDimCompacta := by
  rw [← op11581]
  constructor
  · intro h X Y tx ty hx hm hy hn wx wy
    exact weakC_iff.mpr ((weakM_iff (m := 3) (by decide)).mp
      (h 3 le_rfl X Y hx hm hy hn (weakM_of_weakC _ wx) (weakM_of_weakC _ wy)))
  · intro h m hm X Y tx ty hx hmx hy hmy wx wy
    have h₂ : 2 ≤ m := le_trans (by decide) hm
    exact weakM_of_weakC _ (h X Y hx hmx hy hmy (weakC_iff.mpr (wid_of_weakM h₂ wx))
      (weakC_iff.mpr (wid_of_weakM h₂ wy)))

/-- TBE-OP-11583 asks if every weakly infinite-dimensional compactum
satisfies each finite open cover bound. Start at two and iterate. -/
theorem op11583 : bounded ↔ FedorchukCompactMetricMCStability := by
  constructor
  · intro h m hm X t hc ht hw
    exact h (m + 1) (le_trans hm (Nat.le_succ m)) X hc ht
      (weakM_of_weakC _ (weakC_iff.mpr (weak_of_opit_mC hm hw)))
  · intro h m hm X t hc ht hw
    have hh := wid_of_weakM hm hw
    clear hw
    induction m, hm using Nat.le_induction with
    | base => exact opit_twoC_of_weak hh
    | succ m hm ih => exact h m hm X hc ht ih

/-- TBE-OP-11585 yields the same assertion since each weak bound
already implies all the others. -/
theorem op11585 : allBounds ↔ FedorchukCompactMetricMCStability := by
  rw [← op11583]
  exact ⟨fun h m hm X t hc ht hw ↦
    h X hc ht (fun _ hn ↦ (weakM_iff hn).mpr (wid_of_weakM hm hw)) m hm,
    fun h X t hc ht hw m hm ↦ h m hm X hc ht (hw m hm)⟩

private theorem dim_zero [T1Space X] (h : OpenProblems.CoveringDimLe 0 X) :
    TotallyDisconnectedSpace X :=
  WeakCClosedFamilies.td_of_ultra
    (coveringDimLe_zero_iff_ultranormal.mp (DimBasic.coveringDimLe_iff.mp h))

private theorem zero_of_td [CompactSpace X] [T2Space X] [TotallyDisconnectedSpace X] :
    OpenProblems.CoveringDimLe 0 X :=
  DimBasic.coveringDimLe_iff.mpr (coveringDimLe_zero_iff_ultranormal.mpr
    WeakCClosedFamilies.ultra_of_td)

/-- TBE-OP-11584 is the light-map question, equivalent by the existing
fiber comparison to TBE-OP-0253. -/
theorem op11584 : lightMap ↔ PolTorunczykWeaklyInfiniteDimFibersAndImageImpliesDomainWid := by
  rw [tbe_op_0253_iff_0699]
  constructor
  · intro h X Y tx ty hx hm hy hn f hf hs hd hw
    exact weak_iff_partitions.mp (weakC_iff.mp
      (h X Y hx hm hy hn f ⟨hf, fun y ↦ dim_zero (hd y)⟩ hs
        (weakC_iff.mpr (weak_iff_partitions.mpr hw))))
  · rintro h X Y tx ty hx hm hy hn f ⟨hf, hd⟩ hs hw
    apply weakC_iff.mpr
    apply weak_iff_partitions.mpr
    refine h X Y hx hm hy hn f hf hs (fun y ↦ ?_) (weak_iff_partitions.mp (weakC_iff.mp hw))
    have : CompactSpace (f ⁻¹' {y} : Set X) :=
      isCompact_iff_compactSpace.mp (isClosed_singleton.preimage hf).isCompact
    have := hd y
    exact zero_of_td

/-- In the bounded light-map question the bound three already suffices. -/
theorem op11587 :
    boundedLightMap ↔ PolTorunczykWeaklyInfiniteDimFibersAndImageImpliesDomainWid := by
  rw [← op11584]
  constructor
  · intro h X Y tx ty hx hm hy hn f hf hs hw
    exact weakC_iff.mpr ((weakM_iff (m := 3) (by decide)).mp
      (h 3 le_rfl X Y hx hm hy hn f hf hs (weakM_of_weakC _ hw)))
  · intro h m hm X Y tx ty hx hmx hy hmy f hf hs hw
    have h₂ : 2 ≤ m := le_trans (by decide) hm
    exact weakM_of_weakC _ (h X Y hx hmx hy hmy f hf hs (weakC_iff.mpr (wid_of_weakM h₂ hw)))

end TopologyByExample.OpenProblems.Resolved.PositiveArity
