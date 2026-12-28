/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.FanAssemblyCounterexample
import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblemsPart02
import TopologyByExample.Theorems.Metacompactness

/-!
# Orthocompactness and metacompactness of squares of pointwise function spaces

The square is a function space on a disjoint sum. Thus the equivalence for the entire
function space in TBE-OP-3534 applies to both spaces in the square problem.

For the hereditary version we extend a subspace cover to an open neighbourhood and
apply the coordinate argument there. Extending the cover first is essential, since on
the original subspace we need not be free to vary the value at a single coordinate.

The coordinate argument adapts the proof of TBE-OP-3534 written by Claude (Anthropic's
AI model) under the direction of Lucas Wiman.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CpSquareCovers

open TkachukCpOpenProblems Solutions.TbeOp3534

variable {X : Type} [TopologicalSpace X] [T35Space X]

/-- Only finitely many evaluations can be bounded on a nonempty open set. -/
private theorem finite_bounded_coordinates {O : Set (CpSpace X)} (hO : IsOpen O)
    {f : CpSpace X} (hf : f ∈ O) :
    {x : X | ∃ b : ℝ, ∀ g ∈ O, |g.val x| < b}.Finite := by
  obtain ⟨F, u, hu, hFu⟩ := exists_finset_of_isOpen hO hf
  refine F.finite_toSet.subset ?_
  rintro x ⟨b, hb⟩
  by_contra hx
  obtain ⟨g, hg, hge⟩ := exists_eqOn_le f F hx b
  exact (hb g (hFu g fun y hy ↦ (hg y hy).symm ▸ (hu y hy).2)).not_ge hge

/-- An interior-preserving refinement on an open neighbourhood of the subspace suffices
to construct a point-finite refinement on the subspace. -/
private theorem subspace_metacompact [Infinite X]
    (h : ∀ O : Set (CpSpace X), IsOrthocompact O) (S : Set (CpSpace X)) :
    MetacompactSpace S := by
  classical
  refine ⟨fun 𝒰 h𝒰 hcov ↦ ?_⟩
  choose U ho hu using fun u : 𝒰 ↦ isOpen_induced_iff.mp (h𝒰 u u.property)
  let O := ⋃ u, U u
  have hO : IsOpen O := isOpen_iUnion ho
  have hSO : S ⊆ O := by
    intro f hf
    obtain ⟨V, hV, hfV⟩ := mem_sUnion.mp (hcov ▸ mem_univ (⟨f, hf⟩ : S))
    exact mem_iUnion.mpr ⟨⟨V, hV⟩, show (⟨f, hf⟩ : S) ∈ Subtype.val ⁻¹' U ⟨V, hV⟩ by
      rw [hu]
      exact hfV⟩
  let j : S → O := Set.inclusion hSO
  have hj : Continuous j := continuous_subtypeVal.subtype_mk _
  -- Tag each box lying in a member of the extended cover with a separate coordinate.
  let A := {s : Finset (X × ℚ × ℚ) // ∃ u, cpBox s ⊆ U u}
  choose a ha using fun s : A ↦ s.property
  obtain ⟨t, ht⟩ := exists_injective_finset (X := X)
  let tag : A → X := fun s ↦ t s.val
  have hinj : Function.Injective tag := ht.comp Subtype.val_injective
  let C (p : A × ℕ) : Set O :=
    Subtype.val ⁻¹' (U (a p.1) ∩ {g | |g.val (tag p.1)| < p.2})
  have hc : ∀ V ∈ range C, IsOpen V := by
    rintro _ ⟨p, rfl⟩
    exact ((ho _).inter (isOpen_lt (continuous_eval _).abs continuous_const)).preimage
      continuous_subtypeVal
  have hcc : ⋃₀ range C = univ := by
    refine eq_univ_of_forall fun f ↦ ?_
    obtain ⟨u, hfu⟩ := mem_iUnion.mp f.property
    obtain ⟨s, hfs, hsu⟩ := exists_cpBox_subset (ho u) hfu
    let r : A := ⟨s, u, hsu⟩
    obtain ⟨n, hn⟩ := exists_nat_gt |f.val.val (tag r)|
    exact mem_sUnion.mpr ⟨C (r, n), mem_range_self _, ha r hfs, hn⟩
  obtain ⟨𝒱, hv, hvc, hi⟩ := h O (range C) hc hcc
  have href (V : 𝒱) : ∃ p, (V : Set O) ⊆ C p := by
    obtain ⟨_, ⟨p, rfl⟩, hVp⟩ := (hv V V.property).2
    exact ⟨p, hVp⟩
  choose σ hσ using href
  let W (s : A) : Set S := ⋃ (V : 𝒱) (_ : (σ V).1 = s), j ⁻¹' (V : Set O)
  refine ⟨range W, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨s, rfl⟩
    exact isOpen_iUnion fun V ↦ isOpen_iUnion fun _ ↦ (hv V V.property).1.preimage hj
  · refine eq_univ_of_forall fun f ↦ ?_
    obtain ⟨V, hV, hf⟩ := mem_sUnion.mp (hvc ▸ mem_univ (j f))
    exact mem_sUnion.mpr ⟨W (σ ⟨V, hV⟩).1, mem_range_self _,
      mem_iUnion₂.mpr ⟨⟨V, hV⟩, rfl, hf⟩⟩
  · intro f
    let D := ⋂₀ {V ∈ 𝒱 | j f ∈ V}
    have hd : IsOpen D := hi _ (sep_subset _ _)
    have hfd : j f ∈ D := mem_sInter.mpr fun _ hV ↦ hV.2
    have hfin := finite_bounded_coordinates (hO.isOpenMap_subtypeVal D hd)
      (mem_image_of_mem Subtype.val hfd)
    refine (((hfin.preimage hinj.injOn).image fun s ↦ (⟨W s, s, rfl⟩ : range W))).subset ?_
    rintro ⟨_, s, rfl⟩ hf
    obtain ⟨V, rfl, hfV⟩ := mem_iUnion₂.mp (show f ∈ W s from hf)
    refine ⟨(σ V).1, ⟨(σ V).2, ?_⟩, rfl⟩
    rintro _ ⟨g, hg, rfl⟩
    exact (hσ V (mem_sInter.mp hg V ⟨V.property, hfV⟩)).2
  · rintro _ ⟨s, rfl⟩
    refine ⟨a s, (a s).property, ?_⟩
    rw [← hu]
    refine iUnion₂_subset fun V hs ↦ ?_
    subst s
    exact fun _ hf ↦ (hσ V hf).1

/-- For pointwise function spaces over Tychonoff spaces the two hereditary covering
properties coincide. -/
public theorem hereditary_iff :
    (∀ S : Set (CpSpace X), IsOrthocompact S) ↔
      ∀ S : Set (CpSpace X), MetacompactSpace S := by
  refine ⟨fun h S ↦ ?_, fun h S ↦ ?_⟩
  · cases finite_or_infinite X
    · have : TopologicalSpace.PseudoMetrizableSpace (CpSpace X) :=
        TopologicalSpace.PseudoMetrizableSpace.subtype (X := X → ℝ) {f | Continuous f}
      let := TopologicalSpace.pseudoMetrizableSpacePseudoMetric (CpSpace X)
      infer_instance
    · exact subspace_metacompact h S
  · have := h S
    exact orthocompact_of_metacompactSpace

private theorem square_iff :
    IsOrthocompact (CpSpace X × CpSpace X) ↔ MetacompactSpace (CpSpace X × CpSpace X) := by
  have : T35Space (X ⊕ X) := ⟨⟩
  let e := Solutions.FanAssembly.cpSum X X
  exact ⟨fun h ↦ (Homeomorph.metacompactSpace_iff e).mp
    (metacompactSpace_of_isOrthocompact (Solutions.CpBetaOmegaOne.isOrthocompact_of_homeomorph
      e.symm h)), fun _ ↦ orthocompact_of_metacompactSpace⟩

private theorem hereditary_square_iff :
    (∀ S : Set (CpSpace X × CpSpace X), IsOrthocompact S) ↔
      ∀ S : Set (CpSpace X × CpSpace X), MetacompactSpace S := by
  have : T35Space (X ⊕ X) := ⟨⟩
  let e := Solutions.FanAssembly.cpSum X X
  constructor
  · intro h S
    have hm := hereditary_iff.mp fun T ↦
      Solutions.CpBetaOmegaOne.isOrthocompact_of_homeomorph (e.image T).symm (h _)
    exact (Homeomorph.metacompactSpace_iff (e.symm.image S)).mpr (hm _)
  · intro h S
    have := h S
    exact orthocompact_of_metacompactSpace

/-- TBE-OP-4397 and TBE-OP-3109 ask equivalent questions about squares. -/
public theorem op4397_iff_op3109 :
    CpOrthocompactSquareOrthocompact ↔
      CpTheoryAndFunctionSpaces.CpMetacompactSquareMetacompact := by
  constructor
  · intro h X _ hX hm
    exact square_iff.mp (h X hX orthocompact_of_metacompactSpace)
  · intro h X _ hX ho
    exact square_iff.mpr (h X hX (metacompactSpace_of_isOrthocompact ho))

/-- The hereditary versions TBE-OP-4565 and TBE-OP-3905 are also equivalent. -/
public theorem op4565_iff_op3905 :
    CpHereditarilyOrthocompactSquareHereditarilyOrthocompact ↔
      CpHereditarilyMetacompactSquareHereditarilyMetacompact := by
  constructor
  · intro h X _ hX hm
    exact hereditary_square_iff.mp (h X hX (hereditary_iff.mpr hm))
  · intro h X _ hX ho
    exact hereditary_square_iff.mpr (h X hX (hereditary_iff.mp ho))

end TopologyByExample.OpenProblems.Resolved.CpSquareCovers
