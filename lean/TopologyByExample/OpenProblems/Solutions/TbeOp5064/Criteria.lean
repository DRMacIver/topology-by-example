/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Instances.Rat

/-!
# Compact frontier neighborhoods and countable dense homogeneity

A regular, locally connected space with a basis of open sets of compact frontier has continuous
joint inverse evaluation for its compact-open homeomorphism group. The compact frontier of a
small source neighborhood constrains which side of its image contains a connected target
neighborhood.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5064

variable {X : Type*} [TopologicalSpace X]

private theorem continuous_inverse_eval [RegularSpace X] [LocallyConnectedSpace X]
    (hBasis : ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ V, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ IsCompact (frontier V)) :
    let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
    Continuous (fun p : (X ≃ₜ X) × X ↦ p.1.symm p.2) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  refine continuous_def.mpr fun U hU ↦ isOpen_iff_mem_nhds.mpr fun ⟨f, x⟩ hx ↦ ?_
  obtain ⟨V, hV, hxV, hVU, hK⟩ := hBasis (f.symm x) U hU hx
  have hfx : x ∈ f '' V := ⟨f.symm x, hxV, f.apply_symm_apply x⟩
  have hfo := f.isOpenMap V hV
  obtain ⟨V', hV', hcV'⟩ := (hasBasis_opens_closure x).mem_iff.mp (hfo.mem_nhds hfx)
  obtain ⟨W, ⟨hW, hxW, hWcon⟩, hWV'⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp (hV'.2.mem_nhds hV'.1)
  have hcW : closure W ⊆ f '' V := (closure_mono hWV').trans hcV'
  have htest : MapsTo f (frontier V) (closure W)ᶜ := by
    intro y hy hfy
    obtain ⟨z, hz, he⟩ := hcW hfy
    exact hy.2 (hV.interior_eq.symm ▸ f.injective he ▸ hz)
  let F := Homeomorph.toContinuousMap ⁻¹'
    {g : C(X, X) | MapsTo g (frontier V) (closure W)ᶜ}
  let E := Homeomorph.toContinuousMap ⁻¹' {g : C(X, X) | MapsTo g {f.symm x} W}
  have hF : IsOpen F := (ContinuousMap.isOpen_setOfPred_mapsTo hK
    isClosed_closure.isOpen_compl).preimage continuous_induced_dom
  have hE : IsOpen E := (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hW).preimage
    continuous_induced_dom
  have hfE : f ∈ E := by simpa [E, MapsTo] using hxW
  refine mem_nhds_iff.mpr ⟨(F ∩ E) ×ˢ W, ?_, (hF.inter hE).prod hW, ⟨⟨htest, hfE⟩, hxW⟩⟩
  intro ⟨g, y⟩ hy
  have hL : MapsTo g (frontier V) (closure W)ᶜ := hy.1.1
  have hR : MapsTo g {f.symm x} W := hy.1.2
  have hclosure : closure (g '' V) ∩ W ⊆ g '' V := by
    rintro z ⟨hzc, hzW⟩
    by_contra hzn
    have hzI : z ∉ interior (g '' V) := fun hi ↦ hzn (interior_subset hi)
    have hzF : z ∈ g '' frontier V := (g.image_frontier V).symm ▸ ⟨hzc, hzI⟩
    obtain ⟨w, hw, rfl⟩ := hzF
    exact hL hw (subset_closure hzW)
  have hsub : W ⊆ g '' V := hWcon.isPreconnected.subset_of_closure_inter_subset
    (g.isOpenMap V hV) ⟨g (f.symm x), hR (mem_singleton _), mem_image_of_mem _ hxV⟩ hclosure
  obtain ⟨z, hz, he⟩ := hsub hy.2
  change g z = y at he
  change g.symm y ∈ U
  rw [← he, g.symm_apply_apply]
  exact hVU hz

/-- In a regular, locally connected space with a basis of open sets of compact frontier, the
compact-open topology on its homeomorphism group makes composition and inversion continuous. -/
theorem compactOpenHomeoGroup_of_compact_frontier_basis [RegularSpace X]
    [LocallyConnectedSpace X]
    (hBasis : ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ V, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ IsCompact (frontier V)) :
    CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have h := continuous_inverse_eval hBasis
  have hinv : Continuous (fun f : X ≃ₜ X ↦ f.symm) := by
    rw [continuous_induced_rng]
    exact ContinuousMap.continuous_of_continuous_uncurry _ h
  have he : Continuous (fun p : (X ≃ₜ X) × X ↦ p.1 p.2) := by
    simpa only [Function.comp_def, Homeomorph.symm_symm] using h.comp
      ((hinv.comp continuous_fst).prodMk (continuous_snd (X := X ≃ₜ X) (Y := X)))
  refine ⟨?_, hinv⟩
  rw [continuous_induced_rng]
  apply ContinuousMap.continuous_of_continuous_uncurry
  change Continuous (fun p : ((X ≃ₜ X) × (X ≃ₜ X)) × X ↦ p.1.2 (p.1.1 p.2))
  exact he.comp ((continuous_snd.comp continuous_fst).prodMk
    (he.comp ((continuous_fst.comp continuous_fst).prodMk continuous_snd)))

private theorem exists_dense_countable_gdelta [Nonempty X] [SecondCountableTopology X]
    [T1Space X] [PerfectlyNormalSpace X] (F : ℕ → Set X) (hc : ∀ n, IsClosed (F n))
    (hn : ∀ n, IsNowhereDense (F n)) (hcover : (⋃ n, F n) = univ) :
    ∃ D : Set X, D.Countable ∧ Dense D ∧ IsGδ D := by
  classical
  let B := TopologicalSpace.countableBasis X
  have hB := TopologicalSpace.isBasis_countableBasis X
  let x : X := Classical.choice ‹Nonempty X›
  obtain ⟨V, hVB, _, _⟩ := hB.exists_subset_of_mem_open (mem_univ x) isOpen_univ
  obtain ⟨b, hb⟩ := (TopologicalSpace.countable_countableBasis X).exists_eq_range ⟨V, hVB⟩
  have hbB (n : ℕ) : b n ∈ B := by
    change b n ∈ TopologicalSpace.countableBasis X
    rw [hb]
    exact mem_range_self n
  have hchoose (n : ℕ) : ∃ x ∈ b n, ∀ i ≤ n, x ∉ F i := by
    let s : Set X := ⋃ j : Fin (n + 1), F j
    have hsc : IsClosed s := isClosed_iUnion_of_finite (fun j ↦ hc j)
    have hsn : IsNowhereDense s := .iUnion (fun j ↦ hn j)
    have hsd := (isClosed_isNowhereDense_iff_compl.mp ⟨hsc, hsn⟩).2
    obtain ⟨z, hz⟩ := TopologicalSpace.nonempty_of_mem_countableBasis (hbB n)
    obtain ⟨y, hyS, hyB⟩ := hsd.inter_nhds_nonempty
      ((TopologicalSpace.isOpen_of_mem_countableBasis (hbB n)).mem_nhds hz)
    refine ⟨y, hyB, fun i hi hfi ↦ hyS ?_⟩
    exact mem_iUnion.mpr ⟨⟨i, Nat.lt_succ_of_le hi⟩, hfi⟩
  choose p hp havoid using hchoose
  refine ⟨range p, countable_range _, hB.dense_iff.mpr fun U hU _ ↦ ?_, ?_⟩
  · obtain ⟨n, rfl⟩ := show U ∈ range b from hb ▸ hU
    exact ⟨p n, hp n, mem_range_self _⟩
  · let E (n : ℕ) : Set X := F n ∩ p '' Iio n
    have hE (n : ℕ) : IsClosed (E n) :=
      ((finite_Iio n).image p |>.inter_of_right (F n)).isClosed
    have heq : range p = ⋂ n, ((F n)ᶜ ∪ E n) := by
      ext y
      constructor
      · rintro ⟨k, rfl⟩
        refine mem_iInter.mpr fun n ↦ ?_
        rcases lt_or_ge k n with hkn | hnk
        · by_cases hf : p k ∈ F n
          · exact Or.inr ⟨hf, mem_image_of_mem p hkn⟩
          · exact Or.inl hf
        · exact Or.inl (havoid k n hnk)
      · intro hy
        have hyF : y ∈ ⋃ n, F n := hcover ▸ mem_univ _
        obtain ⟨n, hn⟩ := mem_iUnion.mp hyF
        rcases mem_iInter.mp hy n with h | h
        · exact (h hn).elim
        · exact (image_subset_range p _) h.2
    rw [heq]
    exact .iInter fun n ↦ (hc n).isOpen_compl.isGδ.union
      ((hE n).isGδ)

private theorem not_gdelta_of_countable_dense_real {D : Set ℝ} (hc : D.Countable)
    (hd : Dense D) : ¬IsGδ D := by
  intro hg
  have heq : D ⊆ ⋃ x ∈ D, ({x} : Set ℝ) := by simp
  have hn := hg.dense_biUnion_interior_of_closed hd hc (fun x _ ↦ isClosed_singleton) heq
  have hz := hn (0 : ℝ)
  simp [interior_singleton] at hz

/-- A second-countable, perfectly normal space covered by countably many closed nowhere dense
sets cannot be countable dense homogeneous if it contains a continuously embedded real line. -/
theorem not_cdh_of_closed_nowhereDense_cover [SecondCountableTopology X] [T1Space X]
    [PerfectlyNormalSpace X] (F : ℕ → Set X) (hc : ∀ n, IsClosed (F n))
    (hn : ∀ n, IsNowhereDense (F n)) (hcover : (⋃ n, F n) = univ)
    (e : ℝ → X) (he : Continuous e) (hei : Function.Injective e) :
    ¬CountableDenseHomogeneousSpace X := by
  have : Nonempty X := ⟨e 0⟩
  obtain ⟨D, hDc, hDd, hDg⟩ := exists_dense_countable_gdelta F hc hn hcover
  let E := D ∪ range (fun q : ℚ ↦ e q)
  have hEc : E.Countable := hDc.union (countable_range _)
  have hEd : Dense E := hDd.mono subset_union_left
  have hpre : Dense (e ⁻¹' E) := Rat.denseRange_cast.mono fun x hx ↦ by
    obtain ⟨q, rfl⟩ := hx
    exact Or.inr (mem_range_self q)
  intro h
  obtain ⟨f, hf⟩ := h.out D E hDc hDd hEc hEd
  have hEg : IsGδ E := by
    rw [← hf, ← f.preimage_symm]
    exact hDg.preimage f.symm.continuous
  exact not_gdelta_of_countable_dense_real (hEc.preimage hei) hpre (hEg.preimage he)

end TopologyByExample.OpenProblems.Solutions.TbeOp5064
