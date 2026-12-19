/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalGroupDimension
public import TopologyByExample.Theorems.LocalGroupQuotient
import TopologyByExample.Theorems.LightDimension

/-!
# Finite-dimensional neighbourhoods in locally compact groups

When the Hilbert cube does not embed, pass to an open subgroup with a compact
totally disconnected normal subgroup and quotient without small subgroups.
On compact subsets the quotient map is light, so finite dimensionality of the
image bounds the dimension of the domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.LocalGroup

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [LocallyCompactSpace G] [T2Space G]

/-- Compact subsets of the open normalizer have finite covering dimension when
the compact kernel is totally disconnected and the quotient has no small subgroups. -/
public theorem finiteDimensional_of_quotient (N : Subgroup G) (hc : IsCompact (N : Set G))
    (hd : TotallyDisconnectedSpace N) (ho : IsOpen (Subgroup.normalizer (N : Set G) : Set G))
    (hn : NoSmallPowers (Subgroup.normalizer (N : Set G) ⧸
      N.subgroupOf (Subgroup.normalizer (N : Set G))))
    {X : Set G} (hX : IsCompact X) (hx : X ⊆ Subgroup.normalizer (N : Set G)) :
    FiniteDimensionalSpace X := by
  let A := Subgroup.normalizer (N : Set G)
  let M := N.subgroupOf A
  have : LocallyCompactSpace A := ho.locallyCompactSpace
  have : IsClosed (M : Set A) := hc.isClosed.preimage continuous_subtypeVal
  have : CompactSpace X := isCompact_iff_compactSpace.mp hX
  let i : X → A := fun x ↦ ⟨x.val, hx x.property⟩
  let p : X → A ⧸ M := fun x ↦ QuotientGroup.mk (i x)
  have hp : Continuous p := QuotientGroup.continuous_mk.comp
    (continuous_subtypeVal.subtype_mk fun x ↦ hx x.property)
  let f : C(X, range p) := ⟨Set.rangeFactorization p, hp.rangeFactorization⟩
  obtain ⟨d, hdim⟩ := (hn.finiteDimensional (isCompact_range hp)).out
  refine ⟨d, MonotoneLight.coveringDimLe_of_light f ?_ hdim⟩
  intro b S hs hconn x hx y hy
  let g (z : X) := x.val⁻¹ * z.val
  have hg : Continuous g := continuous_const.mul continuous_subtypeVal
  have hsub : g '' S ⊆ (N : Set G) := by
    rintro _ ⟨z, hz, rfl⟩
    have he : p x = p z :=
      congrArg Subtype.val ((show f x = b from hs hx).trans (show f z = b from hs hz).symm)
    exact (QuotientGroup.eq.mp he : (i x)⁻¹ * i z ∈ M)
  have he := totallyDisconnectedSpace_subtype_iff.mp hd _ hsub (hconn.image g hg.continuousOn)
  exact Subtype.ext (mul_left_cancel (he (mem_image_of_mem g hx) (mem_image_of_mem g hy)))

/-- In the absence of a closed Hilbert cube, the identity admits a compact
finite-dimensional neighbourhood. -/
public theorem exists_finiteDimensional_neighbourhood [FirstCountableTopology G]
    (hno : ¬∃ f : C(ℕ → unitInterval, G), IsClosedEmbedding f) :
    ∃ X : Set G, IsCompact X ∧ X ∈ 𝓝 (1 : G) ∧ FiniteDimensionalSpace X := by
  obtain ⟨N, hc, hd, ho, hn⟩ := exists_open_normalizer hno
  obtain ⟨X, hX, hx, hsub⟩ := exists_compact_subset ho
    (Subgroup.normalizer (N : Set G)).one_mem
  exact ⟨X, hX, mem_interior_iff_mem_nhds.mp hx,
    finiteDimensional_of_quotient N hc hd ho hn hX hsub⟩

end TopologyByExample.LocalGroup
