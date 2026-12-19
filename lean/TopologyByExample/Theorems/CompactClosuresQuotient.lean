/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallClassRetraction
import TopologyByExample.Theorems.DomainTheoryProperties
import all TopologyByExample.Theorems.NetworkMultiplicity

/-!
# Compact closures via the closed points of the Kolmogorov quotient

Under a continuous choice of closed specialisations into a Hausdorff
subspace, the closure of a compact set lies in the compact saturation of
its image. In a pseudonormal space with compact point closures and
countable indistinguishability classes we can apply this to the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology SeparationQuotient

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {K : Set X}

/-- The projection of a compact set to the closed points is closed in that subspace.
Its compact saturation thus contains the closure of the original set. -/
theorem ClosedPointRetraction.compactClosure (r : ClosedPointRetraction X)
    (hk : IsCompact K) : IsCompact (closure K) := by
  have := r.t2
  have hc := hk.image r.continuous
  have hsub : closure K ⊆ r.r ⁻¹' (r.r '' K) :=
    closure_minimal (subset_preimage_image _ _) (hc.isClosed.preimage r.continuous)
  have hs := IsCompact.saturation (hc.image continuous_subtypeVal)
  exact hs.of_isClosed_subset isClosed_closure fun x hx ↦
    mem_saturation_iff.mpr ⟨_, mem_image_of_mem _ (hsub hx), (r.specializes x).mem_closure⟩

namespace SmallClassRetraction

variable [PseudonormalSpace X]

/-- Countability of the indistinguishability classes provides a retraction on the
Kolmogorov quotient. Compactness of closures of compact sets passes back to X. -/
theorem compactClosure (hc : ∀ x : X, IsCompact (closure ({x} : Set X)))
    (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) (hk : IsCompact K) :
    IsCompact (closure K) := by
  obtain ⟨r⟩ := retraction hc hf
  rw [isInducing_mk.isCompact_iff, image_mk_closure]
  exact r.compactClosure (hk.image continuous_mk)

section Submeta

variable [SubmetacompactSpace X]

/-- A countable homeomorphism group gives countable classes. -/
theorem compactClosure_submeta_countable [CountableHomeomorphismGroup X] (hk : IsCompact K) :
    IsCompact (closure K) :=
  compactClosure isCompact_closure_singleton_of_submetacompact NetworkMultiplicity.countable hk

/-- An abelian homeomorphism group bounds each class by two. -/
theorem compactClosure_submeta_abelian [AbelianHomeomorphismGroup X] (hk : IsCompact K) :
    IsCompact (closure K) :=
  compactClosure isCompact_closure_singleton_of_submetacompact NetworkMultiplicity.abelian hk

/-- A torsion homeomorphism group gives finite classes. -/
theorem compactClosure_submeta_torsion [TorsionHomeomorphismGroup X] (hk : IsCompact K) :
    IsCompact (closure K) :=
  compactClosure isCompact_closure_singleton_of_submetacompact NetworkMultiplicity.torsion hk

end Submeta

section Meta

variable [MetaLindelofSpace X] [CountablyMetacompactSpace X]

/-- Countably many homeomorphisms suffice with compact point closures. -/
theorem compactClosure_meta_countable [CountableHomeomorphismGroup X] (hk : IsCompact K) :
    IsCompact (closure K) :=
  compactClosure isCompact_closure_singleton_of_meta_countablyMetacompact
    NetworkMultiplicity.countable hk

/-- Commutativity suffices with compact point closures. -/
theorem compactClosure_meta_abelian [AbelianHomeomorphismGroup X] (hk : IsCompact K) :
    IsCompact (closure K) :=
  compactClosure isCompact_closure_singleton_of_meta_countablyMetacompact
    NetworkMultiplicity.abelian hk

/-- Periodicity suffices with compact point closures. -/
theorem compactClosure_meta_torsion [TorsionHomeomorphismGroup X] (hk : IsCompact K) :
    IsCompact (closure K) :=
  compactClosure isCompact_closure_singleton_of_meta_countablyMetacompact
    NetworkMultiplicity.torsion hk

end Meta

end SmallClassRetraction

end TopologyByExample
