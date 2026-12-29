/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenAlgebras
public import TopologyByExample.Operators.LocalCountabilityQuotients

/-!
# Clopen sets and σ-compact neighbourhoods under inducing surjections

Taking preimages along an inducing surjection gives a bijection on clopens.
The image of a neighbourhood is a neighbourhood, and the σ-compactness of a
set is equivalent to that of its image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- The two spaces have equally many clopen sets, via preimage. -/
theorem CountablyManyClopenSets.induced_iff (hf : IsInducing f) (hs : Surjective f) :
    CountablyManyClopenSets X ↔ CountablyManyClopenSets Y := by
  let pull (V : {V : Set Y | IsClopen V}) : {U : Set X | IsClopen U} :=
    ⟨f ⁻¹' V.val, V.property.preimage hf.continuous⟩
  have hi : Injective pull := by
    intro U V e
    have h : f ⁻¹' U.val = f ⁻¹' V.val := congrArg Subtype.val e
    exact Subtype.ext (by simpa only [hs.image_preimage] using congrArg (f '' ·) h)
  have ho := hf.isOpenMap (by rw [hs.range_eq]; exact isOpen_univ)
  have hc := hf.isClosedMap (by rw [hs.range_eq]; exact isClosed_univ)
  have hp : Surjective pull := by
    rintro ⟨U, hU⟩
    refine ⟨⟨f '' U, hc _ hU.isClosed, ho _ hU.isOpen⟩, Subtype.ext ?_⟩
    change f ⁻¹' (f '' U) = U
    obtain ⟨V, -, he⟩ := hf.isOpen_iff.mp hU.isOpen
    rw [← he, hs.image_preimage]
  exact ⟨fun _ ↦ hi.countable, fun _ ↦ hp.countable⟩

/-- Having σ-compact neighbourhoods is invariant under inducing surjections. -/
theorem LocallySigmaCompactSpace.induced_iff (hf : IsInducing f) (hs : Surjective f) :
    LocallySigmaCompactSpace X ↔ LocallySigmaCompactSpace Y := by
  refine HasNeighbourhoods.induced_iff hf hs fun S T g hg ht ↦ ?_
  rw [isSigmaCompact_iff_isSigmaCompact_univ, hg.isSigmaCompact_iff, image_univ,
    ht.range_eq, ← isSigmaCompact_iff_isSigmaCompact_univ]

/-- The two countability equivalences along an inducing surjection. -/
theorem clopens_sigmaCompact_agreement (hf : IsInducing f) (hs : Surjective f) :
    (CountablyManyClopenSets X ↔ CountablyManyClopenSets Y) ∧
    (LocallySigmaCompactSpace X ↔ LocallySigmaCompactSpace Y) :=
  ⟨CountablyManyClopenSets.induced_iff hf hs, LocallySigmaCompactSpace.induced_iff hf hs⟩

namespace KolmogorovQuotient

/-- Countability of the clopens passes both ways across a Kolmogorov quotient. -/
theorem countablyManyClopenSets_iff :
    CountablyManyClopenSets (SeparationQuotient X) ↔ CountablyManyClopenSets X :=
  (CountablyManyClopenSets.induced_iff SeparationQuotient.isInducing_mk
    SeparationQuotient.surjective_mk).symm

/-- Local σ-compactness passes both ways across a Kolmogorov quotient. -/
theorem locallySigmaCompactSpace_iff :
    LocallySigmaCompactSpace (SeparationQuotient X) ↔ LocallySigmaCompactSpace X :=
  (LocallySigmaCompactSpace.induced_iff SeparationQuotient.isInducing_mk
    SeparationQuotient.surjective_mk).symm

end KolmogorovQuotient

namespace SinglePointBlowUp

/-- A single-point blow-up preserves and reflects countability of the clopens. -/
theorem countablyManyClopenSets_iff :
    CountablyManyClopenSets (SinglePointBlowUp X) ↔ CountablyManyClopenSets X :=
  CountablyManyClopenSets.induced_iff isInducing_retract retract_surjective

/-- A single-point blow-up preserves and reflects local σ-compactness. -/
theorem locallySigmaCompactSpace_iff :
    LocallySigmaCompactSpace (SinglePointBlowUp X) ↔ LocallySigmaCompactSpace X :=
  LocallySigmaCompactSpace.induced_iff isInducing_retract retract_surjective

end SinglePointBlowUp

end TopologyByExample
