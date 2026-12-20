/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import all TopologyByExample.OpenProblems.Solutions.OscillatingFanDimension
import all TopologyByExample.OpenProblems.Solutions.OscillatingFanRays
import all TopologyByExample.OpenProblems.Solutions.OscillatingFan
import all TopologyByExample.OpenProblems.Solutions.OscillatingFanCone
import TopologyByExample.OpenProblems.Solutions.OscillatingFanPinch
import TopologyByExample.Spaces.MarkerRSW
import TopologyByExample.Spaces.MarkerCut
import TopologyByExample.Spaces.MarkerSum
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesDimDecomp
import TopologyByExample.Theorems.SparseTwin042
import TopologyByExample.Operators.Product
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.PolishProfiles

/-!
# Rigid Polish dispersion spaces admitting fixed-point-free self-maps

Thin the product with a marked tree and add a single apex. The base of
the tree survives as a closed subspace, and the complement of the apex
embeds into the product of the original fan and the tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.MarkerSpace TopologyByExample.PolishSpaces

namespace TopologyByExample.OpenProblems.Solutions.OscillatingFan

noncomputable section

private theorem z_nonempty : Nonempty Z := by
  obtain ⟨t, -, ht⟩ := good_between (fun _ ↦ false) (zero_lt_one' ℝ)
  rw [← inj_range] at ht
  exact ⟨ht.choose⟩

variable {A : Type} [TopologicalSpace A] [IsCompletelyMetrizableSpace A] [SeparableSpace A]
  [Infinite A]

private def Upper (A : Type) [TopologicalSpace A] [IsCompletelyMetrizableSpace A]
    [SeparableSpace A] [Infinite A] (Y : Type) [TopologicalSpace Y] : Prop :=
  ∃ (y : Y) (f : ({y}ᶜ : Set Y) → Keep × W A), IsEmbedding f

private theorem model (A : Type) [TopologicalSpace A] [IsCompletelyMetrizableSpace A]
    [SeparableSpace A] [Infinite A] [TotallySeparatedSpace A]
    (P : (Y : Type) → [TopologicalSpace Y] → Prop)
    (hp : ∀ (Y : Type) [TopologicalSpace Y] [PolishSpace Y], Upper A Y →
      (∃ f : A → Y, IsClosedEmbedding f) → P Y) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      IsCompletelyMetrizableSpace X ∧ SeparableSpace X ∧ PreconnectedSpace X ∧
      BiconnectedSpace X ∧ HasDispersionPoint X ∧ PunctiformSpace X ∧
      HasCountableDispersionSet X ∧ ¬FixedPointProperty X ∧ ¬HomogeneousSpace X ∧
      ¬BihomogeneousSpace X ∧ ¬CountableDenseHomogeneousSpace X ∧
      ¬AdmitsTopologicalGroupStructure X ∧ RigidSpace X ∧ P X := by
  let := upgradeIsCompletelyMetrizable Keep
  have : PolishSpace Z := isClosed_singleton.isOpen_compl.isGδ.polishSpace
  have : PolishSpace A := ⟨⟩
  have : PolishSpace (W A) := by
    have := (isGδ_W A).isCompletelyMetrizableSpace
    exact ⟨⟩
  have := z_nonempty
  have : TotallyDisconnectedSpace Z := totallyDisconnectedSpace_subtype_iff.mpr disp
  obtain ⟨S, T, hs, hr, hd, ht, hb⟩ := thin_product crowded_q A
  let j := @Subtype.val _ (· ∈ (data A).carrier)
  have hj : IsEmbedding j := isEmbedding_val A
  let X := Pinch.space j S
  have : PolishSpace X := Pinch.polish j S hj hs
  have : PreconnectedSpace X := Pinch.connected j S ht hj hd
  have : HasDispersionPoint X := { exists_point := ⟨_, Pinch.dispersion j S hj⟩ }
  have nf : ¬FixedPointProperty X := Pinch.no_fpp j S ht hd.nonempty no_fixed
  have nh : ¬HomogeneousSpace X := by
    intro h
    have : Subsingleton X := homogeneous_hasDispersionPoint_t1_subsingleton
    obtain ⟨x, -⟩ := HasDispersionPoint.exists_point (X := X)
    exact nf ⟨fun _ _ ↦ ⟨x, Subsingleton.elim _ _⟩⟩
  refine ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, ?_, hasDispersionPoint_hasCountableDispersionSet, nf, nh, ?_, ?_, ?_,
    Pinch.rigid j S hj hr, hp X ?_ ?_⟩
  · exact ⟨fun _ hk ↦ isTotallyDisconnected_of_isCompact_of_biconnectedSpace hk _ Subset.rfl⟩
  · exact fun h ↦ nh ⟨fun x y ↦ let ⟨e, he, _⟩ := h.out x y; ⟨e, he⟩⟩
  · exact fun _ ↦ nh connected_secondCountable_baire_countableDenseHomogeneous_homogeneous
  · rintro ⟨_, _⟩
    exact nh ⟨fun x y ↦ ⟨Homeomorph.mulLeft (y * x⁻¹), by simp⟩⟩
  · refine ⟨Pinch.apex j S, ?_⟩
    rw [← Pinch.range_incl]
    let e := (Pinch.embedding_incl j S hj).toHomeomorph.symm
    exact ⟨_, (IsEmbedding.subtypeVal.prodMap IsEmbedding.id).comp
      (IsEmbedding.subtypeVal.comp e.isEmbedding)⟩
  · obtain ⟨z⟩ := z_nonempty
    let f (a : A) : S := ⟨(z, rootEmb A a), hb z a⟩
    have hf : IsEmbedding f := ((isEmbedding_prodMkRight z).comp
      (isClosedEmbedding_rootEmb A).isEmbedding).codRestrict _ (fun a ↦ hb z a)
    have hcl : IsClosed (range f) := by
      have he : range f = {u : S | u.val.1 = z} ∩
          (fun u : S ↦ u.val.2) ⁻¹' range (rootEmb A) := by
        ext u
        exact ⟨fun ⟨a, ha⟩ ↦ ha ▸ ⟨rfl, mem_range_self a⟩,
          fun ⟨hu, a, ha⟩ ↦ ⟨a, Subtype.ext (Prod.ext (Eq.symm hu) ha)⟩⟩
      rw [he]
      exact (isClosed_eq continuous_subtypeVal.fst continuous_const).inter
        ((isClosedEmbedding_rootEmb A).isClosed_range.preimage continuous_subtypeVal.snd)
    let i := Pinch.incl j S
    have hi : IsEmbedding i := Pinch.embedding_incl j S hj
    obtain ⟨C, hc, he⟩ := hi.isInducing.isClosed_iff.mp hcl
    refine ⟨i ∘ f, hi.comp hf, ?_⟩
    have eq : range (i ∘ f) = C ∩ {u : X | u.val.1 = z.val} := by
      ext u
      constructor
      · rintro ⟨a, rfl⟩
        exact ⟨show f a ∈ i ⁻¹' C by rw [he]; exact mem_range_self a, rfl⟩
      · rintro ⟨hu, hz⟩
        have hu' : u ≠ Pinch.apex j S :=
          fun h ↦ z.property (hz.symm.trans (congrArg (fun v : X ↦ v.val.1) h))
        obtain ⟨v, rfl⟩ := show u ∈ range i by rw [Pinch.range_incl]; exact hu'
        have hv : v ∈ i ⁻¹' C := hu
        rw [he] at hv
        obtain ⟨a, rfl⟩ := hv
        exact ⟨a, rfl⟩
    rw [eq]
    exact hc.inter (isClosed_eq continuous_subtypeVal.fst continuous_const)

open PolishProfiles FrontierMined

attribute [local instance] rswSpace_completelyMetrizable rswSpace_totallySeparated
  rswSpace_infinite

/-- TBE-OP-6552. A rigid strongly infinite-dimensional example. -/
public theorem op6552 : PolishProfile1001110000011000001000001000000 := by
  apply model RSWSpace (fun X _ ↦ ¬WeaklyInfiniteDimensionalSpace X)
  rintro Y _ _ - ⟨f, hf⟩ h
  exact rswSpace_not_weaklyInfiniteDimensional
    (weaklyInfiniteDimensionalSpace_of_isClosedEmbedding hf)

/-- TBE-OP-9504. Rigidity and a dispersion point do not imply the fixed-point property. -/
public theorem op9504 : Curated100Frontier9504 := by
  obtain ⟨X, t, -, -, -, -, hd, -, -, hn, -, -, -, -, hr, -⟩ := op6552
  exact ⟨X, t, hd, hr, hn⟩

private theorem cover_upper {Y : Type} [TopologicalSpace Y] (h : Upper A Y)
    {ι : Type} (G : ι → Set (W A)) (hg : (⋃ i, G i) = univ)
    (hz : ∀ i, ZeroDimensionalSpace (G i)) :
    ∃ (y : Y) (U : Bool × ι → Set Y), {y} ∪ ⋃ i, U i = univ ∧
      ∀ i, ZeroDimensionalSpace (U i) := by
  obtain ⟨y, f, hf⟩ := h
  let B := ({y}ᶜ : Set Y)
  obtain ⟨D, -, h₁, h₂⟩ := keep_pieces
  let F (b : Bool) := if b then {x : Keep | x.val.ht ∈ D} else {x : Keep | x.val.ht ∈ Dᶜ}
  have hfz (b) : ZeroDimensionalSpace (F b) := by cases b <;> assumption
  let T (i : Bool × ι) : Set B := f ⁻¹' (F i.1 ×ˢ G i.2)
  refine ⟨y, fun i ↦ Subtype.val '' T i, eq_univ_of_forall fun v ↦ ?_, fun i ↦ ?_⟩
  · by_cases he : v = y
    · exact Or.inl he
    let z : B := ⟨v, he⟩
    have hb : ∃ b, (f z).1 ∈ F b := by
      by_cases hm : (f z).1.val.ht ∈ D
      · exact ⟨true, hm⟩
      · exact ⟨false, hm⟩
    obtain ⟨b, hb⟩ := hb
    obtain ⟨a, ha⟩ := mem_iUnion.mp (show (f z).2 ∈ ⋃ i, G i by rw [hg]; trivial)
    exact Or.inr (mem_iUnion.mpr ⟨(b, a), z, ⟨hb, ha⟩, rfl⟩)
  · apply zeroDimensionalSpace_image IsInducing.subtypeVal
    let g (x : T i) : F i.1 × G i.2 :=
      (⟨(f x).1, x.property.1⟩, ⟨(f x).2, x.property.2⟩)
    have := hfz i.1
    have := hz i.2
    apply zeroDimensionalSpace_of_isInducing (f := g)
    apply (IsInducing.subtypeVal.prodMap IsInducing.subtypeVal).of_comp_iff.mp
    exact hf.isInducing.comp IsInducing.subtypeVal

private theorem upper_finite {Y : Type} [TopologicalSpace Y] [PolishSpace Y]
    (h : Upper A Y) (ha : HasFiniteZeroCover A) : FiniteDimensionalSpace Y := by
  let := upgradeIsCompletelyMetrizable Y
  obtain ⟨ι, _, G, hg, hz⟩ := hasFiniteZeroCover_W A ha
  obtain ⟨y, U, hu, hzero⟩ := cover_upper h G hg hz
  obtain ⟨τ, _, T, ht, htz⟩ := hasFiniteZeroCover_of_union {y} U hu
    (MarkerPiece.zeroDimensionalSpace_of_subsingleton subsingleton_singleton) hzero
  exact finiteDimensional_of_finite_zero_cover T ht htz

private theorem upper_countable {Y : Type} [TopologicalSpace Y] [PolishSpace Y]
    (h : Upper A Y)
    [CountableDimensionalSpace A] : CountableDimensionalSpace Y := by
  let := upgradeIsCompletelyMetrizable Y
  obtain ⟨G, hg, hz⟩ := (countableDimensionalSpace_W A).out
  obtain ⟨y, U, hu, hzero⟩ := cover_upper h G hg hz
  obtain ⟨e, he⟩ := exists_surjective_nat (Bool × ℕ)
  refine countableDimensionalSpace_of_union {y} (fun n ↦ U (e n)) ?_
    (MarkerPiece.zeroDimensionalSpace_of_subsingleton subsingleton_singleton) (fun _ ↦ hzero _)
  rwa [he.iUnion_comp U]

open FiniteRSW

attribute [local instance] sum_totallySeparated cut_two_totallySeparated cut_two_infinite

/-- TBE-OP-6554. Use the sum of all finite sections of the base to obtain
unbounded but countable dimension. -/
public theorem op6554 : PolishProfile1001110000011000001000001000011 := by
  apply model SumSpace (fun X _ ↦ ¬FiniteDimensionalSpace X ∧ CountableDimensionalSpace X)
  rintro Y _ _ hu ⟨f, hf⟩
  exact ⟨fun h ↦ not_finiteDimensional (finiteDimensionalSpace_of_isClosedEmbedding hf),
    upper_countable hu⟩

/-- TBE-OP-6555. The two-coordinate section gives finite dimension above one. -/
public theorem op6555 : PolishProfile1001110000011000001000001000111 := by
  apply model (Cut 2) (fun X _ ↦ ¬DimAtMostOneSpace X ∧ FiniteDimensionalSpace X)
  rintro Y _ _ hu ⟨f, hf⟩
  exact ⟨fun h ↦ not_coveringDimLe 1 (dimAtMostOneSpace_of_isClosedEmbedding hf).out,
    upper_finite hu (finite_cover 2)⟩

end

end TopologyByExample.OpenProblems.Solutions.OscillatingFan
