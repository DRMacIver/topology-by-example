/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF

/-!
# Separation obstructions in powers of a nonmetrizable compactum

Apply Šneider's theorem to two coordinates and Katětov's theorem
to three. Larger products contain the same obstructions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open CompactHausdorff

/-- The index set has at least two elements. -/
def Two (I : Type) : Prop := ∃ i j : I, i ≠ j

/-- The index set has at least three elements. -/
def Three (I : Type) : Prop := ∃ i j k : I, i ≠ j ∧ i ≠ k ∧ j ≠ k

variable {X I : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

theorem square (h : Two I) : ∃ e : X × X → (I → X), IsEmbedding e := by
  classical
  obtain ⟨i, j, hij⟩ := h
  let e (p : X × X) (k : I) := if k = i then p.1 else p.2
  have hc : Continuous e := by
    apply continuous_pi
    intro k
    by_cases hk : k = i
    · simp only [e, hk, ite_true]
      exact continuous_fst
    simp only [e, hk, ite_false]
    exact continuous_snd
  have hi : Injective e := by
    intro p q he
    exact Prod.ext (by simpa [e] using congrFun he i)
      (by simpa [e, hij.symm] using congrFun he j)
  exact ⟨e, (hc.isClosedEmbedding hi).isEmbedding⟩

theorem cube (h : Three I) : ∃ e : (X × X) × X → (I → X), IsEmbedding e := by
  classical
  obtain ⟨i, j, k, hij, hik, hjk⟩ := h
  let e (p : (X × X) × X) (l : I) := if l = i then p.1.1 else if l = j then p.1.2 else p.2
  have hc : Continuous e := by
    apply continuous_pi
    intro l
    by_cases h : l = i
    · simp only [e, h, ite_true]
      exact continuous_fst.fst
    by_cases h' : l = j
    · simp only [e, h', hij.symm, ite_true, ite_false]
      exact continuous_fst.snd
    simp only [e, h, h', ite_false]
    exact continuous_snd
  have hi : Injective e := by
    intro p q he
    exact Prod.ext (Prod.ext (by simpa [e] using congrFun he i)
      (by simpa [e, hij.symm] using congrFun he j))
      (by simpa [e, hik.symm, hjk.symm] using congrFun he k)
  exact ⟨e, (hc.isClosedEmbedding hi).isEmbedding⟩

theorem not_perfect (hx : ¬MetrizableSpace X) (h : Two I) :
    ¬PerfectlyNormalSpace (I → X) := by
  intro _
  obtain ⟨_, he⟩ := square (X := X) h
  exact compact_t2_not_metrizable_prod_not_perfectlyNormal hx he.isInducing.perfectlyNormalSpace

theorem not_complete (hx : ¬MetrizableSpace X) (h : Three I) :
    ¬CompletelyNormalSpace (I → X) := by
  intro _
  obtain ⟨_, he⟩ := cube (X := X) h
  have : CompletelyNormalSpace ((X × X) × X) := he.isInducing.completelyNormalSpace
  have hi : ¬Finite X := by
    intro _
    have : DiscreteTopology X := inferInstance
    exact hx inferInstance
  exact compact_t2_not_metrizable_prod_not_perfectlyNormal hx
    (product_completelyNormal_compact_t1_infinite_perfectlyNormal hi)

end TopologyByExample.SplitPower
