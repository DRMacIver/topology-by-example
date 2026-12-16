/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.SeparationMore

/-!
# Transfer theorems for binary products

Products of `k₂`-Hausdorff, weak Hausdorff and semimetrizable spaces, reflection of properties
to a factor along the embedding `x ↦ (x, y)` (`k₂`-Hausdorff, weak Hausdorff, semimetrizable,
σ-locally finite `k`-network, Gδ-diagonal), and the behaviour of pseudonormality, limit point
compactness and quasi-sobriety for products with a countable, closed-point or indiscrete factor.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SatX1

universe u

/-! ### `k₂`-Hausdorff and weak Hausdorff -/

section Compact

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- A product of `k₂`-Hausdorff spaces is `k₂`-Hausdorff: the coincidence set of two maps into a
product is the intersection of the coincidence sets of the coordinates. -/
theorem kTwoHausdorff_prod [CompactTests.KTwoHausdorff X] [CompactTests.KTwoHausdorff Y] :
    CompactTests.KTwoHausdorff (X × Y) where
  out K _ _ _ f g hf hg := by
    have h₁ := CompactTests.KTwoHausdorff.out K (fun z ↦ (f z).1) (fun z ↦ (g z).1)
      (continuous_fst.comp hf) (continuous_fst.comp hg)
    have h₂ := CompactTests.KTwoHausdorff.out K (fun z ↦ (f z).2) (fun z ↦ (g z).2)
      (continuous_snd.comp hf) (continuous_snd.comp hg)
    convert h₁.inter h₂ using 1
    ext z
    simp [Prod.ext_iff]

/-- If `X × Y` is `k₂`-Hausdorff and `Y` is nonempty, then `X` is `k₂`-Hausdorff. -/
theorem kTwoHausdorff_of_prod_left [Nonempty Y] [CompactTests.KTwoHausdorff (X × Y)] :
    CompactTests.KTwoHausdorff X where
  out K _ _ _ f g hf hg := by
    obtain ⟨y⟩ := ‹Nonempty Y›
    simpa using CompactTests.KTwoHausdorff.out (X := X × Y) K (fun z ↦ (f z, y))
      (fun z ↦ (g z, y)) (hf.prodMk continuous_const) (hg.prodMk continuous_const)

/-- If `X × Y` is `k₂`-Hausdorff and `X` is nonempty, then `Y` is `k₂`-Hausdorff. -/
theorem kTwoHausdorff_of_prod_right [Nonempty X] [CompactTests.KTwoHausdorff (X × Y)] :
    CompactTests.KTwoHausdorff Y where
  out K _ _ _ f g hf hg := by
    obtain ⟨x⟩ := ‹Nonempty X›
    simpa using CompactTests.KTwoHausdorff.out (X := X × Y) K (fun z ↦ (x, f z))
      (fun z ↦ (x, g z)) (continuous_const.prodMk hf) (continuous_const.prodMk hg)

/-- If `X × Y` is weak Hausdorff and `Y` is nonempty, then `X` is weak Hausdorff. -/
theorem weakHausdorff_of_prod_left [Nonempty Y] [WeakHausdorffSpace (X × Y)] :
    WeakHausdorffSpace X where
  out K _ _ _ g hg := by
    obtain ⟨y⟩ := ‹Nonempty Y›
    have h := WeakHausdorffSpace.out (Z := X × Y) K (fun z ↦ (g z, y))
      (hg.prodMk continuous_const)
    have he : range g = (fun x : X ↦ (x, y)) ⁻¹' range fun z ↦ (g z, y) := by
      ext x
      simp
    rw [he]
    exact h.preimage (continuous_id.prodMk continuous_const)

/-- If `X × Y` is weak Hausdorff and `X` is nonempty, then `Y` is weak Hausdorff. -/
theorem weakHausdorff_of_prod_right [Nonempty X] [WeakHausdorffSpace (X × Y)] :
    WeakHausdorffSpace Y where
  out K _ _ _ g hg := by
    obtain ⟨x⟩ := ‹Nonempty X›
    have h := WeakHausdorffSpace.out (Z := X × Y) K (fun z ↦ (x, g z))
      (continuous_const.prodMk hg)
    have he : range g = (fun y : Y ↦ (x, y)) ⁻¹' range fun z ↦ (x, g z) := by
      ext y
      simp
    rw [he]
    exact h.preimage (continuous_const.prodMk continuous_id)

end Compact

/-! ### Semimetrizability -/

section Semi

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A product of two semimetrizable spaces is semimetrizable: the maximum of the two symmetric
distances is a symmetric distance whose balls are the products of balls. -/
theorem semi_prod [Develop.Semi X] [Develop.Semi Y] : Develop.Semi (X × Y) := by
  obtain ⟨d₁, h₁, hb₁⟩ := Develop.semi_distance.mp (inferInstance : Develop.Semi X)
  obtain ⟨d₂, h₂, hb₂⟩ := Develop.semi_distance.mp (inferInstance : Develop.Semi Y)
  refine Develop.semi_distance.mpr ⟨fun p q ↦ max (d₁ p.1 q.1) (d₂ p.2 q.2), ⟨?_, ?_, ?_⟩, ?_⟩
  · exact fun p q ↦ le_max_of_le_left (h₁.1 _ _)
  · intro p q
    simp only [h₁.2.1 p.1 q.1, h₂.2.1 p.2 q.2]
  · intro p q
    constructor
    · intro h
      have a : d₁ p.1 q.1 = 0 := le_antisymm (h ▸ le_max_left _ _) (h₁.1 _ _)
      have b : d₂ p.2 q.2 = 0 := le_antisymm (h ▸ le_max_right _ _) (h₂.1 _ _)
      exact Prod.ext ((h₁.2.2 _ _).mp a) ((h₂.2.2 _ _).mp b)
    · rintro rfl
      simp [(h₁.2.2 _ _).mpr rfl, (h₂.2.2 _ _).mpr rfl]
  · rintro ⟨x, y⟩
    rw [nhds_prod_eq]
    refine ((hb₁ x).prod_same_index (hb₂ y) fun {i j} hi hj ↦
      ⟨min i j, lt_min hi hj,
        fun a (ha : d₁ x a < min i j) ↦ ha.trans_le (min_le_left i j),
        fun a (ha : d₂ y a < min i j) ↦ ha.trans_le (min_le_right i j)⟩).congr
      (fun _ ↦ Iff.rfl) fun r _ ↦ ?_
    ext ⟨a, b⟩
    simp [max_lt_iff]

/-- If `X × Y` is semimetrizable and `Y` is nonempty, then `X` is semimetrizable. -/
theorem semi_of_prod_left [Nonempty Y] [Develop.Semi (X × Y)] : Develop.Semi X := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact Develop.semi_embedding (Y := X × Y) (isEmbedding_prodMkLeft y)

/-- If `X × Y` is semimetrizable and `X` is nonempty, then `Y` is semimetrizable. -/
theorem semi_of_prod_right [Nonempty X] [Develop.Semi (X × Y)] : Develop.Semi Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact Develop.semi_embedding (Y := X × Y) (isEmbedding_prodMkRight x)

end Semi

/-! ### Reflection to a factor -/

section Reflect

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If `X × Y` has a σ-locally finite `k`-network and `Y` is nonempty, so does `X`. -/
theorem sigmaLocallyFiniteKNetwork_of_prod_left [Nonempty Y]
    [SigmaLocallyFiniteKNetwork (X × Y)] : SigmaLocallyFiniteKNetwork X := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact SigmaLocallyFiniteKNetwork.of_isInducing (isEmbedding_prodMkLeft (X := X) y).isInducing

/-- If `X × Y` has a σ-locally finite `k`-network and `X` is nonempty, so does `Y`. -/
theorem sigmaLocallyFiniteKNetwork_of_prod_right [Nonempty X]
    [SigmaLocallyFiniteKNetwork (X × Y)] : SigmaLocallyFiniteKNetwork Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact SigmaLocallyFiniteKNetwork.of_isInducing (isEmbedding_prodMkRight (Y := Y) x).isInducing

/-- If `X × Y` has a Gδ-diagonal and `Y` is nonempty, so does `X`. -/
theorem gdeltaDiagonal_of_prod_left [Nonempty Y] (h : IsGδ (diagonal (X × Y))) :
    IsGδ (diagonal X) := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact gdeltaDiagonal_of_injective (isEmbedding_prodMkLeft (X := X) y).continuous
    (isEmbedding_prodMkLeft (X := X) y).injective h

/-- If `X × Y` has a Gδ-diagonal and `X` is nonempty, so does `Y`. -/
theorem gdeltaDiagonal_of_prod_right [Nonempty X] (h : IsGδ (diagonal (X × Y))) :
    IsGδ (diagonal Y) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact gdeltaDiagonal_of_injective (isEmbedding_prodMkRight (Y := Y) x).continuous
    (isEmbedding_prodMkRight (Y := Y) x).injective h

end Reflect

/-! ### Pseudonormality -/

section Pseudonormal

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If `Y` has a closed point and `X × Y` is pseudonormal, then `X` is pseudonormal: `X` is
homeomorphic to the closed subspace `X × {y}`. -/
theorem pseudonormal_of_prod_left [HasClosedPoint Y] [PseudonormalSpace (X × Y)] :
    PseudonormalSpace X := by
  obtain ⟨y, hy⟩ := HasClosedPoint.exists_isClosed (X := Y)
  refine PseudonormalSpace.of_isClosedEmbedding (f := fun x : X ↦ (x, y))
    ⟨isEmbedding_prodMkLeft y, ?_⟩
  have : range (fun x : X ↦ (x, y)) = univ ×ˢ {y} := by
    ext ⟨a, b⟩
    simp [eq_comm]
  rw [this]
  exact isClosed_univ.prod hy

/-- If `X` has a closed point and `X × Y` is pseudonormal, then `Y` is pseudonormal. -/
theorem pseudonormal_of_prod_right [HasClosedPoint X] [PseudonormalSpace (X × Y)] :
    PseudonormalSpace Y := by
  have : PseudonormalSpace (Y × X) :=
    (PseudonormalSpace.invariant (Homeomorph.prodComm X Y)).mp inferInstance
  exact pseudonormal_of_prod_left (X := Y) (Y := X)

/-- If `Y` is countable and nonempty and `X × Y` is pseudonormal, then `X` is pseudonormal:
a countable closed `s` and a closed `t` give the countable closed `s × Y` and the closed `t × Y`. -/
theorem pseudonormal_of_prod_left_of_countable [Nonempty Y] [Countable Y]
    [PseudonormalSpace (X × Y)] : PseudonormalSpace X := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  constructor
  intro s t hc hs ht hd
  have h := PseudonormalSpace.out (X := X × Y) (s := s ×ˢ univ) (t := t ×ˢ univ)
    (hc.prod countable_univ) (hs.prod isClosed_univ) (ht.prod isClosed_univ)
    (disjoint_prod.mpr (Or.inl hd))
  simpa [mk_preimage_prod_left (mem_univ y)] using
    h.preimage (continuous_id.prodMk (continuous_const (y := y)))

/-- If `X` is countable and nonempty and `X × Y` is pseudonormal, then `Y` is pseudonormal. -/
theorem pseudonormal_of_prod_right_of_countable [Nonempty X] [Countable X]
    [PseudonormalSpace (X × Y)] : PseudonormalSpace Y := by
  have : PseudonormalSpace (Y × X) :=
    (PseudonormalSpace.invariant (Homeomorph.prodComm X Y)).mp inferInstance
  exact pseudonormal_of_prod_left_of_countable (X := Y) (Y := X)

/-- A closed subset of a product with an indiscrete factor is a union of fibres. -/
theorem fst_preimage_of_isClosed_indiscrete [IndiscreteTopology Y] {s : Set (X × Y)}
    (hs : IsClosed s) {x : X} {y y' : Y} (h : (x, y) ∈ s) : (x, y') ∈ s := by
  obtain ⟨F, -, rfl⟩ := isInducing_fst_of_indiscreteTopology.isClosed_iff.mp hs
  exact h

/-- If `Y` is indiscrete and uncountable, then `X × Y` is pseudonormal, whatever `X` is: a
nonempty closed set is a union of fibres `{x} × Y`, hence uncountable. -/
theorem pseudonormal_prod_of_indiscrete [IndiscreteTopology Y]
    (hY : ¬ Countable Y) : PseudonormalSpace (X × Y) := by
  constructor
  intro s t hc hs ht hd
  rcases s.eq_empty_or_nonempty with rfl | ⟨⟨x, y⟩, hp⟩
  · exact SeparatedNhds.empty_left t
  · exfalso
    apply hY
    have hsub : (Prod.mk x '' univ : Set (X × Y)) ⊆ s := by
      rintro _ ⟨y', -, rfl⟩
      exact fst_preimage_of_isClosed_indiscrete hs hp
    exact countable_univ_iff.mp ((mapsTo_image _ _).countable_of_injOn
      (isEmbedding_prodMkRight (Y := Y) x).injective.injOn (hc.mono hsub))

/-- The form of `pseudonormal_prod_of_indiscrete` with the case split made explicit. -/
theorem countable_or_pseudonormal_prod_of_indiscrete [IndiscreteTopology Y] :
    Countable Y ∨ PseudonormalSpace (X × Y) := by
  by_cases h : Countable Y
  exacts [Or.inl h, Or.inr (pseudonormal_prod_of_indiscrete h)]

/-- The form for an indiscrete first factor. -/
theorem countable_or_pseudonormal_prod_of_indiscrete_left [IndiscreteTopology X] :
    Countable X ∨ PseudonormalSpace (X × Y) := by
  rcases countable_or_pseudonormal_prod_of_indiscrete (X := Y) (Y := X) with h | h
  · exact Or.inl h
  · exact Or.inr ((PseudonormalSpace.invariant (Homeomorph.prodComm Y X)).mp h)

end Pseudonormal

/-! ### Limit point compactness and quasi-sobriety with an indiscrete factor -/

section Indiscrete

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If `X` is indiscrete, the topology of `X × Y` is induced by the second projection. -/
theorem isInducing_snd_of_indiscreteTopology [IndiscreteTopology X] :
    IsInducing (Prod.snd : X × Y → Y) :=
  ⟨by rw [instTopologicalSpaceProd, IndiscreteTopology.eq_top X, induced_top, top_inf_eq]⟩

/-- If `X` is indiscrete and has two points, every nonempty subset of `X × Y` has an accumulation
point. -/
theorem exists_accPt_prod_of_indiscreteTopology_left [IndiscreteTopology X] [Nontrivial X]
    {s : Set (X × Y)} (hs : s.Nonempty) : ∃ p, AccPt p (𝓟 s) := by
  obtain ⟨⟨x, y⟩, hxy⟩ := hs
  obtain ⟨x', hx'⟩ := exists_ne x
  refine ⟨(x', y), accPt_iff_nhds.2 fun U hU ↦
    ⟨(x, y), ⟨?_, hxy⟩, fun h ↦ hx' (congrArg Prod.fst h).symm⟩⟩
  obtain ⟨W, hWU, hWo, hW⟩ := mem_nhds_iff.1 hU
  exact hWU (isInducing_snd_of_indiscreteTopology.mem_of_isOpen_of_eq (a := (x', y))
    (b := (x, y)) hWo rfl hW)

/-- If `X` is indiscrete, then `X × Y` is limit point compact unless `X` has at most one point. -/
theorem subsingleton_or_limitPointCompact_prod_of_indiscreteTopology_left [IndiscreteTopology X] :
    Subsingleton X ∨ ∀ s : Set (X × Y), s.Infinite → ∃ p, AccPt p (𝓟 s) := by
  rcases subsingleton_or_nontrivial X with h | h
  exacts [Or.inl h, Or.inr fun _ hs ↦ exists_accPt_prod_of_indiscreteTopology_left hs.nonempty]

/-- A product with an indiscrete factor is quasi-sober if the other factor is: an irreducible
closed set of the product is the preimage of an irreducible closed set of the other factor, and
a generic point of the latter gives one of the former. -/
theorem quasiSober_prod_of_indiscreteTopology [IndiscreteTopology Y] [QuasiSober X] :
    QuasiSober (X × Y) where
  sober {S} hS hc := by
    obtain ⟨F, hF, rfl⟩ := isInducing_fst_of_indiscreteTopology.isClosed_iff.mp hc
    obtain ⟨⟨x, y⟩, -⟩ := hS.nonempty
    have : Nonempty Y := ⟨y⟩
    have hirr : IsIrreducible F := by
      have := hS.image Prod.fst continuous_fst.continuousOn
      rwa [image_preimage_eq F Prod.fst_surjective] at this
    obtain ⟨a, ha⟩ := QuasiSober.sober hirr hF
    refine ⟨(a, y), ?_⟩
    change closure {(a, y)} = _
    rw [isInducing_fst_of_indiscreteTopology.closure_eq_preimage_closure_image, image_singleton]
    exact congrArg _ ha.def

/-- The form for an indiscrete first factor. -/
theorem quasiSober_prod_of_indiscreteTopology_left [IndiscreteTopology X] [QuasiSober Y] :
    QuasiSober (X × Y) :=
  have : QuasiSober (Y × X) := quasiSober_prod_of_indiscreteTopology
  (Homeomorph.quasiSober_iff (Homeomorph.prodComm Y X)).mp this

end Indiscrete

end TopologyByExample.SatX1
