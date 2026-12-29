/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.CountableChainCondition

/-!
# Local countability properties under inducing surjections

The restriction of an inducing surjection to a neighbourhood still induces its topology
from the image neighbourhood. This reduces the local equivalences to properties of the
neighbourhood subspaces. For the two kinds of networks we pull back along a section in
one direction, and for separability and the countable chain condition we use its dense
range.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- A neighbourhood property invariant under inducing surjections gives a local
property invariant under inducing surjections. -/
theorem HasNeighbourhoods.induced_iff {P : Set X → Prop} {Q : Set Y → Prop}
    (hf : IsInducing f) (hs : Surjective f)
    (h : ∀ (S : Set X) (T : Set Y) (g : S → T), IsInducing g → Surjective g → (P S ↔ Q T)) :
    HasNeighbourhoods P ↔ HasNeighbourhoods Q := by
  have hi (S : Set X) : P S ↔ Q (f '' S) :=
    h S _ _ (hf.restrict (mapsTo_image f S))
      ((mapsTo_image f S).restrict_surjective_iff.mpr (surjOn_image f S))
  have ho := hf.isOpenMap (by rw [hs.range_eq]; exact isOpen_univ)
  refine ⟨fun hp ↦ hp.image ho hs fun S ↦ (hi S).mp,
    fun hq ↦ hq.preimage hf.continuous fun T ht ↦ (hi _).mpr ?_⟩
  rwa [hs.image_preimage]

private theorem exists_dense_inducing_section (hf : IsInducing f) (hs : Surjective f) :
    ∃ g : Y → X, IsInducing g ∧ DenseRange g := by
  obtain ⟨g, hg⟩ := hs.hasRightInverse
  refine ⟨g, hf.of_comp_iff.mp ?_, fun x ↦ ?_⟩
  · rw [show f ∘ g = id from funext hg]
    exact IsInducing.id
  rw [hf.closure_eq_preimage_closure_image]
  exact subset_closure (show f x ∈ f '' range g from ⟨g (f x), mem_range_self _, hg _⟩)

/-- Local ccc is invariant under inducing surjections. -/
theorem LocallyCCCSpace.induced_iff (hf : IsInducing f) (hs : Surjective f) :
    LocallyCCCSpace X ↔ LocallyCCCSpace Y := by
  refine HasNeighbourhoods.induced_iff hf hs fun _ _ g hg ht ↦
    ⟨ccc_of_continuous_surjective hg.continuous ht, ?_⟩
  obtain ⟨s, hi, hd⟩ := exists_dense_inducing_section hg ht
  intro hy U ho hp
  refine (countable_setOf_preimage_nonempty_of_ccc hi.continuous hy
    (fun u hu ↦ (ho u hu).1) hp).mono ?_
  intro u hu
  exact ⟨hu, hd.exists_mem_open (ho u hu).1 (ho u hu).2⟩

/-- Local Lindelöfness is invariant under inducing surjections. -/
theorem LocallyLindelofSpace.induced_iff (hf : IsInducing f) (hs : Surjective f) :
    LocallyLindelofSpace X ↔ LocallyLindelofSpace Y := by
  refine HasNeighbourhoods.induced_iff hf hs fun S T g hg ht ↦ ?_
  rw [isLindelof_iff_isLindelof_univ, hg.isLindelof_iff, image_univ, ht.range_eq,
    ← isLindelof_iff_isLindelof_univ]

/-- Local separability is invariant under inducing surjections. -/
theorem LocallySeparableSpace.induced_iff (hf : IsInducing f) (hs : Surjective f) :
    LocallySeparableSpace X ↔ LocallySeparableSpace Y := by
  refine HasNeighbourhoods.induced_iff hf hs fun _ _ g hg ht ↦ ?_
  obtain ⟨s, hi, hd⟩ := exists_dense_inducing_section hg ht
  exact ⟨fun _ ↦ ht.denseRange.separableSpace hg.continuous,
    fun _ ↦ hd.separableSpace hi.continuous⟩

/-- Having a neighbourhood with a countable network at each point is invariant
under inducing surjections. -/
theorem LocallyCountableNetwork.induced_iff (hf : IsInducing f) (hs : Surjective f) :
    LocallyCountableNetwork X ↔ LocallyCountableNetwork Y := by
  refine HasNeighbourhoods.induced_iff hf hs fun _ _ g hg ht ↦ ?_
  obtain ⟨s, hi, -⟩ := exists_dense_inducing_section hg ht
  exact ⟨fun _ ↦ CountableNetwork.of_isInducing hi, fun _ ↦ CountableNetwork.of_isInducing hg⟩

/-- Having a neighbourhood with a countable k-network at each point is invariant
under inducing surjections. -/
theorem LocallyCountableKNetwork.induced_iff (hf : IsInducing f) (hs : Surjective f) :
    LocallyCountableKNetwork X ↔ LocallyCountableKNetwork Y := by
  refine HasNeighbourhoods.induced_iff hf hs fun _ _ g hg ht ↦ ?_
  obtain ⟨s, hi, -⟩ := exists_dense_inducing_section hg ht
  exact ⟨fun _ ↦ CountableKNetwork.of_isInducing hi, fun _ ↦ CountableKNetwork.of_isInducing hg⟩

/-- The source and target of an inducing surjection agree on five local
countability properties. -/
theorem HasNeighbourhoods.countability_agreement (hf : IsInducing f) (hs : Surjective f) :
    (LocallyCCCSpace X ↔ LocallyCCCSpace Y) ∧
    (LocallyLindelofSpace X ↔ LocallyLindelofSpace Y) ∧
    (LocallySeparableSpace X ↔ LocallySeparableSpace Y) ∧
    (LocallyCountableNetwork X ↔ LocallyCountableNetwork Y) ∧
    (LocallyCountableKNetwork X ↔ LocallyCountableKNetwork Y) :=
  ⟨LocallyCCCSpace.induced_iff hf hs, LocallyLindelofSpace.induced_iff hf hs,
    LocallySeparableSpace.induced_iff hf hs, LocallyCountableNetwork.induced_iff hf hs,
    LocallyCountableKNetwork.induced_iff hf hs⟩

namespace KolmogorovQuotient

/-- The Kolmogorov quotient preserves and reflects local ccc. -/
theorem locallyCCCSpace_iff : LocallyCCCSpace (SeparationQuotient X) ↔ LocallyCCCSpace X :=
  (LocallyCCCSpace.induced_iff SeparationQuotient.isInducing_mk
    SeparationQuotient.surjective_mk).symm

/-- The Kolmogorov quotient preserves and reflects local Lindelöfness. -/
theorem locallyLindelofSpace_iff :
    LocallyLindelofSpace (SeparationQuotient X) ↔ LocallyLindelofSpace X :=
  (LocallyLindelofSpace.induced_iff SeparationQuotient.isInducing_mk
    SeparationQuotient.surjective_mk).symm

/-- The Kolmogorov quotient preserves and reflects local separability. -/
theorem locallySeparableSpace_iff :
    LocallySeparableSpace (SeparationQuotient X) ↔ LocallySeparableSpace X :=
  (LocallySeparableSpace.induced_iff SeparationQuotient.isInducing_mk
    SeparationQuotient.surjective_mk).symm

/-- The Kolmogorov quotient preserves and reflects the existence of neighbourhoods
with countable networks. -/
theorem locallyCountableNetwork_iff :
    LocallyCountableNetwork (SeparationQuotient X) ↔ LocallyCountableNetwork X :=
  (LocallyCountableNetwork.induced_iff SeparationQuotient.isInducing_mk
    SeparationQuotient.surjective_mk).symm

/-- The Kolmogorov quotient preserves and reflects the existence of neighbourhoods
with countable k-networks. -/
theorem locallyCountableKNetwork_iff :
    LocallyCountableKNetwork (SeparationQuotient X) ↔ LocallyCountableKNetwork X :=
  (LocallyCountableKNetwork.induced_iff SeparationQuotient.isInducing_mk
    SeparationQuotient.surjective_mk).symm

end KolmogorovQuotient

namespace SinglePointBlowUp

/-- The single-point blow-up preserves and reflects local ccc. -/
theorem locallyCCCSpace_iff : LocallyCCCSpace (SinglePointBlowUp X) ↔ LocallyCCCSpace X :=
  LocallyCCCSpace.induced_iff isInducing_retract retract_surjective

/-- The single-point blow-up preserves and reflects local Lindelöfness. -/
theorem locallyLindelofSpace_iff :
    LocallyLindelofSpace (SinglePointBlowUp X) ↔ LocallyLindelofSpace X :=
  LocallyLindelofSpace.induced_iff isInducing_retract retract_surjective

/-- The single-point blow-up preserves and reflects local separability. -/
theorem locallySeparableSpace_iff :
    LocallySeparableSpace (SinglePointBlowUp X) ↔ LocallySeparableSpace X :=
  LocallySeparableSpace.induced_iff isInducing_retract retract_surjective

/-- The single-point blow-up preserves and reflects the existence of neighbourhoods
with countable networks. -/
theorem locallyCountableNetwork_iff :
    LocallyCountableNetwork (SinglePointBlowUp X) ↔ LocallyCountableNetwork X :=
  LocallyCountableNetwork.induced_iff isInducing_retract retract_surjective

/-- The single-point blow-up preserves and reflects the existence of neighbourhoods
with countable k-networks. -/
theorem locallyCountableKNetwork_iff :
    LocallyCountableKNetwork (SinglePointBlowUp X) ↔ LocallyCountableKNetwork X :=
  LocallyCountableKNetwork.induced_iff isInducing_retract retract_surjective

end SinglePointBlowUp

end TopologyByExample
