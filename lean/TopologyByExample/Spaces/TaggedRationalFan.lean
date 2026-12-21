/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidenceTags
public import TopologyByExample.Theorems.AlphaProperties
import Mathlib.Topology.Baire.Lemmas

/-!
# A rigid tagged sum of the rationals and the sequential fan

The tags record a well-order and leave the original summands open.
The rationals obstruct the Baire property and the fan obstructs α₄.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRationalFan

/-- The disjoint sum of the rational line and the sequential fan. -/
abbrev Base := ℚ ⊕ SequentialFan

/-- A well-order of the least possible order type on the sum. -/
abbrev order : LinearOrder Base := (exists_ord_eq_type_lt Base).choose

attribute [local instance] order

/-- The sum with two tags per point and a comparison point for each pair `x ≤ y`. -/
abbrev Space := IncidenceTags.Point Base order

instance : Nonempty Space := ⟨IncidenceTags.Point.old (.inl 0)⟩

open IncidenceTags in
/-- There are only countably many tags and comparisons. -/
theorem countable : Countable Space := by
  let f : Base ⊕ (Base ⊕ Base) ⊕ Edge Base → Space :=
    Sum.elim Point.old (Sum.elim Point.tag Point.tip)
  have hf : Function.Surjective f := by
    rintro (x | x | x)
    · exact ⟨.inl x, rfl⟩
    · exact ⟨.inr (.inl x), rfl⟩
    · exact ⟨.inr (.inr x), rfl⟩
  exact hf.countable

/-- The Hausdorff sum is Kolmogorov, and the tags preserve this. -/
theorem t0 : T0Space Space := IncidenceTags.t0

/-- The recorded well-order fixes the two tag families pointwise. -/
theorem rigid : RigidSpace Space :=
  @IncidenceTags.rigid Base order _ (exists_ord_eq_type_lt Base).choose_spec.choose _

/-- The original summands are Hausdorff, so compact intersections are compact. -/
theorem coherent : CoherentSpace Space :=
  IncidenceTags.coherent ⟨fun _ _ h _ k _ ↦ h.inter_right k.isClosed⟩

/-- Generic points in the sum suffice after adding the tags. -/
theorem quasiSober : QuasiSober Space := IncidenceTags.sober inferInstance

/-- Both summands are sequential, hence their sum is pseudoradial. -/
theorem pseudo : RadialMore.Pseudo Space := IncidenceTags.pseudo RadialMore.pseudo_seq

/-- The sequential sum is compactly generated. -/
theorem generated : CompactlyGeneratedSpace Space := IncidenceTags.generated inferInstance

/-- The fan subspace witnesses the failure of α₄. -/
theorem not_alphaFour : ¬Alpha.Space .four Space := by
  intro h
  have he : IsOpenEmbedding (IncidenceTags.Point.old (o := order) : Base → Space) :=
    IncidenceTags.oldEmbedding
  exact Alpha.sequentialFan (Alpha.of_embedding (he.comp IsOpenEmbedding.inr).isEmbedding)

/-- The open rational summand is countable without isolated points. -/
theorem not_baire : ¬BaireSpace Space := by
  intro h
  have he : IsOpenEmbedding (IncidenceTags.Point.old (o := order) : Base → Space) :=
    IncidenceTags.oldEmbedding
  have : BaireSpace ℚ := (he.comp IsOpenEmbedding.inl).baireSpace
  obtain ⟨q, hq⟩ := (dense_iInter_of_isOpen (f := fun x : ℚ ↦ {x}ᶜ)
    (fun _ ↦ isOpen_compl_singleton) (fun x ↦ dense_compl_singleton x)).nonempty
  exact mem_iInter.mp hq q rfl

end TopologyByExample.TaggedRationalFan
