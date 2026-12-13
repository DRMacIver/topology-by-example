/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.Theorems.ClopenTransversalSeedPorts
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Nonhomogeneity of the compact-transversal Cantor strip

The vertical fibres are intrinsic: clopen sets separate different Cantor coordinates, and
every continuous binary function is constant on each fibre. A boundary port is isolated in
its fibre, while above a generic Cantor coordinate the surviving heights are dense in an
open ray. These two kinds of points therefore belong to different homeomorphism orbits.

This file was written by Codex (OpenAI's AI model) under the direction of Evgenii Pavlov.
-/

open Set Topology
namespace TopologyByExample.OpenProblems.Solutions
namespace CantorStripOrbits

open ClopenTransversalSeed Conj5ThinSeed Conj5CantorCenters

/-- Self-homeomorphisms of the strip send each horizontal-projection fibre into a fibre. -/
public theorem preserves_fibres (e : Space ≃ₜ Space) {x y : Space}
    (h : projection x = projection y) : projection (e x) = projection (e y) := by
  apply cantorSetHomeomorphNatToBool.injective
  funext n
  let f := fun z : Space ↦ cantorSetHomeomorphNatToBool (projection (e z)) n
  have hf : Continuous f := (continuous_apply n).comp
    (cantorSetHomeomorphNatToBool.continuous.comp (continuous_projection.comp e.continuous))
  exact (binary_factor f hf x).trans ((congrArg (f ∘ sectionMap) h).trans
    (binary_factor f hf y).symm)

/-- A point isolated in its own horizontal-projection fibre. -/
public def IsolatedInFibre (p : Space) : Prop :=
  ∃ U : Set Space, IsOpen U ∧ p ∈ U ∧ ∀ z ∈ U, projection z = projection p → z = p

/-- Being isolated in one's own fibre is a topological invariant. -/
public theorem IsolatedInFibre.map {p : Space} (hp : IsolatedInFibre p) (e : Space ≃ₜ Space) :
    IsolatedInFibre (e p) := by
  obtain ⟨U, hU, hpU, hi⟩ := hp
  refine ⟨e '' U, e.isOpenMap _ hU, mem_image_of_mem _ hpU, ?_⟩
  rintro _ ⟨z, hz, rfl⟩ he
  apply congrArg e
  exact hi z hz (by simpa using preserves_fibres e.symm he)

/-- The gap between a boundary port and the upper ray isolates the port in its own fibre. -/
public theorem childPort_isolated (k : ℕ) : IsolatedInFibre (childPort k) := by
  let c := data.coordinate (0, k)
  refine ⟨{z | z.val.2 < data.upper 0 c},
    isOpen_lt (continuous_snd.comp continuous_subtypeVal) continuous_const,
    data.midpoint_lt_upper (0, k), ?_⟩
  intro z hz hc
  change z.val.2 < data.upper 0 c at hz
  change z.val.1 = c at hc
  rcases z.property with ⟨j, hj⟩ | hu
  · have he : (0, j) = (0, k) := data.coordinate_injective
      ((congrArg Prod.fst hj).trans hc)
    have hjk : j = k := congrArg Prod.snd he
    exact Subtype.ext (hjk ▸ hj.symm)
  · have ht : data.upper 0 z.val.1 < z.val.2 := hu.2
    rw [hc] at ht
    exact (lt_asymm hz ht).elim

/-- The section above a generic Cantor coordinate is a limit of other points in its fibre. -/
public theorem section_not_isolated {c : Horizontal} (hc : c ∈ data.genericCoordinates ∅) :
    ¬IsolatedInFibre (sectionMap c) := by
  rintro ⟨U, hU, hqU, hi⟩
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.mp hU
  let V : Set ℝ := (fun t : ℝ ↦ (c, t)) ⁻¹' O ∩ Ioi (data.upper 0 c)
  have hV : IsOpen V := (hO.preimage (continuous_const.prodMk continuous_id)).inter isOpen_Ioi
  have hqV : sectionHeight c ∈ V := ⟨hqU, (section_mem_upper c).2⟩
  obtain ⟨a, b, hab, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hV.mem_nhds hqV)
  obtain ⟨s, hs, hsid⟩ := (data.dense_generic_fiber hc).exists_mem_open isOpen_Ioo
    (nonempty_Ioo.mpr hab.2)
  have hsV := hsub (show s ∈ Ioo a b from ⟨hab.1.trans hsid.1, hsid.2⟩)
  let z : Space := ⟨(c, s), Or.inr ⟨hs, hsV.2⟩⟩
  have he := hi z hsV.1 rfl
  exact hsid.1.ne (congrArg (fun p : Space ↦ p.val.2) he).symm

/-- Every compact subset of the strip has empty interior. Over a generic coordinate,
each open vertical interval meets both the surviving heights and the missing row heights. -/
public theorem nowhere_locally_compact : NowhereLocallyCompactSpace Space := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hne
  obtain ⟨p, hp, hpK⟩ := dense_generic.exists_mem_open isOpen_interior
    (ne_empty_iff_nonempty.mp hne)
  obtain ⟨O, hO, he⟩ := isOpen_induced_iff.mp (isOpen_interior (s := K))
  let c := projection p
  let V : Set ℝ := (fun t : ℝ ↦ (c, t)) ⁻¹' O ∩ Ioi (data.upper 0 c)
  have hV : IsOpen V := (hO.preimage (continuous_const.prodMk continuous_id)).inter isOpen_Ioi
  have hpO : p ∈ Subtype.val ⁻¹' O := he.symm ▸ hpK
  have hpV : p.val.2 ∈ V := ⟨hpO, hp.2.1⟩
  obtain ⟨a, b, hab, hIV⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hV.mem_nhds hpV)
  obtain ⟨n, t, htI, htrow⟩ := data.vertical_dense c a b (hab.1.trans hab.2)
  let C : Set ℝ := (fun s : ℝ ↦ (c, s)) ⁻¹' (Subtype.val '' K)
  have hC : IsClosed C := ((hK.image continuous_subtypeVal).isClosed).preimage
    (continuous_const.prodMk continuous_id)
  have htC : t ∈ C := by
    by_contra hn
    obtain ⟨s, hs, hsV, hsC⟩ := (data.dense_generic_fiber hp.2.2).exists_mem_open
      (hV.inter hC.isOpen_compl) ⟨t, hIV htI, hn⟩
    let z : Space := ⟨(c, s), Or.inr ⟨hs, hsV.2⟩⟩
    have hzO : z ∈ Subtype.val ⁻¹' O := hsV.1
    have hz : z ∈ interior K := he ▸ hzO
    exact hsC ⟨z, interior_subset hz, rfl⟩
  obtain ⟨z, _, hz⟩ := htC
  have hstrip := hz ▸ carrier_subset_strip z.property
  obtain ⟨k, hk⟩ := data.mem_ports_of_mem_strip_row hstrip htrow
  exact hp.2.2 (Or.inl ⟨(n, k), congrArg Prod.fst hk⟩)

end CantorStripOrbits

open ClopenTransversalSeed CantorStripOrbits FrontierMined

/-- A boundary port and a point on a generic section fibre have different orbits. -/
public theorem TbeOp5564.disproved :
    ¬FrontierMined.PartialMatchCompactClopenTransversalHasHomogeneous := by
  intro h
  obtain ⟨c, hc⟩ := (data.dense_genericCoordinates (F := ∅) countable_empty).nonempty
  obtain ⟨e, he⟩ := h.out (childPort 0) (sectionMap c)
  exact section_not_isolated hc (he ▸ (childPort_isolated 0).map e)

/-- Consequently the strip is not bihomogeneous. -/
public theorem TbeOp5563.disproved :
    ¬FrontierMined.PartialMatchCompactClopenTransversalHasBihomogeneous := by
  intro h
  let : BihomogeneousSpace Space := h
  exact TbeOp5564.disproved PolishSpaces.bihomogeneous_homogeneous

/-- The Cantor strip is totally disconnected without being totally separated or homogeneous. -/
public theorem TbeOp5430.proved :
    PolishSpacesRowMUA3x078TotallyDisconnectedAndNotTotallySeparatedAndNotHomHE4BAD9 :=
  ⟨Space, inferInstance, inferInstance, TbeOp5564.disproved, inferInstance, inferInstance,
    not_totallySeparatedSpace⟩

/-- The same strip realizes the corresponding failure of bihomogeneity. -/
public theorem TbeOp5440.proved :
    PolishSpacesRowMUA3x088TotallyDisconnectedAndNotTotallySeparatedAndNotBihH2AB7AF :=
  ⟨Space, inferInstance, TbeOp5563.disproved, inferInstance, inferInstance, inferInstance,
    not_totallySeparatedSpace⟩

/-- The strip is a nowhere locally compact, totally disconnected, nonhomogeneous Polish space. -/
public theorem TbeOp5487.proved :
    PolishSpacesRowMUA3x136TotallyDisconnectedAndNowhereLocallyCompactAndNotHH6D7F01 :=
  ⟨Space, inferInstance, inferInstance, TbeOp5564.disproved, nowhere_locally_compact, inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions
