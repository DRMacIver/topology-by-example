/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Arm
import all TopologyByExample.Slices.Dispersion.TailCover
import all TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.TinyBundle007

/-!
# The square prism with the optional non-Baire attachment

Glue the finite-support space times the interval along the vertex times
the interval. The resulting space is equally a product with an interval
and an attachment over a closed side of the square. The two descriptions
give the arc and fixed-point properties respectively.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology Set TopologicalSpace Function Cardinal
open scoped unitInterval

namespace TopologyByExample.Pilot

open PilotBridge PilotTail PilotTail.Space WedgeAt CWComplexes
open LocalHomotopy Refinements PolishSpaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An embedded path in one coordinate makes the product path an embedding. -/
theorem arcs_prod (hx : ArcConnectedSpace X) (hy : ArcConnectedSpace Y) :
    ArcConnectedSpace (X × Y) := by
  refine ⟨?_⟩
  rintro ⟨x, y⟩ ⟨u, v⟩ hn
  by_cases h : x = u
  · subst u
    obtain ⟨p, hp⟩ := hy.exists_arc y v (fun e ↦ hn (Prod.ext rfl e))
    let q := (Path.refl x).prod p
    exact ⟨q, IsEmbedding.of_comp q.continuous continuous_snd hp⟩
  obtain ⟨p, hp⟩ := hx.exists_arc x u h
  obtain ⟨r⟩ : Joined y v := by
    by_cases e : y = v
    · subst v
      exact ⟨Path.refl y⟩
    exact ⟨(hy.exists_arc y v e).choose⟩
  exact ⟨p.prod r, IsEmbedding.of_comp (p.prod r).continuous continuous_fst hp⟩

/-- Products of local arc bases give a local arc basis. -/
theorem local_arcs_prod (hx : LocallyArcConnectedSpace X) (hy : LocallyArcConnectedSpace Y) :
    LocallyArcConnectedSpace (X × Y) := by
  refine ⟨?_⟩
  rintro ⟨x, y⟩ U hu h
  obtain ⟨s, t, hs, ht, hxs, hyt, hst⟩ := isOpen_prod_iff.mp hu x y h
  obtain ⟨V, hv, hxv, hvs, ha⟩ := hx.exists_open x s hs hxs
  obtain ⟨W, hw, hyw, hwt, hb⟩ := hy.exists_open y t ht hyt
  exact ⟨V ×ˢ W, hv.prod hw, ⟨hxv, hyw⟩, (prod_mono hvs hwt).trans hst,
    (Homeomorph.arcConnectedSpace_iff (Homeomorph.Set.prod V W)).mpr (arcs_prod ha hb)⟩

/-- One horizontal interval survives any countable deletion. -/
theorem square_no_dispersion : ¬ HasCountableDispersionSet (I × I) := by
  intro h
  obtain ⟨D, hd, ht⟩ := h.exists_set
  obtain ⟨a, _, ha⟩ := not_subset.mp fun hsub ↦
    PilotCorner.open_uncountable isOpen_univ univ_nonempty ((hd.image Prod.fst).mono hsub)
  let f : I → I × I := fun t ↦ (a, t)
  have he := ht (range f) (by rintro _ ⟨t, rfl⟩ hm; exact ha ⟨f t, hm, rfl⟩)
    (isPreconnected_range (continuous_const.prodMk continuous_id))
    (mem_range_self 0) (mem_range_self 1)
  exact zero_ne_one (congrArg Prod.snd he)

/-- A nondegenerate rectangular product remains connected after any deletion. -/
theorem preconnected_punctured_prod [PreconnectedSpace X] [PreconnectedSpace Y]
    [Nontrivial X] [Nontrivial Y] (p : X × Y) :
    IsPreconnected ({p}ᶜ : Set (X × Y)) := by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨u, v, huv⟩ := exists_pair_ne Y
  simpa [Set.sdiff_eq] using
    isPreconnected_prod_diff_singleton isPreconnected_univ isPreconnected_univ
    (mem_univ x) (mem_univ y) hxy (mem_univ u) (mem_univ v) huv p

/-- Brouwer on the square. -/
theorem square_fixed : FixedPointProperty (I × I) :=
  (Homeomorph.fixedPointProperty_iff (Homeomorph.piFinTwo fun _ ↦ I)).mp (fixedPoint_cube _)

/-- The square alone, before the attachment. -/
theorem squarePiece : Piece (I × I) True True True True True False := by
  have := unitInterval_embeddableInRealLine
  have := unitInterval_contractible
  have := embeddableInRealLine_countableDimensional (X := I)
  have := locallyInjectivelyPathConnectedSpace_unitInterval
  have := injectivelyPathConnectedSpace_unitInterval
  refine ⟨alphaOne_of_firstCountable, iff_true_intro inferInstance, prod_countableDimensional,
    CountablePiWeight.of_second, square_no_dispersion,
    iff_true_intro (local_arcs_prod inferInstance inferInstance),
    iff_true_intro (semi_of_weak weak_of_contractible), strong_of_paracompact,
    iff_true_intro subparacompact_compact, contractible_simplyConnected, contractible_acyclic,
    ⟨_, isBasis_countableBasis _, (le_aleph0_iff_set_countable.mpr
      (countable_countableBasis _)).trans aleph0_le_continuum⟩,
    iff_true_intro (arcs_prod inferInstance inferInstance), square_fixed, iff_false_intro ?_⟩
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  exact hp (preconnected_punctured_prod p)

/-- The closed attachment interval. -/
def side : Set (I × I) := {z | z.2 = 0}

/-- The square with the finite-support product attached. -/
abbrev Prism := Attach side vertex

/-- A product of the interval with a wedge parametrises the entire attachment. -/
def param (z : I × Arm vertex) : Prism :=
  ⟨((z.1, retractRight z.2), retractLeft z.2), by
    have h : z.2 ∈ range inl ∪ range inr :=
      range_inl_union_range_inr.symm.subset (mem_univ _)
    rcases h with ⟨t, he⟩ | ⟨t, he⟩
    · left
      simp [side, ← he]
    · right
      simp [← he]⟩

/-- The parametrisation is an embedding by the two wedge retractions. -/
theorem embedding_param : IsEmbedding param := by
  have h := (axes (isClosed_singleton (x := vertex)) (isClosed_singleton (x := (0 : I))))
  have k := (IsEmbedding.id (X := I)).prodMap
    ((Homeomorph.prodComm _ _).isEmbedding.comp h.isEmbedding)
  exact IsEmbedding.subtypeVal.of_comp_iff.mp
    ((Homeomorph.prodAssoc I I PilotTail.Space).symm.isEmbedding.comp k)

/-- Every point is on one of the two pieces. -/
theorem surjective_param : Surjective param := by
  rintro ⟨⟨⟨u, v⟩, t⟩, (h : v = 0) | (h : t = vertex)⟩
  · exact ⟨(u, inl t), Subtype.ext (by simp [param, h])⟩
  · exact ⟨(u, inr v), Subtype.ext (by simp [param, h])⟩

/-- The two descriptions are homeomorphic. -/
def prismEquiv : (I × Arm vertex) ≃ₜ Prism := by
  let e := Equiv.ofBijective param ⟨embedding_param.injective, surjective_param⟩
  refine ⟨e, embedding_param.continuous, embedding_param.isInducing.continuous_iff.mpr ?_⟩
  change Continuous (e ∘ e.symm)
  simpa using (continuous_id (X := Prism))


/-- Closedness of the chosen side. -/
theorem closed_side : IsClosed side := isClosed_eq continuous_snd continuous_const

/-- The prism is closed in the ambient product. -/
theorem compact_prism : CompactSpace Prism := by
  have hc : IsClosed {z : (I × I) × PilotTail.Space | z.1 ∈ side ∨ z.2 = vertex} :=
    (closed_side.preimage continuous_fst).union (isClosed_singleton.preimage continuous_snd)
  exact isCompact_iff_compactSpace.mp hc.isCompact

/-- Countably many closed compact Hausdorff stages cover the prism. -/
theorem subpara_prism : SubparacompactSpace Prism := by
  have := compact_prism
  let D (n : ℕ) := {p : Prism | p.val.2 ∈ stage n}
  have hc (n : ℕ) : IsClosed (D n) :=
    (isClosed_stage n).preimage (continuous_snd.comp continuous_subtypeVal)
  refine subparacompact_of_closed_cover (fun n ↦ (Subtype.val : D n → Prism))
    (fun n ↦ (hc n).isClosedEmbedding_subtypeVal) ?_ ?_
  · intro p
    obtain ⟨n, hn⟩ := stage_cover p.val.2
    exact ⟨n, ⟨p, hn⟩, rfl⟩
  intro n
  let f : D n → (I × I) × ↥(stage n) := fun z ↦ (z.val.val.1, ⟨z.val.val.2, z.property⟩)
  have he : IsEmbedding f :=
    (IsEmbedding.id.prodMap IsEmbedding.subtypeVal).of_comp_iff.mp
      (IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal)
  have := t2_stage n
  have := he.t2Space
  have := isCompact_iff_compactSpace.mp (hc n).isCompact
  exact subparacompact_compact

/-- The obstruction to countable dispersion lifts along embeddings. -/
theorem no_dispersion_of_embedding {f : X → Y} (hf : IsEmbedding f)
    (h : ¬ HasCountableDispersionSet X) : ¬ HasCountableDispersionSet Y := by
  intro hd
  obtain ⟨D, hc, ht⟩ := hd.exists_set
  apply h
  refine ⟨f ⁻¹' D, hc.preimage hf.injective, ?_⟩
  intro S hs hp x hx y hy
  exact hf.injective (ht (f '' S) (image_subset_iff.mpr hs)
    (hp.image _ hf.continuous.continuousOn) (mem_image_of_mem f hx) (mem_image_of_mem f hy))

/-- All signs after gluing the product along the entire closed side. -/
theorem prismPiece : Piece Prism False True True True True False := by
  have := unitInterval_contractible
  have := (Attach.homotopyEquiv side).contractibleSpace
  have he : IsEmbedding (Subtype.val : Prism → (I × I) × PilotTail.Space) :=
    IsEmbedding.subtypeVal
  have := he.isInducing.secondCountableTopology
  have := compact_prism
  have := unitInterval_embeddableInRealLine
  have := embeddableInRealLine_countableDimensional (X := I)
  have := locallyInjectivelyPathConnectedSpace_unitInterval
  have := injectivelyPathConnectedSpace_unitInterval
  have hv : IsClosed {vertex} := isClosed_singleton
  have hi : IsClosed ({0} : Set I) := isClosed_singleton
  have hs : side.Nontrivial :=
    nontrivial_of_mem_mem_ne (x := ((0 : I), (0 : I))) (y := (1, 0)) rfl rfl
      (fun he ↦ zero_ne_one (congrArg Prod.fst he))
  have hp : IsPreconnected side := by
    have he : side = (univ : Set I) ×ˢ {(0 : I)} := by ext; simp [side]
    rw [he]
    exact isPreconnected_univ.prod isPreconnected_singleton
  refine ⟨alphaOne_of_firstCountable,
    iff_false_intro (Attach.not_baire_tail closed_side hs.nonempty),
    Attach.countableDimensional_iff.mpr prod_countableDimensional, CountablePiWeight.of_second,
    no_dispersion_of_embedding Attach.embedding_base square_no_dispersion, ?_,
    iff_true_intro (semi_of_weak weak_of_contractible), strong_of_paracompact,
    iff_true_intro subpara_prism, contractible_simplyConnected, contractible_acyclic,
    ⟨_, isBasis_countableBasis _, (le_aleph0_iff_set_countable.mpr
      (countable_countableBasis _)).trans aleph0_le_continuum⟩, ?_,
    Attach.fixed_tail_iff.mpr square_fixed,
    iff_false_intro (Attach.not_hasCutPoint preconnected_punctured_prod hp hs)⟩
  · exact iff_true_intro ((Homeomorph.locallyArcConnectedSpace_iff prismEquiv).mp
      (local_arcs_prod inferInstance ((wedge_local_iff hv hi).mpr
        ⟨PilotTail.locallyArcConnectedSpace, inferInstance⟩)))
  · exact iff_true_intro ((Homeomorph.arcConnectedSpace_iff prismEquiv).mp
      (arcs_prod inferInstance ((wedge_arc_iff hv hi).mpr
        ⟨PilotTail.arcConnectedSpace, inferInstance⟩)))

/-- The two square constructions differ on exactly the Baire coordinate. -/
theorem squarePrismRows :
    Row (I × I) True True True True True False ∧ Row Prism False True True True True False :=
  ⟨squarePiece.row, prismPiece.row⟩

end TopologyByExample.Pilot
