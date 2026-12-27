/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.SequenceCode

/-!
# The small-space discrete-subspace principle in the ambient universe

Every type admits a code by a set. Reciprocally every set has a small
presentation, so the basis tests let us apply the external theorem to
the generated topology on the corresponding type.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SmallCompact


open Set Topology TopologicalSpace Cardinal StationaryIdeal TightReflection Cardinals

private theorem code_exists (X : Type) : ∃ K : ZFSet.{0}, Nonempty (UniverseCode X K) := by
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (mk_ord_toType #X).symm.le
  let f (x : X) := (toZFSetOrderIso (#X).ord (e x)).val
  exact ⟨ZFSet.range f, ⟨⟨f, fun _ _ h ↦ e.injective (toZFSetOrderIso_injective h),
    fun _ ↦ ZFSet.mem_range⟩⟩⟩

private def presentation (K : ZFSet.{0}) : UniverseCode (Shrink.{0} K) K where
  enc x := ((equivShrink K).symm x).val
  inj := Subtype.val_injective.comp (equivShrink K).symm.injective
  mem_iff z :=
    ⟨fun hz ↦ ⟨equivShrink K ⟨z, hz⟩, by simp⟩,
      fun ⟨x, h⟩ ↦ h ▸ ((equivShrink K).symm x).property⟩

/-- In the universe the coded principle gives compactness for every
sequentially compact regular Hausdorff space of small weight and countable spread. -/
theorem to_external (h : InModel U) : SmallPPI := by
  intro X _ _ _ _ _ hw
  obtain ⟨K, ⟨c⟩⟩ := code_exists X
  obtain ⟨B, hb, hB⟩ := exists_basis_mk_le_weight X
  have ht := basic hb
  exact (subcover_iff hb).mp ((compact_code c).mp
    (h K (mem_univ _) _ (mem_univ _) (c.pow.small_iff.mpr (hB.trans hw))
      ⟨(base_code c).mpr ht, (separated_code c).mpr ((separates_iff hb).mpr inferInstance),
        (regular_code c).mpr ((shrinks_iff hb).mpr inferInstance)⟩
      ((sequential_code c).mpr ((subsequence_iff hb).mpr inferInstance))
      ((thin_code c).mpr ((thin_iff hb).mpr inferInstance))))

/-- Apply the small-space principle to an arbitrary coded basis. -/
theorem to_internal (h : SmallPPI) : InModel U := by
  intro K _ B _ hw ht hseq hthin
  let c := presentation K
  have hsub : B ⊆ TransitiveModel.powersetIn U K :=
    fun A ha ↦ (TransitiveModel.mem_powersetIn (mem_univ _)).mpr
      ⟨mem_univ _, ht.1.1 A ha⟩
  obtain ⟨b, rfl⟩ := decode c.pow hsub
  obtain ⟨hc, hr⟩ := (base_code c).mp ht.1
  let : TopologicalSpace (Shrink.{0} K) := generateFrom b
  have hb : IsTopologicalBasis b := generated hc hr
  have : T2Space (Shrink.{0} K) := (separates_iff hb).mp ((separated_code c).mp ht.2.1)
  have : RegularSpace (Shrink.{0} K) := (shrinks_iff hb).mp ((regular_code c).mp ht.2.2)
  have : SeqCompactSpace (Shrink.{0} K) := (subsequence_iff hb).mp ((sequential_code c).mp hseq)
  have : CountableSpread (Shrink.{0} K) := (thin_iff hb).mp ((thin_code c).mp hthin)
  have hle := (weight_le_of_isTopologicalBasis hb).trans
    (max_le aleph0_lt_aleph_one.le (c.pow.small_iff.mp hw))
  exact (compact_code c).mpr ((subcover_iff hb).mpr (h _ hle))

/-- Ambient equivalence of the internal and external statements. -/
theorem univ_iff : InModel U ↔ SmallPPI := ⟨to_external, to_internal⟩

/-- Faithfulness of the closed sentence for the small-space principle. -/
theorem faithful : Satisfies U sentence_exists.choose ↔ SmallPPI :=
  (sentence_exists.choose_spec.2 _).trans univ_iff

end TopologyByExample.Forcing.SmallCompact
