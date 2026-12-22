/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.NovakCofiniteExtension
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Spaces.TinyBundle017
import Mathlib.Tactic.TypeStar

/-!
# Remaining transfer theorems and counterexamples for countable powers

Resolves the remaining transfer questions for the countable power `ℕ → X` across the core
topological properties:

* Retract and inducing-map inheritance for `CountablyTightSpace`, `FrechetUrysohnSpace`,
  `SequentialSpace`, `ParacompactSpace`, `CountablyParacompactSpace`, `MetacompactSpace`, and
  `CountablyMetacompactSpace`, yielding unconditional reflection by `ℕ → X`.
* Reflection of `FullyT4Space`, `FullyT4Space ∧ T1Space`, `SemiregularSpace` (upgrading to an
  equivalence), and `LimitPointCompact`.
* Preservation and reflection of `SigmaLocallyFiniteBase` and `KCSquare`.
* Exact characterisations of `KCSpace (ℕ → X) ↔ KCSquare X`,
  `BiconnectedSpace (ℕ → X) ↔ Subsingleton X`, and
  `HasDispersionPoint (ℕ → X) ↔ Nonempty X ∧ Subsingleton X`.
* Counterexamples refuting:
  * reflection of `LocallyInjectivelyPathConnectedSpace` (`ℕ → WithTopology Bool ⊤`);
  * preservation of `PseudocompactSpace`, `CountablyCompactSpace`, and limit-point compactness
    (`ℕ → NovakSpace.Carrier`);
  * preservation of `CountablyMetacompactSpace` (`ℕ → NovakCofiniteExtension.Space`);
  * preservation of `KCSpace` (`ℕ → OnePoint SequentialFan`);
  * preservation of second category (`ℕ → VanMillPolBaireSpace`);
  * preservation of `FrechetUrysohnSpace` (`ℕ → SequentialFan`);
  * preservation of `CountablyTightSpace`, `SequentialSpace`, and `FrechetUrysohnSpace`
    (`ℕ → RealCofiniteFan`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.CorePowerTransfers

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### 1. General retract and inducing-map lemmas -/

/-- The constant-sequence map `X → (ℕ → X)` is a topological embedding. -/
theorem isEmbedding_const_nat : IsEmbedding (Function.const ℕ : X → ℕ → X) :=
  Function.LeftInverse.isEmbedding (f := fun f : ℕ → X ↦ f 0) (g := Function.const ℕ)
    (fun _ ↦ rfl) (continuous_apply 0) (continuous_pi fun _ ↦ continuous_id)

/-- Embedding the square `X × X` into the countable power `ℕ → X` as a retract. -/
private theorem isEmbedding_prod_to_pi_nat :
    IsEmbedding (fun p : X × X ↦ fun n : ℕ ↦ if n = 0 then p.1 else p.2) :=
  Function.LeftInverse.isEmbedding (f := fun f : ℕ → X ↦ (f 0, f 1))
    (g := fun p : X × X ↦ fun n : ℕ ↦ if n = 0 then p.1 else p.2)
    (fun ⟨_, _⟩ ↦ by simp)
    ((continuous_apply 0).prodMk (continuous_apply 1))
    (continuous_pi fun n ↦ by
      by_cases h0 : n = 0
      · simpa only [h0, ↓reduceIte] using continuous_fst
      · simpa [h0] using continuous_snd)

/-- Countable tightness passes to subspaces (more generally, along inducing maps). -/
theorem countablyTightSpace_of_isInducing {e : X → Y} (he : IsInducing e)
    [CountablyTightSpace Y] : CountablyTightSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  have hex : e x ∈ closure (e '' A) := by
    rw [he.closure_eq_preimage_closure_image] at hx
    exact hx
  obtain ⟨C, hCA, hCc, hxC⟩ := CountablyTightSpace.out (e '' A) (e x) hex
  have hmem : ∀ y ∈ C, ∃ a ∈ A, e a = y := fun y hy ↦ hCA hy
  choose g hgA hge using hmem
  let B : Set X := {a | ∃ y, ∃ hy : y ∈ C, g y hy = a}
  refine ⟨B, ?_, ?_, ?_⟩
  · rintro a ⟨y, hy, rfl⟩
    exact hgA y hy
  · have hBeq : B = range (fun y : C ↦ g y.val y.property) := by
      ext a
      simp only [mem_ofPred_eq, mem_range, Subtype.exists, B]
    rw [hBeq]
    have : Countable C := hCc.to_subtype
    exact countable_range _
  · rw [he.closure_eq_preimage_closure_image]
    refine closure_mono (fun y hy ↦ ?_) hxC
    exact ⟨g y hy, ⟨y, hy, rfl⟩, hge y hy⟩

/-- The Fréchet–Urysohn property passes along inducing maps. -/
theorem frechetUrysohnSpace_of_isInducing {e : X → Y} (he : IsInducing e)
    [FrechetUrysohnSpace Y] : FrechetUrysohnSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  have hex : e x ∈ closure (e '' A) := by
    rw [he.closure_eq_preimage_closure_image] at hx
    exact hx
  obtain ⟨u, huA, hux⟩ := FrechetUrysohnSpace.closure_subset_seqClosure (e '' A) hex
  have hmem : ∀ n, ∃ a ∈ A, e a = u n := fun n ↦ huA n
  choose a haA hae using hmem
  refine ⟨a, haA, ?_⟩
  rw [he.tendsto_nhds_iff]
  simpa only [comp_def, hae] using hux

/-- Sequentiality passes to continuous retracts. -/
theorem sequentialSpace_of_retract {e : X → Y} {r : Y → X}
    (he : Continuous e) (hr : Continuous r) (hre : Function.LeftInverse r e)
    [SequentialSpace Y] : SequentialSpace X := by
  refine ⟨fun s hs ↦ ?_⟩
  have hpre : IsSeqClosed (r ⁻¹' s) := by
    intro u y hu huy
    exact hs (fun n ↦ hu n) ((hr.tendsto y).comp huy)
  have hclosed : IsClosed (r ⁻¹' s) := hpre.isClosed
  have hseq : e ⁻¹' (r ⁻¹' s) = s := by
    ext x
    simp only [mem_preimage, hre x]
  rw [← hseq]
  exact hclosed.preimage he

/-- Paracompactness passes to continuous retracts. -/
theorem paracompactSpace_of_retract.{u} {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {e : X → Y} {r : Y → X}
    (he : Continuous e) (hr : Continuous r) (hre : Function.LeftInverse r e)
    [ParacompactSpace Y] : ParacompactSpace X := by
  refine ⟨fun ι s hso hs ↦ ?_⟩
  have hro : ∀ i, IsOpen (r ⁻¹' s i) := fun i ↦ (hso i).preimage hr
  have hrU : (⋃ i, r ⁻¹' s i) = univ := by
    rw [← preimage_iUnion, hs, preimage_univ]
  obtain ⟨ι', t, hto, htU, htf, hts⟩ := ParacompactSpace.locallyFinite_refinement (X := Y)
    ι (fun i ↦ r ⁻¹' s i) hro hrU
  refine ⟨ι', fun j ↦ e ⁻¹' t j, fun j ↦ (hto j).preimage he, ?_, ?_, ?_⟩
  · rw [← preimage_iUnion, htU, preimage_univ]
  · intro x
    obtain ⟨U, hU, hfin⟩ := htf (e x)
    refine ⟨e ⁻¹' U, he.continuousAt.preimage_mem_nhds hU, hfin.subset ?_⟩
    rintro j ⟨x', hx't, hx'U⟩
    exact ⟨e x', hx't, hx'U⟩
  · intro j
    obtain ⟨i, hi⟩ := hts j
    refine ⟨i, fun x hx ↦ ?_⟩
    have h := hi hx
    change r (e x) ∈ s i at h
    rwa [hre x] at h

/-- Countable paracompactness passes to continuous retracts. -/
theorem countablyParacompactSpace_of_retract {e : X → Y} {r : Y → X}
    (he : Continuous e) (hr : Continuous r) (hre : Function.LeftInverse r e)
    [CountablyParacompactSpace Y] : CountablyParacompactSpace X := by
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := CountablyParacompactSpace.locallyFinite_refinement
    ((fun u ↦ r ⁻¹' u) '' U)
    (hUc.image _)
    (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage hr)
    (by
      refine eq_univ_of_forall fun y ↦ ?_
      obtain ⟨u, hu, hyu⟩ := mem_sUnion.1 (hU ▸ mem_univ (r y))
      exact mem_sUnion.2 ⟨r ⁻¹' u, mem_image_of_mem _ hu, hyu⟩)
  let W : Set (Set X) := (fun v ↦ e ⁻¹' v) '' V
  refine ⟨W, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact (hVo v hv).preimage he
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hV ▸ mem_univ (e x))
    exact mem_sUnion.2 ⟨e ⁻¹' v, mem_image_of_mem _ hv, hxv⟩
  · intro x
    obtain ⟨N, hN, hfin⟩ := hVf (e x)
    refine ⟨e ⁻¹' N, he.continuousAt.preimage_mem_nhds hN, ?_⟩
    have hsub : {w : W | ((w : Set X) ∩ e ⁻¹' N).Nonempty} ⊆
        (fun v : V ↦ (⟨e ⁻¹' v.val, mem_image_of_mem _ v.property⟩ : W)) ''
          {v : V | ((v : Set Y) ∩ N).Nonempty} := by
      rintro ⟨w, v, hv, rfl⟩ ⟨x', hx'v, hx'N⟩
      exact ⟨⟨v, hv⟩, ⟨e x', hx'v, hx'N⟩, rfl⟩
    exact (hfin.image _).subset hsub
  · rintro _ ⟨v, hv, rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv
    refine ⟨u, hu, fun x hx ↦ ?_⟩
    have h := hvu hx
    change r (e x) ∈ u at h
    rwa [hre x] at h

/-- Metacompactness passes to continuous retracts. -/
theorem metacompactSpace_of_retract {e : X → Y} {r : Y → X}
    (he : Continuous e) (hr : Continuous r) (hre : Function.LeftInverse r e)
    [MetacompactSpace Y] : MetacompactSpace X := by
  refine ⟨fun U hUo hU ↦ ?_⟩
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := MetacompactSpace.pointFinite_refinement
    ((fun u ↦ r ⁻¹' u) '' U)
    (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage hr)
    (by
      refine eq_univ_of_forall fun y ↦ ?_
      obtain ⟨u, hu, hyu⟩ := mem_sUnion.1 (hU ▸ mem_univ (r y))
      exact mem_sUnion.2 ⟨r ⁻¹' u, mem_image_of_mem _ hu, hyu⟩)
  let W : Set (Set X) := (fun v ↦ e ⁻¹' v) '' V
  refine ⟨W, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact (hVo v hv).preimage he
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hV ▸ mem_univ (e x))
    exact mem_sUnion.2 ⟨e ⁻¹' v, mem_image_of_mem _ hv, hxv⟩
  · intro x
    have hsub : {w : W | x ∈ (w : Set X)} ⊆
        (fun v : V ↦ (⟨e ⁻¹' v.val, mem_image_of_mem _ v.property⟩ : W)) ''
          {v : V | e x ∈ (v : Set Y)} := by
      rintro ⟨w, v, hv, rfl⟩ hxv
      exact ⟨⟨v, hv⟩, hxv, rfl⟩
    exact ((hVf (e x)).image _).subset hsub
  · rintro _ ⟨v, hv, rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv
    refine ⟨u, hu, fun x hx ↦ ?_⟩
    have h := hvu hx
    change r (e x) ∈ u at h
    rwa [hre x] at h

/-- Countable metacompactness passes to continuous retracts. -/
theorem countablyMetacompactSpace_of_retract {e : X → Y} {r : Y → X}
    (he : Continuous e) (hr : Continuous r) (hre : Function.LeftInverse r e)
    [CountablyMetacompactSpace Y] : CountablyMetacompactSpace X := by
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := CountablyMetacompactSpace.pointFinite_refinement
    ((fun u ↦ r ⁻¹' u) '' U)
    (hUc.image _)
    (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage hr)
    (by
      refine eq_univ_of_forall fun y ↦ ?_
      obtain ⟨u, hu, hyu⟩ := mem_sUnion.1 (hU ▸ mem_univ (r y))
      exact mem_sUnion.2 ⟨r ⁻¹' u, mem_image_of_mem _ hu, hyu⟩)
  let W : Set (Set X) := (fun v ↦ e ⁻¹' v) '' V
  refine ⟨W, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact (hVo v hv).preimage he
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hV ▸ mem_univ (e x))
    exact mem_sUnion.2 ⟨e ⁻¹' v, mem_image_of_mem _ hv, hxv⟩
  · intro x
    have hsub : {w : W | x ∈ (w : Set X)} ⊆
        (fun v : V ↦ (⟨e ⁻¹' v.val, mem_image_of_mem _ v.property⟩ : W)) ''
          {v : V | e x ∈ (v : Set Y)} := by
      rintro ⟨w, v, hv, rfl⟩ hxv
      exact ⟨⟨v, hv⟩, hxv, rfl⟩
    exact ((hVf (e x)).image _).subset hsub
  · rintro _ ⟨v, hv, rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv
    refine ⟨u, hu, fun x hx ↦ ?_⟩
    have h := hvu hx
    change r (e x) ∈ u at h
    rwa [hre x] at h

/-! ### 2. Reflection and preservation theorems for countable powers -/

/-- If `ℕ → X` has countable tightness, so does `X`. -/
theorem countablyTightSpace_of_pi_nat [CountablyTightSpace (ℕ → X)] : CountablyTightSpace X :=
  countablyTightSpace_of_isInducing isEmbedding_const_nat.isInducing

/-- If `ℕ → X` is Fréchet–Urysohn, so is `X`. -/
theorem frechetUrysohnSpace_of_pi_nat [FrechetUrysohnSpace (ℕ → X)] : FrechetUrysohnSpace X :=
  frechetUrysohnSpace_of_isInducing isEmbedding_const_nat.isInducing

/-- If `ℕ → X` is sequential, so is `X`. -/
theorem sequentialSpace_of_pi_nat [SequentialSpace (ℕ → X)] : SequentialSpace X :=
  sequentialSpace_of_retract (e := Function.const ℕ) (r := fun f ↦ f 0)
    (continuous_pi fun _ ↦ continuous_id) (continuous_apply 0) (fun _ ↦ rfl)

/-- If `ℕ → X` is fully `T₄`, so is `X`. -/
theorem fullyT4Space_of_pi_nat [FullyT4Space (ℕ → X)] : FullyT4Space X :=
  fullyT4Space_of_retract (e := Function.const ℕ) (r := fun f ↦ f 0)
    (continuous_pi fun _ ↦ continuous_id) (continuous_apply 0) (fun _ ↦ rfl)

/-- If `ℕ → X` is fully normal, so is `X`. -/
theorem fullyNormal_of_pi_nat (h : FullyT4Space (ℕ → X) ∧ T1Space (ℕ → X)) :
    FullyT4Space X ∧ T1Space X :=
  ⟨@fullyT4Space_of_pi_nat X _ h.1, t1Space_pi_nat_iff.1 h.2⟩

/-- If `ℕ → X` is paracompact, so is `X`. -/
theorem paracompactSpace_of_pi_nat [ParacompactSpace (ℕ → X)] : ParacompactSpace X :=
  paracompactSpace_of_retract (e := Function.const ℕ) (r := fun f ↦ f 0)
    (continuous_pi fun _ ↦ continuous_id) (continuous_apply 0) (fun _ ↦ rfl)

/-- If `ℕ → X` is countably paracompact, so is `X`. -/
theorem countablyParacompactSpace_of_pi_nat [CountablyParacompactSpace (ℕ → X)] :
    CountablyParacompactSpace X :=
  countablyParacompactSpace_of_retract (e := Function.const ℕ) (r := fun f ↦ f 0)
    (continuous_pi fun _ ↦ continuous_id) (continuous_apply 0) (fun _ ↦ rfl)

/-- If `ℕ → X` is metacompact, so is `X`. -/
theorem metacompactSpace_of_pi_nat [MetacompactSpace (ℕ → X)] : MetacompactSpace X :=
  metacompactSpace_of_retract (e := Function.const ℕ) (r := fun f ↦ f 0)
    (continuous_pi fun _ ↦ continuous_id) (continuous_apply 0) (fun _ ↦ rfl)

/-- If `ℕ → X` is countably metacompact, so is `X`. -/
theorem countablyMetacompactSpace_of_pi_nat [CountablyMetacompactSpace (ℕ → X)] :
    CountablyMetacompactSpace X :=
  countablyMetacompactSpace_of_retract (e := Function.const ℕ) (r := fun f ↦ f 0)
    (continuous_pi fun _ ↦ continuous_id) (continuous_apply 0) (fun _ ↦ rfl)

/-- If `ℕ → X` is semiregular, so is `X`. -/
theorem semiregularSpace_of_pi_nat [h : SemiregularSpace (ℕ → X)] : SemiregularSpace X := by
  classical
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · intro s hs
    rw [← hs]
    exact isOpen_interior
  · intro x U hxU hUo
    have hpre : IsOpen ((fun f : ℕ → X ↦ f 0) ⁻¹' U) := hUo.preimage (continuous_apply 0)
    have hxpre : Function.const ℕ x ∈ (fun f : ℕ → X ↦ f 0) ⁻¹' U := hxU
    obtain ⟨W, hWreg, hxW, hWU⟩ := h.isTopologicalBasis.exists_subset_of_mem_open hxpre hpre
    have hWo : IsOpen W := by
      rw [← hWreg]
      exact isOpen_interior
    obtain ⟨I, t, ht, hItW⟩ := isOpen_pi_iff.1 hWo (Function.const ℕ x) hxW
    let t0 : Set X := if 0 ∈ I then t 0 else U
    have ht0o : IsOpen t0 := by
      dsimp only [t0]
      split_ifs with h0
      · exact (ht 0 h0).1
      · exact hUo
    have hxt0 : x ∈ t0 := by
      dsimp only [t0]
      split_ifs with h0
      · exact (ht 0 h0).2
      · exact hxU
    refine ⟨interior (closure t0), ?_, ?_, ?_⟩
    · exact Subset.antisymm (interior_mono (closure_minimal interior_subset isClosed_closure))
        (interior_maximal subset_closure isOpen_interior)
    · exact interior_maximal subset_closure ht0o hxt0
    · intro y hy
      by_cases h0 : 0 ∈ I
      · have hy' : y ∈ interior (closure (t 0)) := by simpa [t0, h0] using hy
        let z : ℕ → X := Function.update (Function.const ℕ x) 0 y
        have hbox_open : IsOpen ((I : Set ℕ).pi fun i ↦ interior (closure (t i))) :=
          isOpen_set_pi I.finite_toSet fun _ _ ↦ isOpen_interior
        have hbox_sub : ((I : Set ℕ).pi fun i ↦ interior (closure (t i))) ⊆ closure W := by
          calc
            ((I : Set ℕ).pi fun i ↦ interior (closure (t i)))
                ⊆ (I : Set ℕ).pi fun i ↦ closure (t i) :=
              pi_mono fun _ _ ↦ interior_subset
            _ = closure ((I : Set ℕ).pi t) := (closure_pi_set (I : Set ℕ) t).symm
            _ ⊆ closure W := closure_mono hItW
        have hz_box : z ∈ (I : Set ℕ).pi fun i ↦ interior (closure (t i)) := by
          intro i hi
          rcases eq_or_ne i 0 with rfl | hne
          · simpa [z] using hy'
          · simp only [z, Function.update_of_ne hne, Function.const_apply]
            exact interior_maximal subset_closure (ht i hi).1 (ht i hi).2
        have hzW : z ∈ W := by
          rw [← hWreg]
          exact interior_maximal hbox_sub hbox_open hz_box
        have hzy : z 0 ∈ U := hWU hzW
        simpa [z] using hzy
      · let z : ℕ → X := Function.update (Function.const ℕ x) 0 y
        have hzIt : z ∈ (I : Set ℕ).pi t := by
          intro i hi
          have hne : i ≠ 0 := fun h' ↦ h0 (h' ▸ hi)
          simp only [z, Function.update_of_ne hne, Function.const_apply]
          exact (ht i hi).2
        have hzy : z 0 ∈ U := hWU (hItW hzIt)
        simpa [z] using hzy

/-- A countable power is semiregular iff the base space is. -/
theorem semiregularSpace_pi_nat_iff : SemiregularSpace (ℕ → X) ↔ SemiregularSpace X :=
  ⟨fun _ ↦ semiregularSpace_of_pi_nat, fun _ ↦ semiregularSpace_pi_nat⟩

/-- Countable powers preserve having a sigma-locally finite base. -/
theorem sigmaLocallyFiniteBase_pi_nat [SigmaLocallyFiniteBase X] :
    SigmaLocallyFiniteBase (ℕ → X) := by
  classical
  obtain ⟨B, hB, hbf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  let ι := Σ F : Finset ℕ, F → ℕ
  have : Countable ι := inferInstance
  have : Nonempty ι := ⟨⟨∅, fun x ↦ nomatch x⟩⟩
  let fam (p : ι) : Set (Set (ℕ → X)) :=
    {w | ∃ u : p.1 → Set X, (∀ i : p.1, u i ∈ B (p.2 i)) ∧
      w = (p.1 : Set ℕ).pi (fun n ↦ if h : n ∈ p.1 then u ⟨n, h⟩ else univ)}
  have hbasis : IsTopologicalBasis (⋃ p : ι, fam p) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · intro w hw
      obtain ⟨p, u, hu, rfl⟩ := mem_iUnion.1 hw
      refine isOpen_set_pi p.1.finite_toSet fun n hn ↦ ?_
      have hn' : n ∈ p.1 := Finset.mem_coe.1 hn
      simp only [hn', ↓reduceDIte]
      exact hB.isOpen (mem_iUnion.2 ⟨p.2 ⟨n, hn'⟩, hu ⟨n, hn'⟩⟩)
    · intro x s hxs hso
      obtain ⟨F, t, ht, hFs⟩ := isOpen_pi_iff.1 hso x hxs
      have hchoose : ∀ i : F, ∃ k : ℕ, ∃ u ∈ B k, x i.val ∈ u ∧ u ⊆ t i.val := by
        intro i
        obtain ⟨u, hu, hxu, hut⟩ := hB.exists_subset_of_mem_open (ht i.val i.property).2
          (ht i.val i.property).1
        obtain ⟨k, hk⟩ := mem_iUnion.1 hu
        exact ⟨k, u, hk, hxu, hut⟩
      choose k u huB hxu hut using hchoose
      let w : Set (ℕ → X) := (F : Set ℕ).pi (fun n ↦ if h : n ∈ F then u ⟨n, h⟩ else univ)
      refine ⟨w, mem_iUnion.2 ⟨⟨F, k⟩, u, huB, rfl⟩, ?_, ?_⟩
      · intro n hn
        have hn' : n ∈ F := Finset.mem_coe.1 hn
        simp only [hn', ↓reduceDIte]
        exact hxu ⟨n, hn'⟩
      · intro y hy
        apply hFs
        intro n hn
        have hn' : n ∈ F := Finset.mem_coe.1 hn
        have hyn := hy n hn
        dsimp only at hyn
        rw [dite_eq_left hn'] at hyn
        exact hut ⟨n, hn'⟩ hyn
  have hlf : ∀ p : ι, LocallyFinite (fun w : fam p ↦ (w : Set (ℕ → X))) := by
    rintro ⟨F, k⟩ x
    have hnbd : ∀ i : F, ∃ N ∈ 𝓝 (x i.val), {b : B (k i) | ((b : Set X) ∩ N).Nonempty}.Finite :=
      fun i ↦ hbf (k i) (x i.val)
    choose N hN hNfin using hnbd
    let M : Set (ℕ → X) := (F : Set ℕ).pi (fun n ↦ if h : n ∈ F then N ⟨n, h⟩ else univ)
    have hM : M ∈ 𝓝 x := by
      rw [nhds_pi]
      refine Filter.mem_pi.2 ⟨F, F.finite_toSet,
        fun n ↦ if h : n ∈ F then N ⟨n, h⟩ else univ, ?_, Subset.rfl⟩
      intro n
      by_cases hn : n ∈ F
      · simp only [hn, ↓reduceDIte]; exact hN ⟨n, hn⟩
      · simp only [hn, ↓reduceDIte]; exact univ_mem
    refine ⟨M, hM, ?_⟩
    let S : Set (∀ i : F, B (k i)) :=
      Set.univ.pi fun i : F ↦ {b : B (k i) | ((b : Set X) ∩ N i).Nonempty}
    have hSfin : S.Finite := Set.Finite.pi fun i ↦ hNfin i
    let Φ : (∀ i : F, B (k i)) → Set (ℕ → X) := fun u ↦
      (F : Set ℕ).pi (fun n ↦ if h : n ∈ F then (u ⟨n, h⟩ : Set X) else univ)
    have hsub : Subtype.val '' {w : fam ⟨F, k⟩ | ((w : Set (ℕ → X)) ∩ M).Nonempty} ⊆ Φ '' S := by
      rintro _ ⟨⟨w, u, hu, rfl⟩, ⟨z, hzw, hzM⟩, rfl⟩
      refine ⟨fun i ↦ ⟨u i, hu i⟩, ?_, rfl⟩
      intro i _
      have h1 := hzw i.val (Finset.mem_coe.2 i.property)
      have h2 := hzM i.val (Finset.mem_coe.2 i.property)
      simp only [i.property, ↓reduceDIte] at h1 h2
      exact ⟨z i.val, h1, h2⟩
    exact ((hSfin.image Φ).subset hsub).of_finite_image Subtype.val_injective.injOn
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  refine ⟨⟨fun n ↦ fam (e n), ?_, fun n ↦ hlf (e n)⟩⟩
  convert hbasis using 1
  ext w
  simp only [mem_iUnion]
  constructor
  · rintro ⟨n, hn⟩; exact ⟨e n, hn⟩
  · rintro ⟨p, hp⟩
    obtain ⟨n, rfl⟩ := he p
    exact ⟨n, hp⟩

/-- A countable power has a sigma-locally finite base iff the base space does. -/
theorem sigmaLocallyFiniteBase_pi_nat_iff :
    SigmaLocallyFiniteBase (ℕ → X) ↔ SigmaLocallyFiniteBase X :=
  ⟨fun _ ↦ sigmaLocallyFiniteBase_of_isInducing isEmbedding_const_nat.isInducing,
   fun _ ↦ sigmaLocallyFiniteBase_pi_nat⟩

/-- If `ℕ → X` is limit-point compact, so is `X`. -/
theorem limitPointCompact_of_pi_nat
    (h : ∀ s : Set (ℕ → X), s.Infinite → ∃ y, AccPt y (𝓟 s)) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro s hs
  have hcs : (Function.const ℕ '' s).Infinite :=
    hs.image (Function.const_injective (α := ℕ)).injOn
  obtain ⟨y, hy⟩ := h (Function.const ℕ '' s) hcs
  by_cases hspec : ∃ a ∈ s, ∃ k : ℕ, y k ≠ a ∧ y k ∈ closure ({a} : Set X)
  · obtain ⟨a, has, k, hne, hcl⟩ := hspec
    refine ⟨y k, ?_⟩
    rw [accPt_iff_nhds]
    intro U hU
    have haU : a ∈ U := by
      rcases mem_closure_iff_nhds.1 hcl U hU with ⟨z, hzU, hza⟩
      rwa [mem_singleton_iff.1 hza] at hzU
    exact ⟨a, ⟨haU, has⟩, hne.symm⟩
  · refine ⟨y 0, ?_⟩
    rw [accPt_iff_nhds]
    intro U hU
    by_cases heq : y = Function.const ℕ (y 0)
    · have hpre : (fun f : ℕ → X ↦ f 0) ⁻¹' U ∈ 𝓝 y :=
        (continuous_apply 0).continuousAt.preimage_mem_nhds hU
      obtain ⟨z, ⟨hzU, a, has, rfl⟩, hzne⟩ := accPt_iff_nhds.1 hy _ hpre
      refine ⟨a, ⟨hzU, has⟩, ?_⟩
      intro ha0
      apply hzne
      rw [heq, ha0]
    · have hexk : ∃ k : ℕ, y k ≠ y 0 := by
        by_contra h'
        push Not at h'
        exact heq (funext h')
      obtain ⟨k, hk⟩ := hexk
      by_cases hy0s : y 0 ∈ s
      · have hnotcl : y k ∉ closure ({y 0} : Set X) := fun hcl ↦
          hspec ⟨y 0, hy0s, k, hk, hcl⟩
        rw [mem_closure_iff_nhds] at hnotcl
        push Not at hnotcl
        obtain ⟨W, hW, hWdisj⟩ := hnotcl
        have hnbd : (fun f : ℕ → X ↦ f 0) ⁻¹' U ∩ (fun f : ℕ → X ↦ f k) ⁻¹' W ∈ 𝓝 y :=
          inter_mem ((continuous_apply 0).continuousAt.preimage_mem_nhds hU)
            ((continuous_apply k).continuousAt.preimage_mem_nhds hW)
        obtain ⟨z, ⟨⟨hzU, hzW⟩, a, has, rfl⟩, -⟩ := accPt_iff_nhds.1 hy _ hnbd
        refine ⟨a, ⟨hzU, has⟩, ?_⟩
        intro ha0
        rw [ha0] at hzW
        exact Set.eq_empty_iff_forall_notMem.1 hWdisj (y 0) ⟨hzW, mem_singleton (y 0)⟩
      · have hpre : (fun f : ℕ → X ↦ f 0) ⁻¹' U ∈ 𝓝 y :=
          (continuous_apply 0).continuousAt.preimage_mem_nhds hU
        obtain ⟨z, ⟨hzU, a, has, rfl⟩, -⟩ := accPt_iff_nhds.1 hy _ hpre
        exact ⟨a, ⟨hzU, has⟩, fun ha0 ↦ hy0s (ha0 ▸ has)⟩

/-! ### 3. KC-space and KC-square transfer theorems -/

/-- The countable power `ℕ → X` is KC iff `X` has KC square. -/
theorem kcSpace_pi_nat_iff_kcSquare : KCSpace (ℕ → X) ↔ KCSquare X := by
  constructor
  · intro h
    refine ⟨⟨fun s hs ↦ ?_⟩⟩
    let e : X × X → ℕ → X := fun p n ↦ if n = 0 then p.1 else p.2
    have hec : Continuous e :=
      continuous_pi fun n ↦ by
        by_cases h0 : n = 0
        · simpa [e, h0] using continuous_fst
        · simpa [e, h0] using continuous_snd
    have heinj : Injective e := by
      intro p q hpq
      have h0 : p.1 = q.1 := by simpa [e] using congrFun hpq 0
      have h1 : p.2 = q.2 := by simpa [e] using congrFun hpq 1
      exact Prod.ext h0 h1
    have hcl : IsClosed (e '' s) := h.isClosed_of_isCompact (e '' s) (hs.image hec)
    simpa only [preimage_image_eq _ heinj] using hcl.preimage hec
  · intro h
    exact kcSpace_pow_of_kcSquare ℕ h

/-- If `ℕ → X` is KC, then `X` is KC. -/
theorem kcSpace_of_pi_nat [h : KCSpace (ℕ → X)] : KCSpace X :=
  @kcSpace_of_kcSquare X _ (kcSpace_pi_nat_iff_kcSquare.1 h)

/-- The homeomorphism `(ℕ → X) × (ℕ → X) ≃ₜ (ℕ → X)` by interleaving even and odd coordinates. -/
private def piNatProdHomeomorph : ((ℕ → X) × (ℕ → X)) ≃ₜ (ℕ → X) where
  toFun p n := if n % 2 = 0 then p.1 (n / 2) else p.2 (n / 2)
  invFun f := (fun n ↦ f (2 * n), fun n ↦ f (2 * n + 1))
  left_inv p := by
    ext n <;> simp [Nat.mul_div_right _ (by decide : 0 < 2), Nat.add_div (by decide : 0 < 2)]
  right_inv f := by
    ext n
    by_cases h : n % 2 = 0
    · simp only [h, ↓reduceIte]
      congr 1
      omega
    · simp only [h, ↓reduceIte]
      congr 1
      omega
  continuous_toFun := continuous_pi fun n ↦ by
    by_cases h : n % 2 = 0
    · simp only [h, ↓reduceIte]
      exact (continuous_apply (n / 2)).comp continuous_fst
    · simp only [h, ↓reduceIte]
      exact (continuous_apply (n / 2)).comp continuous_snd
  continuous_invFun :=
    (continuous_pi fun n ↦ continuous_apply (2 * n)).prodMk
      (continuous_pi fun n ↦ continuous_apply (2 * n + 1))

/-- A countable power has KC square iff the base space does. -/
theorem kcSquare_pi_nat_iff : KCSquare (ℕ → X) ↔ KCSquare X := by
  constructor
  · intro h
    have hkc : KCSpace (ℕ → X) := @kcSpace_of_kcSquare (ℕ → X) _ h
    exact kcSpace_pi_nat_iff_kcSquare.1 hkc
  · intro h
    have hkc : KCSpace (ℕ → X) := kcSpace_pi_nat_iff_kcSquare.2 h
    exact ⟨(Homeomorph.kcSpace_iff piNatProdHomeomorph).2 hkc⟩

/-! ### 4. Biconnectedness and dispersion points of countable powers -/

/-- The homeomorphism `(ℕ → X) ≃ₜ X × (ℕ → X)` peeling off coordinate `0`. -/
private def piNatHeadTailHomeomorph : (ℕ → X) ≃ₜ X × (ℕ → X) where
  toFun f := (f 0, fun n ↦ f (n + 1))
  invFun p n := match n with | 0 => p.1 | n + 1 => p.2 n
  left_inv f := by
    ext n
    cases n <;> rfl
  right_inv p := by
    ext <;> rfl
  continuous_toFun :=
    (continuous_apply 0).prodMk (continuous_pi fun n ↦ continuous_apply (n + 1))
  continuous_invFun := continuous_pi fun n ↦ by
    cases n with
    | zero => exact continuous_fst
    | succ k => exact (continuous_apply k).comp continuous_snd

/-- In a countable power of a connected space with at least two points, the complement of any point
is preconnected. -/
theorem isPreconnected_compl_singleton_pi_nat [PreconnectedSpace X] [Nontrivial X] (p : ℕ → X) :
    IsPreconnected ({p}ᶜ : Set (ℕ → X)) := by
  classical
  have hex : ∀ n, ∃ b : X, b ≠ p n := fun n ↦ exists_ne (p n)
  choose b hb using hex
  have hslice : ∀ (k : ℕ) (c : X), c ≠ p k →
      IsPreconnected {g : ℕ → X | g k = c} ∧ {g : ℕ → X | g k = c} ⊆ ({p}ᶜ : Set (ℕ → X)) := by
    intro k c hc
    constructor
    · let e : (ℕ → X) → (ℕ → X) := fun g ↦ Function.update g k c
      have hec : Continuous e := continuous_pi fun n ↦ by
        by_cases hnk : n = k
        · subst hnk; simpa [e] using continuous_const
        · simpa [e, hnk] using continuous_apply n
      have hrange : range e = {g : ℕ → X | g k = c} := by
        ext g
        constructor
        · rintro ⟨f, rfl⟩; simp [e]
        · intro hgk
          refine ⟨g, funext fun n ↦ ?_⟩
          by_cases hnk : n = k
          · subst hnk; simpa [e] using hgk.symm
          · simp [e, hnk]
      rw [← hrange]
      exact isPreconnected_range hec
    · intro g hgk hgp
      rw [mem_singleton_iff] at hgp
      exact hc (hgp ▸ hgk.symm)
  have hcover : ∀ f ∈ ({p}ᶜ : Set (ℕ → X)),
      ∃ C : Set (ℕ → X), IsPreconnected C ∧ C ⊆ ({p}ᶜ : Set (ℕ → X)) ∧ b ∈ C ∧ f ∈ C := by
    intro f hf
    have hfne : f ≠ p := fun hfp ↦ hf (mem_singleton_iff.2 hfp)
    have hexk : ∃ k, f k ≠ p k := by
      by_contra h'
      push Not at h'
      exact hfne (funext h')
    obtain ⟨k, hk⟩ := hexk
    let m := k + 1
    have hmk : m ≠ k := Nat.succ_ne_self k
    let hpt : ℕ → X := Function.update b k (f k)
    obtain ⟨hC1c, hC1sub⟩ := hslice k (f k) hk
    obtain ⟨hC2c, hC2sub⟩ := hslice m (b m) (hb m)
    refine ⟨{g : ℕ → X | g k = f k} ∪ {g : ℕ → X | g m = b m},
      hC1c.union hpt (by simp [hpt]) (by simp [hpt, hmk]) hC2c,
      union_subset hC1sub hC2sub, Or.inr rfl, Or.inl rfl⟩
  choose C hCc hCsub hbC hfC using hcover
  let 𝒞 : Set (Set (ℕ → X)) := range (fun f : ({p}ᶜ : Set (ℕ → X)) ↦ C f.val f.property)
  have heq : ({p}ᶜ : Set (ℕ → X)) = ⋃₀ 𝒞 := by
    ext f
    constructor
    · intro hf
      exact mem_sUnion.2 ⟨C f hf, ⟨⟨f, hf⟩, rfl⟩, hfC f hf⟩
    · intro hf
      obtain ⟨s, ⟨g, rfl⟩, hfs⟩ := mem_sUnion.1 hf
      exact hCsub g.val g.property hfs
  rw [heq]
  exact isPreconnected_sUnion b 𝒞 (by rintro _ ⟨g, rfl⟩; exact hbC g.val g.property)
    (by rintro _ ⟨g, rfl⟩; exact hCc g.val g.property)

/-- A countable power is biconnected iff the base space has at most one point. -/
theorem biconnectedSpace_pi_nat_iff : BiconnectedSpace (ℕ → X) ↔ Subsingleton X := by
  constructor
  · intro h
    by_contra hns
    have : Nontrivial X := not_subsingleton_iff_nontrivial.1 hns
    have : PreconnectedSpace X := preconnectedSpace_pi_nat_iff.1 h.toPreconnectedSpace
    obtain ⟨a, b, hab⟩ := exists_pair_ne X
    have : BiconnectedSpace (X × (ℕ → X)) :=
      biconnectedSpace_of_homeomorph piNatHeadTailHomeomorph h
    let p : ℕ → X := Function.const ℕ a
    let S : Set (X × (ℕ → X)) := {a} ×ˢ ({p}ᶜ : Set (ℕ → X))
    let T : Set (X × (ℕ → X)) := (univ ×ˢ {p}) ∪ (({a}ᶜ : Set X) ×ˢ univ)
    have hSc : IsPreconnected S :=
      isPreconnected_singleton.prod (isPreconnected_compl_singleton_pi_nat p)
    have hTc : IsPreconnected T := by
      have h1 : IsPreconnected ((univ : Set X) ×ˢ ({p} : Set (ℕ → X))) :=
        isPreconnected_univ.prod isPreconnected_singleton
      let pieces : Set (Set (X × (ℕ → X))) :=
        range fun x : ({a}ᶜ : Set X) ↦ ((univ : Set X) ×ˢ {p}) ∪ ({x.val} ×ˢ (univ : Set (ℕ → X)))
      have hT_eq : T = ⋃₀ pieces := by
        ext ⟨x, g⟩
        simp only [T, pieces, mem_union, mem_prod, mem_univ, true_and, mem_singleton_iff,
          mem_compl_iff, and_true, mem_sUnion, mem_range, Subtype.exists]
        constructor
        · rintro (rfl | hx)
          · exact ⟨_, ⟨b, hab.symm, rfl⟩, Or.inl ⟨mem_univ _, rfl⟩⟩
          · exact ⟨_, ⟨x, hx, rfl⟩, Or.inr ⟨rfl, mem_univ _⟩⟩
        · rintro ⟨_, ⟨y, hy, rfl⟩, ⟨-, hgp⟩ | ⟨hxy, -⟩⟩
          · exact Or.inl hgp
          · exact Or.inr (by change x = y at hxy; exact hxy ▸ hy)
      rw [hT_eq]
      refine isPreconnected_sUnion (a, p) pieces ?_ ?_
      · rintro _ ⟨x, rfl⟩
        exact Or.inl ⟨mem_univ _, rfl⟩
      · rintro _ ⟨x, rfl⟩
        exact h1.union (x.val, p) ⟨mem_univ _, rfl⟩ ⟨rfl, mem_univ _⟩
          (isPreconnected_singleton.prod isPreconnected_univ)
    have hdisj : Disjoint S T := by
      rw [Set.disjoint_left]
      rintro ⟨x, g⟩ ⟨hxa, hgp⟩ (⟨-, hgp'⟩ | ⟨hxne, -⟩)
      · exact hgp hgp'
      · exact hxne hxa
    have hunion : S ∪ T = univ := by
      ext ⟨x, g⟩
      simp only [S, T, mem_union, mem_prod, mem_singleton_iff, mem_compl_iff, mem_univ,
        true_and, and_true, iff_true]
      by_cases hx : x = a
      · by_cases hg : g = p
        · exact Or.inr (Or.inl hg)
        · exact Or.inl ⟨hx, hg⟩
      · exact Or.inr (Or.inr hx)
    have hSns : ¬ S.Subsingleton := by
      intro hss
      let g1 : ℕ → X := Function.const ℕ b
      let g2 : ℕ → X := Function.update (Function.const ℕ b) 0 a
      have hg1 : (a, g1) ∈ S := ⟨rfl, fun h' ↦ hab.symm (congrFun (mem_singleton_iff.1 h') 0)⟩
      have hg2 : (a, g2) ∈ S := ⟨rfl, fun h' ↦ hab.symm (congrFun (mem_singleton_iff.1 h') 1)⟩
      have heq := congrArg Prod.snd (hss hg1 hg2)
      exact hab (congrFun heq 0).symm
    have hTns : ¬ T.Subsingleton := by
      intro hss
      have h1 : (a, p) ∈ T := Or.inl ⟨mem_univ _, rfl⟩
      have h2 : (b, p) ∈ T := Or.inl ⟨mem_univ _, rfl⟩
      exact hab (congrArg Prod.fst (hss h1 h2))
    exact not_biconnectedSpace_of_partition hSc hTc hdisj hunion hSns hTns inferInstance
  · intro _
    exact BiconnectedSpace.of_subsingleton

/-- A countable power has a dispersion point iff the base space is a singleton. -/
theorem hasDispersionPoint_pi_nat_iff :
    HasDispersionPoint (ℕ → X) ↔ Nonempty X ∧ Subsingleton X := by
  constructor
  · intro h
    have hsub : Subsingleton X := biconnectedSpace_pi_nat_iff.1 h.biconnectedSpace
    obtain ⟨p, _⟩ := h.exists_point
    exact ⟨⟨p 0⟩, hsub⟩
  · rintro ⟨hX, hsub⟩
    have : Nonempty (ℕ → X) := ⟨fun _ ↦ Classical.choice hX⟩
    exact HasDispersionPoint.of_subsingleton

/-! ### 5. Counterexamples to false transfer rules -/

/-- The two-point indiscrete space is not locally injectively path connected. -/
theorem not_locallyInjectivelyPathConnectedSpace_indiscretePair :
    ¬ LocallyInjectivelyPathConnectedSpace (WithTopology Bool ⊤) := by
  intro h
  let p0 : WithTopology Bool ⊤ := (WithTopology.equiv Bool ⊤).symm false
  let p1 : WithTopology Bool ⊤ := (WithTopology.equiv Bool ⊤).symm true
  obtain ⟨V, hVo, hmem, -, hArc⟩ := h.exists_open p0 univ isOpen_univ (mem_univ _)
  have hVuniv : V = univ := by
    rcases (IndiscretePair.isOpen_iff V).1 hVo with rfl | rfl
    · exact (notMem_empty _ hmem).elim
    · rfl
  let a : V := ⟨p0, hVuniv ▸ mem_univ _⟩
  let b : V := ⟨p1, hVuniv ▸ mem_univ _⟩
  have hab : a ≠ b := by
    intro heq
    have hval : p0 = p1 := congrArg Subtype.val heq
    exact Bool.false_ne_true ((WithTopology.equiv Bool ⊤).symm.injective hval)
  obtain ⟨p, hp⟩ := hArc.exists_injective_path a b hab
  have hcard : #(unitInterval) ≤ #V := Cardinal.mk_le_of_injective hp
  have hVfin : #V ≤ 2 := by
    calc
      #V ≤ #(WithTopology Bool ⊤) := Cardinal.mk_subtype_le _
      _ = #Bool := Cardinal.mk_congr (WithTopology.equiv Bool ⊤)
      _ = 2 := by simp only [Cardinal.mk_fintype, Fintype.card_bool, Nat.cast_ofNat]
  have hI : #(unitInterval) = Cardinal.continuum :=
    Cardinal.mk_Icc_real (by norm_num : (0 : ℝ) < 1)
  rw [hI] at hcard
  exact not_lt_of_ge (hcard.trans hVfin)
    (lt_of_lt_of_le (by norm_num : (2 : Cardinal) < Cardinal.aleph0) Cardinal.aleph0_le_continuum)

/-- The countable power of the two-point indiscrete space is indiscrete. -/
private theorem indiscreteTopology_pi_nat_indiscretePair :
    IndiscreteTopology (ℕ → WithTopology Bool ⊤) := by
  refine ⟨eq_top_iff.2 fun U hU ↦ ?_⟩
  rw [TopologicalSpace.isOpen_top_iff]
  by_cases hne : U.Nonempty
  · right
    obtain ⟨f, hfU⟩ := hne
    obtain ⟨I, t, ht, hIt⟩ := isOpen_pi_iff.1 hU f hfU
    refine eq_univ_of_forall fun g ↦ hIt fun i hi ↦ ?_
    rcases (IndiscretePair.isOpen_iff (t i)).1 (ht i hi).1 with h0 | h1
    · exfalso
      have hmem := (ht i hi).2
      rw [h0] at hmem
      exact hmem
    · rw [h1]; exact mem_univ _
  · left
    exact not_nonempty_iff_eq_empty.1 hne

/-- The countable power of the two-point indiscrete space is locally injectively path connected. -/
theorem locallyInjectivelyPathConnectedSpace_pi_nat_indiscretePair :
    LocallyInjectivelyPathConnectedSpace (ℕ → WithTopology Bool ⊤) := by
  classical
  have : IndiscreteTopology (ℕ → WithTopology Bool ⊤) := indiscreteTopology_pi_nat_indiscretePair
  have hArc : InjectivelyPathConnectedSpace (ℕ → WithTopology Bool ⊤) := by
    refine ⟨fun x y hxy ↦ ?_⟩
    have hcard : #(unitInterval) = #(ℕ → WithTopology Bool ⊤) := by
      rw [Cardinal.mk_Icc_real (by norm_num : (0 : ℝ) < 1), Cardinal.mk_pi,
        Cardinal.prod_const, Cardinal.mk_congr (WithTopology.equiv Bool ⊤)]
      simp only [Cardinal.lift_eq_id, Cardinal.mk_fintype, Fintype.card_bool, Nat.cast_ofNat,
          id_eq, Cardinal.mk_eq_aleph0, Cardinal.two_power_aleph0]
    obtain ⟨e⟩ := Cardinal.eq.1 hcard
    let e1 : unitInterval ≃ (ℕ → WithTopology Bool ⊤) :=
      e.trans (Equiv.swap (e 0) x)
    have he10 : e1 0 = x := by simp only [Equiv.trans_apply, Equiv.swap_apply_left, e1]
    have hne : e1 1 ≠ x := fun h ↦ by
      have : (1 : unitInterval) = 0 := e1.injective (h.trans he10.symm)
      exact one_ne_zero (congrArg Subtype.val this)
    let e2 : unitInterval ≃ (ℕ → WithTopology Bool ⊤) :=
      e1.trans (Equiv.swap (e1 1) y)
    have he20 : e2 0 = x := by
      simp only [Equiv.trans_apply, he10, Equiv.swap_apply_of_ne_of_ne hne.symm hxy, e2]
    have he21 : e2 1 = y := by simp only [Equiv.trans_apply, Equiv.swap_apply_left, e2]
    have he2c : Continuous e2 := continuous_def.2 fun s hs ↦ by
      rcases (IndiscreteTopology.isOpen_iff s).1 hs with rfl | rfl <;> simp
    exact ⟨⟨⟨e2, he2c⟩, he20, he21⟩, e2.injective⟩
  refine ⟨fun x U hU hx ↦ ?_⟩
  have hUuniv : U = univ := by
    rcases (IndiscreteTopology.isOpen_iff U).1 hU with rfl | rfl
    · exact (notMem_empty _ hx).elim
    · rfl
  refine ⟨univ, isOpen_univ, mem_univ _, hUuniv ▸ Subset.rfl, ?_⟩
  exact (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ _)).2 hArc

/-- The countable power of Novak's space is not pseudocompact. -/
theorem not_pseudocompactSpace_pi_nat_novak :
    ¬ PseudocompactSpace (ℕ → NovakSpace.Carrier) := by
  intro h
  apply NovakSpace.not_pseudocompactSpace_square
  refine ⟨fun f ↦ ?_⟩
  let π : (ℕ → NovakSpace.Carrier) → NovakSpace.Carrier × NovakSpace.Carrier :=
    fun g ↦ (g 0, g 1)
  have hπc : Continuous π := (continuous_apply 0).prodMk (continuous_apply 1)
  have hπs : Surjective π := fun ⟨a, b⟩ ↦
    ⟨fun n ↦ if n = 0 then a else b, by simp [π]⟩
  have hrange : range (f.comp ⟨π, hπc⟩) = range f := by
    ext r
    simp only [mem_range, ContinuousMap.comp_apply, ContinuousMap.coe_mk]
    constructor
    · rintro ⟨g, rfl⟩; exact ⟨π g, rfl⟩
    · rintro ⟨p, rfl⟩
      obtain ⟨g, rfl⟩ := hπs p
      exact ⟨g, rfl⟩
  simpa only [hrange] using h.bddAbove_and_bddBelow_range (f.comp ⟨π, hπc⟩)

/-- The countable power of Novak's space is not countably compact. -/
theorem not_countablyCompactSpace_pi_nat_novak :
    ¬ CountablyCompactSpace (ℕ → NovakSpace.Carrier) := fun _ ↦
  not_pseudocompactSpace_pi_nat_novak inferInstance

/-- The countable power of Novak's space is not limit-point compact. -/
theorem not_limitPointCompact_pi_nat_novak :
    ¬ ∀ s : Set (ℕ → NovakSpace.Carrier), s.Infinite → ∃ x, AccPt x (𝓟 s) := fun h ↦
  not_countablyCompactSpace_pi_nat_novak
    ⟨isCountablyCompact_iff_infinite_subset_has_accPt.2 fun s _ hs ↦
      let ⟨x, hx⟩ := h s hs; ⟨x, mem_univ x, hx⟩⟩

/-- The countable power of the cofinite extension of Novak's space is not countably metacompact. -/
theorem not_countablyMetacompactSpace_pi_nat_novakCofiniteExtension :
    ¬ CountablyMetacompactSpace (ℕ → Spaces.NovakCofiniteExtension.Space) := by
  intro h
  apply Spaces.NovakCofiniteExtension.not_countablyMetacompactSpace_square
  exact countablyMetacompactSpace_of_retract
    (e := fun p : Spaces.NovakCofiniteExtension.Space × Spaces.NovakCofiniteExtension.Space ↦
      fun n : ℕ ↦ if n = 0 then p.1 else p.2)
    (r := fun f ↦ (f 0, f 1))
    (continuous_pi fun n ↦ by
      by_cases h0 : n = 0
      · simpa only [h0, ↓reduceIte] using continuous_fst
      · simpa [h0] using continuous_snd)
    ((continuous_apply 0).prodMk (continuous_apply 1))
    (fun ⟨_, _⟩ ↦ by simp)

/-- The countable power of the one-point compactification of the sequential fan is not KC. -/
theorem not_kcSpace_pi_nat_opcSequentialFan :
    ¬ KCSpace (ℕ → OnePoint SequentialFan) := by
  intro h
  have hsq : KCSquare (OnePoint SequentialFan) := kcSpace_pi_nat_iff_kcSquare.1 h
  have ht2 : T2Space (OnePoint SequentialFan) :=
    @t2Space_of_compactSpace_of_kcSquare (OnePoint SequentialFan) _ inferInstance hsq
  obtain ⟨U, V, hUo, hVo, hinfU, hvV, hdisj⟩ :=
    ht2.t2 (OnePoint.infty_ne_coe SequentialFan.vertex)
  obtain ⟨N, hN⟩ := OpcSequentialFan.exists_spines_subset hUo hinfU
  have hVpre : IsOpen ((OnePoint.some : SequentialFan → OnePoint SequentialFan) ⁻¹' V) :=
    hVo.preimage OnePoint.continuous_coe
  have hNfin :
      {n : ℕ | SequentialFan.pt N n ∉
        (OnePoint.some : SequentialFan → OnePoint SequentialFan) ⁻¹' V}.Finite :=
    (SequentialFan.isOpen_iff.1 hVpre hvV) N
  obtain ⟨n, hn⟩ := (Set.infinite_univ.sdiff hNfin).nonempty
  have h1 : (OnePoint.some (SequentialFan.pt N n) : OnePoint SequentialFan) ∈ U := hN N n le_rfl
  have h2 : (OnePoint.some (SequentialFan.pt N n) : OnePoint SequentialFan) ∈ V := by
    simpa only [mem_preimage, mem_ofPred_eq, not_not] using hn.2
  exact Set.disjoint_left.1 hdisj h1 h2

/-- The countable power of the van Mill–Pol Baire space is meagre (not of second category). -/
theorem isMeagre_univ_pi_nat_vanMillPolBaireSpace :
    IsMeagre (Set.univ : Set (ℕ → OpenProblemFrontierSpaces.VanMillPolBaireSpace)) := by
  classical
  let B := OpenProblemFrontierSpaces.vanMillPolStationary
  have hB : OpenProblems.Solutions.StationaryBaire.Unbounded B :=
    OpenProblems.Solutions.StationaryBaire.unbounded_of_isStationary
      OpenProblemFrontierSpaces.vanMillPolStationary_isStationary
  have hBc : OpenProblems.Solutions.StationaryBaire.Unbounded Bᶜ :=
    OpenProblems.Solutions.StationaryBaire.unbounded_of_isStationary
      OpenProblemFrontierSpaces.vanMillPolStationary_compl_isStationary
  obtain ⟨f0, -, hf0⟩ := OpenProblems.Solutions.StationaryBaire.exists_mem_cyl hB []
  obtain ⟨g0, -, hg0⟩ := OpenProblems.Solutions.StationaryBaire.exists_mem_cyl hBc []
  let pL : OpenProblemFrontierSpaces.VanMillPolBaireSpace := Sum.inl ⟨f0, hf0⟩
  let pR : OpenProblemFrontierSpaces.VanMillPolBaireSpace := Sum.inr ⟨g0, hg0⟩
  let AllL : Set (ℕ → OpenProblemFrontierSpaces.VanMillPolBaireSpace) :=
    {x | ∀ k, ∃ a, x k = Sum.inl a}
  have hAllL_closed : IsClosed AllL := by
    have : AllL = ⋂ k, (fun x : ℕ → OpenProblemFrontierSpaces.VanMillPolBaireSpace ↦ x k) ⁻¹'
        range Sum.inl := by ext x; simp only [Subtype.exists, mem_ofPred_eq, mem_iInter,
            mem_preimage, mem_range, eq_comm, AllL]
    rw [this]
    exact isClosed_iInter fun k ↦ isClosed_range_inl.preimage (continuous_apply k)
  have hAllL_nd : IsNowhereDense AllL := by
    change interior (closure AllL) = ∅
    rw [hAllL_closed.closure_eq]
    refine eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_
    obtain ⟨I, t, ht, hIt⟩ := isOpen_pi_iff.1 isOpen_interior x hx
    let k := I.sup id + 1
    have hkI : k ∉ I := fun hk ↦ Nat.not_succ_le_self (I.sup id) (Finset.le_sup (f := id) hk)
    let x' := Function.update x k pR
    have hx' : x' ∈ AllL := interior_subset (hIt fun i hi ↦ by
      have hne : i ≠ k := fun h ↦ hkI (h ▸ hi)
      simpa [x', hne] using (ht i hi).2)
    obtain ⟨a, ha⟩ := hx' k
    simp only [update_self, reduceCtorEq, x', pR] at ha
  let AllR : Set (ℕ → OpenProblemFrontierSpaces.VanMillPolBaireSpace) :=
    {x | ∀ k, ∃ b, x k = Sum.inr b}
  have hAllR_closed : IsClosed AllR := by
    have : AllR = ⋂ k, (fun x : ℕ → OpenProblemFrontierSpaces.VanMillPolBaireSpace ↦ x k) ⁻¹'
        range Sum.inr := by ext x; simp only [Subtype.exists, mem_compl_iff, mem_ofPred_eq,
            mem_iInter, mem_preimage, mem_range, eq_comm, AllR]
    rw [this]
    exact isClosed_iInter fun k ↦ isClosed_range_inr.preimage (continuous_apply k)
  have hAllR_nd : IsNowhereDense AllR := by
    change interior (closure AllR) = ∅
    rw [hAllR_closed.closure_eq]
    refine eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_
    obtain ⟨I, t, ht, hIt⟩ := isOpen_pi_iff.1 isOpen_interior x hx
    let k := I.sup id + 1
    have hkI : k ∉ I := fun hk ↦ Nat.not_succ_le_self (I.sup id) (Finset.le_sup (f := id) hk)
    let x' := Function.update x k pL
    have hx' : x' ∈ AllR := interior_subset (hIt fun i hi ↦ by
      have hne : i ≠ k := fun h ↦ hkI (h ▸ hi)
      simpa [x', hne] using (ht i hi).2)
    obtain ⟨b, hb⟩ := hx' k
    simp only [update_self, reduceCtorEq, x', pL] at hb
  let Piece (i j n : ℕ) : Set (ℕ → OpenProblemFrontierSpaces.VanMillPolBaireSpace) :=
    {x | ∃ (a : OpenProblems.Solutions.StationaryBaire.SupSpace B)
           (b : OpenProblems.Solutions.StationaryBaire.SupSpace Bᶜ),
      x i = Sum.inl a ∧ x j = Sum.inr b ∧
        (a, b) ∉ OpenProblems.Solutions.StationaryBaire.interleave B Bᶜ n}
  have hPiece_nd : ∀ i j n, i ≠ j → IsNowhereDense (Piece i j n) := by
    intro i j n hij
    have hPiece_closed : IsClosed (Piece i j n) := by
      have hDopen : IsOpen (OpenProblems.Solutions.StationaryBaire.interleave B Bᶜ n) :=
        OpenProblems.Solutions.StationaryBaire.isOpen_interleave B Bᶜ n
      rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
      intro x hx
      cases hxi : x i with
      | inr b =>
        refine ⟨(fun y ↦ y i) ⁻¹' range Sum.inr, ?_, isOpen_range_inr.preimage (continuous_apply i),
          ⟨b, hxi.symm⟩⟩
        rintro y ⟨b', hb'⟩ ⟨a, -, ha, -, -⟩
        exact Sum.inr_ne_inl (hb'.trans ha)
      | inl a =>
        cases hxj : x j with
        | inl a' =>
          refine ⟨(fun y ↦ y j) ⁻¹' range Sum.inl, ?_,
            isOpen_range_inl.preimage (continuous_apply j), ⟨a', hxj.symm⟩⟩
          rintro y ⟨a'', ha''⟩ ⟨-, b, -, hb, -⟩
          exact Sum.inl_ne_inr (ha''.trans hb)
        | inr b =>
          have hab : (a, b) ∈ OpenProblems.Solutions.StationaryBaire.interleave B Bᶜ n := by
            by_contra hnot
            exact hx ⟨a, b, hxi, hxj, hnot⟩
          obtain ⟨V, W, hVo, hWo, haV, hbW, hVW⟩ := isOpen_prod_iff.1 hDopen a b hab
          refine ⟨((fun y ↦ y i) ⁻¹' (Sum.inl '' V)) ∩ ((fun y ↦ y j) ⁻¹' (Sum.inr '' W)),
            ?_, (isOpenMap_inl _ hVo).preimage (continuous_apply i) |>.inter
              ((isOpenMap_inr _ hWo).preimage (continuous_apply j)),
            ⟨⟨a, haV, hxi.symm⟩, ⟨b, hbW, hxj.symm⟩⟩⟩
          rintro y ⟨⟨a', ha'V, ha'eq⟩, ⟨b', hb'W, hb'eq⟩⟩ ⟨a'', b'', ha'', hb'', hnot⟩
          have ha_eq : a' = a'' := Sum.inl_injective (ha'eq.trans ha'')
          have hb_eq : b' = b'' := Sum.inr_injective (hb'eq.trans hb'')
          exact hnot (hVW ⟨ha_eq ▸ ha'V, hb_eq ▸ hb'W⟩)
    change interior (closure (Piece i j n)) = ∅
    rw [hPiece_closed.closure_eq]
    refine eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_
    obtain ⟨a, b, hxi, hxj, -⟩ := interior_subset hx
    obtain ⟨I, t, ht, hIt⟩ := isOpen_pi_iff.1 isOpen_interior x hx
    let Ui : Set (OpenProblems.Solutions.StationaryBaire.SupSpace B) :=
      if hi : i ∈ I then Sum.inl ⁻¹' t i else univ
    let Uj : Set (OpenProblems.Solutions.StationaryBaire.SupSpace Bᶜ) :=
      if hj : j ∈ I then Sum.inr ⁻¹' t j else univ
    have hUio : IsOpen Ui := by
      dsimp [Ui]; split_ifs with hi
      · exact (ht i hi).1.preimage continuous_inl
      · exact isOpen_univ
    have hUjo : IsOpen Uj := by
      dsimp [Uj]; split_ifs with hj
      · exact (ht j hj).1.preimage continuous_inr
      · exact isOpen_univ
    have haUi : a ∈ Ui := by
      dsimp [Ui]; split_ifs with hi
      · change Sum.inl a ∈ t i; rw [← hxi]; exact (ht i hi).2
      · exact mem_univ _
    have hbUj : b ∈ Uj := by
      dsimp [Uj]; split_ifs with hj
      · change Sum.inr b ∈ t j; rw [← hxj]; exact (ht j hj).2
      · exact mem_univ _
    have hdense := OpenProblems.Solutions.StationaryBaire.dense_interleave hB hBc n
    obtain ⟨⟨a', b'⟩, ⟨ha'Ui, hb'Uj⟩, hmemD⟩ :=
      dense_iff_inter_open.1 hdense (Ui ×ˢ Uj) (hUio.prod hUjo) ⟨(a, b), haUi, hbUj⟩
    let y := Function.update (Function.update x i (Sum.inl a')) j (Sum.inr b')
    have hyI : y ∈ (I : Set ℕ).pi t := by
      intro k hk
      have hk' : k ∈ I := Finset.mem_coe.1 hk
      rcases eq_or_ne k j with rfl | hkj
      · simp only [y, Function.update_self]
        simpa [Uj, hk'] using hb'Uj
      · rcases eq_or_ne k i with rfl | hki
        · simp only [y, Function.update_of_ne hij, Function.update_self]
          simpa [Ui, hk'] using ha'Ui
        · simp only [y, Function.update_of_ne hkj, Function.update_of_ne hki]
          exact (ht k hk').2
    obtain ⟨a'', b'', ha'', hb'', hnot⟩ := interior_subset (hIt hyI)
    have h1 : y i = Sum.inl a' := by simp only [ne_eq, hij, not_false_eq_true, update_of_ne,
        update_self, y]
    have h2 : y j = Sum.inr b' := by simp only [update_self, y]
    have ha_eq : a' = a'' := Sum.inl_injective (h1.symm.trans ha'')
    have hb_eq : b' = b'' := Sum.inr_injective (h2.symm.trans hb'')
    exact hnot (ha_eq ▸ hb_eq ▸ hmemD)
  have hcov : (Set.univ : Set (ℕ → OpenProblemFrontierSpaces.VanMillPolBaireSpace)) ⊆
      AllL ∪ AllR ∪ ⋃ p : {p : ℕ × ℕ × ℕ // p.1 ≠ p.2.1}, Piece p.val.1 p.val.2.1 p.val.2.2 := by
    intro x _
    by_cases hL : x ∈ AllL
    · exact Or.inl (Or.inl hL)
    · by_cases hR : x ∈ AllR
      · exact Or.inl (Or.inr hR)
      · right
        simp only [AllL, mem_ofPred_eq, not_forall] at hL
        simp only [AllR, mem_ofPred_eq, not_forall] at hR
        obtain ⟨j, hj⟩ := hL
        obtain ⟨i, hi⟩ := hR
        cases hxi : x i with
        | inr b => exact (hi ⟨b, hxi⟩).elim
        | inl a =>
          cases hxj : x j with
          | inl a' => exact (hj ⟨a', hxj⟩).elim
          | inr b =>
            have hij : i ≠ j := fun h ↦ by
              rw [h, hxj] at hxi
              exact Sum.inr_ne_inl hxi
            have hnotall :
                ∃ n, (a, b) ∉ OpenProblems.Solutions.StationaryBaire.interleave B Bᶜ n := by
              by_contra hall
              push Not at hall
              have hmem :
                  (a, b) ∈ ⋂ n, OpenProblems.Solutions.StationaryBaire.interleave B Bᶜ n :=
                mem_iInter.2 hall
              rw [OpenProblems.Solutions.StationaryBaire.iInter_interleave_eq_empty
                disjoint_compl_right] at hmem
              exact hmem
            obtain ⟨n, hn⟩ := hnotall
            exact mem_iUnion.2 ⟨⟨(i, j, n), hij⟩, a, b, hxi, hxj, hn⟩
  have hmeagre_union :
      IsMeagre (AllL ∪ AllR ∪ ⋃ p : {p : ℕ × ℕ × ℕ // p.1 ≠ p.2.1},
        Piece p.val.1 p.val.2.1 p.val.2.2) := by
    refine (hAllL_nd.isMeagre.union hAllR_nd.isMeagre).union ?_
    exact isMeagre_iUnion fun p ↦ (hPiece_nd p.val.1 p.val.2.1 p.val.2.2 p.property).isMeagre
  exact hmeagre_union.mono hcov

/-- The countable power of the sequential fan is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace_pi_nat_sequentialFan :
    ¬ FrechetUrysohnSpace (ℕ → SequentialFan) := by
  intro h
  have : FrechetUrysohnSpace (SequentialFan × SequentialFan) :=
    frechetUrysohnSpace_of_isInducing isEmbedding_prod_to_pi_nat.isInducing
  let A : Set (SequentialFan × SequentialFan) :=
    {p | ∃ m n k : ℕ, p = (SequentialFan.pt m n, SequentialFan.pt n k)}
  have hcl : (SequentialFan.vertex, SequentialFan.vertex) ∈ closure A := by
    rw [mem_closure_iff_nhds]
    intro W hW
    obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.1 hW
    obtain ⟨U', hU'sub, hU'o, hvU'⟩ := mem_nhds_iff.1 hU
    obtain ⟨V', hV'sub, hV'o, hvV'⟩ := mem_nhds_iff.1 hV
    have h0fin : {n : ℕ | SequentialFan.pt 0 n ∉ U'}.Finite :=
      (SequentialFan.isOpen_iff.1 hU'o hvU') 0
    obtain ⟨n, hnU'⟩ := (Set.infinite_univ.sdiff h0fin).nonempty
    have hnfin : {k : ℕ | SequentialFan.pt n k ∉ V'}.Finite :=
      (SequentialFan.isOpen_iff.1 hV'o hvV') n
    obtain ⟨k, hkV'⟩ := (Set.infinite_univ.sdiff hnfin).nonempty
    refine ⟨(SequentialFan.pt 0 n, SequentialFan.pt n k),
      hUV ⟨hU'sub (by simpa using hnU'.2), hV'sub (by simpa using hkV'.2)⟩,
      ⟨0, n, k, rfl⟩⟩
  obtain ⟨u, huA, huv⟩ := FrechetUrysohnSpace.closure_subset_seqClosure A hcl
  have hmem : ∀ i, ∃ m n k : ℕ, u i = (SequentialFan.pt m n, SequentialFan.pt n k) :=
    fun i ↦ huA i
  choose m n k hu_eq using hmem
  have hu1 : Tendsto (fun i ↦ (u i).1) atTop (𝓝 SequentialFan.vertex) :=
    (continuous_fst.tendsto _).comp huv
  have hu2 : Tendsto (fun i ↦ (u i).2) atTop (𝓝 SequentialFan.vertex) :=
    (continuous_snd.tendsto _).comp huv
  have hm_compact : IsCompact (range (fun i ↦ (u i).1) ∪ {SequentialFan.vertex}) := by
    have h1 := hu1.isCompact_insert_range
    simpa only [union_singleton] using h1
  obtain ⟨M, hM⟩ := SequentialFan.exists_spine_bound_of_isCompact hm_compact
  have hn_inf : (range n).Infinite := by
    intro hfin
    let K : Set SequentialFan :=
      ⋃ a ∈ Finset.range M, ⋃ b ∈ hfin.toFinset, {SequentialFan.pt a b}
    have hKfin : K.Finite :=
      (Finset.finite_toSet _).biUnion fun _ _ ↦ (Finset.finite_toSet _).biUnion fun _ _ ↦
        finite_singleton _
    have hUopen : IsOpen (Kᶜ : Set SequentialFan) := by
      rw [SequentialFan.isOpen_iff]
      intro _ a
      refine (hKfin.preimage (f := SequentialFan.pt a) fun _ _ _ _ h ↦ ?_).subset
        fun n hn ↦ by simpa only [mem_preimage, mem_compl_iff, not_not, mem_ofPred_eq] using hn
      dsimp only [SequentialFan.pt] at h
      exact (Prod.mk.inj (Option.some_injective _ h)).2
    have hvK : SequentialFan.vertex ∈ (Kᶜ : Set SequentialFan) := by
      intro hv
      simp only [K, mem_iUnion, mem_singleton_iff] at hv
      obtain ⟨_, -, _, -, h⟩ := hv
      cases h
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hu1.eventually (hUopen.mem_nhds hvK))
    have hN1 : (u N).1 = SequentialFan.pt (m N) (n N) := by simp only [hu_eq N]
    have hmN : m N < M :=
      SequentialFan.pt_mem_initialSpines.1 (hM (Or.inl ⟨N, hN1⟩))
    apply hN N le_rfl
    rw [hN1]
    exact mem_iUnion₂.2 ⟨m N, Finset.mem_range.2 hmN,
      mem_iUnion₂.2 ⟨n N, hfin.mem_toFinset.2 (mem_range_self N), rfl⟩⟩
  have h2_compact : IsCompact (range (fun i ↦ (u i).2) ∪ {SequentialFan.vertex}) := by
    have h2 := hu2.isCompact_insert_range
    simpa only [union_singleton] using h2
  obtain ⟨N0, hN0⟩ := SequentialFan.exists_spine_bound_of_isCompact h2_compact
  have hsub : range n ⊆ (Finset.range N0 : Set ℕ) := by
    rintro _ ⟨i, rfl⟩
    have hi2 : (u i).2 = SequentialFan.pt (n i) (k i) := by simp only [hu_eq i]
    exact Finset.mem_range.2 (SequentialFan.pt_mem_initialSpines.1 (hN0 (Or.inl ⟨i, hi2⟩)))
  exact hn_inf ((Finset.finite_toSet _).subset hsub)

/-! ### 6. A Fréchet–Urysohn space whose countable power is not countably tight -/

/-- The uncountable cofinite fan on `ℝ × ℝ`: every `pt (x, y)` is isolated, and a set
containing `vertex` is open iff it misses only finitely many points on each horizontal line
`ℝ × {y}`. -/
inductive RealCofiniteFan : Type where
  | vertex : RealCofiniteFan
  | pt : ℝ → ℝ → RealCofiniteFan

namespace RealCofiniteFan

instance : TopologicalSpace RealCofiniteFan where
  IsOpen U := vertex ∈ U → ∀ y : ℝ, {x : ℝ | pt x y ∉ U}.Finite
  isOpen_univ _ _ := by simp only [mem_univ, not_true_eq_false, ofPred_false, finite_empty]
  isOpen_inter U V hU hV hv y := by
    have hsub : {x : ℝ | pt x y ∉ U ∩ V} ⊆ {x : ℝ | pt x y ∉ U} ∪ {x : ℝ | pt x y ∉ V} := by
      intro x hx
      rw [mem_ofPred_eq, mem_inter_iff, not_and_or] at hx
      exact hx
    exact ((hU hv.1 y).union (hV hv.2 y)).subset hsub
  isOpen_sUnion S hS hv y := by
    obtain ⟨U, hUS, hvU⟩ := mem_sUnion.1 hv
    exact (hS U hUS hvU y).subset fun x hx hxU ↦ hx (mem_sUnion.2 ⟨U, hUS, hxU⟩)

instance : Nonempty RealCofiniteFan := ⟨vertex⟩

/-- Every non-vertex point of `RealCofiniteFan` is isolated. -/
theorem isOpen_singleton_pt (x y : ℝ) : IsOpen ({pt x y} : Set RealCofiniteFan) :=
  fun h ↦ (RealCofiniteFan.noConfusion h)

/-- `RealCofiniteFan` is Fréchet–Urysohn. -/
instance frechetUrysohnSpace : FrechetUrysohnSpace RealCofiniteFan := by
  refine ⟨fun A a ha ↦ ?_⟩
  by_cases haA : a ∈ A
  · exact ⟨fun _ ↦ a, fun _ ↦ haA, tendsto_const_nhds⟩
  · cases a with
    | pt x y =>
      exfalso
      obtain ⟨z, hz, hzA⟩ :=
        mem_closure_iff_nhds.1 ha {pt x y} ((isOpen_singleton_pt x y).mem_nhds rfl)
      exact haA (mem_singleton_iff.1 hz ▸ hzA)
    | vertex =>
      have hnotopen : ¬ IsOpen (Aᶜ : Set RealCofiniteFan) := fun h ↦ by
        obtain ⟨z, hz, hzA⟩ := mem_closure_iff_nhds.1 ha Aᶜ (h.mem_nhds haA)
        exact hz hzA
      have hinf : ∃ y : ℝ, {x : ℝ | pt x y ∈ A}.Infinite := by
        by_contra hfin
        push Not at hfin
        apply hnotopen
        intro _ y
        simpa only [mem_compl_iff, not_not] using hfin y
      obtain ⟨y, hy⟩ := hinf
      have : Infinite {x : ℝ // pt x y ∈ A} := hy.to_subtype
      let e := Infinite.natEmbedding {x : ℝ // pt x y ∈ A}
      let f : ℕ → ℝ := fun n ↦ (e n).val
      have hfinj : Injective f := Subtype.val_injective.comp e.injective
      refine ⟨fun n ↦ pt (f n) y, fun n ↦ (e n).property, ?_⟩
      · rw [tendsto_nhds]
        intro U hUo hvU
        have hUfin : {x : ℝ | pt x y ∉ U}.Finite := hUo hvU y
        have hpre : {n : ℕ | pt (f n) y ∉ U}.Finite :=
          hUfin.preimage hfinj.injOn
        change ∀ᶠ n in atTop, pt (f n) y ∈ U
        rw [Filter.eventually_atTop]
        by_cases hemp : {n : ℕ | pt (f n) y ∉ U}.Nonempty
        · refine ⟨hpre.toFinset.sup id + 1, fun n hn ↦ ?_⟩
          by_contra hnot
          have hmem : n ∈ hpre.toFinset := hpre.mem_toFinset.2 hnot
          exact Nat.not_succ_le_self (hpre.toFinset.sup id)
            (hn.trans (Finset.le_sup (f := id) hmem))
        · refine ⟨0, fun n _ ↦ ?_⟩
          by_contra hnot
          exact hemp ⟨n, hnot⟩

/-- `RealCofiniteFan` is sequential. -/
instance sequentialSpace : SequentialSpace RealCofiniteFan := inferInstance

/-- `RealCofiniteFan` has countable tightness. -/
instance countablyTightSpace : CountablyTightSpace RealCofiniteFan :=
  CompactHausdorff.sequential_countablyTight

/-- The square of `RealCofiniteFan` does not have countable tightness. -/
theorem not_countablyTightSpace_square :
    ¬ CountablyTightSpace (RealCofiniteFan × RealCofiniteFan) := by
  intro h
  let Δ : Set (RealCofiniteFan × RealCofiniteFan) :=
    {p | ∃ x y : ℝ, p = (pt x y, pt y x)}
  have hcl : (vertex, vertex) ∈ closure Δ := by
    rw [mem_closure_iff_nhds]
    intro W hW
    obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.1 hW
    obtain ⟨U', hU'sub, hU'o, hU'v⟩ := mem_nhds_iff.1 hU
    obtain ⟨V', hV'sub, hV'o, hV'v⟩ := mem_nhds_iff.1 hV
    have hbad : (⋃ n : ℕ, {y : ℝ | pt y (n : ℝ) ∉ V'}).Countable :=
      countable_iUnion fun n ↦ (hV'o hV'v (n : ℝ)).countable
    have hex_y : ∃ y : ℝ, y ∉ ⋃ n : ℕ, {y : ℝ | pt y (n : ℝ) ∉ V'} := by
      by_contra hall
      push Not at hall
      have hreal_c : Countable ℝ := countable_univ_iff.1 (hbad.mono fun y _ ↦ hall y)
      exact not_lt_of_ge (Cardinal.mk_real ▸ Cardinal.mk_le_aleph0) Cardinal.aleph0_lt_continuum
    obtain ⟨y, hy⟩ := hex_y
    have hUfin : {x : ℝ | pt x y ∉ U'}.Finite := hU'o hU'v y
    have hnat_inf : (range (Nat.cast : ℕ → ℝ)).Infinite :=
      infinite_range_of_injective Nat.cast_injective
    obtain ⟨_, ⟨n, rfl⟩, hnU'⟩ := (hnat_inf.sdiff hUfin).nonempty
    have hnV' : pt y (n : ℝ) ∈ V' := by
      by_contra hnot
      exact hy (mem_iUnion.2 ⟨n, hnot⟩)
    refine ⟨(pt (n : ℝ) y, pt y (n : ℝ)),
      hUV ⟨hU'sub (by simpa using hnU'), hV'sub hnV'⟩,
      ⟨(n : ℝ), y, rfl⟩⟩
  obtain ⟨C, hCΔ, hCc, hvC⟩ := h.out Δ (vertex, vertex) hcl
  let S : Set (ℝ × ℝ) := {q | (pt q.1 q.2, pt q.2 q.1) ∈ C}
  have hSc : S.Countable := by
    refine hCc.preimage ?_
    rintro ⟨x1, y1⟩ ⟨x2, y2⟩ heq
    cases congrArg Prod.fst heq
    rfl
  let XS : Set ℝ := Prod.fst '' S
  let YS : Set ℝ := Prod.snd '' S
  have hXSc : XS.Countable := hSc.image Prod.fst
  have hYSc : YS.Countable := hSc.image Prod.snd
  have : Countable XS := hXSc.to_subtype
  have : Countable YS := hYSc.to_subtype
  obtain ⟨f, hfinj⟩ := Countable.exists_injective_nat XS
  obtain ⟨g, hginj⟩ := Countable.exists_injective_nat YS
  let U : Set RealCofiniteFan :=
    {a | ∀ x y : ℝ, a = pt x y → ∀ h : (x, y) ∈ S,
      g ⟨y, mem_image_of_mem _ h⟩ < f ⟨x, mem_image_of_mem _ h⟩}
  let V : Set RealCofiniteFan :=
    {b | ∀ x y : ℝ, b = pt y x → ∀ h : (x, y) ∈ S,
      f ⟨x, mem_image_of_mem _ h⟩ ≤ g ⟨y, mem_image_of_mem _ h⟩}
  have hUo : IsOpen U := by
    intro _ y
    by_cases hy : y ∈ YS
    · let k := g ⟨y, hy⟩
      have hsub : {x : ℝ | pt x y ∉ U} ⊆
          Subtype.val '' (f ⁻¹' (Finset.range (k + 1) : Set ℕ)) := by
        intro x hx
        simp only [U, mem_ofPred_eq, not_forall, not_lt] at hx
        obtain ⟨x', y', heq, hS, hle⟩ := hx
        cases heq
        refine ⟨⟨x, mem_image_of_mem _ hS⟩, ?_, rfl⟩
        exact Finset.mem_range.2 (Nat.lt_succ_of_le hle)
      exact (((Finset.finite_toSet _).preimage hfinj.injOn).image _).subset hsub
    · have hemp : {x : ℝ | pt x y ∉ U} = ∅ := by
        ext x
        simp only [U, mem_ofPred_eq, not_forall, mem_empty_iff_false, iff_false]
        rintro ⟨x', y', heq, hS, -⟩
        cases heq
        exact hy (mem_image_of_mem _ hS)
      rw [hemp]
      exact finite_empty
  have hVo : IsOpen V := by
    intro _ x
    by_cases hx : x ∈ XS
    · let k := f ⟨x, hx⟩
      have hsub : {y : ℝ | pt y x ∉ V} ⊆
          Subtype.val '' (g ⁻¹' (Finset.range k : Set ℕ)) := by
        intro y hy
        simp only [V, mem_ofPred_eq, not_forall, not_le] at hy
        obtain ⟨x', y', heq, hS, hlt⟩ := hy
        cases heq
        refine ⟨⟨y, mem_image_of_mem _ hS⟩, ?_, rfl⟩
        exact Finset.mem_range.2 hlt
      exact (((Finset.finite_toSet _).preimage hginj.injOn).image _).subset hsub
    · have hemp : {y : ℝ | pt y x ∉ V} = ∅ := by
        ext y
        simp only [V, mem_ofPred_eq, not_forall, mem_empty_iff_false, iff_false]
        rintro ⟨x', y', heq, hS, -⟩
        cases heq
        exact hx (mem_image_of_mem _ hS)
      rw [hemp]
      exact finite_empty
  have hUv : vertex ∈ U := fun _ _ h ↦ (RealCofiniteFan.noConfusion h)
  have hVv : vertex ∈ V := fun _ _ h ↦ (RealCofiniteFan.noConfusion h)
  obtain ⟨p, ⟨hpU, hpV⟩, hpC⟩ :=
    mem_closure_iff_nhds.1 hvC (U ×ˢ V) (prod_mem_nhds (hUo.mem_nhds hUv) (hVo.mem_nhds hVv))
  obtain ⟨x, y, rfl⟩ := hCΔ hpC
  have hS : (x, y) ∈ S := hpC
  have h1 := hpU x y rfl hS
  have h2 := hpV x y rfl hS
  exact not_lt_of_ge h2 h1

/-- The countable power of `RealCofiniteFan` does not have countable tightness. -/
theorem not_countablyTightSpace_pi_nat : ¬ CountablyTightSpace (ℕ → RealCofiniteFan) := fun _ ↦
  not_countablyTightSpace_square
    (countablyTightSpace_of_isInducing isEmbedding_prod_to_pi_nat.isInducing)

/-- The countable power of `RealCofiniteFan` is not sequential. -/
theorem not_sequentialSpace_pi_nat : ¬ SequentialSpace (ℕ → RealCofiniteFan) := fun _ ↦
  not_countablyTightSpace_pi_nat CompactHausdorff.sequential_countablyTight

/-- The countable power of `RealCofiniteFan` is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace_pi_nat : ¬ FrechetUrysohnSpace (ℕ → RealCofiniteFan) := fun _ ↦
  not_sequentialSpace_pi_nat inferInstance

end RealCofiniteFan

end TopologyByExample.CorePowerTransfers
