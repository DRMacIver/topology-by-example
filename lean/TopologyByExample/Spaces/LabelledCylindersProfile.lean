/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LabelledCylindersCompactification
public import TopologyByExample.Spaces.LabelledCylindersCozero
public import TopologyByExample.Spaces.LabelledCylindersDiagonal
public import TopologyByExample.Spaces.LabelledCylindersExpansion
public import TopologyByExample.Spaces.LabelledCylindersLocal
public import TopologyByExample.Spaces.LabelledCylindersSmallDiagonal
public import TopologyByExample.Theorems.BasisMultiplicityCompact
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.StarCovering
import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Feeble compactness of the labelled cylinder space

A sequence of words either clusters in the countable product or has a subsequence
with a common finite prefix followed by pairwise distinct letters. In the second case the
maximal family supplies a cluster point for any sequence of open neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Function PiNat Topology TopologicalSpace

namespace TopologyByExample.LabelledCylinders

/-- Use the first coordinate which is not constant on any member of a free ultrafilter. -/
theorem cluster_or_split {A : Type*} (d : ℕ → ℕ → A) :
    (∃ x : ℕ → A, ∀ k, ∃ᶠ n in atTop, d n ∈ cylinder x k) ∨
    ∃ (k : ℕ) (u : ℕ → ℕ), Injective u ∧
      (∀ n, d (u n) ∈ cylinder (d (u 0)) k) ∧ Injective (fun n ↦ d (u n) k) := by
  classical
  let l := hyperfilter ℕ
  let P (i : ℕ) := ∃ a, ∀ᶠ n in l, d n i = a
  have hex (i : ℕ) : ∃ a, P i → ∀ᶠ n in l, d n i = a := by
    by_cases hi : P i
    · exact ⟨hi.choose, fun _ ↦ hi.choose_spec⟩
    · exact ⟨d 0 i, fun h ↦ (hi h).elim⟩
  choose x hx using hex
  have hpre (k : ℕ) (hp : ∀ i < k, P i) : ∀ᶠ n in l, d n ∈ cylinder x k :=
    (eventually_all_finite (finite_Iio k)).mpr fun i hi ↦ hx i (hp i hi)
  by_cases h : ∃ k, ¬ P k
  · right
    let k := Nat.find h
    let E := {n | d n ∈ cylinder x k}
    have he : ∀ᶠ n in l, n ∈ E := hpre k fun i hi ↦ not_not.mp (Nat.find_min h hi)
    let S := (fun n ↦ d n k) '' E
    have hi : S.Infinite := by
      intro hf
      have hS : ∀ᶠ n in l, ∃ a ∈ S, d n k = a := he.mono fun n hn ↦ ⟨_, mem_image_of_mem _ hn, rfl⟩
      obtain ⟨a, _, ha⟩ := (Ultrafilter.eventually_exists_mem_iff hf).mp hS
      exact Nat.find_spec h ⟨a, ha⟩
    let e := hi.natEmbedding _
    choose u hu heu using fun j ↦ (show ∃ n ∈ E, d n k = (e j).val from (e j).property)
    have hinj : Injective (fun n ↦ d (u n) k) :=
      fun i j hij ↦ e.injective (Subtype.ext ((heu i).symm.trans (hij.trans (heu j))))
    exact ⟨k, u, fun i j hij ↦ hinj (congrArg (fun n ↦ d n k) hij),
      fun n i hi ↦ (hu n i hi).trans (hu 0 i hi).symm, hinj⟩
  · exact .inl ⟨x, fun k ↦ (hpre k (fun i _ ↦ not_not.mp fun hi ↦ h ⟨i, hi⟩)).frequently.filter_mono
      Nat.hyperfilter_le_atTop⟩

variable {ι : Type} [Infinite ι]

open Space

/-- The enlarged cylinders and tails give a point-countable base. -/
theorem hasPointCountableBase : HasPointCountableBase (Space ι) :=
  ⟨basis ι, isTopologicalBasis, basis_countable⟩

/-- A sequence of nonempty open sets has a cluster point at a word or at an added row. -/
theorem feeblyCompactSpace : FeeblyCompactSpace (Space ι) := by
  intro U ho hne
  choose d hd using fun n ↦ (denseEmbedding (ι := ι)).2.exists_mem_open (ho n) (hne n)
  choose l hl using fun n ↦ mem_nhds_iff.mp ((ho n).mem_nhds (hd n))
  rcases cluster_or_split d with ⟨x, hx⟩ | ⟨k, u, hu, hpre, hdist⟩
  · refine ⟨ordinary x, fun V hv ↦ ?_⟩
    obtain ⟨b, hb⟩ := mem_nhds_iff.mp hv
    exact (hx b).mono fun n hn ↦ ⟨ordinary (d n), hb hn, hd n⟩
  · let r : Row ι := {
      split := k
      word := d ∘ u
      len := fun n ↦ max (l (u n)) (k + 1)
      common := hpre
      distinct := hdist
      lt_len := fun _ ↦ (Nat.lt_succ_self k).trans_le (le_max_right _ _)
    }
    obtain ⟨s, hs⟩ := touches r
    refine ⟨added s, fun V hv ↦ frequently_atTop.mpr fun N ↦ ?_⟩
    obtain ⟨b, hb⟩ := mem_nhds_iff.mp hv
    obtain ⟨a, ha⟩ := eventually_atTop.mp (hu.nat_tendsto_atTop.eventually (eventually_ge_atTop N))
    obtain ⟨w, ⟨n, hn, hw⟩, hw'⟩ := hs a b
    refine ⟨u n, ha n hn, ordinary w, hb hw', hl (u n) ?_⟩
    exact cylinder_anti (d (u n)) (le_max_left _ _) (r.cell_subset n hw)

/-- No point has a neighbourhood satisfying the countable chain condition. -/
theorem not_locallyCCCSpace : ¬ LocallyCCCSpace (Space ι) := by
  intro h
  obtain ⟨S, hs, hc⟩ := h.out (ordinary default)
  exact not_ccc_of_interior ⟨_, mem_interior_iff_mem_nhds.mpr hs⟩ hc

open Cardinal

/-- Even a countable selection of cover members cannot have full star. -/
theorem not_starLindelof : ¬ StarCover.StarLindelof (Space ι) := by
  intro h
  obtain ⟨S, hs, hd⟩ := StarCover.FamilyStar.elim h cover (fun x ↦ (isClopen_cover x).isOpen)
    (fun x ↦ ⟨x, self_mem_cover x⟩)
  have hle := large_star (S := S) fun a ↦ hd (constant a)
  rw [mk_space] at hle
  exact aleph0_lt_mk.not_ge (hle.trans (le_aleph0_iff_set_countable.mpr hs))

/-- Compact subspaces inherit a point-countable base, so are second countable. -/
theorem compact_secondCountable {S : Set (Space ι)} (hs : IsCompact S) :
    SecondCountableTopology S := by
  have : CompactSpace S := isCompact_iff_compactSpace.mp hs
  have hb : HasPointCountableBase S := BasisMultiplicity.pointCountable.mpr
    (BasisMultiplicity.HasBase.of_isInducing IsInducing.subtypeVal
      (BasisMultiplicity.pointCountable.mp hasPointCountableBase))
  exact hb.secondCountable_of_compact

/-- There are arbitrarily large feebly compact spaces with a point-countable base in
which every nonempty open set contains as many disjoint nonempty clopens as there
are points. A clopen cover requires as many members for a full star. The space also
has a closed discrete subset partitioned into countably many layers whose open
supersets always have a common point. -/
theorem exists_large (ι : Type) [Infinite ι] :
    ∃ (X : Type) (_ : TopologicalSpace X), #X = #ι ^ ℵ₀ ∧
      T2Space X ∧ ZeroDimensionalSpace X ∧ HasPointCountableBase X ∧ FeeblyCompactSpace X ∧
      CechCompleteSpace X ∧ ¬ StronglyZeroDimensionalSpace X ∧ ¬ CozeroComplementedSpace X ∧
      SmallDiagonal X ∧ ¬ IsGδ (diagonal X) ∧
      ¬ ParaLindelofSpace X ∧ ¬ HasSigmaPointFiniteBase X ∧
      (∃ (K : Type) (_ : TopologicalSpace K), CorsonCompactSpace K ∧
        ∃ f : X → K, IsEmbedding f ∧ DenseRange f) ∧
      (∀ U : Set X, IsOpen U → U.Nonempty →
        ∃ W : X → Set X, (∀ x, IsClopen (W x) ∧ (W x).Nonempty ∧ W x ⊆ U) ∧
          Pairwise (fun x y ↦ Disjoint (W x) (W y))) ∧
      (∀ U : Set X, IsOpen U → U.Nonempty →
        ∃ S ⊆ U, IsClosed S ∧ IsDiscrete S ∧ #S = #X) ∧
      (∃ V : X → Set X, (∀ x, IsClopen (V x) ∧ x ∈ V x) ∧
        ∀ S : Set X, (∀ z, ∃ x, z ∈ V x ∧ ∃ y ∈ S, (V x ∩ V y).Nonempty) → #X ≤ #S) ∧
      (∃ D : ℕ → Set X, IsClosed (⋃ n, D n) ∧ IsDiscrete (⋃ n, D n) ∧
        Pairwise (fun i j ↦ Disjoint (D i) (D j)) ∧
        ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → (∀ n, D n ⊆ U n) → ∃ x, ∀ n, x ∈ U n) := by
  refine ⟨Space ι, inferInstance, (mk_space ι).trans (mk_letter ι), inferInstance, inferInstance,
    hasPointCountableBase, feeblyCompactSpace, cechCompleteSpace,
    not_stronglyZeroDimensionalSpace, not_cozeroComplementedSpace, smallDiagonal,
    not_gdeltaDiagonal, not_paraLindelofSpace, not_sigmaPointFiniteBase, corson_compactification ι,
    ?_, fun _ ↦ local_extent,
    ⟨cover, fun x ↦ ⟨isClopen_cover x, self_mem_cover x⟩,
      fun _ hs ↦ large_star fun a ↦ hs (constant a)⟩, layer ι, ?_⟩
  · intro U ho hne
    obtain ⟨W, hw, hd⟩ := branches ho hne
    let e := (Cardinal.eq.mp (mk_space ι)).some
    exact ⟨W ∘ e, fun x ↦ hw (e x), fun _ _ h ↦ hd (e.injective.ne h)⟩
  · have he : (⋃ n, layer ι n) = fringe ι := by
      exact Subset.antisymm (iUnion_subset fun _ _ h ↦ h.1)
        fun _ h ↦ mem_iUnion.mpr ⟨_, h, rfl⟩
    rw [he]
    refine ⟨fringe_closed_discrete.1, fringe_closed_discrete.2, ?_, ?_⟩
    · exact fun _ _ h ↦ disjoint_left.mpr fun _ hi hj ↦ h (hi.2.symm.trans hj.2)
    · intro U ho hl
      obtain ⟨d, hd⟩ := layers_inter U ho hl
      exact ⟨ordinary d, hd⟩

end TopologyByExample.LabelledCylinders
