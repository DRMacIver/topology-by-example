/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Fintype.Pigeonhole
public import Mathlib.Order.OrderIsoNat
public import Mathlib.Order.Zorn
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Order.MonotoneConvergence
public import TopologyByExample.Axioms.ConsolidatedPart01
public import TopologyByExample.Spaces.General.Bundle28
public import TopologyByExample.Spaces.SetTheoretic.Bundle06
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle12
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle09
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.General.Bundle09
public import TopologyByExample.Theorems.General.Bundle25
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle05
public import TopologyByExample.Theorems.Polish.Bundle03
public import TopologyByExample.Theorems.Separation.Bundle04
public import TopologyByExample.Theorems.Separation.Bundle06
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Theorems.SetTheoretic.Bundle13`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CofiniteHereditarilySeparable
section _Consolidated_001

/-!
# The cofinite topology is hereditarily separable

In the cofinite topology every infinite set is dense. So a subset `S` lies in the closure of a
countable subset of `S`: of `S` itself if `S` is finite, and of any countably infinite subset of
`S` otherwise. Hence the cofinite topology on any type is hereditarily separable.

Since the cofinite topology is T₁, this gives for every cardinal `κ` a hereditarily separable
T₁ space of cardinality `κ`: hereditary separability puts no bound on the cardinality of a T₁
space.

## Main statements

* `TopologyByExample.CofiniteTopology.hereditarilySeparableSpace`.
* `TopologyByExample.exists_cofinite_space`: the spaces of prescribed cardinality.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

universe u

namespace CofiniteTopology

variable {X : Type u}

/-- The cofinite topology on any type is hereditarily separable. -/
theorem hereditarilySeparableSpace :
    HereditarilySeparableSpace (_root_.CofiniteTopology X) := by
  refine hereditarilySeparableSpace_of_forall_subset_closure fun S ↦ ?_
  rcases S.finite_or_infinite with hS | hS
  · exact ⟨S, Subset.rfl, hS.countable, subset_closure⟩
  · let f := hS.natEmbedding S
    have hinf : (range fun n ↦ (f n : _root_.CofiniteTopology X)).Infinite :=
      infinite_range_of_injective (Subtype.val_injective.comp f.injective)
    refine ⟨range fun n ↦ (f n : _root_.CofiniteTopology X), ?_, countable_range _, ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact (f n).property
    · rw [(dense_of_infinite hinf).closure_eq]
      exact subset_univ S

end CofiniteTopology

/-- For every cardinal `κ` there is a hereditarily separable T₁ space of cardinality `κ`: a
type of that cardinality with the cofinite topology. -/
theorem exists_cofinite_space (κ : Cardinal.{u}) :
    ∃ (X : Type u) (_ : TopologicalSpace X), #X = κ ∧ HereditarilySeparableSpace X ∧
      T1Space X ∧ SeparableSpace X :=
  ⟨_root_.CofiniteTopology κ.out, inferInstance,
    (mk_congr _root_.CofiniteTopology.of).symm.trans (mk_out κ),
    CofiniteTopology.hereditarilySeparableSpace, inferInstance, CofiniteTopology.separableSpace⟩

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CorkscrewMillerMainClosures
section _Consolidated_002

/-!
# Main-property closures for the ultrafilter corkscrew trees and Miller attachments

This file establishes general transfer and obstruction theorems for
`TopologyByExample.S2MillerRefinements.MillerAttach` and
`TopologyByExample.UltrafilterCorkscrewTree`, and instantiates them to close main-property cells
across the five spaces in `TopologyByExample.Spaces.MillerAttachmentSpaces` and the six spaces in
`TopologyByExample.Spaces.UltrafilterCorkscrewTreeSpaces`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.CorkscrewMillerMainClosures

open S2MillerRefinements
open UltrafilterCorkscrew
open UltrafilterCorkscrew.HalfCorkscrew

/-- Helper: `interior (closure s)` is regular open. -/
private theorem interior_closure_interior_closure {X : Type*} [TopologicalSpace X] (s : Set X) :
    interior (closure (interior (closure s))) = interior (closure s) :=
  subset_antisymm
    (interior_mono (closure_minimal interior_subset isClosed_closure))
    (interior_maximal subset_closure isOpen_interior)

/-! ### Part 1: General theorems for `MillerAttach hCH D` -/

section MillerAttachGeneral

variable {hCH : continuum.{0} = aleph 1} {D : Type*} [TopologicalSpace D] [SeparableSpace D]

/-- `MillerAttach hCH D` is separable: the open dense subspace `Punctured hCH` is second countable,
hence separable. -/
theorem millerAttach_separableSpace : SeparableSpace (MillerAttach hCH D) :=
  (MillerAttach.denseRange_old (hCH := hCH) (D := D)).separableSpace
    (MillerAttach.continuous_old (hCH := hCH) (D := D))

/-- `MillerAttach hCH D` is first countable whenever `D` is first countable. -/
theorem millerAttach_firstCountableTopology [FirstCountableTopology D] :
    FirstCountableTopology (MillerAttach hCH D) where
  nhds_generated_countable w := by
    cases w with
    | old z =>
      rw [← (MillerAttach.isOpenEmbedding_old (hCH := hCH) (D := D)).map_nhds_eq z]
      exact inferInstance
    | rem d =>
      obtain ⟨U, hU⟩ := exists_antitone_basis (𝓝 d)
      let B : ℕ × ℕ × ℕ → Set (MillerAttach hCH D) := fun ⟨j, m, k⟩ ↦
        MillerAttach.collar (hCH := hCH) (interior (U j))
          (1 / ((m : ℝ) + 1)) (1 / ((k : ℝ) + 1))
      have hbasis : (𝓝 (MillerAttach.rem d : MillerAttach hCH D)).HasBasis
          (fun _ : ℕ × ℕ × ℕ ↦ True) B := by
        refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨⟨j, m, k⟩, _, hsub⟩ ↦ ?_⟩⟩
        · obtain ⟨W, hWs, hWo, hdW⟩ := mem_nhds_iff.mp hs
          obtain ⟨V, ε, t, hVo, hdV, hε, ht, -, hVsub⟩ :=
            (MillerAttach.isOpen_iff.mp hWo).2 d hdW
          obtain ⟨j, hj⟩ := hU.mem_iff.mp (hVo.mem_nhds hdV)
          obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
          obtain ⟨k, hk⟩ := exists_nat_one_div_lt ht
          refine ⟨⟨j, m, k⟩, trivial, ?_⟩
          exact (MillerAttach.collar_mono (interior_subset.trans hj) hm.le hk.le).trans
            (hVsub.trans hWs)
        · have hmem : d ∈ interior (U j) := mem_interior_iff_mem_nhds.mpr (hU.mem j)
          have hko : (1 : ℝ) / ((k : ℝ) + 1) ≤ 1 := by
            rw [div_le_one (by positivity)]; linarith
          have hopen :=
            MillerAttach.isOpen_collar (hCH := hCH) (U := interior (U j))
              (ε := 1 / ((m : ℝ) + 1)) (s := 1 / ((k : ℝ) + 1))
              isOpen_interior (by positivity) (by positivity) hko
          exact Filter.mem_of_superset (hopen.mem_nhds hmem) hsub
      exact hbasis.isCountablyGenerated

/-- `MillerAttach hCH D` is second countable whenever `D` is second countable. -/
theorem millerAttach_secondCountableTopology [SecondCountableTopology D] :
    SecondCountableTopology (MillerAttach hCH D) := by
  let B₁ : Set (Set (Punctured hCH)) := countableBasis (Punctured hCH)
  let B₂ : Set (Set D) := countableBasis D
  have hB₁_basis : IsTopologicalBasis B₁ := isBasis_countableBasis (Punctured hCH)
  have hB₂_basis : IsTopologicalBasis B₂ := isBasis_countableBasis D
  let ℬ : Set (Set (MillerAttach hCH D)) :=
    ((fun V ↦ MillerAttach.old '' V) '' B₁) ∪
      range (fun p : B₂ × ℕ × ℕ ↦
        MillerAttach.collar (hCH := hCH) (p.1 : Set D)
          (1 / ((p.2.1 : ℝ) + 1)) (1 / ((p.2.2 : ℝ) + 1)))
  have hℬ_cnt : ℬ.Countable := by
    refine ((countable_countableBasis (Punctured hCH)).image _).union ?_
    have : Countable B₂ := (countable_countableBasis D).to_subtype
    exact countable_range _
  have hℬ_basis : IsTopologicalBasis ℬ := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro W (⟨V, hV, rfl⟩ | ⟨⟨⟨U, hU⟩, m, k⟩, rfl⟩)
      · exact MillerAttach.isOpenEmbedding_old.isOpenMap V (hB₁_basis.isOpen hV)
      · have hko : (1 : ℝ) / ((k : ℝ) + 1) ≤ 1 := by
          rw [div_le_one (by positivity)]; linarith
        exact MillerAttach.isOpen_collar (hB₂_basis.isOpen hU) (by positivity) (by positivity) hko
    · intro w W hwW hWo
      cases w with
      | old z =>
        have hz : z ∈ MillerAttach.old ⁻¹' W := hwW
        obtain ⟨V, hVB, hzV, hVW⟩ :=
          hB₁_basis.exists_subset_of_mem_open hz (MillerAttach.isOpen_iff.mp hWo).1
        exact ⟨MillerAttach.old '' V, Or.inl ⟨V, hVB, rfl⟩, ⟨z, hzV, rfl⟩,
          image_subset_iff.mpr hVW⟩
      | rem d =>
        obtain ⟨U, ε, t, hUo, hdU, hε, ht, -, hsub⟩ :=
          (MillerAttach.isOpen_iff.mp hWo).2 d hwW
        obtain ⟨U₀, hU₀B, hdU₀, hU₀U⟩ := hB₂_basis.exists_subset_of_mem_open hdU hUo
        obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
        obtain ⟨k, hk⟩ := exists_nat_one_div_lt ht
        refine ⟨MillerAttach.collar (hCH := hCH) U₀ (1 / ((m : ℝ) + 1)) (1 / ((k : ℝ) + 1)),
          Or.inr ⟨⟨⟨U₀, hU₀B⟩, m, k⟩, rfl⟩, hdU₀, ?_⟩
        exact (MillerAttach.collar_mono hU₀U hm.le hk.le).trans hsub
  exact ⟨⟨ℬ, hℬ_cnt, hℬ_basis.eq_generateFrom⟩⟩

/-- `MillerAttach hCH D` is countably tight whenever `D` is countably tight. -/
theorem millerAttach_countablyTightSpace [CountablyTightSpace D] :
    CountablyTightSpace (MillerAttach hCH D) where
  out A w hw := by
    have hsplit : A = (A ∩ range MillerAttach.rem) ∪ (A ∩ range MillerAttach.old) := by
      ext x
      cases x <;> simp
    have h_old_dense : ∃ C₀ : Set (Punctured hCH), C₀ ⊆ MillerAttach.old ⁻¹' A ∧ C₀.Countable ∧
        A ∩ range MillerAttach.old ⊆ closure (MillerAttach.old '' C₀) := by
      let S : Set (Punctured hCH) := MillerAttach.old ⁻¹' A
      have : SeparableSpace S := inferInstance
      obtain ⟨C', hC'cnt, hC'dense⟩ := TopologicalSpace.exists_countable_dense S
      let C₀ : Set (Punctured hCH) := Subtype.val '' C'
      have hC₀sub : C₀ ⊆ S := by rintro _ ⟨x, -, rfl⟩; exact x.property
      have hC₀cnt : C₀.Countable := hC'cnt.image _
      have hSsub : S ⊆ closure C₀ := by
        intro x hx
        rw [mem_closure_iff]
        intro U hUo hxU
        obtain ⟨⟨y, hyS⟩, hyU, hyC'⟩ :=
          mem_closure_iff.mp (hC'dense ⟨x, hx⟩) (Subtype.val ⁻¹' U)
            (hUo.preimage continuous_subtypeVal) hxU
        exact ⟨y, hyU, ⟨⟨y, hyS⟩, hyC', rfl⟩⟩
      refine ⟨C₀, hC₀sub, hC₀cnt, ?_⟩
      rintro _ ⟨hxA, ⟨z, rfl⟩⟩
      exact image_closure_subset_closure_image MillerAttach.continuous_old ⟨z, hSsub hxA, rfl⟩
    rw [hsplit, closure_union] at hw
    rcases hw with hrem | hold
    · cases w with
      | old z =>
        exfalso
        have hopen : IsOpen (range (MillerAttach.old (hCH := hCH) (D := D))) :=
          MillerAttach.isOpenEmbedding_old.isOpen_range
        obtain ⟨x, ⟨z', rfl⟩, -, ⟨d, hd⟩⟩ :=
          mem_closure_iff.mp hrem _ hopen ⟨z, rfl⟩
        cases hd
      | rem d =>
        have hd : d ∈ closure (MillerAttach.rem ⁻¹' A) := by
          rw [mem_closure_iff]
          intro U hUo hdU
          obtain ⟨w', hw'U, hw'A, ⟨d', rfl⟩⟩ := mem_closure_iff.mp hrem
            (MillerAttach.collar (hCH := hCH) U 1 1)
            (MillerAttach.isOpen_collar hUo zero_lt_one zero_lt_one le_rfl) hdU
          exact ⟨d', hw'U, hw'A⟩
        obtain ⟨C₀, hC₀sub, hC₀cnt, hdC₀⟩ := CountablyTightSpace.out (MillerAttach.rem ⁻¹' A) d hd
        refine ⟨MillerAttach.rem '' C₀, (image_mono hC₀sub).trans (image_preimage_subset _ _),
          hC₀cnt.image _, ?_⟩
        exact image_closure_subset_closure_image MillerAttach.continuous_rem ⟨d, hdC₀, rfl⟩
    · obtain ⟨C₀, hC₀sub, hC₀cnt, himg_sub⟩ := h_old_dense
      refine ⟨MillerAttach.old '' C₀, (image_mono hC₀sub).trans (image_preimage_subset _ _),
        hC₀cnt.image _, closure_minimal himg_sub isClosed_closure hold⟩

/-- Failure of `SequentialSpace` passes from `D` to `MillerAttach hCH D` via the closed embedding
`MillerAttach.rem`. -/
theorem millerAttach_not_sequentialSpace (h : ¬SequentialSpace D) :
    ¬SequentialSpace (MillerAttach hCH D) := by
  intro hseq
  apply h
  refine ⟨fun s hs ↦ ?_⟩
  have hsc : IsSeqClosed (MillerAttach.rem (hCH := hCH) '' s) := by
    intro u x hu hux
    have hx_range : x ∈ range (MillerAttach.rem (hCH := hCH) (D := D)) :=
      MillerAttach.isClosedEmbedding_rem.isClosed_range.mem_of_tendsto hux
        (Eventually.of_forall fun n ↦ by
          obtain ⟨d, -, hd⟩ := hu n
          exact ⟨d, hd⟩)
    obtain ⟨d, rfl⟩ := hx_range
    have hu' : ∀ n, ∃ y ∈ s, MillerAttach.rem (hCH := hCH) y = u n := hu
    choose v hvs hvu using hu'
    have hvtend : Tendsto v atTop (𝓝 d) := by
      rw [MillerAttach.isClosedEmbedding_rem.isInducing.tendsto_nhds_iff]
      simpa only [Function.comp_def, hvu] using hux
    exact ⟨d, hs hvs hvtend, rfl⟩
  have hcl : IsClosed (MillerAttach.rem (hCH := hCH) '' s) := hsc.isClosed
  have hpre : MillerAttach.rem (hCH := hCH) ⁻¹' (MillerAttach.rem (hCH := hCH) '' s) = s :=
    preimage_image_eq s MillerAttach.isClosedEmbedding_rem.injective
  rw [← hpre]
  exact hcl.preimage MillerAttach.continuous_rem

/-- `MillerAttach hCH D` is never sequentially discrete: `Punctured hCH` is a connected nontrivial
metric space, hence contains a nontrivial convergent sequence. -/
theorem millerAttach_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace (MillerAttach hCH D) := by
  intro hsd
  let _ : Nontrivial MillerBiconnectedSet := MillerBiconnectedSet.nontrivial hCH
  let _ : PreconnectedSpace MillerBiconnectedSet :=
    (MillerBiconnectedSet.connectedSpace hCH).toPreconnectedSpace
  obtain ⟨x₀, hx₀⟩ := exists_ne (millerOffSeedPoint hCH)
  have hnotiso : ∀ n : ℕ, ∃ y : Punctured hCH,
      y ≠ ⟨x₀, hx₀⟩ ∧ dist y.val x₀ < 1 / ((n : ℝ) + 1) := by
    intro n
    by_contra hno
    push Not at hno
    let r : ℝ := min (1 / ((n : ℝ) + 1)) (dist x₀ (millerOffSeedPoint hCH))
    have hr : 0 < r := lt_min (by positivity) (dist_pos.mpr hx₀)
    have hopen_sing : IsOpen ({x₀} : Set MillerBiconnectedSet) := by
      have heq : ({x₀} : Set MillerBiconnectedSet) = Metric.ball x₀ r := by
        ext y
        simp only [mem_singleton_iff, Metric.mem_ball]
        constructor
        · rintro rfl; simpa using hr
        · intro hy
          have hyne : y ≠ millerOffSeedPoint hCH := by
            intro heq
            rw [heq, dist_comm] at hy
            exact not_lt_of_ge (min_le_right _ _) hy
          by_contra hne
          exact not_lt_of_ge
            (hno ⟨y, hyne⟩ (fun h ↦ hne (congrArg Subtype.val h)))
            (lt_of_lt_of_le hy (min_le_left _ _))
      rw [heq]; exact Metric.isOpen_ball
    have hclop : IsClopen ({x₀} : Set MillerBiconnectedSet) := ⟨isClosed_singleton, hopen_sing⟩
    have huniv : ({x₀} : Set MillerBiconnectedSet) = Set.univ :=
      hclop.eq_univ (Set.singleton_nonempty x₀)
    have hmem : millerOffSeedPoint hCH ∈ ({x₀} : Set MillerBiconnectedSet) := by
      rw [huniv]; trivial
    exact hx₀ hmem.symm
  choose u hu_ne hu_dist using hnotiso
  have htend : Tendsto (fun n ↦ MillerAttach.old (hCH := hCH) (D := D) (u n)) atTop
      (𝓝 (MillerAttach.old ⟨x₀, hx₀⟩)) := by
    refine (MillerAttach.continuous_old.tendsto ⟨x₀, hx₀⟩).comp ?_
    rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨N, fun n hn ↦ (hu_dist n).trans ?_⟩
    have hle : (1 : ℝ) / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hn 1)
    exact hle.trans_lt hN
  have hev := hsd.eventually_eq_of_tendsto
    (fun n ↦ MillerAttach.old (hCH := hCH) (D := D) (u n))
    (MillerAttach.old ⟨x₀, hx₀⟩) htend
  obtain ⟨N, hN⟩ := eventually_atTop.mp hev
  exact hu_ne N (MillerAttach.isOpenEmbedding_old.injective (hN N le_rfl))

/-- `MillerBiconnectedSet` is not all of `MillerPlane.carrier`. -/
private theorem exists_notMem_millerBiconnectedSet (hCH : continuum.{0} = aleph 1) :
    ∃ q : MillerPlane.carrier, q ∉ millerBiconnectedSet := by
  by_contra hno
  push Not at hno
  have hcomp : IsCompact millerBiconnectedSet := by
    have heq : millerBiconnectedSet = Set.univ := eq_univ_of_forall hno
    rw [heq]
    exact isCompact_univ
  have : CompactSpace MillerBiconnectedSet := isCompact_iff_compactSpace.mp hcomp
  exact MillerBiconnectedSet.not_isCompletelyMetrizableSpace hCH inferInstance

/-- Unbounded continuous function on `MillerAttach hCH D` via projection to `MillerBiconnectedSet`
and inversion of distance to a missing point of `MillerPlane.carrier`. -/
theorem millerAttach_not_pseudocompactSpace :
    ¬PseudocompactSpace (MillerAttach hCH D) := by
  obtain ⟨q, hq⟩ := exists_notMem_millerBiconnectedSet hCH
  let g : MillerAttach hCH D → ℝ := fun w ↦ (dist ((MillerAttach.proj w).val) q)⁻¹
  have hne : ∀ w : MillerAttach hCH D, dist ((MillerAttach.proj w).val) q ≠ 0 := fun w h ↦
    hq ((dist_eq_zero.mp h) ▸ (MillerAttach.proj w).property)
  have hg_cont : Continuous g :=
    ((continuous_subtypeVal.comp MillerAttach.continuous_proj).dist continuous_const).inv₀ hne
  intro hpc
  obtain ⟨M, hM⟩ := (hpc.bddAbove_and_bddBelow_range ⟨g, hg_cont⟩).1
  let ε : ℝ := min ((max M 0 + 1)⁻¹) (dist (millerOffSeedPoint hCH).val q)
  have hε : 0 < ε :=
    lt_min (by positivity) (dist_pos.mpr fun h ↦ hq (h ▸ (millerOffSeedPoint hCH).property))
  obtain ⟨x, hxball, hxM⟩ := mem_closure_iff.mp (MillerBiconnectedSet.dense hCH q)
    (Metric.ball q ε) Metric.isOpen_ball (Metric.mem_ball_self hε)
  have hxne : (⟨x, hxM⟩ : MillerBiconnectedSet) ≠ millerOffSeedPoint hCH := by
    intro heq
    have hlt : dist x q < dist (millerOffSeedPoint hCH).val q :=
      lt_of_lt_of_le (Metric.mem_ball.mp hxball) (min_le_right _ _)
    rw [show x = (millerOffSeedPoint hCH).val from congrArg Subtype.val heq] at hlt
    exact lt_irrefl _ hlt
  let w : MillerAttach hCH D := MillerAttach.old ⟨⟨x, hxM⟩, hxne⟩
  have hle : g w ≤ M := hM ⟨w, rfl⟩
  have hdist_pos : 0 < dist x q := dist_pos.mpr fun h ↦ hq (h ▸ hxM)
  have hdist_lt : dist x q < (max M 0 + 1)⁻¹ :=
    lt_of_lt_of_le (Metric.mem_ball.mp hxball) (min_le_left _ _)
  have hgt : max M 0 + 1 < g w := by
    change max M 0 + 1 < (dist x q)⁻¹
    rw [lt_inv_comm₀ (by positivity) hdist_pos]
    exact hdist_lt
  linarith [le_max_left M 0]

/-- `MillerAttach hCH D` is never limit-point compact (for Hausdorff `D`): the continuous
unbounded map `g` produces an infinite closed discrete subset. -/
theorem millerAttach_not_limitPointCompact [T2Space D] :
    ¬(∀ s : Set (MillerAttach hCH D), s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  let _ : T2Space (MillerAttach hCH D) := MillerAttach.t2Space
  intro hlp
  obtain ⟨q, hq⟩ := exists_notMem_millerBiconnectedSet hCH
  let g : MillerAttach hCH D → ℝ := fun w ↦ (dist ((MillerAttach.proj w).val) q)⁻¹
  have hne : ∀ w : MillerAttach hCH D, dist ((MillerAttach.proj w).val) q ≠ 0 := fun w h ↦
    hq ((dist_eq_zero.mp h) ▸ (MillerAttach.proj w).property)
  have hg_cont : Continuous g :=
    ((continuous_subtypeVal.comp MillerAttach.continuous_proj).dist continuous_const).inv₀ hne
  have hex : ∀ M : ℝ, ∃ w : MillerAttach hCH D, M < g w := by
    intro M
    let ε : ℝ := min ((max M 0 + 1)⁻¹) (dist (millerOffSeedPoint hCH).val q)
    have hε : 0 < ε :=
      lt_min (by positivity) (dist_pos.mpr fun h ↦ hq (h ▸ (millerOffSeedPoint hCH).property))
    obtain ⟨x, hxball, hxM⟩ := mem_closure_iff.mp (MillerBiconnectedSet.dense hCH q)
      (Metric.ball q ε) Metric.isOpen_ball (Metric.mem_ball_self hε)
    have hxne : (⟨x, hxM⟩ : MillerBiconnectedSet) ≠ millerOffSeedPoint hCH := by
      intro heq
      have hlt : dist x q < dist (millerOffSeedPoint hCH).val q :=
        lt_of_lt_of_le (Metric.mem_ball.mp hxball) (min_le_right _ _)
      rw [show x = (millerOffSeedPoint hCH).val from congrArg Subtype.val heq] at hlt
      exact lt_irrefl _ hlt
    refine ⟨MillerAttach.old ⟨⟨x, hxM⟩, hxne⟩, ?_⟩
    have hdist_pos : 0 < dist x q := dist_pos.mpr fun h ↦ hq (h ▸ hxM)
    have hgt : max M 0 + 1 < (dist x q)⁻¹ := by
      rw [lt_inv_comm₀ (by positivity) hdist_pos]
      exact lt_of_lt_of_le (Metric.mem_ball.mp hxball) (min_le_left _ _)
    change M < (dist x q)⁻¹
    linarith [le_max_left M 0]
  let build : ℕ → MillerAttach hCH D :=
    Nat.rec (hex 0).choose (fun _ prev ↦ (hex (g prev + 1)).choose)
  have hbuild_step : ∀ n : ℕ, g (build n) + 1 < g (build (n + 1)) := fun n ↦
    (hex (g (build n) + 1)).choose_spec
  have hbuild_strictMono : StrictMono (fun n ↦ g (build n)) :=
    strictMono_nat_of_lt_succ fun n ↦ by linarith [hbuild_step n]
  have hbuild_ge : ∀ n : ℕ, g (build 0) + n ≤ g (build n) := by
    intro n
    induction n with
    | zero => simp
    | succ k ih =>
      have := hbuild_step k
      push_cast
      linarith
  have hinf : (range build).Infinite :=
    Set.infinite_range_of_injective (fun a b hab ↦ hbuild_strictMono.injective (congrArg g hab))
  obtain ⟨x, hx⟩ := hlp (range build) hinf
  obtain ⟨N, hN⟩ := exists_nat_gt (g x + 1 - g (build 0))
  let F : Set (MillerAttach hCH D) := build '' (Finset.range N : Set ℕ)
  have hFfin : F.Finite := (Finset.finite_toSet _).image build
  let V : Set (MillerAttach hCH D) := (g ⁻¹' Ioo (g x - 1) (g x + 1)) \ (F \ {x})
  have hVo : IsOpen V :=
    (isOpen_Ioo.preimage hg_cont).sdiff ((hFfin.subset Set.sdiff_subset).isClosed)
  have hxV : x ∈ V := ⟨⟨by linarith, by linarith⟩, fun h ↦ h.2 rfl⟩
  obtain ⟨y, ⟨hyV, ⟨n, rfl⟩⟩, hyne⟩ := accPt_iff_nhds.mp hx V (hVo.mem_nhds hxV)
  by_cases hn : n < N
  · exact hyV.2 ⟨⟨n, Finset.mem_range.mpr hn, rfl⟩, hyne⟩
  · have hge : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast not_lt.mp hn
    have h1 := hbuild_ge n
    have h2 : g (build n) < g x + 1 := hyV.1.2
    linarith

/-- `MillerAttach hCH D` is never σ-compact (for nonempty `D`): its continuous surjective image
under `proj` is `MillerBiconnectedSet`, which is nontrivial, T₂, normal, and biconnected, hence
not σ-compact. -/
theorem millerAttach_not_sigmaCompactSpace [Nonempty D] :
    ¬SigmaCompactSpace (MillerAttach hCH D) := by
  intro hsc
  have hsurj : Function.Surjective (MillerAttach.proj (hCH := hCH) (D := D)) := by
    intro m
    by_cases hm : m = millerOffSeedPoint hCH
    · subst hm; exact ⟨MillerAttach.rem (Classical.arbitrary D), rfl⟩
    · exact ⟨MillerAttach.old ⟨m, hm⟩, rfl⟩
  have : SigmaCompactSpace MillerBiconnectedSet :=
    ⟨fun n ↦ MillerAttach.proj '' compactCovering (MillerAttach hCH D) n,
      fun n ↦ (isCompact_compactCovering (MillerAttach hCH D) n).image MillerAttach.continuous_proj,
      by
        rw [← image_iUnion, iUnion_compactCovering, image_univ, hsurj.range_eq]⟩
  let _ : BiconnectedSpace MillerBiconnectedSet := MillerBiconnectedSet.biconnectedSpace hCH
  let _ : Nontrivial MillerBiconnectedSet := MillerBiconnectedSet.nontrivial hCH
  have hsub : Subsingleton MillerBiconnectedSet :=
    subsingleton_of_sigmaCompactSpace_of_t2Space_of_normalSpace_of_biconnectedSpace
  exact not_subsingleton MillerBiconnectedSet hsub

/-- `MillerAttach hCH D` has a countable dispersion set whenever `D` is totally disconnected:
removing the countable seed `MillerCH.seed` from `Punctured hCH` leaves a totally disconnected
subspace. -/
theorem millerAttach_hasCountableDispersionSet [TotallyDisconnectedSpace D] :
    HasCountableDispersionSet (MillerAttach hCH D) := by
  let S : Set (MillerAttach hCH D) :=
    MillerAttach.old '' {z : Punctured hCH | z.val.val ∈ MillerCH.seed}
  refine ⟨S, ?_, ?_⟩
  · have hinj : Function.Injective (fun z : Punctured hCH ↦ z.val.val) :=
      fun _ _ h ↦ Subtype.ext (Subtype.ext h)
    exact (MillerCH.seed_countable.preimage hinj).image _
  · intro C hCsub hCconn x hx y hy
    by_contra hne
    have hCnot : ¬C.Subsingleton := fun hs ↦ hne (hs hx hy)
    by_cases hproj_sub : (MillerAttach.proj '' C).Subsingleton
    · have hfib : C ⊆ MillerAttach.proj ⁻¹' {MillerAttach.proj x} := fun z hz ↦
        hproj_sub ⟨z, hz, rfl⟩ ⟨x, hx, rfl⟩
      exact hne (MillerAttach.isTotallyDisconnected_proj_fiber (MillerAttach.proj x)
        C hfib hCconn hx hy)
    · have hproj_conn : IsPreconnected (MillerAttach.proj '' C) :=
        hCconn.image _ MillerAttach.continuous_proj.continuousOn
      obtain ⟨m, ⟨⟨z, hzC, rfl⟩, -⟩, hmseed⟩ :=
        exists_inter_seed_of_preconnected hCH hproj_conn hproj_sub hproj_conn hproj_sub
      cases z with
      | rem d => exact millerOffSeedPoint_notMem_seed hCH hmseed
      | old u => exact hCsub hzC ⟨u, hmseed, rfl⟩

/-- `MillerAttach hCH D` is semiregular whenever `D` is semiregular. -/
theorem millerAttach_semiregularSpace [SemiregularSpace D] :
    SemiregularSpace (MillerAttach hCH D) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs ▸ isOpen_interior) ?_⟩
  intro w W hwW hWo
  cases w with
  | old z =>
    have hopen_old : IsOpen (MillerAttach.old ⁻¹' W) := (MillerAttach.isOpen_iff.mp hWo).1
    obtain ⟨O, hOo, hOeq⟩ := isOpen_induced_iff.mp hopen_old
    have hzO : z.val ∈ O := by
      have : z ∈ Subtype.val ⁻¹' O := hOeq.symm ▸ hwW
      exact this
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hOo z.val hzO
    let δ : ℝ := min (ε / 2) (dist z.val (millerOffSeedPoint hCH) / 3)
    have hδ : 0 < δ := lt_min (half_pos hε) (by positivity [dist_pos.mpr z.property])
    let V : Set (MillerAttach hCH D) :=
      MillerAttach.old '' (Subtype.val ⁻¹' Metric.ball z.val δ)
    have hVo : IsOpen V :=
      MillerAttach.isOpenEmbedding_old.isOpenMap _
        (Metric.isOpen_ball.preimage continuous_subtypeVal)
    have hzV : MillerAttach.old z ∈ V := ⟨z, Metric.mem_ball_self hδ, rfl⟩
    have hclV : closure V ⊆ W := by
      intro x hx
      cases x with
      | rem d =>
        obtain ⟨v, hvC, ⟨u, huB, rfl⟩⟩ :=
          mem_closure_iff.mp hx (MillerAttach.collar (hCH := hCH) Set.univ δ 1)
            (MillerAttach.isOpen_collar isOpen_univ hδ zero_lt_one le_rfl) trivial
        have htri := dist_triangle z.val u.val (millerOffSeedPoint hCH)
        have h1 : dist z.val u.val < δ := by
          have := Metric.mem_ball.mp huB; rwa [dist_comm] at this
        have h2 : dist u.val (millerOffSeedPoint hCH) < δ := Metric.mem_ball.mp hvC.1
        have h3 : δ ≤ dist z.val (millerOffSeedPoint hCH) / 3 := min_le_right _ _
        linarith [dist_pos.mpr z.property]
      | old u =>
        have hdu : dist u.val z.val ≤ δ := by
          by_contra hgt
          push Not at hgt
          let G : Set (Punctured hCH) :=
            Subtype.val ⁻¹' {v : MillerBiconnectedSet | δ < dist v z.val}
          have hGo : IsOpen G :=
            (isOpen_lt continuous_const (continuous_id.dist continuous_const)).preimage
              continuous_subtypeVal
          obtain ⟨_, ⟨v, hvG, rfl⟩, ⟨v', hv'B, hv'eq⟩⟩ :=
            mem_closure_iff.mp hx (MillerAttach.old '' G)
              (MillerAttach.isOpenEmbedding_old.isOpenMap _ hGo) ⟨u, hgt, rfl⟩
          cases hv'eq
          exact not_lt_of_gt hvG (Metric.mem_ball.mp hv'B)
        have huB : u.val ∈ Metric.ball z.val ε := by
          rw [Metric.mem_ball]
          have hle : δ ≤ ε / 2 := min_le_left _ _
          linarith
        have : u ∈ Subtype.val ⁻¹' O := hball huB
        rw [hOeq] at this
        exact this
    exact ⟨interior (closure V), interior_closure_interior_closure V,
      interior_maximal subset_closure hVo hzV, interior_subset.trans hclV⟩
  | rem d =>
    obtain ⟨U, ε, s, hUo, hdU, hε, hs, hsle, hsub⟩ :=
      (MillerAttach.isOpen_iff.mp hWo).2 d hwW
    obtain ⟨U', hU'reg, hdU', hU'U⟩ :=
      (SemiregularSpace.isTopologicalBasis (X := D)).exists_subset_of_mem_open hdU hUo
    have hU'o : IsOpen U' := hU'reg ▸ isOpen_interior
    let V : Set (MillerAttach hCH D) := MillerAttach.collar (hCH := hCH) U' (ε / 2) (s / 2)
    have hVo : IsOpen V :=
      MillerAttach.isOpen_collar hU'o (half_pos hε) (half_pos hs) (by linarith)
    have hsub_int : interior (closure V) ⊆ MillerAttach.collar (hCH := hCH) U' ε s := by
      intro x hx
      cases x with
      | rem d' =>
        have hd' : d' ∈ interior (closure U') := by
          obtain ⟨G, hGcl, hGo, hd'G⟩ := mem_interior.mp hx
          have hpre : MillerAttach.rem ⁻¹' G ⊆ closure U' := by
            intro y hy
            have hcl : MillerAttach.rem y ∈ closure V := hGcl hy
            rwa [← MillerAttach.preimage_rem_closure_collar (hCH := hCH) (ε := ε / 2)
              (s := s / 2) (by linarith)]
          exact mem_interior.mpr ⟨MillerAttach.rem ⁻¹' G, hpre,
            hGo.preimage MillerAttach.continuous_rem, hd'G⟩
        rwa [hU'reg] at hd'
      | old z =>
        obtain ⟨hdist, n, k, hnU', hzb⟩ :=
          MillerAttach.old_mem_closure_collar (by linarith) (interior_subset hx)
        refine ⟨Metric.mem_ball.mpr (by linarith), n, k, hnU', ?_⟩
        change dist z.val _ < s * (MillerAttach.ann hCH).rad (Nat.pair n k)
        have hrad := (MillerAttach.ann hCH).rad_pos (Nat.pair n k)
        have hzb' : dist z.val _ ≤ s / 2 * (MillerAttach.ann hCH).rad (Nat.pair n k) :=
          Metric.mem_closedBall.mp hzb
        nlinarith
    exact ⟨interior (closure V), interior_closure_interior_closure V,
      interior_maximal subset_closure hVo hdU',
      hsub_int.trans ((MillerAttach.collar_mono hU'U le_rfl le_rfl).trans hsub)⟩

/-- Failure of `CountablyParacompactSpace` passes from `D` to `MillerAttach hCH D` via the closed
embedding `MillerAttach.rem`. -/
theorem millerAttach_not_countablyParacompactSpace (h : ¬CountablyParacompactSpace D) :
    ¬CountablyParacompactSpace (MillerAttach hCH D) :=
  fun _ ↦ h MillerAttach.isClosedEmbedding_rem.countablyParacompactSpace

/-- `MillerAttach hCH D` has cardinality `𝔠` whenever `#D ≤ 𝔠`. -/
theorem millerAttach_card_eq_continuum {D : Type}
    (hD : #D ≤ 𝔠) :
    #(MillerAttach hCH D) = 𝔠 := by
  have hM_le : #MillerBiconnectedSet ≤ 𝔠 := by
    have h1 : #MillerBiconnectedSet ≤ #MillerPlane.carrier := mk_subtype_le _
    have h2 : #MillerPlane.carrier ≤ #(ℝ × ℝ) := mk_subtype_le _
    have h3 : #(ℝ × ℝ) = 𝔠 := by
      rw [mk_prod, mk_real, lift_id, mul_eq_self aleph0_le_continuum]
    exact h1.trans (h2.trans h3.le)
  have hM_ge : 𝔠 ≤ #MillerBiconnectedSet := by
    let _ : Nontrivial MillerBiconnectedSet := MillerBiconnectedSet.nontrivial hCH
    let _ : PreconnectedSpace MillerBiconnectedSet :=
      (MillerBiconnectedSet.connectedSpace hCH).toPreconnectedSpace
    obtain ⟨x₀, x₁, hne⟩ := exists_pair_ne MillerBiconnectedSet
    let d : ℝ := dist x₀ x₁
    have hd : 0 < d := dist_pos.mpr hne
    have hcont : Continuous (fun y : MillerBiconnectedSet ↦ dist x₀ y) :=
      continuous_const.dist continuous_id
    have hsub : Icc 0 d ⊆ range (fun y : MillerBiconnectedSet ↦ dist x₀ y) :=
      (isPreconnected_range hcont).Icc_subset ⟨x₀, dist_self x₀⟩ ⟨x₁, rfl⟩
    have hIcc : #(Icc (0 : ℝ) d) = 𝔠 := mk_Icc_real hd
    exact hIcc.ge.trans ((mk_le_mk_of_subset hsub).trans mk_range_le)
  have hP_eq : #(Punctured hCH) = 𝔠 := by
    have hle : #(Punctured hCH) ≤ 𝔠 := (mk_subtype_le _).trans hM_le
    have hadd : #(Punctured hCH) + 1 = #MillerBiconnectedSet := by
      have e : Punctured hCH ⊕ Unit ≃ MillerBiconnectedSet :=
        { toFun := Sum.elim Subtype.val (fun _ ↦ millerOffSeedPoint hCH)
          invFun := fun x ↦ if hx : x = millerOffSeedPoint hCH then .inr () else .inl ⟨x, hx⟩
          left_inv := by
            rintro (⟨x, hx⟩ | ⟨⟩)
            · simp [hx]
            · simp
          right_inv := fun x ↦ by
            by_cases hx : x = millerOffSeedPoint hCH <;> simp [hx] }
      simpa using mk_congr e
    have hge : 𝔠 ≤ #(Punctured hCH) := by
      by_contra hlt
      push Not at hlt
      have h1 : #(Punctured hCH) + 1 < 𝔠 :=
        add_lt_of_lt aleph0_le_continuum hlt (one_lt_aleph0.trans_le aleph0_le_continuum)
      rw [hadd] at h1
      exact not_lt_of_ge hM_ge h1
    exact le_antisymm hle hge
  have hEquiv : MillerAttach hCH D ≃ Punctured hCH ⊕ D :=
    { toFun := fun w ↦ match w with | .old z => .inl z | .rem d => .inr d
      invFun := Sum.elim MillerAttach.old MillerAttach.rem
      left_inv := fun w ↦ by cases w <;> rfl
      right_inv := fun w ↦ by cases w <;> rfl }
  rw [mk_congr hEquiv, mk_sum, lift_id, lift_id, hP_eq]
  exact le_antisymm ((add_le_add_right hD 𝔠).trans (by rw [add_eq_self aleph0_le_continuum]))
    le_self_add

end MillerAttachGeneral

/-! ### Part 2: Concrete instantiations for the 5 Miller attachment spaces -/

section MillerSpaces

variable (hCH : continuum.{0} = aleph 1)

-- 1. MillerArensFort
theorem millerArensFort_card : #(MillerArensFort hCH) = 𝔠 :=
  millerAttach_card_eq_continuum (mk_le_aleph0.trans aleph0_le_continuum)

theorem millerArensFort_separableSpace : SeparableSpace (MillerArensFort hCH) :=
  millerAttach_separableSpace

theorem millerArensFort_hasCountableDispersionSet :
    HasCountableDispersionSet (MillerArensFort hCH) := by
  let _ : ScatteredSpace ArensFort := ArensFort.scatteredSpace
  let _ : TotallyDisconnectedSpace ArensFort := inferInstance
  exact millerAttach_hasCountableDispersionSet

theorem millerArensFort_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace (MillerArensFort hCH) :=
  millerAttach_not_sequentiallyDiscreteSpace

theorem millerArensFort_not_sequentialSpace : ¬SequentialSpace (MillerArensFort hCH) :=
  millerAttach_not_sequentialSpace ArensFort.not_sequentialSpace

theorem millerArensFort_countablyTightSpace : CountablyTightSpace (MillerArensFort hCH) := by
  let _ : CountablyTightSpace ArensFort := ⟨fun A _ hx ↦ ⟨A, Subset.rfl, Set.to_countable A, hx⟩⟩
  exact millerAttach_countablyTightSpace

-- 2. MillerArensSquare
theorem millerArensSquare_secondCountableTopology :
    SecondCountableTopology (MillerArensSquare hCH) :=
  millerAttach_secondCountableTopology

theorem millerArensSquare_hasCountableDispersionSet :
    HasCountableDispersionSet (MillerArensSquare hCH) :=
  millerAttach_hasCountableDispersionSet

theorem millerArensSquare_not_pseudocompactSpace :
    ¬PseudocompactSpace (MillerArensSquare hCH) :=
  millerAttach_not_pseudocompactSpace

theorem millerArensSquare_not_sigmaCompactSpace :
    ¬SigmaCompactSpace (MillerArensSquare hCH) := by
  let _ : Nonempty ArensSquare := ⟨ArensSquare.p₁⟩
  exact millerAttach_not_sigmaCompactSpace

theorem millerArensSquare_semiregularSpace : SemiregularSpace (MillerArensSquare hCH) :=
  millerAttach_semiregularSpace

-- 3. MillerScottArens
theorem millerScottArens_secondCountableTopology :
    SecondCountableTopology (MillerScottArens hCH) :=
  millerAttach_secondCountableTopology

theorem millerScottArens_hasCountableDispersionSet :
    HasCountableDispersionSet (MillerScottArens hCH) :=
  millerAttach_hasCountableDispersionSet

theorem millerScottArens_not_pseudocompactSpace :
    ¬PseudocompactSpace (MillerScottArens hCH) :=
  millerAttach_not_pseudocompactSpace

theorem millerScottArens_not_sigmaCompactSpace :
    ¬SigmaCompactSpace (MillerScottArens hCH) := by
  have : Nonempty ScottArensSquare := by
    by_contra h
    rw [not_nonempty_iff] at h
    exact ScottArensSquare.not_functionallyHausdorffSpace inferInstance
  exact millerAttach_not_sigmaCompactSpace

theorem millerScottArens_semiregularSpace : SemiregularSpace (MillerScottArens hCH) :=
  millerAttach_semiregularSpace

-- 4. MillerMADPsi
theorem millerMADPsi_separableSpace : SeparableSpace (MillerMADPsi hCH) :=
  millerAttach_separableSpace

theorem millerMADPsi_firstCountableTopology : FirstCountableTopology (MillerMADPsi hCH) :=
  millerAttach_firstCountableTopology

theorem millerMADPsi_hasCountableDispersionSet :
    HasCountableDispersionSet (MillerMADPsi hCH) :=
  millerAttach_hasCountableDispersionSet

theorem millerMADPsi_not_pseudocompactSpace : ¬PseudocompactSpace (MillerMADPsi hCH) :=
  millerAttach_not_pseudocompactSpace

theorem millerMADPsi_not_countablyParacompactSpace :
    ¬CountablyParacompactSpace (MillerMADPsi hCH) :=
  millerAttach_not_countablyParacompactSpace MADPsiSpace.not_countablyParacompactSpace

-- 5. MillerFranklinPower
theorem millerFranklinPower_separableSpace : SeparableSpace (MillerFranklinPower hCH) :=
  millerAttach_separableSpace

theorem millerFranklinPower_firstCountableTopology :
    FirstCountableTopology (MillerFranklinPower hCH) := by
  let _ : FirstCountableTopology (ℕ → FranklinRajagopalan) :=
    FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq
      (towerNumber_eq_aleph_one_of_continuum_eq hCH)
  exact millerAttach_firstCountableTopology

theorem millerFranklinPower_hasCountableDispersionSet :
    HasCountableDispersionSet (MillerFranklinPower hCH) :=
  millerAttach_hasCountableDispersionSet

theorem millerFranklinPower_not_limitPointCompact :
    ¬(∀ s : Set (MillerFranklinPower hCH), s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  millerAttach_not_limitPointCompact

end MillerSpaces

/-! ### Part 3: General theorems for `UltrafilterCorkscrewTree B` -/

section UltrafilterCorkscrewTreeGeneral

variable {B : Type} [TopologicalSpace B]

/-- `UltrafilterCorkscrewTree B` has a countable dispersion set whenever `B` is totally
disconnected: removing `range apex` leaves a totally disconnected subspace. -/
theorem uct_hasCountableDispersionSet [TotallyDisconnectedSpace B] :
    HasCountableDispersionSet (UltrafilterCorkscrewTree B) := by
  refine ⟨UltrafilterCorkscrewTree.apex '' Set.univ,
    (Set.countable_univ.image _),
    UltrafilterCorkscrewTree.isTotallyDisconnected_compl_apex Filter.univ_mem⟩

/-- Helper: every `chart 1 p` is an ordinary point of `HalfCorkscrew`. -/
private theorem chart_one_ne_neg (p : UltrafilterPlank) : chart 1 p ≠ .neg := by
  intro h; cases h

private theorem chart_one_ne_topPt (p : UltrafilterPlank) (n : ℕ) : chart 1 p ≠ topPt n := by
  intro h
  have hslot : slot 1 p = slot 0 (UltrafilterPlank.mkNat OnePoint.infty n) :=
    (HalfCorkscrew.point.inj h).1
  have hp : p = UltrafilterPlank.mkNat OnePoint.infty n := (HalfCorkscrew.point.inj h).2
  subst hp
  simp [slot, UltrafilterPlank.mkNat, UltrafilterPlank.H, UltrafilterPlank.K] at hslot

/-- Wrap `chart 1 p` as an element of `HalfCorkscrew.Ord`. -/
private def ordChart1 (p : UltrafilterPlank) : HalfCorkscrew.Ord :=
  ⟨chart 1 p, chart_one_ne_neg p, chart_one_ne_topPt p⟩

/-- `UltrafilterCorkscrewTree B` fails the countable chain condition: successor ordinals in level 1
generate `ℵ₁` pairwise disjoint nonempty open subtrees. -/
theorem uct_not_countableChainCondition :
    ¬(∀ S : Set (Set (UltrafilterCorkscrewTree B)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let pt (a : OmegaOne) : HalfCorkscrew.Ord :=
    ordChart1 (UltrafilterPlank.mkNat (OnePoint.some (Order.succ a)) 0)
  have hpt_inj : Function.Injective pt := by
    intro a b hab
    have h1 : chart 1 (UltrafilterPlank.mkNat (OnePoint.some (Order.succ a)) 0) =
        chart 1 (UltrafilterPlank.mkNat (OnePoint.some (Order.succ b)) 0) :=
      congrArg Subtype.val hab
    have h2 := chart_injective 1 h1
    have h3 : OnePoint.some (Order.succ a) = OnePoint.some (Order.succ b) :=
      congrArg (fun x : UltrafilterPlank ↦ x.val.1) h2
    exact Order.succ_injective (Option.some.inj h3)
  have hisOpen_pt (a : OmegaOne) : IsOpen ({(pt a).val} : Set HalfCorkscrew) := by
    rw [HalfCorkscrew.isOpen_iff]
    refine ⟨fun k ↦ ?_, fun h ↦ ((pt a).property.1 h.symm).elim⟩
    by_cases hk : k = 1
    · subst hk
      have hpre : chart 1 ⁻¹' {(pt a).val} =
          {UltrafilterPlank.mkNat (OnePoint.some (Order.succ a)) 0} := by
        ext y
        simp only [mem_preimage, mem_singleton_iff, pt, ordChart1]
        exact (chart_injective 1).eq_iff
      rw [hpre]
      have h1 : IsOpen ({OnePoint.some (Order.succ a)} : Set (OnePoint OmegaOne)) := by
        have hIoo : ({OnePoint.some (Order.succ a)} : Set (OnePoint OmegaOne)) =
            OnePoint.some '' Ioo a (Order.succ (Order.succ a)) := by
          ext x
          cases x with
          | infty => simp
          | coe c =>
            simp only [mem_singleton_iff, mem_image, mem_Ioo, OnePoint.coe_eq_coe]
            constructor
            · rintro rfl
              exact ⟨Order.succ a, ⟨Order.lt_succ a, Order.lt_succ (Order.succ a)⟩, rfl⟩
            · rintro ⟨_, ⟨h1, h2⟩, rfl⟩
              exact le_antisymm (Order.lt_succ_iff.mp h2) (Order.succ_le_of_lt h1)
        rw [hIoo]
        exact OnePoint.isOpenEmbedding_coe.isOpenMap _ isOpen_Ioo
      have h2 : IsOpen ({UltrafilterNat.ofNat 0} : Set UltrafilterNat) :=
        UltrafilterNat.isOpen_singleton_ofNat 0
      have heq :
          ({UltrafilterPlank.mkNat (OnePoint.some (Order.succ a)) 0} : Set UltrafilterPlank) =
          Subtype.val ⁻¹'
            ({OnePoint.some (Order.succ a)} ×ˢ {UltrafilterNat.ofNat 0}) := by
        ext ⟨⟨x, u⟩, _⟩
        simp [UltrafilterPlank.mkNat, Subtype.ext_iff]
      rw [heq]
      exact (h1.prod h2).preimage continuous_subtypeVal
    · have hemp : chart k ⁻¹' {(pt a).val} = ∅ := by
        ext y
        simp only [mem_preimage, mem_singleton_iff, mem_empty_iff_false, iff_false, pt, ordChart1]
        intro h
        have hslot := (HalfCorkscrew.point.inj h).1
        have hy := (HalfCorkscrew.point.inj h).2
        subst hy
        have hnotH :
            UltrafilterPlank.mkNat (OnePoint.some (Order.succ a)) 0 ∉ UltrafilterPlank.H := by
          simp [UltrafilterPlank.mkNat, UltrafilterPlank.H]
        have hnotK :
            UltrafilterPlank.mkNat (OnePoint.some (Order.succ a)) 0 ∉ UltrafilterPlank.K := by
          simp [UltrafilterPlank.mkNat, UltrafilterPlank.K]
        simp only [slot, hnotH, hnotK, ↓reduceIte] at hslot
        exact hk hslot
      rw [hemp]
      exact isOpen_empty
  let rootPt (a : OmegaOne) : UltrafilterCorkscrewTree B := .child (.apex 0) (pt a)
  let U (a : OmegaOne) : Set (UltrafilterCorkscrewTree B) :=
    UltrafilterCorkscrewTree.descHull {rootPt a} (fun _ ↦ (range topPt)ᶜ)
  have hU_mem (a : OmegaOne) : rootPt a ∈ U a :=
    UltrafilterCorkscrewTree.subset_descHull _ _ rfl
  have hU_open (a : OmegaOne) : IsOpen (U a) := by
    rw [UltrafilterCorkscrewTree.isOpen_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have hemp : UltrafilterCorkscrewTree.base ⁻¹' U a = ∅ := by
        ext b
        simp only [mem_preimage, mem_empty_iff_false, iff_false, U]
        rw [UltrafilterCorkscrewTree.base_mem_descHull_iff]
        rintro h; cases h
      rw [hemp]; exact isOpen_empty
    · by_cases hw : w ∈ U a
      · have hpre : UltrafilterCorkscrewTree.copy w ⁻¹' U a = (range topPt)ᶜ := by
          ext x
          rw [UltrafilterCorkscrewTree.mem_copy_preimage, mem_compl_iff, mem_range]
          constructor
          · rintro (⟨rfl, _⟩ | ⟨n, rfl, hn⟩ | ⟨p, rfl, _⟩)
            · rintro ⟨n, hn⟩; exact topPt_ne_neg n hn
            · rw [UltrafilterCorkscrewTree.apex_mem_descHull_iff] at hn
              cases hn
            · rintro ⟨n, hn⟩; exact p.property.2 n hn.symm
          · intro hx
            rcases UltrafilterCorkscrewTree.halfCorkscrew_cases x with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
            · exact Or.inl ⟨rfl, hw⟩
            · exact (hx ⟨n, rfl⟩).elim
            · exact Or.inr (Or.inr ⟨p, rfl,
                UltrafilterCorkscrewTree.child_mem_descHull hw
                  (by rintro ⟨n, hn⟩; exact p.property.2 n hn.symm)⟩)
        rw [hpre]
        simpa [topPts] using (isClosed_topPts Set.univ).isOpen_compl
      · by_cases hw0 : w = .apex 0
        · subst hw0
          have hpre : UltrafilterCorkscrewTree.copy (.apex 0) ⁻¹' U a = {(pt a).val} := by
            ext x
            rw [UltrafilterCorkscrewTree.mem_copy_preimage, mem_singleton_iff]
            constructor
            · rintro (⟨rfl, hmem⟩ | ⟨n, rfl, hmem⟩ | ⟨p, rfl, hmem⟩)
              · exact (hw hmem).elim
              · rw [UltrafilterCorkscrewTree.apex_mem_descHull_iff] at hmem; cases hmem
              · rw [UltrafilterCorkscrewTree.child_mem_descHull_iff] at hmem
                rcases hmem with h1 | ⟨h2, _⟩
                · exact congrArg Subtype.val (UltrafilterCorkscrewTree.child.inj h1).2
                · exact (hw h2).elim
            · rintro rfl
              exact Or.inr (Or.inr ⟨pt a, rfl, hU_mem a⟩)
          rw [hpre]
          exact hisOpen_pt a
        · have hemp : UltrafilterCorkscrewTree.copy w ⁻¹' U a = ∅ := by
            ext x
            rw [UltrafilterCorkscrewTree.mem_copy_preimage, mem_empty_iff_false, iff_false]
            rintro (⟨_, hmem⟩ | ⟨n, _, hmem⟩ | ⟨p, _, hmem⟩)
            · exact hw hmem
            · rw [UltrafilterCorkscrewTree.apex_mem_descHull_iff] at hmem; cases hmem
            · rw [UltrafilterCorkscrewTree.child_mem_descHull_iff] at hmem
              rcases hmem with h1 | ⟨h2, _⟩
              · exact hw0 (UltrafilterCorkscrewTree.child.inj h1).1
              · exact hw h2
          rw [hemp]; exact isOpen_empty
  have hU_disj : Pairwise fun a b ↦ Disjoint (U a) (U b) := by
    intro a b hab
    rw [Set.disjoint_left]
    intro z hza hzb
    induction z with
    | apex n =>
      rw [UltrafilterCorkscrewTree.apex_mem_descHull_iff] at hza; cases hza
    | base x =>
      rw [UltrafilterCorkscrewTree.base_mem_descHull_iff] at hza; cases hza
    | child w p ih =>
      rw [UltrafilterCorkscrewTree.child_mem_descHull_iff] at hza hzb
      rcases hza with h1 | ⟨h1, _⟩ <;> rcases hzb with h2 | ⟨h2, _⟩
      · have hp1 := (UltrafilterCorkscrewTree.child.inj h1).2
        have hp2 := (UltrafilterCorkscrewTree.child.inj h2).2
        exact hab (hpt_inj (hp1.symm.trans hp2))
      · have hw1 := (UltrafilterCorkscrewTree.child.inj h1).1
        rw [hw1, UltrafilterCorkscrewTree.apex_mem_descHull_iff] at h2; cases h2
      · have hw2 := (UltrafilterCorkscrewTree.child.inj h2).1
        rw [hw2, UltrafilterCorkscrewTree.apex_mem_descHull_iff] at h1; cases h1
      · exact ih h1 h2
  have hU_inj : Function.Injective U := by
    intro a b hab
    by_contra hne
    exact Set.disjoint_left.mp (hU_disj hne) (hU_mem a) (hab ▸ hU_mem a)
  have hcnt := hccc (range U)
    (by rintro _ ⟨a, rfl⟩; exact ⟨hU_open a, ⟨rootPt a, hU_mem a⟩⟩)
    (by rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne; exact hU_disj fun h ↦ hne (congrArg U h))
  have hcnt' : Countable OmegaOne := by
    have huniv_cnt : (Set.univ : Set OmegaOne).Countable := by
      have hpre : U ⁻¹' range U = Set.univ := eq_univ_of_forall fun a ↦ mem_range_self a
      rw [← hpre]
      exact hcnt.preimage hU_inj
    exact countable_univ_iff.mp huniv_cnt
  exact not_countable_iff.mpr (inferInstance : Uncountable OmegaOne) hcnt'

/-- Continuous embedding of `OnePoint OmegaOne` into `UltrafilterCorkscrewTree B` via level 1. -/
private def embOnePoint (B : Type) : OnePoint OmegaOne → UltrafilterCorkscrewTree B :=
  fun x ↦ UltrafilterCorkscrewTree.copy (.apex 0) (chart 1 (UltrafilterPlank.mkNat x 0))

private theorem continuous_embOnePoint (B : Type) [TopologicalSpace B] :
    Continuous (embOnePoint B) := by
  have hmk : Continuous (fun x : OnePoint OmegaOne ↦ UltrafilterPlank.mkNat x 0) :=
    Continuous.subtype_mk (continuous_id.prodMk continuous_const) _
  exact (UltrafilterCorkscrewTree.continuous_copy (.apex 0)).comp ((continuous_chart 1).comp hmk)

private theorem injective_embOnePoint (B : Type) : Function.Injective (embOnePoint B) := by
  intro x y h
  have h1 : UltrafilterCorkscrewTree.child (B := B) (.apex 0)
        (ordChart1 (UltrafilterPlank.mkNat x 0)) =
      UltrafilterCorkscrewTree.child (B := B) (.apex 0)
        (ordChart1 (UltrafilterPlank.mkNat y 0)) := by
    have hx : embOnePoint B x =
        UltrafilterCorkscrewTree.child (B := B) (.apex 0)
          (ordChart1 (UltrafilterPlank.mkNat x 0)) :=
      UltrafilterCorkscrewTree.copy_ord (B := B) (.apex 0)
        (ordChart1 (UltrafilterPlank.mkNat x 0))
    have hy : embOnePoint B y =
        UltrafilterCorkscrewTree.child (B := B) (.apex 0)
          (ordChart1 (UltrafilterPlank.mkNat y 0)) :=
      UltrafilterCorkscrewTree.copy_ord (B := B) (.apex 0)
        (ordChart1 (UltrafilterPlank.mkNat y 0))
    exact hx.symm.trans (h.trans hy)
  have h2 : chart 1 (UltrafilterPlank.mkNat x 0) = chart 1 (UltrafilterPlank.mkNat y 0) :=
    congrArg Subtype.val (UltrafilterCorkscrewTree.child.inj h1).2
  have h3 := chart_injective 1 h2
  exact congrArg (fun p : UltrafilterPlank ↦ p.val.1) h3

/-- `UltrafilterCorkscrewTree B` is not countably tight whenever `B` is Hausdorff: the embedded
copy of `OnePoint OmegaOne` witnesses failure of countable tightness at `∞`. -/
theorem uct_not_countablyTightSpace [T2Space B] :
    ¬CountablyTightSpace (UltrafilterCorkscrewTree B) := by
  let _ : T2Space (UltrafilterCorkscrewTree B) := UltrafilterCorkscrewTree.t2Space
  intro hct
  let A : Set (UltrafilterCorkscrewTree B) :=
    embOnePoint B '' (range (OnePoint.some : OmegaOne → OnePoint OmegaOne))
  have hinf_cl :
      (OnePoint.infty : OnePoint OmegaOne) ∈
        closure (range (OnePoint.some : OmegaOne → OnePoint OmegaOne)) := by
    rw [mem_closure_iff]
    intro U hUo hinfU
    rw [OnePoint.isOpen_iff_of_mem hinfU] at hUo
    have hnot : U ∩ range (OnePoint.some : OmegaOne → OnePoint OmegaOne) ≠ ∅ := by
      intro hemp
      have hsub : range (OnePoint.some : OmegaOne → OnePoint OmegaOne) ⊆ Uᶜ := by
        intro x hx hxU; exact Set.eq_empty_iff_forall_notMem.mp hemp x ⟨hxU, hx⟩
      have hpre : (OnePoint.some : OmegaOne → OnePoint OmegaOne) ⁻¹' Uᶜ = Set.univ :=
        eq_univ_of_forall fun a ↦ hsub ⟨a, rfl⟩
      have : CompactSpace OmegaOne := by
        rw [← isCompact_univ_iff, ← hpre]
        exact hUo.2
      exact OmegaOne.not_compactSpace inferInstance
    obtain ⟨x, hxU, hxR⟩ := Set.ne_empty_iff_nonempty.mp hnot
    exact ⟨x, hxU, hxR⟩
  have hmem_cl : embOnePoint B OnePoint.infty ∈ closure A :=
    image_closure_subset_closure_image (continuous_embOnePoint B) ⟨OnePoint.infty, hinf_cl, rfl⟩
  obtain ⟨C, hCA, hCcnt, hmemC⟩ := hct.out A (embOnePoint B OnePoint.infty) hmem_cl
  have hpre : ∀ z : C, ∃ a : OmegaOne, embOnePoint B (OnePoint.some a) = z.val := by
    intro z
    obtain ⟨_, ⟨a, rfl⟩, ha⟩ := hCA z.property
    exact ⟨a, ha⟩
  choose idx hidx using hpre
  have : Countable C := hCcnt.to_subtype
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range idx)
  have hIic_comp : IsCompact (Iic β) := by
    rw [← isClosed_Iic.closure_eq]
    exact OmegaOne.omegaBounded (Iic β) (OmegaOne.countable_Iic β)
  let K : Set (OnePoint OmegaOne) := OnePoint.some '' Iic β
  have hKcomp : IsCompact K := hIic_comp.image OnePoint.continuous_coe
  have hFclosed : IsClosed (embOnePoint B '' K) :=
    (hKcomp.image (continuous_embOnePoint B)).isClosed
  have hCsub : C ⊆ embOnePoint B '' K := by
    intro z hz
    refine ⟨OnePoint.some (idx ⟨z, hz⟩), ⟨idx ⟨z, hz⟩, hβ (mem_range_self _), rfl⟩, hidx ⟨z, hz⟩⟩
  have hinfF : embOnePoint B OnePoint.infty ∈ embOnePoint B '' K :=
    closure_minimal hCsub hFclosed hmemC
  obtain ⟨x, ⟨a, -, rfl⟩, heq⟩ := hinfF
  exact OnePoint.coe_ne_infty a (injective_embOnePoint B heq)

/-- `UltrafilterCorkscrewTree B` is never sequentially discrete: `OnePoint OmegaOne` embeds
continuously and injectively, and contains a nontrivial convergent sequence. -/
theorem uct_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace (UltrafilterCorkscrewTree B) := by
  intro hsd
  let seq : ℕ → OmegaOne := fun n ↦ Order.succ^[n] (⊥ : OmegaOne)
  have hseq_strict : StrictMono seq := by
    refine strictMono_nat_of_lt_succ fun n ↦ ?_
    simp only [seq, Function.iterate_succ_apply']
    exact Order.lt_succ _
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range seq)
  have hne_ub : (upperBounds (range seq)).Nonempty := ⟨β, hβ⟩
  let ω₀ : OmegaOne :=
    WellFounded.min (wellFounded_lt (α := OmegaOne)) (upperBounds (range seq)) hne_ub
  have hω₀_ub : ω₀ ∈ upperBounds (range seq) :=
    WellFounded.min_mem (wellFounded_lt (α := OmegaOne)) (upperBounds (range seq)) hne_ub
  have hseq_lt : ∀ n : ℕ, seq n < ω₀ := fun n ↦
    lt_of_lt_of_le (hseq_strict (Nat.lt_succ_self n)) (hω₀_ub (mem_range_self (n + 1)))
  have hseq_tend : Tendsto seq atTop (𝓝 ω₀) := by
    refine tendsto_order.mpr ⟨fun a ha ↦ ?_,
      fun b hb ↦ Eventually.of_forall fun n ↦ (hseq_lt n).trans hb⟩
    have hnotub : a ∉ upperBounds (range seq) := fun h ↦
      WellFounded.not_lt_min (wellFounded_lt (α := OmegaOne)) (upperBounds (range seq)) h ha
    simp only [upperBounds, mem_ofPred_eq, not_forall, not_le] at hnotub
    obtain ⟨_, ⟨N, rfl⟩, hN⟩ := hnotub
    exact eventually_atTop.mpr ⟨N, fun n hn ↦ hN.trans_le (hseq_strict.monotone hn)⟩
  have htend : Tendsto (fun n ↦ embOnePoint B (OnePoint.some (seq n))) atTop
      (𝓝 (embOnePoint B (OnePoint.some ω₀))) :=
    ((continuous_embOnePoint B).comp OnePoint.continuous_coe).tendsto ω₀ |>.comp hseq_tend
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hsd.eventually_eq_of_tendsto
    (fun n ↦ embOnePoint B (OnePoint.some (seq n)))
    (embOnePoint B (OnePoint.some ω₀)) htend)
  have heq : seq N = ω₀ := Option.some.inj (injective_embOnePoint B (hN N le_rfl))
  exact ne_of_lt (hseq_lt N) heq

/-- `UltrafilterCorkscrewTree B` is always meagre (never of second category): every finite-depth
truncation `{x | x.depth ≤ k}` is closed and nowhere dense. -/
theorem uct_not_secondCategory : ¬¬IsMeagre (Set.univ : Set (UltrafilterCorkscrewTree B)) := by
  rw [not_not]
  let D (k : ℕ) : Set (UltrafilterCorkscrewTree B) := {x | x.depth ≤ k}
  have huniv : (Set.univ : Set (UltrafilterCorkscrewTree B)) = ⋃ k : ℕ, D k := by
    ext x
    simp only [D, mem_univ, mem_iUnion, mem_ofPred_eq, true_iff]
    exact ⟨x.depth, le_rfl⟩
  have hDclosed (k : ℕ) : IsClosed (D k) := by
    rw [UltrafilterCorkscrewTree.isClosed_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have : UltrafilterCorkscrewTree.base ⁻¹' D k = Set.univ :=
        eq_univ_of_forall fun _ ↦ Nat.zero_le k
      rw [this]; exact isClosed_univ
    · by_cases hlt : w.depth < k
      · have : UltrafilterCorkscrewTree.copy w ⁻¹' D k = Set.univ := by
          refine eq_univ_of_forall fun x ↦ ?_
          rw [UltrafilterCorkscrewTree.mem_copy_preimage]
          rcases UltrafilterCorkscrewTree.halfCorkscrew_cases x with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
          · exact Or.inl ⟨rfl, hlt.le⟩
          · exact Or.inr (Or.inl ⟨n, rfl, Nat.zero_le k⟩)
          · exact Or.inr (Or.inr ⟨p, rfl, hlt⟩)
        rw [this]; exact isClosed_univ
      · by_cases heq : w.depth = k
        · have : UltrafilterCorkscrewTree.copy w ⁻¹' D k =
              {HalfCorkscrew.neg} ∪ topPts Set.univ := by
            ext x
            rw [UltrafilterCorkscrewTree.mem_copy_preimage, mem_union, mem_singleton_iff]
            constructor
            · rintro (⟨rfl, _⟩ | ⟨n, rfl, _⟩ | ⟨p, rfl, hp⟩)
              · exact Or.inl rfl
              · exact Or.inr ⟨n, trivial, rfl⟩
              · change w.depth + 1 ≤ k at hp; omega
            · rintro (rfl | ⟨n, -, rfl⟩)
              · exact Or.inl ⟨rfl, heq.le⟩
              · exact Or.inr (Or.inl ⟨n, rfl, Nat.zero_le k⟩)
          rw [this]; exact isClosed_singleton.union (isClosed_topPts Set.univ)
        · have hgt : k < w.depth := lt_of_le_of_ne (not_lt.mp hlt) (Ne.symm heq)
          have : UltrafilterCorkscrewTree.copy w ⁻¹' D k = topPts Set.univ := by
            ext x
            rw [UltrafilterCorkscrewTree.mem_copy_preimage]
            constructor
            · rintro (⟨_, hw⟩ | ⟨n, rfl, _⟩ | ⟨p, _, hp⟩)
              · change w.depth ≤ k at hw; omega
              · exact ⟨n, trivial, rfl⟩
              · change w.depth + 1 ≤ k at hp; omega
            · rintro ⟨n, -, rfl⟩
              exact Or.inr (Or.inl ⟨n, rfl, Nat.zero_le k⟩)
          rw [this]; exact isClosed_topPts Set.univ
  have hDnowhere (k : ℕ) : IsNowhereDense (D k) := by
    rw [IsNowhereDense, (hDclosed k).closure_eq, eq_empty_iff_forall_notMem]
    intro x hx
    obtain ⟨U, hUsub, hUo, hxU⟩ := mem_interior.mp hx
    have hstep : ∀ y ∈ U, ∃ p : HalfCorkscrew.Ord, UltrafilterCorkscrewTree.child y p ∈ U := by
      intro y hy
      have hpre_open : IsOpen (UltrafilterCorkscrewTree.copy y ⁻¹' U) :=
        (UltrafilterCorkscrewTree.isOpen_iff.mp hUo).2 y
      have hneg : HalfCorkscrew.neg ∈ UltrafilterCorkscrewTree.copy y ⁻¹' U := by
        rw [mem_preimage, UltrafilterCorkscrewTree.copy_neg]; exact hy
      obtain ⟨N, _, hN⟩ := exists_tail_subset_of_isOpen hpre_open hneg
      have hp_not_top : ∀ n : ℕ,
          chart (N + 2) (UltrafilterPlank.mkNat (OnePoint.some (⊥ : OmegaOne)) 0) ≠ topPt n := by
        intro n hn
        have hy' := (HalfCorkscrew.point.inj hn).2
        have h1 : OnePoint.some (⊥ : OmegaOne) = OnePoint.infty :=
          congrArg (fun q : UltrafilterPlank ↦ q.val.1) hy'
        exact OnePoint.coe_ne_infty ⊥ h1
      let p : HalfCorkscrew.Ord :=
        ⟨chart (N + 2) (UltrafilterPlank.mkNat (OnePoint.some (⊥ : OmegaOne)) 0),
          ⟨(fun h ↦ by cases h), hp_not_top⟩⟩
      have hp_tail : p.val ∈ tail N := by
        refine Or.inr ⟨N + 2, by omega,
          UltrafilterPlank.mkNat (OnePoint.some (⊥ : OmegaOne)) 0, rfl⟩
      refine ⟨p, ?_⟩
      have hmem : UltrafilterCorkscrewTree.copy y p.val ∈ U := hN hp_tail
      rwa [UltrafilterCorkscrewTree.copy_ord] at hmem
    have hclimb : ∀ m : ℕ, ∃ y ∈ U, y.depth = x.depth + m := by
      intro m
      induction m with
      | zero => exact ⟨x, hxU, by simp⟩
      | succ m ih =>
        obtain ⟨y, hyU, hydep⟩ := ih
        obtain ⟨p, hpU⟩ := hstep y hyU
        exact ⟨.child y p, hpU, by change y.depth + 1 = _; omega⟩
    obtain ⟨y, hyU, hydep⟩ := hclimb (k + 1)
    have hyle : y.depth ≤ k := hUsub hyU
    omega
  rw [huniv, isMeagre_iff_countable_union_isNowhereDense]
  exact ⟨range D, fun s hs ↦ by rcases hs with ⟨k, rfl⟩; exact hDnowhere k,
    countable_range D, by rw [sUnion_range]⟩

/-- Base-point case of semiregularity for `UltrafilterCorkscrewTree B`. -/
private theorem uct_semiregular_base {W : Set (UltrafilterCorkscrewTree B)} (hWo : IsOpen W)
    {b : B} (hxW : UltrafilterCorkscrewTree.base b ∈ W) :
    ∃ t ∈ {s : Set (UltrafilterCorkscrewTree B) | interior (closure s) = s},
      UltrafilterCorkscrewTree.base b ∈ t ∧ t ⊆ W := by
  let U_B : Set B := UltrafilterCorkscrewTree.base ⁻¹' W
  have hUBo : IsOpen U_B := (UltrafilterCorkscrewTree.isOpen_iff.mp hWo).1
  have hbUB : b ∈ U_B := hxW
  have hN_ex (w : UltrafilterCorkscrewTree B) (hw : w ∈ W) :
      ∃ N : ℕ, 2 ≤ N ∧ tail N ⊆ UltrafilterCorkscrewTree.copy w ⁻¹' W := by
    have hopen : IsOpen (UltrafilterCorkscrewTree.copy w ⁻¹' W) :=
      (UltrafilterCorkscrewTree.isOpen_iff.mp hWo).2 w
    have hneg : HalfCorkscrew.neg ∈ UltrafilterCorkscrewTree.copy w ⁻¹' W := by
      rw [mem_preimage, UltrafilterCorkscrewTree.copy_neg]; exact hw
    exact exists_tail_subset_of_isOpen hopen hneg
  classical
  let N (w : UltrafilterCorkscrewTree B) : ℕ :=
    if hw : w ∈ W then (hN_ex w hw).choose else 2
  have hN_ge (w : UltrafilterCorkscrewTree B) : 2 ≤ N w := by
    by_cases hw : w ∈ W
    · simp only [N, dite_eq_left hw]; exact (hN_ex w hw).choose_spec.1
    · simp only [N, dite_eq_right hw]; exact le_rfl
  have hN_sub {w : UltrafilterCorkscrewTree B} (hw : w ∈ W) :
      tail (N w) ⊆ UltrafilterCorkscrewTree.copy w ⁻¹' W := by
    simp only [N, dite_eq_left hw]; exact (hN_ex w hw).choose_spec.2
  let U : Set (UltrafilterCorkscrewTree B) :=
    UltrafilterCorkscrewTree.descHull (UltrafilterCorkscrewTree.base '' U_B)
      (fun w ↦ openTail (N w + 2))
  have hU_sub_W : U ⊆ W := by
    intro z hz
    induction z with
    | apex n =>
      rw [UltrafilterCorkscrewTree.apex_mem_descHull_iff] at hz
      obtain ⟨_, _, h⟩ := hz; cases h
    | base c =>
      rw [UltrafilterCorkscrewTree.base_mem_descHull_iff] at hz
      obtain ⟨c', hc', hcc'⟩ := hz
      exact UltrafilterCorkscrewTree.base_injective hcc' ▸ hc'
    | child w p ih =>
      rw [UltrafilterCorkscrewTree.child_mem_descHull_iff] at hz
      rcases hz with ⟨_, _, h⟩ | ⟨hwU, hp⟩
      · cases h
      · have hwW : w ∈ W := ih hwU
        have hmem : p.val ∈ tail (N w) :=
          (openTail_subset_tail (N w + 2) hp).elim Or.inl
            (fun ⟨k, hk, y, hy⟩ ↦ Or.inr ⟨k, by omega, y, hy⟩)
        have := hN_sub hwW hmem
        rwa [mem_preimage, UltrafilterCorkscrewTree.copy_ord] at this
  have hUo : IsOpen U := by
    rw [UltrafilterCorkscrewTree.isOpen_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have hpre : UltrafilterCorkscrewTree.base ⁻¹' U = U_B := by
        ext c
        rw [mem_preimage, UltrafilterCorkscrewTree.base_mem_descHull_iff, mem_image]
        exact ⟨fun ⟨c', hc', h⟩ ↦ UltrafilterCorkscrewTree.base_injective h ▸ hc',
          fun hc ↦ ⟨c, hc, rfl⟩⟩
      rw [hpre]; exact hUBo
    · by_cases hw : w ∈ U
      · have hpre : UltrafilterCorkscrewTree.copy w ⁻¹' U = openTail (N w + 2) := by
          ext y; rw [UltrafilterCorkscrewTree.mem_copy_preimage]; constructor
          · rintro (⟨rfl, _⟩ | ⟨n, rfl, hn⟩ | ⟨p, rfl, hp⟩)
            · exact neg_mem_openTail _
            · rw [UltrafilterCorkscrewTree.apex_mem_descHull_iff] at hn
              obtain ⟨_, _, h⟩ := hn; cases h
            · rw [UltrafilterCorkscrewTree.child_mem_descHull_iff] at hp
              rcases hp with ⟨_, _, h⟩ | ⟨_, hopen⟩ <;> [cases h; exact hopen]
          · intro hy
            rcases UltrafilterCorkscrewTree.halfCorkscrew_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
            · exact Or.inl ⟨rfl, hw⟩
            · exact (topPt_notMem_tail (by have := hN_ge w; omega) n
                (openTail_subset_tail _ hy)).elim
            · exact Or.inr (Or.inr ⟨p, rfl, UltrafilterCorkscrewTree.child_mem_descHull hw hy⟩)
        rw [hpre]; exact isOpen_openTail _
      · have hemp : UltrafilterCorkscrewTree.copy w ⁻¹' U = ∅ := by
          ext y; rw [UltrafilterCorkscrewTree.mem_copy_preimage, mem_empty_iff_false, iff_false]
          rintro (⟨_, hmem⟩ | ⟨n, _, hmem⟩ | ⟨p, _, hmem⟩)
          · exact hw hmem
          · rw [UltrafilterCorkscrewTree.apex_mem_descHull_iff] at hmem
            obtain ⟨_, _, h⟩ := hmem; cases h
          · rw [UltrafilterCorkscrewTree.child_mem_descHull_iff] at hmem
            rcases hmem with ⟨_, _, h⟩ | ⟨h2, _⟩ <;> [cases h; exact hw h2]
        rw [hemp]; exact isOpen_empty
  let K : Set (UltrafilterCorkscrewTree B) :=
    range UltrafilterCorkscrewTree.base ∪ U ∪
      {z | ∃ w ∈ U, ∃ p : HalfCorkscrew.Ord, p.val ∈ tail (N w + 2) ∧ z = .child w p}
  have hUK : U ⊆ K := fun z hz ↦ Or.inl (Or.inr hz)
  have hKc : IsClosed K := by
    rw [UltrafilterCorkscrewTree.isClosed_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have : UltrafilterCorkscrewTree.base ⁻¹' K = Set.univ :=
        eq_univ_of_forall fun c ↦ Or.inl (Or.inl ⟨c, rfl⟩)
      rw [this]; exact isClosed_univ
    · by_cases hwU : w ∈ U
      · have hpre : UltrafilterCorkscrewTree.copy w ⁻¹' K = tail (N w + 2) := by
          ext y
          rw [UltrafilterCorkscrewTree.mem_copy_preimage]
          constructor
          · rintro (⟨rfl, _⟩ | ⟨n, rfl, hn⟩ | ⟨p, rfl, hp⟩)
            · exact Or.inl rfl
            · rcases hn with (⟨_, h⟩ | h) | ⟨_, _, _, _, h⟩
              · cases h
              · rw [UltrafilterCorkscrewTree.apex_mem_descHull_iff] at h
                obtain ⟨_, _, h'⟩ := h; cases h'
              · cases h
            · rcases hp with (⟨_, h⟩ | h) | ⟨w', _, p', hp', h⟩
              · cases h
              · rw [UltrafilterCorkscrewTree.child_mem_descHull_iff] at h
                rcases h with ⟨_, _, h'⟩ | ⟨_, hopen⟩
                · cases h'
                · exact openTail_subset_tail _ hopen
              · cases h; exact hp'
          · intro hy
            rcases UltrafilterCorkscrewTree.halfCorkscrew_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
            · exact Or.inl ⟨rfl, hUK hwU⟩
            · exact (topPt_notMem_tail (by have := hN_ge w; omega) n hy).elim
            · exact Or.inr (Or.inr ⟨p, rfl, Or.inr ⟨w, hwU, p, hy, rfl⟩⟩)
        rw [hpre]; exact isClosed_tail _
      · by_cases hwK : w ∈ K
        · have hpre : UltrafilterCorkscrewTree.copy w ⁻¹' K = {HalfCorkscrew.neg} := by
            ext y
            rw [UltrafilterCorkscrewTree.mem_copy_preimage, mem_singleton_iff]
            constructor
            · rintro (⟨rfl, _⟩ | ⟨n, _, hn⟩ | ⟨p, _, hp⟩)
              · rfl
              · rcases hn with (⟨_, h⟩ | h) | ⟨_, _, _, _, h⟩
                · cases h
                · rw [UltrafilterCorkscrewTree.apex_mem_descHull_iff] at h
                  obtain ⟨_, _, h'⟩ := h; cases h'
                · cases h
              · rcases hp with (⟨_, h⟩ | h) | ⟨w', hw', _, _, h⟩
                · cases h
                · rw [UltrafilterCorkscrewTree.child_mem_descHull_iff] at h
                  rcases h with ⟨_, _, h'⟩ | ⟨h2, _⟩
                  · cases h'
                  · exact (hwU h2).elim
                · cases h; exact (hwU hw').elim
            · rintro rfl; exact Or.inl ⟨rfl, hwK⟩
          rw [hpre]; exact isClosed_singleton
        · have hemp : UltrafilterCorkscrewTree.copy w ⁻¹' K = ∅ := by
            ext y
            rw [UltrafilterCorkscrewTree.mem_copy_preimage, mem_empty_iff_false, iff_false]
            rintro (⟨_, hmem⟩ | ⟨n, _, hn⟩ | ⟨p, _, hp⟩)
            · exact hwK hmem
            · rcases hn with (⟨_, h⟩ | h) | ⟨_, _, _, _, h⟩
              · cases h
              · rw [UltrafilterCorkscrewTree.apex_mem_descHull_iff] at h
                obtain ⟨_, _, h'⟩ := h; cases h'
              · cases h
            · rcases hp with (⟨_, h⟩ | h) | ⟨w', hw', _, _, h⟩
              · cases h
              · rw [UltrafilterCorkscrewTree.child_mem_descHull_iff] at h
                rcases h with ⟨_, _, h'⟩ | ⟨h2, _⟩
                · cases h'
                · exact hwU h2
              · cases h; exact hwU hw'
          rw [hemp]; exact isClosed_empty
  have hint_sub : interior (closure U) ⊆ W := by
    intro z hz
    have hzK : z ∈ K := closure_minimal hUK hKc (interior_subset hz)
    rcases hzK with (⟨c, rfl⟩ | hzU) | ⟨w, hwU, p, hp, rfl⟩
    · by_contra hcW
      have hcU : UltrafilterCorkscrewTree.base c ∉ U := fun h ↦ hcW (hU_sub_W h)
      have hpre_open :
          IsOpen (UltrafilterCorkscrewTree.copy (.base c) ⁻¹' interior (closure U)) :=
        (UltrafilterCorkscrewTree.isOpen_iff.mp isOpen_interior).2 (.base c)
      have hneg : HalfCorkscrew.neg ∈
          UltrafilterCorkscrewTree.copy (.base c) ⁻¹' interior (closure U) := by
        rw [mem_preimage, UltrafilterCorkscrewTree.copy_neg]; exact hz
      obtain ⟨M, _, hM⟩ := exists_tail_subset_of_isOpen hpre_open hneg
      have hp_not_top : ∀ n : ℕ,
          chart (M + 2) (UltrafilterPlank.mkNat (OnePoint.some (⊥ : OmegaOne)) 0) ≠ topPt n := by
        intro n hn
        have hy' := (HalfCorkscrew.point.inj hn).2
        exact OnePoint.coe_ne_infty ⊥ (congrArg (fun q : UltrafilterPlank ↦ q.val.1) hy')
      let p : HalfCorkscrew.Ord :=
        ⟨chart (M + 2) (UltrafilterPlank.mkNat (OnePoint.some (⊥ : OmegaOne)) 0),
          ⟨(fun h ↦ by cases h), hp_not_top⟩⟩
      have hp_mem : UltrafilterCorkscrewTree.child (.base c) p ∈ interior (closure U) := by
        have hmem : UltrafilterCorkscrewTree.copy (.base c) p.val ∈ interior (closure U) :=
          hM (Or.inr ⟨M + 2, by omega,
            UltrafilterPlank.mkNat (OnePoint.some (⊥ : OmegaOne)) 0, rfl⟩)
        rwa [UltrafilterCorkscrewTree.copy_ord] at hmem
      have hpK : UltrafilterCorkscrewTree.child (.base c) p ∈ K :=
        closure_minimal hUK hKc (interior_subset hp_mem)
      rcases hpK with (⟨_, h⟩ | h) | ⟨w', hw', _, _, h⟩
      · cases h
      · rw [UltrafilterCorkscrewTree.child_mem_descHull_iff] at h
        rcases h with ⟨_, _, h'⟩ | ⟨h2, _⟩
        · cases h'
        · exact hcU h2
      · cases h; exact hcU hw'
    · exact hU_sub_W hzU
    · have hwW : w ∈ W := hU_sub_W hwU
      have hp' : p.val ∈ tail (N w) :=
        hp.elim Or.inl (fun ⟨k, hk, y, hy⟩ ↦ Or.inr ⟨k, by omega, y, hy⟩)
      have := hN_sub hwW hp'
      rwa [mem_preimage, UltrafilterCorkscrewTree.copy_ord] at this
  exact ⟨interior (closure U), interior_closure_interior_closure U,
    interior_maximal subset_closure hUo
      (UltrafilterCorkscrewTree.subset_descHull _ _ ⟨b, hbUB, rfl⟩),
    hint_sub⟩

/-- `UltrafilterCorkscrewTree B` is ALWAYS semiregular (even when `B` is not semiregular). -/
theorem uct_semiregularSpace : SemiregularSpace (UltrafilterCorkscrewTree B) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs ▸ isOpen_interior) ?_⟩
  intro x W hxW hWo
  cases x with
  | apex m =>
    obtain ⟨U, K, hUo, hKc, hxU, hUK, hdisj, -⟩ :=
      UltrafilterCorkscrewTree.exists_open_closed_sep_of_not_base hWo.isClosed_compl
        (fun h ↦ h hxW) (fun _ h ↦ by cases h)
    have hKW : K ⊆ W := Set.disjoint_compl_right_iff_subset.mp hdisj
    exact ⟨interior (closure U), interior_closure_interior_closure U,
      interior_maximal subset_closure hUo hxU,
      interior_subset.trans ((closure_minimal hUK hKc).trans hKW)⟩
  | child w₀ p₀ =>
    obtain ⟨U, K, hUo, hKc, hxU, hUK, hdisj, -⟩ :=
      UltrafilterCorkscrewTree.exists_open_closed_sep_of_not_base hWo.isClosed_compl
        (fun h ↦ h hxW) (fun _ h ↦ by cases h)
    have hKW : K ⊆ W := Set.disjoint_compl_right_iff_subset.mp hdisj
    exact ⟨interior (closure U), interior_closure_interior_closure U,
      interior_maximal subset_closure hUo hxU,
      interior_subset.trans ((closure_minimal hUK hKc).trans hKW)⟩
  | base b => exact uct_semiregular_base hWo hxW

/-- `UltrafilterCorkscrewTree B` is never countably paracompact: the countable open cover
`{(range apex \ {apex n})ᶜ}` admits no locally finite open refinement. -/
theorem uct_not_countablyParacompactSpace :
    ¬CountablyParacompactSpace (UltrafilterCorkscrewTree B) := by
  intro hcp
  let U (n : ℕ) : Set (UltrafilterCorkscrewTree B) :=
    (UltrafilterCorkscrewTree.apex '' ({n}ᶜ : Set ℕ))ᶜ
  have hUo (n : ℕ) : IsOpen (U n) := by
    rw [isOpen_compl_iff, UltrafilterCorkscrewTree.isClosed_iff]
    refine ⟨?_, fun w ↦ UltrafilterCorkscrewTree.isClosed_copy_preimage_apex_image w {n}ᶜ⟩
    have : UltrafilterCorkscrewTree.base (B := B) ⁻¹'
        (UltrafilterCorkscrewTree.apex (B := B) '' ({n}ᶜ : Set ℕ)) = ∅ := by
      ext b; simp
    rw [this]; exact isClosed_empty
  have hUcov : ⋃ n : ℕ, U n = Set.univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    cases x with
    | apex n =>
      refine ⟨n, fun h ↦ ?_⟩
      obtain ⟨m, hm, hmn⟩ := h
      exact hm (UltrafilterCorkscrewTree.apex_injective hmn)
    | base b => exact ⟨0, fun ⟨_, _, h⟩ ↦ by cases h⟩
    | child w p => exact ⟨0, fun ⟨_, _, h⟩ ↦ by cases h⟩
  obtain ⟨V, hVo, hVcov, hVlf, hVref⟩ := hcp.locallyFinite_refinement (range U)
    (countable_range U) (by rintro _ ⟨n, rfl⟩; exact hUo n) (by rwa [sUnion_range])
  have hpick : ∀ n : ℕ, ∃ v ∈ V, UltrafilterCorkscrewTree.apex n ∈ v := fun n ↦
    mem_sUnion.mp (hVcov ▸ mem_univ (UltrafilterCorkscrewTree.apex n))
  choose v hvV hv_mem using hpick
  have hv_inj : Function.Injective v := by
    intro n m hnm
    obtain ⟨_, ⟨k, rfl⟩, hsub⟩ := hVref (v n) (hvV n)
    have hn : n = k := by
      by_contra hne
      exact hsub (hv_mem n) ⟨n, hne, rfl⟩
    have hm : m = k := by
      by_contra hne
      exact hsub (hnm ▸ hv_mem m) ⟨m, hne, rfl⟩
    exact hn.trans hm.symm
  let f : UltrafilterPlank → UltrafilterCorkscrewTree B :=
    fun p ↦ UltrafilterCorkscrewTree.copy (.apex 0) (chart 0 p)
  have hf_cont : Continuous f :=
    (UltrafilterCorkscrewTree.continuous_copy (.apex 0)).comp (continuous_chart 0)
  have hW_open (n : ℕ) : IsOpen (f ⁻¹' v n) := (hVo _ (hvV n)).preimage hf_cont
  have hW_mem (n : ℕ) : UltrafilterPlank.mkNat OnePoint.infty n ∈ f ⁻¹' v n := by
    change UltrafilterCorkscrewTree.copy (.apex 0) (topPt n) ∈ v n
    rw [UltrafilterCorkscrewTree.copy_topPt]
    exact hv_mem n
  have hα : ∀ n : ℕ, ∃ a : OmegaOne, ∀ γ : OmegaOne, a < γ →
      UltrafilterPlank.mkNat (OnePoint.some γ) n ∈ f ⁻¹' v n := by
    intro n
    have hcont : Continuous (fun x : OnePoint OmegaOne ↦ UltrafilterPlank.mkNat x n) :=
      Continuous.subtype_mk (continuous_id.prodMk continuous_const) _
    have hopen :
        IsOpen ((fun x : OnePoint OmegaOne ↦ UltrafilterPlank.mkNat x n) ⁻¹' (f ⁻¹' v n)) :=
      (hW_open n).preimage hcont
    have hinf : (OnePoint.infty : OnePoint OmegaOne) ∈
        (fun x : OnePoint OmegaOne ↦ UltrafilterPlank.mkNat x n) ⁻¹' (f ⁻¹' v n) := hW_mem n
    have hcomp : IsCompact ((OnePoint.some : OmegaOne → OnePoint OmegaOne) ⁻¹'
        ((fun x : OnePoint OmegaOne ↦ UltrafilterPlank.mkNat x n) ⁻¹' (f ⁻¹' v n))ᶜ) :=
      (OnePoint.isOpen_iff_of_mem hinf).mp hopen |>.2
    obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover (fun a : OmegaOne ↦ Iio a)
      (fun _ ↦ isOpen_Iio) (fun a _ ↦ mem_iUnion.mpr ⟨Order.succ a, Order.lt_succ a⟩)
    refine ⟨t.sup id, fun γ hγ ↦ ?_⟩
    by_contra hnot
    obtain ⟨b, hb, hγb⟩ := mem_iUnion₂.mp (ht hnot)
    exact not_lt_of_ge (Finset.le_sup (f := id) hb) (lt_of_lt_of_le hγ hγb.le)
  choose α hα_spec using hα
  obtain ⟨a₀, ha₀⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
  let β : OmegaOne := Order.succ a₀
  have hβ_mem (n : ℕ) : UltrafilterPlank.mkNat (OnePoint.some β) n ∈ f ⁻¹' v n :=
    hα_spec n β (lt_of_le_of_lt (ha₀ (mem_range_self n)) (Order.lt_succ a₀))
  let p₀ : UltrafilterPlank := UltrafilterPlank.mkCoe β .infty
  obtain ⟨O, hOnhds, hOfin⟩ := hVlf (f p₀)
  obtain ⟨O₀, hO₀sub, hO₀o, hp₀O₀⟩ := mem_nhds_iff.mp hOnhds
  have hpreO : IsOpen (f ⁻¹' O₀) := hO₀o.preimage hf_cont
  have hcont_u : Continuous (fun u : UltrafilterNat ↦ UltrafilterPlank.mkCoe β u) :=
    Continuous.subtype_mk (continuous_const.prodMk continuous_id) _
  have hopen_u : IsOpen ((fun u : UltrafilterNat ↦ UltrafilterPlank.mkCoe β u) ⁻¹' (f ⁻¹' O₀)) :=
    hpreO.preimage hcont_u
  have hA : {n : ℕ | UltrafilterPlank.mkNat (OnePoint.some β) n ∈ f ⁻¹' O₀} ∈ freeU := by
    have h := (UltrafilterNat.isOpen_iff.mp hopen_u) hp₀O₀
    exact h
  have hAinf : {n : ℕ | UltrafilterPlank.mkNat (OnePoint.some β) n ∈ f ⁻¹' O₀}.Infinite := by
    by_contra hfin
    rw [Set.not_infinite] at hfin
    have hcompl : ({n : ℕ | UltrafilterPlank.mkNat (OnePoint.some β) n ∈ f ⁻¹' O₀})ᶜ ∈ freeU :=
      mem_freeU_of_cofinite (by simpa using hfin)
    have hemp : (∅ : Set ℕ) ∈ (freeU : Filter ℕ) := by
      simpa using Filter.inter_mem hA hcompl
    exact Filter.empty_notMem (freeU : Filter ℕ) hemp
  have hsub_fin : (fun n ↦ (⟨v n, hvV n⟩ : V)) ''
      {n : ℕ | UltrafilterPlank.mkNat (OnePoint.some β) n ∈ f ⁻¹' O₀} ⊆
      {w : V | ((w : Set (UltrafilterCorkscrewTree B)) ∩ O).Nonempty} := by
    rintro _ ⟨n, hn, rfl⟩
    exact ⟨f (UltrafilterPlank.mkNat (OnePoint.some β) n), hβ_mem n, hO₀sub hn⟩
  have hfin_img : ((fun n ↦ (⟨v n, hvV n⟩ : V)) ''
      {n : ℕ | UltrafilterPlank.mkNat (OnePoint.some β) n ∈ f ⁻¹' O₀}).Finite :=
    hOfin.subset hsub_fin
  have hinj_sub : Function.Injective (fun n ↦ (⟨v n, hvV n⟩ : V)) :=
    fun _ _ h ↦ hv_inj (congrArg Subtype.val h)
  exact hAinf (hfin_img.of_finite_image hinj_sub.injOn)

/-- Closed embedding of `OmegaOne` into `UltrafilterCorkscrewTree B` via level 1's top edge `H`. -/
private def embOmegaOne (B : Type) : OmegaOne → UltrafilterCorkscrewTree B :=
  fun a ↦ UltrafilterCorkscrewTree.copy (.apex 0) (chart 1 (UltrafilterPlank.mkCoe a .infty))

private theorem embOmegaOne_eq_child (B : Type) (a : OmegaOne) :
    embOmegaOne B a =
      UltrafilterCorkscrewTree.child (.apex 0) (ordChart1 (UltrafilterPlank.mkCoe a .infty)) := by
  change UltrafilterCorkscrewTree.copy (.apex 0) (ordChart1 _).val = _
  exact UltrafilterCorkscrewTree.copy_ord (.apex 0) _

private theorem isClosedEmbedding_embOmegaOne (B : Type) [TopologicalSpace B] :
    IsClosedEmbedding (embOmegaOne B) := by
  have hcont : Continuous (embOmegaOne B) := by
    have hmk : Continuous (fun a : OmegaOne ↦ UltrafilterPlank.mkCoe a .infty) :=
      Continuous.subtype_mk (OnePoint.continuous_coe.prodMk continuous_const) _
    exact (UltrafilterCorkscrewTree.continuous_copy (.apex 0)).comp ((continuous_chart 1).comp hmk)
  have hinj : Function.Injective (embOmegaOne B) := by
    intro a b hab
    rw [embOmegaOne_eq_child, embOmegaOne_eq_child] at hab
    have h2 : chart 1 (UltrafilterPlank.mkCoe a .infty) =
        chart 1 (UltrafilterPlank.mkCoe b .infty) :=
      congrArg Subtype.val (UltrafilterCorkscrewTree.child.inj hab).2
    have h3 := chart_injective 1 h2
    exact OnePoint.coe_injective (congrArg (fun p : UltrafilterPlank ↦ p.val.1) h3)
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap hcont hinj ?_
  intro F hFc
  rw [UltrafilterCorkscrewTree.isClosed_iff]
  refine ⟨?_, fun w ↦ ?_⟩
  · have hemp : UltrafilterCorkscrewTree.base ⁻¹' (embOmegaOne B '' F) = ∅ := by
      ext b
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro a _ h
      rw [embOmegaOne_eq_child] at h
      cases h
    rw [hemp]; exact isClosed_empty
  · by_cases hw0 : w = .apex 0
    · subst hw0
      have hpre : UltrafilterCorkscrewTree.copy (.apex 0) ⁻¹' (embOmegaOne B '' F) =
          chart 1 '' ((fun a : OmegaOne ↦ UltrafilterPlank.mkCoe a .infty) '' F) := by
        ext x
        rw [UltrafilterCorkscrewTree.mem_copy_preimage]
        constructor
        · rintro (⟨rfl, ⟨a, _, ha⟩⟩ | ⟨n, _, ⟨a, _, ha⟩⟩ | ⟨p, rfl, ⟨a, haF, ha⟩⟩)
          · rw [embOmegaOne_eq_child] at ha; cases ha
          · rw [embOmegaOne_eq_child] at ha; cases ha
          · rw [embOmegaOne_eq_child] at ha
            exact ⟨UltrafilterPlank.mkCoe a .infty, ⟨a, haF, rfl⟩,
              congrArg Subtype.val (UltrafilterCorkscrewTree.child.inj ha).2⟩
        · rintro ⟨_, ⟨a, haF, rfl⟩, rfl⟩
          exact Or.inr (Or.inr ⟨ordChart1 (UltrafilterPlank.mkCoe a .infty), rfl,
            ⟨a, haF, embOmegaOne_eq_child B a⟩⟩)
      rw [hpre, HalfCorkscrew.isClosed_iff]
      refine ⟨fun k ↦ ?_, fun _ ↦ ⟨2, fun k hk y hy ↦ ?_⟩⟩
      · by_cases hk : k = 0 ∨ k = 1
        · have hpre_k :
              chart k ⁻¹' (chart 1 '' ((fun a : OmegaOne ↦ UltrafilterPlank.mkCoe a .infty) '' F)) =
                (fun a : OmegaOne ↦ UltrafilterPlank.mkCoe a .infty) '' F := by
            ext y
            simp only [mem_preimage, mem_image]
            constructor
            · rintro ⟨z, ⟨a, haF, rfl⟩, hzy⟩
              exact ⟨a, haF, (HalfCorkscrew.point.inj hzy).2⟩
            · rintro ⟨a, haF, rfl⟩
              refine ⟨UltrafilterPlank.mkCoe a .infty, ⟨a, haF, rfl⟩, ?_⟩
              rcases hk with rfl | rfl
              · exact (chart_eq_H 0 a).symm
              · rfl
          rw [hpre_k]
          have heq :
              ((fun a : OmegaOne ↦ UltrafilterPlank.mkCoe a .infty) '' F : Set UltrafilterPlank) =
                Subtype.val ⁻¹'
                  ((OnePoint.some '' F ∪ {OnePoint.infty}) ×ˢ {UltrafilterNat.infty}) := by
            ext ⟨⟨x, u⟩, hne⟩
            simp only [mem_image, mem_preimage, mem_prod, mem_union, mem_singleton_iff]
            constructor
            · rintro ⟨a, haF, h⟩
              have h1 : OnePoint.some a = x := congrArg (fun p : UltrafilterPlank ↦ p.val.1) h
              have h2 : UltrafilterNat.infty = u := congrArg (fun p : UltrafilterPlank ↦ p.val.2) h
              exact ⟨Or.inl ⟨a, haF, h1⟩, h2.symm⟩
            · rintro ⟨(⟨a, haF, rfl⟩ | rfl), rfl⟩
              · exact ⟨a, haF, rfl⟩
              · exact (hne rfl).elim
          rw [heq]
          have hFcl_op : IsClosed (OnePoint.some '' F ∪ {OnePoint.infty}) := by
            rw [← isOpen_compl_iff]
            have hcompl : (OnePoint.some '' F ∪ {OnePoint.infty})ᶜ = OnePoint.some '' Fᶜ := by
              ext x
              cases x with
              | infty => simp
              | coe a => simp
            rw [hcompl]
            exact OnePoint.isOpenEmbedding_coe.isOpenMap _ hFc.isOpen_compl
          exact (hFcl_op.prod UltrafilterNat.isClosed_singleton_infty).preimage
            continuous_subtypeVal
        · have hemp :
              chart k ⁻¹' (chart 1 '' ((fun a : OmegaOne ↦ UltrafilterPlank.mkCoe a .infty) '' F)) =
                ∅ := by
            ext y
            simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false]
            rintro ⟨_, ⟨a, _, rfl⟩, hy⟩
            have hslot := (HalfCorkscrew.point.inj hy).1
            have hy_eq := (HalfCorkscrew.point.inj hy).2
            subst hy_eq
            have hH : UltrafilterPlank.mkCoe a .infty ∈ UltrafilterPlank.H := rfl
            simp [slot, hH] at hslot
            omega
          rw [hemp]; exact isClosed_empty
      · rcases hy with ⟨_, ⟨a, _, rfl⟩, hzy⟩
        have hslot := (HalfCorkscrew.point.inj hzy).1
        have hy_eq := (HalfCorkscrew.point.inj hzy).2
        subst hy_eq
        have hH : UltrafilterPlank.mkCoe a .infty ∈ UltrafilterPlank.H := rfl
        simp [slot, hH] at hslot
        omega
    · by_cases hwF : w ∈ embOmegaOne B '' F
      · have hpre :
            UltrafilterCorkscrewTree.copy w ⁻¹' (embOmegaOne B '' F) = {HalfCorkscrew.neg} := by
          ext x
          rw [UltrafilterCorkscrewTree.mem_copy_preimage, mem_singleton_iff]
          constructor
          · rintro (⟨rfl, _⟩ | ⟨n, _, ⟨a, _, ha⟩⟩ | ⟨p, _, ⟨a, _, ha⟩⟩)
            · rfl
            · rw [embOmegaOne_eq_child] at ha; cases ha
            · rw [embOmegaOne_eq_child] at ha
              exact (hw0 (UltrafilterCorkscrewTree.child.inj ha).1.symm).elim
          · rintro rfl; exact Or.inl ⟨rfl, hwF⟩
        rw [hpre]; exact isClosed_singleton
      · have hemp : UltrafilterCorkscrewTree.copy w ⁻¹' (embOmegaOne B '' F) = ∅ := by
          ext x
          rw [UltrafilterCorkscrewTree.mem_copy_preimage, mem_empty_iff_false, iff_false]
          rintro (⟨_, hw⟩ | ⟨n, _, ⟨a, _, ha⟩⟩ | ⟨p, _, ⟨a, _, ha⟩⟩)
          · exact hwF hw
          · rw [embOmegaOne_eq_child] at ha; cases ha
          · rw [embOmegaOne_eq_child] at ha
            exact hw0 (UltrafilterCorkscrewTree.child.inj ha).1.symm
        rw [hemp]; exact isClosed_empty

/-- `UltrafilterCorkscrewTree B` is never Lindelöf (contains a closed copy of `OmegaOne`). -/
theorem uct_not_lindelofSpace : ¬LindelofSpace (UltrafilterCorkscrewTree B) := by
  intro hlin
  have hL : IsLindelof (Set.univ : Set OmegaOne) := by
    rw [(isClosedEmbedding_embOmegaOne B).isInducing.isLindelof_iff, image_univ]
    exact (isClosedEmbedding_embOmegaOne B).isClosed_range.isLindelof
  have : LindelofSpace OmegaOne := ⟨hL⟩
  exact OmegaOne.not_lindelofSpace inferInstance

/-- `UltrafilterCorkscrewTree B` is never metacompact (contains a closed copy of `OmegaOne`,
which is countably compact and not compact). -/
theorem uct_not_metacompactSpace : ¬MetacompactSpace (UltrafilterCorkscrewTree B) := by
  intro hmc
  have : MetacompactSpace OmegaOne := (isClosedEmbedding_embOmegaOne B).metacompactSpace
  exact OmegaOne.not_compactSpace compactSpace_of_metacompactSpace_of_countablyCompactSpace

end UltrafilterCorkscrewTreeGeneral

/-! ### Part 4: Cardinalities for `UltrafilterCorkscrewTree` -/

section UltrafilterCorkscrewTreeCard

private theorem ord_le_aleph_one : #HalfCorkscrew.Ord ≤ aleph 1 := by
  have hc : Countable UltrafilterNat := by
    let u : Option ℕ → UltrafilterNat
      | Option.none => .infty
      | Option.some n => .ofNat n
    have hu : Function.Surjective u := by
      rintro (_ | n)
      · exact ⟨Option.none, rfl⟩
      · exact ⟨Option.some n, rfl⟩
    exact hu.countable
  have h := aleph0_le_aleph.{0} 1
  have hω : #(OnePoint OmegaOne) ≤ aleph 1 := by
    change #(Option OmegaOne) ≤ aleph 1
    rw [mk_option]
    have h1 : #OmegaOne + 1 ≤ aleph 1 + 1 := add_le_add_left OrdinalCardinalities.omegaOne.le 1
    exact h1.trans (by rw [add_eq_left h (one_lt_aleph0.le.trans h)])
  have hp : #UltrafilterPlank ≤ aleph 1 := by
    refine (mk_subtype_le _).trans ?_
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hω (mk_le_aleph0.trans h)).trans (by rw [mul_eq_self h])
  let f : Option (ℕ × UltrafilterPlank) → HalfCorkscrew
    | Option.none => .neg
    | Option.some (k, p) => .point k p
  have hf : Function.Surjective f := by
    rintro (_ | ⟨k, p⟩)
    · exact ⟨Option.none, rfl⟩
    · exact ⟨Option.some (k, p), rfl⟩
  refine (mk_subtype_le _).trans ((mk_le_of_surjective hf).trans ?_)
  rw [mk_option, mk_prod, lift_id, lift_id]
  have h1 : #ℕ * #UltrafilterPlank ≤ aleph 1 :=
    (mul_le_mul' (mk_le_aleph0.trans h) hp).trans (by rw [mul_eq_self h])
  have h2 : #ℕ * #UltrafilterPlank + 1 ≤ aleph 1 + 1 := add_le_add_left h1 1
  exact h2.trans (by rw [add_eq_left h (one_lt_aleph0.le.trans h)])

private theorem uct_card_eq_of_ge {B : Type} (hB : aleph 1 ≤ #B) :
    #(UltrafilterCorkscrewTree B) = #B := by
  have h0 : ℵ₀ ≤ #B := (aleph0_le_aleph 1).trans hB
  let f : (ℕ ⊕ B) × List HalfCorkscrew.Ord → UltrafilterCorkscrewTree B :=
    fun ⟨b, l⟩ ↦ l.foldr (fun p w ↦ .child w p) (b.elim .apex .base)
  have hf : Function.Surjective f := by
    intro w
    induction w with
    | apex n => exact ⟨(.inl n, []), rfl⟩
    | base b => exact ⟨(.inr b, []), rfl⟩
    | child w p ih =>
      obtain ⟨⟨b, l⟩, rfl⟩ := ih
      exact ⟨(b, p :: l), rfl⟩
  have hlist : #(List HalfCorkscrew.Ord) ≤ #B :=
    (mk_list_le_max _).trans (max_le h0 (ord_le_aleph_one.trans hB))
  have hsum : #(ℕ ⊕ B) ≤ #B := by
    rw [mk_sum, lift_id, lift_id]
    exact (add_le_add_left (mk_le_aleph0 (α := ℕ) |>.trans h0) #B).trans (by rw [add_eq_self h0])
  have hle : #(UltrafilterCorkscrewTree B) ≤ #B := by
    refine (mk_le_of_surjective hf).trans ?_
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hsum hlist).trans (by rw [mul_eq_self h0])
  exact le_antisymm hle (mk_le_of_injective UltrafilterCorkscrewTree.base_injective)

/-- `UltrafilterCorkscrewTreeUnit` has cardinality `ℵ₁`. -/
theorem unitTree_card : #UltrafilterCorkscrewTreeUnit = aleph 1 := by
  let f : (ℕ ⊕ PUnit) × List HalfCorkscrew.Ord → UltrafilterCorkscrewTreeUnit :=
    fun ⟨b, l⟩ ↦ l.foldr (fun p w ↦ .child w p) (b.elim .apex .base)
  have hf : Function.Surjective f := by
    intro w
    induction w with
    | apex n => exact ⟨(.inl n, []), rfl⟩
    | base b => exact ⟨(.inr b, []), rfl⟩
    | child w p ih =>
      obtain ⟨⟨b, l⟩, rfl⟩ := ih
      exact ⟨(b, p :: l), rfl⟩
  have h := aleph0_le_aleph.{0} 1
  have hlist : #(List HalfCorkscrew.Ord) ≤ aleph 1 :=
    (mk_list_le_max _).trans (max_le h ord_le_aleph_one)
  have hle : #UltrafilterCorkscrewTreeUnit ≤ aleph 1 := by
    refine (mk_le_of_surjective hf).trans ?_
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' (mk_le_aleph0.trans h) hlist).trans (by rw [mul_eq_self h])
  have hge : aleph 1 ≤ #UltrafilterCorkscrewTreeUnit := by
    have hinj : Function.Injective (fun a : OmegaOne ↦ embOnePoint PUnit (OnePoint.some a)) :=
      fun _ _ heq ↦ Option.some.inj (injective_embOnePoint PUnit heq)
    exact OrdinalCardinalities.omegaOne.ge.trans (mk_le_of_injective hinj)
  exact le_antisymm hle hge

theorem unitTree_card_le_two_to_c : #UltrafilterCorkscrewTreeUnit ≤ 2 ^ 𝔠 :=
  (cardAtMostContinuum_of_aleph_one unitTree_card).trans (cantor 𝔠).le

private theorem aleph_one_le_rudin : aleph 1 ≤ #RudinDowker.Space :=
  (aleph_one_le_iff.mpr aleph0_lt_continuum).trans RudinDowker.continuum_le_cardinal

theorem rudinTree_card : #UltrafilterCorkscrewTreeRudin = #RudinDowker.Space :=
  uct_card_eq_of_ge aleph_one_le_rudin

private theorem sum_rudin_card {A : Type} [Countable A] :
    #(A ⊕ RudinDowker.Space) = #RudinDowker.Space := by
  have h0 : ℵ₀ ≤ #RudinDowker.Space := aleph0_le_continuum.trans RudinDowker.continuum_le_cardinal
  rw [mk_sum, lift_id, lift_id]
  have hA : #A ≤ #RudinDowker.Space := (mk_le_aleph0 (α := A)).trans h0
  exact le_antisymm
    ((add_le_add_left hA #RudinDowker.Space).trans (by rw [add_eq_self h0]))
    le_add_self

theorem nonUrysohnRudinTree_card :
    #UltrafilterCorkscrewTreeNonUrysohnRudin = #RudinDowker.Space :=
  (uct_card_eq_of_ge (sum_rudin_card (A := NonUrysohn) ▸ aleph_one_le_rudin)).trans sum_rudin_card

theorem irregularLatticeRudinTree_card :
    #UltrafilterCorkscrewTreeIrregularLatticeRudin = #RudinDowker.Space :=
  (uct_card_eq_of_ge (sum_rudin_card (A := IrregularLattice) ▸ aleph_one_le_rudin)).trans
    sum_rudin_card

theorem rudinTree_not_lt_continuum : ¬(#UltrafilterCorkscrewTreeRudin < 𝔠) :=
  not_lt_of_ge (rudinTree_card ▸ RudinDowker.continuum_le_cardinal)

theorem nonUrysohnRudinTree_not_lt_continuum :
    ¬(#UltrafilterCorkscrewTreeNonUrysohnRudin < 𝔠) :=
  not_lt_of_ge (nonUrysohnRudinTree_card ▸ RudinDowker.continuum_le_cardinal)

theorem irregularLatticeRudinTree_not_lt_continuum :
    ¬(#UltrafilterCorkscrewTreeIrregularLatticeRudin < 𝔠) :=
  not_lt_of_ge (irregularLatticeRudinTree_card ▸ RudinDowker.continuum_le_cardinal)

open Ordinal in
theorem rudinTree_continuum (h : aleph.{0} ω ≤ 𝔠) : #UltrafilterCorkscrewTreeRudin = 𝔠 :=
  rudinTree_card.trans (RudinDowker.cardinalityContinuum_of_alephOmega_le h)

open Ordinal in
theorem rudinTree_not_continuum (h : ¬aleph.{0} ω ≤ 𝔠) : ¬(#UltrafilterCorkscrewTreeRudin = 𝔠) :=
  fun he ↦ RudinDowker.not_cardinalityContinuum_of_not_alephOmega_le h
    (rudinTree_card.symm.trans he)

open Ordinal in
theorem rudinTree_power (h : aleph.{0} ω ≤ 2 ^ 𝔠) : #UltrafilterCorkscrewTreeRudin ≤ 2 ^ 𝔠 :=
  rudinTree_card.le.trans (RudinDowker.cardinalityAtMostPowerContinuum_of_alephOmega_le h)

open Ordinal in
theorem rudinTree_not_power (h : ¬aleph.{0} ω ≤ 2 ^ 𝔠) :
    ¬(#UltrafilterCorkscrewTreeRudin ≤ 2 ^ 𝔠) :=
  fun he ↦ RudinDowker.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le h
    (rudinTree_card.ge.trans he)

open Ordinal in
theorem nonUrysohnRudinTree_continuum (h : aleph.{0} ω ≤ 𝔠) :
    #UltrafilterCorkscrewTreeNonUrysohnRudin = 𝔠 :=
  nonUrysohnRudinTree_card.trans (RudinDowker.cardinalityContinuum_of_alephOmega_le h)

open Ordinal in
theorem nonUrysohnRudinTree_not_continuum (h : ¬aleph.{0} ω ≤ 𝔠) :
    ¬(#UltrafilterCorkscrewTreeNonUrysohnRudin = 𝔠) :=
  fun he ↦ RudinDowker.not_cardinalityContinuum_of_not_alephOmega_le h
    (nonUrysohnRudinTree_card.symm.trans he)

open Ordinal in
theorem nonUrysohnRudinTree_power (h : aleph.{0} ω ≤ 2 ^ 𝔠) :
    #UltrafilterCorkscrewTreeNonUrysohnRudin ≤ 2 ^ 𝔠 :=
  nonUrysohnRudinTree_card.le.trans (RudinDowker.cardinalityAtMostPowerContinuum_of_alephOmega_le h)

open Ordinal in
theorem nonUrysohnRudinTree_not_power (h : ¬aleph.{0} ω ≤ 2 ^ 𝔠) :
    ¬(#UltrafilterCorkscrewTreeNonUrysohnRudin ≤ 2 ^ 𝔠) :=
  fun he ↦ RudinDowker.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le h
    (nonUrysohnRudinTree_card.ge.trans he)

open Ordinal in
theorem irregularLatticeRudinTree_continuum (h : aleph.{0} ω ≤ 𝔠) :
    #UltrafilterCorkscrewTreeIrregularLatticeRudin = 𝔠 :=
  irregularLatticeRudinTree_card.trans (RudinDowker.cardinalityContinuum_of_alephOmega_le h)

open Ordinal in
theorem irregularLatticeRudinTree_not_continuum (h : ¬aleph.{0} ω ≤ 𝔠) :
    ¬(#UltrafilterCorkscrewTreeIrregularLatticeRudin = 𝔠) :=
  fun he ↦ RudinDowker.not_cardinalityContinuum_of_not_alephOmega_le h
    (irregularLatticeRudinTree_card.symm.trans he)

open Ordinal in
theorem irregularLatticeRudinTree_power (h : aleph.{0} ω ≤ 2 ^ 𝔠) :
    #UltrafilterCorkscrewTreeIrregularLatticeRudin ≤ 2 ^ 𝔠 :=
  irregularLatticeRudinTree_card.le.trans
    (RudinDowker.cardinalityAtMostPowerContinuum_of_alephOmega_le h)

open Ordinal in
theorem irregularLatticeRudinTree_not_power (h : ¬aleph.{0} ω ≤ 2 ^ 𝔠) :
    ¬(#UltrafilterCorkscrewTreeIrregularLatticeRudin ≤ 2 ^ 𝔠) :=
  fun he ↦ RudinDowker.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le h
    (irregularLatticeRudinTree_card.ge.trans he)

end UltrafilterCorkscrewTreeCard

/-! ### Part 5: Concrete instantiations for the 6 ultrafilter corkscrew tree spaces -/

section UltrafilterCorkscrewTreeSpacesInst

-- 1. UltrafilterCorkscrewTreeNonUrysohn
theorem uctNonUrysohn_hasCountableDispersionSet :
    HasCountableDispersionSet UltrafilterCorkscrewTreeNonUrysohn :=
  uct_hasCountableDispersionSet

theorem uctNonUrysohn_not_ccc :
    ¬(∀ S : Set (Set UltrafilterCorkscrewTreeNonUrysohn),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  uct_not_countableChainCondition

theorem uctNonUrysohn_not_countablyTightSpace :
    ¬CountablyTightSpace UltrafilterCorkscrewTreeNonUrysohn :=
  uct_not_countablyTightSpace

theorem uctNonUrysohn_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace UltrafilterCorkscrewTreeNonUrysohn :=
  uct_not_sequentiallyDiscreteSpace

theorem uctNonUrysohn_not_secondCategory :
    ¬¬IsMeagre (Set.univ : Set UltrafilterCorkscrewTreeNonUrysohn) :=
  uct_not_secondCategory

theorem uctNonUrysohn_semiregularSpace :
    SemiregularSpace UltrafilterCorkscrewTreeNonUrysohn :=
  uct_semiregularSpace

theorem uctNonUrysohn_not_metacompactSpace :
    ¬MetacompactSpace UltrafilterCorkscrewTreeNonUrysohn :=
  uct_not_metacompactSpace

theorem uctNonUrysohn_not_countablyParacompactSpace :
    ¬CountablyParacompactSpace UltrafilterCorkscrewTreeNonUrysohn :=
  uct_not_countablyParacompactSpace

-- 2. UltrafilterCorkscrewTreeIrregularLattice
theorem uctIrregularLattice_hasCountableDispersionSet :
    HasCountableDispersionSet UltrafilterCorkscrewTreeIrregularLattice :=
  uct_hasCountableDispersionSet

theorem uctIrregularLattice_not_ccc :
    ¬(∀ S : Set (Set UltrafilterCorkscrewTreeIrregularLattice),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  uct_not_countableChainCondition

theorem uctIrregularLattice_not_countablyTightSpace :
    ¬CountablyTightSpace UltrafilterCorkscrewTreeIrregularLattice :=
  uct_not_countablyTightSpace

theorem uctIrregularLattice_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace UltrafilterCorkscrewTreeIrregularLattice :=
  uct_not_sequentiallyDiscreteSpace

theorem uctIrregularLattice_not_secondCategory :
    ¬¬IsMeagre (Set.univ : Set UltrafilterCorkscrewTreeIrregularLattice) :=
  uct_not_secondCategory

theorem uctIrregularLattice_semiregularSpace :
    SemiregularSpace UltrafilterCorkscrewTreeIrregularLattice :=
  uct_semiregularSpace

theorem uctIrregularLattice_not_metacompactSpace :
    ¬MetacompactSpace UltrafilterCorkscrewTreeIrregularLattice :=
  uct_not_metacompactSpace

theorem uctIrregularLattice_not_countablyParacompactSpace :
    ¬CountablyParacompactSpace UltrafilterCorkscrewTreeIrregularLattice :=
  uct_not_countablyParacompactSpace

-- 3. UltrafilterCorkscrewTreeUnit
theorem uctUnit_hasCountableDispersionSet :
    HasCountableDispersionSet UltrafilterCorkscrewTreeUnit :=
  uct_hasCountableDispersionSet

theorem uctUnit_not_ccc :
    ¬(∀ S : Set (Set UltrafilterCorkscrewTreeUnit),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  uct_not_countableChainCondition

theorem uctUnit_not_countablyTightSpace :
    ¬CountablyTightSpace UltrafilterCorkscrewTreeUnit :=
  uct_not_countablyTightSpace

theorem uctUnit_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace UltrafilterCorkscrewTreeUnit :=
  uct_not_sequentiallyDiscreteSpace

theorem uctUnit_not_secondCategory :
    ¬¬IsMeagre (Set.univ : Set UltrafilterCorkscrewTreeUnit) :=
  uct_not_secondCategory

theorem uctUnit_not_metacompactSpace :
    ¬MetacompactSpace UltrafilterCorkscrewTreeUnit :=
  uct_not_metacompactSpace

theorem uctUnit_not_countablyParacompactSpace :
    ¬CountablyParacompactSpace UltrafilterCorkscrewTreeUnit :=
  uct_not_countablyParacompactSpace

-- 4. UltrafilterCorkscrewTreeNonUrysohnRudin
theorem uctNonUrysohnRudin_hasCountableDispersionSet :
    HasCountableDispersionSet UltrafilterCorkscrewTreeNonUrysohnRudin := by
  let _ : TotallySeparatedSpace RudinDowker.Space := PSpace.totallySeparatedSpace
  let _ : TotallyDisconnectedSpace (NonUrysohn ⊕ RudinDowker.Space) :=
    S1ClusterCTree.totallyDisconnectedSpace_sum
  exact uct_hasCountableDispersionSet

theorem uctNonUrysohnRudin_not_ccc :
    ¬(∀ S : Set (Set UltrafilterCorkscrewTreeNonUrysohnRudin),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  uct_not_countableChainCondition

theorem uctNonUrysohnRudin_not_countablyTightSpace :
    ¬CountablyTightSpace UltrafilterCorkscrewTreeNonUrysohnRudin :=
  uct_not_countablyTightSpace

theorem uctNonUrysohnRudin_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace UltrafilterCorkscrewTreeNonUrysohnRudin :=
  uct_not_sequentiallyDiscreteSpace

theorem uctNonUrysohnRudin_not_secondCategory :
    ¬¬IsMeagre (Set.univ : Set UltrafilterCorkscrewTreeNonUrysohnRudin) :=
  uct_not_secondCategory

theorem uctNonUrysohnRudin_semiregularSpace :
    SemiregularSpace UltrafilterCorkscrewTreeNonUrysohnRudin :=
  uct_semiregularSpace

theorem uctNonUrysohnRudin_not_lindelofSpace :
    ¬LindelofSpace UltrafilterCorkscrewTreeNonUrysohnRudin :=
  uct_not_lindelofSpace

-- 5. UltrafilterCorkscrewTreeIrregularLatticeRudin
theorem uctIrregularLatticeRudin_hasCountableDispersionSet :
    HasCountableDispersionSet UltrafilterCorkscrewTreeIrregularLatticeRudin := by
  let _ : TotallySeparatedSpace RudinDowker.Space := PSpace.totallySeparatedSpace
  let _ : TotallyDisconnectedSpace (IrregularLattice ⊕ RudinDowker.Space) :=
    S1ClusterCTree.totallyDisconnectedSpace_sum
  exact uct_hasCountableDispersionSet

theorem uctIrregularLatticeRudin_not_ccc :
    ¬(∀ S : Set (Set UltrafilterCorkscrewTreeIrregularLatticeRudin),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  uct_not_countableChainCondition

theorem uctIrregularLatticeRudin_not_countablyTightSpace :
    ¬CountablyTightSpace UltrafilterCorkscrewTreeIrregularLatticeRudin :=
  uct_not_countablyTightSpace

theorem uctIrregularLatticeRudin_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace UltrafilterCorkscrewTreeIrregularLatticeRudin :=
  uct_not_sequentiallyDiscreteSpace

theorem uctIrregularLatticeRudin_not_secondCategory :
    ¬¬IsMeagre (Set.univ : Set UltrafilterCorkscrewTreeIrregularLatticeRudin) :=
  uct_not_secondCategory

theorem uctIrregularLatticeRudin_semiregularSpace :
    SemiregularSpace UltrafilterCorkscrewTreeIrregularLatticeRudin :=
  uct_semiregularSpace

theorem uctIrregularLatticeRudin_not_lindelofSpace :
    ¬LindelofSpace UltrafilterCorkscrewTreeIrregularLatticeRudin :=
  uct_not_lindelofSpace

-- 6. UltrafilterCorkscrewTreeRudin
theorem uctRudin_hasCountableDispersionSet :
    HasCountableDispersionSet UltrafilterCorkscrewTreeRudin := by
  let _ : TotallySeparatedSpace RudinDowker.Space := PSpace.totallySeparatedSpace
  exact uct_hasCountableDispersionSet

theorem uctRudin_not_ccc :
    ¬(∀ S : Set (Set UltrafilterCorkscrewTreeRudin),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  uct_not_countableChainCondition

theorem uctRudin_not_countablyTightSpace :
    ¬CountablyTightSpace UltrafilterCorkscrewTreeRudin :=
  uct_not_countablyTightSpace

theorem uctRudin_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace UltrafilterCorkscrewTreeRudin :=
  uct_not_sequentiallyDiscreteSpace

theorem uctRudin_not_secondCategory :
    ¬¬IsMeagre (Set.univ : Set UltrafilterCorkscrewTreeRudin) :=
  uct_not_secondCategory

end UltrafilterCorkscrewTreeSpacesInst

end TopologyByExample.CorkscrewMillerMainClosures

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
section _Consolidated_003

/-!
# Compact subsets of sequentially discrete spaces

A space is *sequentially discrete* if every convergent sequence is eventually equal to its limit.
Such a space is `T₁`, and may still contain infinite compact sets (the Stone–Čech
compactification of `ℕ` is an example). This file shows that it cannot if the space is small in
one of several senses: then every compact subset is finite, that is, the space is anticompact.

## Main results

* `SequentiallyDiscreteSpace.t1Space`: a sequentially discrete space is `T₁`.
* `SequentiallyDiscreteSpace.exists_isOpen_infinite_diff`: every point has an open neighbourhood
  missing infinitely many points of a given infinite set.
* `SequentiallyDiscreteSpace.infinite_iInter_of_antitone`: a decreasing sequence of infinite
  closed sets, the first of them compact, has an infinite intersection.
* `SequentiallyDiscreteSpace.finite_of_compactSpace_of_hereditarilyLindelofSpace`: a compact,
  hereditarily Lindelöf, sequentially discrete space is finite. By Zorn's lemma there would
  otherwise be a minimal infinite closed set, since the intersection of a chain of closed sets is
  the intersection of countably many of them; and a neighbourhood of one of its points missing
  infinitely many others contradicts minimality.
* `SequentiallyDiscreteSpace.anticompactSpace_of_hereditarilyLindelofSpace`,
  `SequentiallyDiscreteSpace.anticompactSpace_of_countable`: a sequentially discrete space that
  is hereditarily Lindelöf, in particular one that is countable, is anticompact.
* `SequentiallyDiscreteSpace.anticompactSpace_of_gdeltaSpace`,
  `SequentiallyDiscreteSpace.anticompactSpace_of_perfectlyNormalSpace`,
  `SequentiallyDiscreteSpace.anticompactSpace_of_submetrizableSpace`: the same holds if closed
  sets are `Gδ`, in particular in a perfectly normal space, and in a submetrizable space. In
  each case the compact subspaces are hereditarily Lindelöf.
* `SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace`: a scattered sequentially
  discrete space is anticompact.
* `SequentiallyDiscreteSpace.anticompactSpace_of_radialSpace`: a radial sequentially discrete
  space is anticompact.
* `SequentiallyDiscreteSpace.anticompactSpace_of_orderTopology`: a sequentially discrete
  linearly ordered space is anticompact.

An anticompact space is coherent (`coherentSpace_of_anticompactSpace`) and well-filtered
(`anticompact_wellFilteredSpace`), and an anticompact `T₁` space is KC
(`kcSpace_of_anticompactSpace_of_t1Space`) and has KC square
(`kcSquare_of_t1Space_of_anticompactSpace`), so each result above gives all of these.

No separation axiom is assumed anywhere.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace SequentiallyDiscreteSpace

/-! ### Separation and thinning -/

/-- A sequentially discrete space is `T₁`: its sequences have unique limits. -/
theorem t1Space [SequentiallyDiscreteSpace X] : T1Space X :=
  have := uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace (X := X)
  t1Space_of_uniqueSequentialLimitsSpace

/-- In a sequentially discrete space every point `x` has an open neighbourhood missing infinitely
many points of a given infinite set: otherwise an injective sequence in the set would converge
to `x`. -/
theorem exists_isOpen_infinite_diff [SequentiallyDiscreteSpace X] {A : Set X} (hA : A.Infinite)
    (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ (A \ U).Infinite := by
  by_contra! h
  let a := hA.natEmbedding A
  have ht : Tendsto (fun n ↦ (a n : X)) atTop (𝓝 x) := by
    rw [tendsto_nhds]
    intro U hU hxU
    have hfin : {n | (a n : X) ∉ U}.Finite := by
      refine Set.Finite.of_finite_image (f := fun n ↦ (a n : X))
        ((h U hU hxU).subset ?_)
        (Subtype.val_injective.comp a.injective).injOn
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨(a n).property, hn⟩
    rw [← Nat.cofinite_eq_atTop]
    exact mem_of_superset hfin.compl_mem_cofinite fun n hn ↦ not_not.1 hn
  obtain ⟨N, hN⟩ := eventually_atTop.1 (eventually_eq_of_tendsto _ _ ht)
  have he : a N = a (N + 1) := Subtype.ext ((hN N le_rfl).trans (hN (N + 1) N.le_succ).symm)
  exact N.succ_ne_self (a.injective he).symm

/-- In a sequentially discrete space every finite set has an open neighbourhood missing
infinitely many points of a given infinite set. -/
theorem exists_isOpen_superset_infinite_diff [SequentiallyDiscreteSpace X] {A : Set X}
    (hA : A.Infinite) {E : Set X} (hE : E.Finite) :
    ∃ U : Set X, IsOpen U ∧ E ⊆ U ∧ (A \ U).Infinite := by
  induction E, hE using Set.Finite.induction_on with
  | empty => exact ⟨∅, isOpen_empty, subset_rfl, by simpa using hA⟩
  | @insert x E _ _ ih =>
    obtain ⟨U, hU, hEU, hAU⟩ := ih
    obtain ⟨V, hV, hxV, hAV⟩ := exists_isOpen_infinite_diff hAU x
    exact ⟨U ∪ V, hU.union hV,
      insert_subset (Or.inr hxV) (hEU.trans subset_union_left), by rwa [← sdiff_sdiff]⟩

/-! ### Decreasing sequences of infinite closed sets -/

/-- In a sequentially discrete space the intersection of a decreasing sequence of infinite closed
sets, the first of which is compact, is infinite.

If the intersection `E` were finite, choose a point of each set outside `E`. These points form an
infinite set almost contained in every set of the sequence. Some neighbourhood of `E` misses
infinitely many of them, but by compactness it contains one of the sets. -/
theorem infinite_iInter_of_antitone [SequentiallyDiscreteSpace X] {F : ℕ → Set X} (hF : Antitone F)
    (hc : ∀ n, IsClosed (F n)) (h0 : IsCompact (F 0)) (hi : ∀ n, (F n).Infinite) :
    (⋂ n, F n).Infinite := by
  intro hfin
  choose k hk using fun n ↦ ((hi n).sdiff hfin).nonempty
  have hrange : (range k).Infinite := by
    intro hr
    have := hr.to_subtype
    obtain ⟨z, hz⟩ := Finite.exists_infinite_fiber (rangeFactorization k)
    have hz' : (rangeFactorization k ⁻¹' {z}).Infinite := Set.infinite_coe_iff.1 hz
    have hzmem : (z : X) ∈ ⋂ n, F n := by
      refine mem_iInter.2 fun n ↦ ?_
      obtain ⟨m, hm, hnm⟩ := hz'.exists_gt n
      have hkm : k m = z := congrArg Subtype.val hm
      exact hkm ▸ hF hnm.le (hk m).1
    obtain ⟨m, hm⟩ := hz'.nonempty
    have hkm : k m = z := congrArg Subtype.val hm
    exact (hk m).2 (hkm ▸ hzmem)
  obtain ⟨O, hO, hEO, hinf⟩ := exists_isOpen_superset_infinite_diff hrange hfin
  obtain ⟨N, hN⟩ : ∃ N, F N ⊆ O := by
    by_contra! hne
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ F n \ O) (fun n ↦ sdiff_subset_sdiff_left (hF n.le_succ))
      (fun n ↦ not_subset.1 (hne n)) (h0.diff hO) (fun n ↦ (hc n).sdiff hO)
    rw [mem_iInter] at hy
    exact (hy 0).2 (hEO (mem_iInter.2 fun n ↦ (hy n).1))
  refine hinf (((finite_Iio N).image k).subset ?_)
  rintro _ ⟨⟨n, rfl⟩, hnO⟩
  refine ⟨n, ?_, rfl⟩
  by_contra hn
  exact hnO (hN (hF (not_lt.1 hn) (hk n).1))

/-! ### Hereditarily Lindelöf spaces -/

/-- A compact, hereditarily Lindelöf, sequentially discrete space is finite.

Otherwise Zorn's lemma gives a minimal infinite closed set: the intersection of a chain of
infinite closed sets is the intersection of countably many of them, because the complement is
Lindelöf, and is therefore infinite by
`SequentiallyDiscreteSpace.infinite_iInter_of_antitone`. But some point of a minimal infinite
closed set has a neighbourhood missing infinitely many of its points. -/
theorem finite_of_compactSpace_of_hereditarilyLindelofSpace [SequentiallyDiscreteSpace X]
    [CompactSpace X] [HereditarilyLindelofSpace X] : Finite X := by
  by_contra hX
  rw [not_finite_iff_infinite] at hX
  let 𝓕 : Set (Set X) := {F | IsClosed F ∧ F.Infinite}
  obtain ⟨M, hM⟩ : ∃ M, Minimal (· ∈ 𝓕) M := by
    refine zorn_superset 𝓕 fun c hc𝓕 hchain ↦ ?_
    rcases c.eq_empty_or_nonempty with rfl | ⟨F₀, hF₀⟩
    · exact ⟨univ, ⟨isClosed_univ, infinite_univ⟩, by simp⟩
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun F hF ↦ (hc𝓕 hF).1, ?_⟩,
      fun F hF ↦ sInter_subset_of_mem hF⟩
    -- Countably many members of the chain have the same intersection.
    obtain ⟨r, hrc, hr, hcover⟩ :=
      (HereditarilyLindelofSpace.isLindelof (⋂₀ c)ᶜ).elim_countable_subcover_image
        (b := c) (c := fun F ↦ Fᶜ) (fun F hF ↦ (hc𝓕 hF).1.isOpen_compl) (by
          intro x hx
          simp only [mem_compl_iff, mem_sInter, not_forall] at hx
          obtain ⟨F, hF, hxF⟩ := hx
          exact mem_biUnion hF hxF)
    obtain ⟨G, hG⟩ := (hr.insert F₀).exists_eq_range (insert_nonempty _ _)
    have hGc : ∀ n, G n ∈ c := fun n ↦
      insert_subset hF₀ hrc (hG ▸ mem_range_self n)
    -- Each initial intersection contains its least member, so it is infinite.
    have hleast : ∀ n, ∃ j, ∀ i ≤ n, G j ⊆ G i := by
      intro n
      induction n with
      | zero => exact ⟨0, fun i hi ↦ by rw [Nat.le_zero.1 hi]⟩
      | succ n ih =>
        obtain ⟨j, hj⟩ := ih
        rcases hchain.total (hGc j) (hGc (n + 1)) with h | h
        · exact ⟨j, fun i hi ↦ (Nat.le_succ_iff.1 hi).elim (hj i) fun he ↦ he ▸ h⟩
        · exact ⟨n + 1, fun i hi ↦
            (Nat.le_succ_iff.1 hi).elim (fun hi ↦ h.trans (hj i hi)) fun he ↦ he ▸ subset_rfl⟩
    let H : ℕ → Set X := fun n ↦ ⋂ i ∈ Iic n, G i
    have hH : (⋂ n, H n).Infinite :=
      infinite_iInter_of_antitone (fun m n hmn ↦ biInter_subset_biInter_left (Iic_subset_Iic.2 hmn))
        (fun n ↦ isClosed_biInter fun i _ ↦ (hc𝓕 (hGc i)).1)
        (isClosed_biInter fun i _ ↦ (hc𝓕 (hGc i)).1).isCompact
        (fun n ↦ by
          obtain ⟨j, hj⟩ := hleast n
          exact (hc𝓕 (hGc j)).2.mono (subset_iInter₂ hj))
    refine hH.mono fun x hx ↦ ?_
    have hxG : ∀ n, x ∈ G n := fun n ↦ mem_iInter₂.1 (mem_iInter.1 hx n) n (mem_Iic.2 le_rfl)
    by_contra hxc
    obtain ⟨F, hFr, hxF⟩ := mem_iUnion₂.1 (hcover hxc)
    obtain ⟨n, rfl⟩ : F ∈ range G := hG ▸ mem_insert_of_mem _ hFr
    exact hxF (hxG n)
  obtain ⟨x, hxM⟩ := hM.prop.2.nonempty
  obtain ⟨U, hU, hxU, hMU⟩ := exists_isOpen_infinite_diff hM.prop.2 x
  exact (hM.le_of_le ⟨hM.prop.1.sdiff hU, hMU⟩ sdiff_subset hxM).2 hxU

/-- A hereditarily Lindelöf sequentially discrete space is anticompact. -/
theorem anticompactSpace_of_hereditarilyLindelofSpace [SequentiallyDiscreteSpace X]
    [HereditarilyLindelofSpace X] : AnticompactSpace X where
  finite_of_isCompact K hK := by
    have : CompactSpace K := isCompact_iff_compactSpace.mp hK
    have := SequentiallyDiscreteSpace.subtype K
    exact Set.finite_coe_iff.mp finite_of_compactSpace_of_hereditarilyLindelofSpace

/-- A countable sequentially discrete space is anticompact. -/
theorem anticompactSpace_of_countable [SequentiallyDiscreteSpace X] [Countable X] :
    AnticompactSpace X :=
  have : HereditarilyLindelofSpace X := ⟨fun s _ ↦ s.to_countable.isLindelof⟩
  anticompactSpace_of_hereditarilyLindelofSpace

/-! ### Spaces whose compact subspaces are hereditarily Lindelöf -/

/-- A sequentially discrete space in which closed sets are `Gδ` is anticompact: its compact
subspaces are hereditarily Lindelöf. -/
theorem anticompactSpace_of_gdeltaSpace [SequentiallyDiscreteSpace X] [GDeltaSpace X] :
    AnticompactSpace X where
  finite_of_isCompact K hK := by
    have : CompactSpace K := isCompact_iff_compactSpace.mp hK
    have : GDeltaSpace K := GDeltaSpace.of_isInducing IsInducing.subtypeVal
    have : HereditarilyLindelofSpace K := GDeltaSpace.hereditarilyLindelof
    have := SequentiallyDiscreteSpace.subtype K
    exact Set.finite_coe_iff.mp finite_of_compactSpace_of_hereditarilyLindelofSpace

/-- A perfectly normal sequentially discrete space is anticompact. -/
theorem anticompactSpace_of_perfectlyNormalSpace [SequentiallyDiscreteSpace X]
    [PerfectlyNormalSpace X] : AnticompactSpace X :=
  have := GDeltaSpace.of_perfectlyNormal (X := X)
  anticompactSpace_of_gdeltaSpace

/-- A compact sequentially discrete space with a continuous injection into a metrizable space is
finite: the injection is an embedding, so the space is compact and metrizable. -/
theorem finite_of_compactSpace_of_injective_metrizable {Y : Type*} [TopologicalSpace Y]
    [TopologicalSpace.MetrizableSpace Y] [SequentiallyDiscreteSpace X] [CompactSpace X] {f : X → Y}
    (hf : Continuous f) (hinj : Function.Injective f) : Finite X := by
  have : TopologicalSpace.MetrizableSpace X :=
    (hf.isClosedEmbedding hinj).isEmbedding.metrizableSpace
  have := GDeltaSpace.of_perfectlyNormal (X := X)
  have : HereditarilyLindelofSpace X := GDeltaSpace.hereditarilyLindelof
  exact finite_of_compactSpace_of_hereditarilyLindelofSpace

/-- A submetrizable sequentially discrete space is anticompact: a compact subspace has the same
topology in the coarser metrizable topology. -/
theorem anticompactSpace_of_submetrizableSpace [SequentiallyDiscreteSpace X]
    [SubmetrizableSpace X] : AnticompactSpace X where
  finite_of_isCompact K hK := by
    let τ : TopologicalSpace K := inferInstance
    have hc : CompactSpace K := isCompact_iff_compactSpace.mp hK
    have hd := SequentiallyDiscreteSpace.subtype K
    have hf : Continuous (Subtype.val : K → X) := continuous_subtypeVal
    obtain ⟨t, hle, ht⟩ := SubmetrizableSpace.exists_metrizable_le (X := X)
    exact Set.finite_coe_iff.mp (@finite_of_compactSpace_of_injective_metrizable K τ X t ht hd hc
      Subtype.val (continuous_le_rng hle hf) Subtype.val_injective)

/-! ### Scattered spaces -/

/-- Call an open set *thin* if the closed sets it contains are finite. In a sequentially discrete
space a closed set covered by finitely many thin sets is finite. -/
private theorem finite_of_subset_sUnion [SequentiallyDiscreteSpace X] {t : Set (Set X)}
    (ht : t.Finite)
    (hthin : ∀ V ∈ t, IsOpen V ∧ ∀ C : Set X, IsClosed C → C ⊆ V → C.Finite)
    {C : Set X} (hC : IsClosed C) (hCt : C ⊆ ⋃₀ t) : C.Finite := by
  induction t, ht using Set.Finite.induction_on generalizing C with
  | empty => exact (subset_empty_iff.1 (by simpa using hCt)) ▸ finite_empty
  | @insert V t _ _ ih =>
    have hopen : IsOpen (⋃₀ t) := isOpen_sUnion fun W hW ↦ (hthin W (mem_insert_of_mem _ hW)).1
    have hE : (C \ ⋃₀ t).Finite := by
      refine (hthin V (mem_insert _ _)).2 _ (hC.sdiff hopen) ?_
      rintro x ⟨hxC, hxt⟩
      rw [sUnion_insert] at hCt
      exact (hCt hxC).resolve_right hxt
    by_contra hCinf
    obtain ⟨O, hO, hEO, hinf⟩ := exists_isOpen_superset_infinite_diff hCinf hE
    refine hinf (ih (fun W hW ↦ hthin W (mem_insert_of_mem _ hW)) (hC.sdiff hO) ?_)
    rintro x ⟨hxC, hxO⟩
    by_contra hxt
    exact hxO (hEO ⟨hxC, hxt⟩)

/-- A compact, scattered, sequentially discrete space is finite.

Call an open set thin if the closed sets it contains are finite. By compactness every closed set
inside the union `G` of the thin sets is finite. If `G` is not the whole space, its complement has
an isolated point `p`, with an open neighbourhood `V` meeting the complement only in `p`. Since
`V` is not thin it contains an infinite closed set `C`, and a neighbourhood `O` of `p` misses
infinitely many points of `C`. Then `C \ O` is an infinite closed subset of `G`. -/
theorem finite_of_compactSpace_of_scatteredSpace [SequentiallyDiscreteSpace X] [CompactSpace X]
    [ScatteredSpace X] : Finite X := by
  let 𝒯 : Set (Set X) := {V | IsOpen V ∧ ∀ C : Set X, IsClosed C → C ⊆ V → C.Finite}
  have hfin : ∀ D : Set X, IsClosed D → D ⊆ ⋃₀ 𝒯 → D.Finite := by
    intro D hD hDG
    rw [sUnion_eq_biUnion] at hDG
    obtain ⟨t, ht𝒯, ht, hDt⟩ :=
      hD.isCompact.elim_finite_subcover_image (b := 𝒯) (c := id) (fun V hV ↦ hV.1) hDG
    exact finite_of_subset_sUnion ht (fun V hV ↦ ht𝒯 hV) hD (by rwa [sUnion_eq_biUnion])
  rcases (⋃₀ 𝒯)ᶜ.eq_empty_or_nonempty with hT | hT
  · rw [compl_empty_iff] at hT
    exact Set.finite_univ_iff.1 (hfin univ isClosed_univ hT.ge)
  obtain ⟨p, hpT, U, hU, hUT⟩ := ScatteredSpace.exists_isolated hT
  obtain ⟨V, hVU, hV, hpV⟩ := mem_nhds_iff.1 hU
  obtain ⟨C, hC, hCV, hCinf⟩ : ∃ C : Set X, IsClosed C ∧ C ⊆ V ∧ C.Infinite := by
    by_contra! h
    exact hpT (mem_sUnion_of_mem hpV ⟨hV, fun C hC hCV ↦ h C hC hCV⟩)
  obtain ⟨O, hO, hpO, hinf⟩ := exists_isOpen_infinite_diff hCinf p
  refine (hinf (hfin _ (hC.sdiff hO) ?_)).elim
  rintro x ⟨hxC, hxO⟩
  by_contra hxT
  exact hxO ((hUT ⟨hVU (hCV hxC), hxT⟩ : x = p) ▸ hpO)

/-- A scattered sequentially discrete space is anticompact. -/
theorem anticompactSpace_of_scatteredSpace [SequentiallyDiscreteSpace X] [ScatteredSpace X] :
    AnticompactSpace X where
  finite_of_isCompact K hK := by
    have : CompactSpace K := isCompact_iff_compactSpace.mp hK
    have : ScatteredSpace K :=
      ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
    have := SequentiallyDiscreteSpace.subtype K
    exact Set.finite_coe_iff.mp finite_of_compactSpace_of_scatteredSpace

/-! ### Radial spaces -/

/-- A radial sequentially discrete space is anticompact.

A countably infinite subset `A` of a compact set has an accumulation point `x`. By radiality a
well-ordered subset of `A \ {x}` converges to `x`. It is countable, so a sequence in it converges
to `x`, although none of its terms is `x`. -/
theorem anticompactSpace_of_radialSpace [SequentiallyDiscreteSpace X] [RadialSpace X] :
    AnticompactSpace X where
  finite_of_isCompact K hK := by
    by_contra hKinf
    let a := (show K.Infinite from hKinf).natEmbedding K
    let A : Set X := range fun n ↦ (a n : X)
    have hAinf : A.Infinite :=
      infinite_range_of_injective (Subtype.val_injective.comp a.injective)
    have hAK : A ⊆ K := by
      rintro _ ⟨n, rfl⟩
      exact (a n).property
    obtain ⟨x, -, hx⟩ := hAinf.exists_accPt_of_subset_isCompact hK hAK
    rw [accPt_principal_iff_clusterPt, ← mem_closure_iff_clusterPt] at hx
    obtain ⟨S, _, _, _, hSA, hS⟩ := RadialSpace.out (A \ {x}) x hx
    have : Countable S := ((countable_range _).mono (hSA.trans sdiff_subset)).to_subtype
    obtain ⟨u, hu⟩ := (atTop : Filter S).exists_seq_tendsto
    obtain ⟨n, hn⟩ := (eventually_eq_of_tendsto _ x (hS.comp hu)).exists
    exact (hSA (u n).property).2 hn

/-! ### Linearly ordered spaces -/

/-- A sequentially discrete linearly ordered space is anticompact: an infinite compact set
contains a strictly monotone sequence, which converges to its supremum or infimum. -/
theorem anticompactSpace_of_orderTopology [LinearOrder X] [OrderTopology X]
    [SequentiallyDiscreteSpace X] : AnticompactSpace X where
  finite_of_isCompact K hK := by
    by_contra hKinf
    let a := (show K.Infinite from hKinf).natEmbedding K
    obtain ⟨g, hg⟩ := exists_increasing_or_nonincreasing_subseq (· < ·) fun n ↦ (a n : X)
    let u : ℕ → X := fun n ↦ a (g n)
    have huinj : Function.Injective u :=
      (Subtype.val_injective.comp a.injective).comp g.injective
    have hcl : IsCompact (closure (range u)) := by
      refine hK.of_isClosed_subset isClosed_closure (closure_minimal ?_ hK.isClosed)
      rintro _ ⟨n, rfl⟩
      exact (a (g n)).property
    have hne : (closure (range u)).Nonempty := (range_nonempty u).closure
    have key : ∀ x, ¬Tendsto u atTop (𝓝 x) := fun x hx ↦ by
      obtain ⟨N, hN⟩ := eventually_atTop.1 (eventually_eq_of_tendsto _ _ hx)
      exact N.succ_ne_self (huinj ((hN N le_rfl).trans (hN (N + 1) N.le_succ).symm)).symm
    rcases hg with hinc | hdec
    · obtain ⟨x, -, hx⟩ := hcl.exists_isLUB hne
      rw [← isLUB_iff_of_subset_of_subset_closure subset_closure subset_rfl] at hx
      refine key x (tendsto_atTop_isLUB (fun m n hmn ↦ ?_) hx)
      exact hmn.lt_or_eq.elim (fun h ↦ (hinc m n h).le) fun h ↦ h ▸ le_rfl
    · obtain ⟨x, -, hx⟩ := hcl.exists_isGLB hne
      rw [← isGLB_iff_of_subset_of_subset_closure subset_closure subset_rfl] at hx
      refine key x (tendsto_atTop_isGLB (fun m n hmn ↦ ?_) hx)
      exact hmn.lt_or_eq.elim (fun h ↦ not_lt.1 (hdec m n h)) fun h ↦ h ▸ le_rfl

end SequentiallyDiscreteSpace

end TopologyByExample

end

end _Consolidated_003
