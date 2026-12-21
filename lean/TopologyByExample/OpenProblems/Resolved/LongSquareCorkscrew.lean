/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.ConnectedLongPlankCorkscrew
import TopologyByExample.Spaces.SeqCompactTychonoffCorkscrew
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.Separation

/-!
# A sequentially compact locally connected corkscrew

Use the deleted square of the closed long ray as the level of a double Jones space.
The two edges and the open square are all sequentially compact. A continuous map
from the ordinal-square corkscrew preserves both ideal ends, so the two ends have
equal values under every continuous real function.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace OnePoint

namespace TopologyByExample.OpenProblems.Resolved.LongSquareCorkscrew

open FrontierMined Solutions.RegularNotCompletelyRegular
open ConnectedLongPlankCorkscrew (ordinalLongitude ordinalLongitude_eq_infty_iff
  continuous_ordinalLongitude locallyConnectedSpace_closedLongRay)

private abbrev Level := ↥({(∞, ∞)}ᶜ : Set (OnePoint LongRay × OnePoint LongRay))

private def square (p : LongRay × LongRay) : Level := ⟨(p.1, p.2), by simp⟩
private def upper (x : LongRay) : Level := ⟨(x, ∞), by simp⟩
private def right (x : LongRay) : Level := ⟨(∞, x), by simp⟩

private theorem square_cont : Continuous square :=
  ((continuous_coe.comp continuous_fst).prodMk
    (continuous_coe.comp continuous_snd)).subtype_mk _

private theorem three_parts : univ = range square ∪ range upper ∪ range right := by
  symm
  apply eq_univ_of_forall
  rintro ⟨⟨x, y⟩, h⟩
  cases x using OnePoint.rec <;> cases y using OnePoint.rec
  · exact (h rfl).elim
  · exact Or.inr ⟨_, rfl⟩
  · exact Or.inl (Or.inr ⟨_, rfl⟩)
  · exact Or.inl (Or.inl ⟨(_, _), rfl⟩)

private theorem seq_range {X : Type} [TopologicalSpace X] [SeqCompactSpace X]
    {f : X → Level} (hf : Continuous f) : IsSeqCompact (range f) := by
  rw [← image_univ]
  exact isSeqCompact_univ.image hf.seqContinuous

local instance : SeqCompactSpace Level := by
  have hu : Continuous upper := (continuous_coe.prodMk continuous_const).subtype_mk _
  have hr : Continuous right := (continuous_const.prodMk continuous_coe).subtype_mk _
  exact ⟨three_parts.symm ▸ ((seq_range square_cont).union (seq_range hu)).union (seq_range hr)⟩

local instance : ConnectedSpace Level := by
  have hd : DenseRange square := by
    rw [DenseRange, Subtype.dense_iff, ← range_comp]
    have h := OnePoint.denseRange_coe (X := LongRay)
    exact fun p _ ↦ (h.prodMap h) p
  have := hd.preconnectedSpace square_cont
  exact { toNonempty := ⟨square (⊥, ⊥)⟩ }

local instance : LocallyConnectedSpace Level := by
  have := locallyConnectedSpace_closedLongRay
  exact isClosed_singleton.isOpen_compl.locallyConnectedSpace

private def seams : DoubleJones.Data Level where
  H := {p | p.val.2 = ∞}
  K := {p | p.val.1 = ∞}
  closedH := isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)
  closedK := isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)
  disjoint := disjoint_left.mpr fun p h k ↦ p.property (Prod.ext k h)

private abbrev Screw := DoubleJones.Space seams

local instance : LocallyConnectedSpace Screw :=
  seams.locallyConnectedSpace ⟨upper ⊥, rfl⟩ ⟨right ⊥, rfl⟩

private noncomputable def embedLevel (p : SquareCorkscrew.Plank) : Level :=
  ⟨(ordinalLongitude p.val.1, ordinalLongitude p.val.2), fun h ↦
    p.property (Prod.ext ((ordinalLongitude_eq_infty_iff _).mp (congrArg Prod.fst h))
      ((ordinalLongitude_eq_infty_iff _).mp (congrArg Prod.snd h)))⟩

private theorem ends {f : Screw → ℝ} (hf : Continuous f) : f .neg = f .pos := by
  have he : Continuous embedLevel :=
    ((continuous_ordinalLongitude.comp (continuous_fst.comp continuous_subtypeVal)).prodMk
      (continuous_ordinalLongitude.comp (continuous_snd.comp continuous_subtypeVal))).subtype_mk _
  have hc := SquareCorkscrew.gluing.continuous_map seams he
    (Set.ext fun p ↦ ordinalLongitude_eq_infty_iff p.val.2)
    (Set.ext fun p ↦ ordinalLongitude_eq_infty_iff p.val.1)
  exact SquareCorkscrew.ideal_values_eq (hf.comp hc)

private theorem failure : ¬ CompletelyRegularSpace Screw := by
  intro h
  obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp
    (inferInstance : FunctionallyHausdorffSpace Screw) .neg .pos (by simp)
  exact hf (ends f.continuous)

/-- TBE-OP-11713. The deleted long square supplies locally connected levels. -/
public theorem op11713 : GeneralObstructionRowMUA11713 :=
  ⟨Screw, inferInstance, inferInstance, failure, inferInstance, inferInstance⟩

/-- TBE-OP-11699. Regularity and the Hausdorff property give Urysohn separation. -/
public theorem op11699 : GeneralObstructionRowMUA11699 :=
  ⟨Screw, inferInstance, t25Space_of_t0Space_of_regularSpace, failure, inferInstance,
    inferInstance⟩

/-- TBE-OP-11667. An extra long ray forces nonseparability. -/
public theorem op11667 : GeneralObstructionRowMUA11667 := by
  have : LocallyConnectedSpace LongRay := locallyConnectedSpace_of_orderTopology
  have : SeqCompactSpace (Screw ⊕ LongRay) := seqCompactSpace_sum_iff.mpr
    ⟨inferInstance, inferInstance⟩
  refine ⟨Screw ⊕ LongRay, inferInstance, inferInstance, fun h ↦
    failure (completelyRegularSpace_sum_iff.mp h).1, locallyConnectedSpace_sum_iff.mpr
      ⟨inferInstance, inferInstance⟩, fun h ↦ ?_, inferInstance⟩
  have := (separableSpace_sum_iff.mp h).2
  exact LongRay.not_countableChainCondition countableChainCondition_of_separableSpace

end TopologyByExample.OpenProblems.Resolved.LongSquareCorkscrew
