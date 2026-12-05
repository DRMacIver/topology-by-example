/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCantorFusion

/-!
# Relative Cantor extension in an indecomposable continuum

This is the complete carrier extension used in the counterexample construction.
A compact countable reserved set extends to a compact perfect totally disconnected
composant transversal. Its prescribed dense trace survives, its composant
saturation is meager and F-sigma, and all nonmarker points avoid the given
meager F-sigma obstacle. The fusion is constructed in the preceding modules.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.Conj5Cantor

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- A proper closed composant transversal in a compact metric space is totally disconnected. -/
theorem isTotallyDisconnected_of_composant_independent {P : Set X}
    (hPc : IsClosed P) (hPp : P ≠ univ)
    (hPi : ∀ x ∈ P, ∀ y ∈ P, y ∈ composant x → x = y) : IsTotallyDisconnected P := by
  intro S hSP hS x hx y hy
  apply hPi x (hSP hx) y (hSP hy)
  refine ⟨closure S, isClosed_closure.isCompact, hS.closure, ?_, subset_closure hx,
    subset_closure hy⟩
  intro he
  apply hPp
  exact eq_univ_of_univ_subset (he ▸ closure_minimal hSP hPc)

/-- Saturation by composants is the countable union of closed relational images. -/
theorem composantSaturation_eq_iUnion (P : Set X) :
    (⋃ x ∈ P, composant x) =
      ⋃ U : countableBasis X, relationImage (componentRelation U.valᶜ) P := by
  ext y
  simp only [mem_iUnion, relationImage, mem_ofPred_eq, composant_eq_iUnion]
  constructor
  · rintro ⟨x, hx, U, hy⟩
    exact ⟨U, x, hx, hy⟩
  · rintro ⟨U, x, hx, hy⟩
    exact ⟨x, hx, U, hy⟩

/-- The composant saturation of a compact set has a G-delta complement. -/
theorem isGδ_compl_composantSaturation {P : Set X} (hPc : IsCompact P) :
    IsGδ (⋃ x ∈ P, composant x)ᶜ := by
  rw [composantSaturation_eq_iUnion, compl_iUnion]
  apply IsGδ.iInter
  intro U
  exact (isCompact_relationImage
    (isClosed_componentRelation (isOpen_of_mem_countableBasis U.property).isClosed_compl)
    hPc).isClosed.isOpen_compl.isGδ

/-- Full relative Cantor extension with meager composant saturation and prescribed avoidance. -/
theorem exists_relative_composant_cantor [ConnectedSpace X] [Nontrivial X]
    (hX : IndecomposableSpace X) {D T U B : Set X}
    (hD : Dense D) (hTc : IsCompact T) (hT : T.Countable) (hTn : T.Nonempty)
    (hU : IsOpen U) (hTU : T ⊆ U) (hBσ : IsGδ Bᶜ) (hB : IsMeagre B)
    (hTB : T ∩ B ⊆ D)
    (hInd : ∀ x ∈ D ∪ T, ∀ y ∈ D ∪ T, y ∈ composant x → x = y) :
    ∃ P : Set X, P.Nonempty ∧ IsCompact P ∧ Perfect P ∧ IsTotallyDisconnected P ∧
      T ⊆ P ∧ P ⊆ U ∧ P ⊆ closure (D ∩ P) ∧
      (∀ x ∈ P, ∀ y ∈ P, y ∈ composant x → x = y) ∧ P ∩ B ⊆ D ∧
      IsMeagre (⋃ x ∈ P, composant x) ∧ IsGδ (⋃ x ∈ P, composant x)ᶜ := by
  obtain ⟨V, hV, _, _⟩ := (isBasis_countableBasis X).exists_nonempty_subset
    (Set.univ_nonempty : (univ : Set X).Nonempty) isOpen_univ
  let : Nonempty (countableBasis X) := ⟨⟨V, hV⟩⟩
  obtain ⟨enumerate, henumerate⟩ := exists_surjective_nat (countableBasis X)
  let relations (i : ℕ) := componentRelation ((enumerate i).val)ᶜ
  obtain ⟨O, hOo, hBO⟩ := hBσ.eq_iInter_nat
  let obstacle (i : ℕ) := (O i)ᶜ
  have hBunion : B = ⋃ i, obstacle i := by
    rw [← compl_compl B, hBO, compl_iInter]
  have hBi (i : ℕ) : obstacle i ⊆ B := by
    rw [hBunion]
    exact subset_iUnion obstacle i
  have hBic (i : ℕ) : IsClosed (obstacle i) := (hOo i).isClosed_compl
  have hBin (i : ℕ) : IsNowhereDense (obstacle i) :=
    (hBic i).isNowhereDense_iff.mpr (interior_eq_empty_iff_dense_compl.mpr
      (dense_of_mem_residual (IsMeagre.mono (hBi i) hB)))
  have hRc (i : ℕ) : IsClosed (relations i) :=
    isClosed_componentRelation (isOpen_of_mem_countableBasis (enumerate i).property).isClosed_compl
  have hRs (i : ℕ) (x y : X) (h : (x, y) ∈ relations i) : (y, x) ∈ relations i :=
    componentRelation_symm h
  have hR (i : ℕ) (x : X) : IsNowhereDense {y | (x, y) ∈ relations i} :=
    isNowhereDense_componentRelation hX (enumerate i) x
  have hRi (i : ℕ) : ∀ x ∈ D ∪ T, ∀ y ∈ D ∪ T, (x, y) ∈ relations i → x = y := by
    intro x hx y hy hxy
    apply hInd x hx y hy
    rw [composant_eq_iUnion]
    exact mem_iUnion.mpr ⟨enumerate i, hxy⟩
  obtain ⟨P, hPc, hPperfect, hTP, hPU, hPD, hPi, hPB, hPs⟩ :=
    exists_perfect_relation_extension hD hTc hT hU hTU hBic hBin
      (fun i x hx ↦ hTB ⟨hx.1, hBi i hx.2⟩) hRc hRs hR hRi
  have hPi' : ∀ x ∈ P, ∀ y ∈ P, y ∈ composant x → x = y := by
    intro x hx y hy hxy
    rw [composant_eq_iUnion] at hxy
    obtain ⟨W, hW⟩ := mem_iUnion.mp hxy
    obtain ⟨i, hi⟩ := henumerate W
    exact hPi i x hx y hy (by simpa [relations, hi, componentRelation, composantPiece] using hW)
  have hPs' : IsMeagre (⋃ x ∈ P, composant x) := by
    rw [composantSaturation_eq_iUnion]
    apply isMeagre_iUnion
    intro W
    obtain ⟨i, hi⟩ := henumerate W
    simpa [relations, hi] using (hPs i).isMeagre
  have hPproper : P ≠ univ := by
    obtain ⟨x, hx⟩ := (dense_of_mem_residual hPs').nonempty
    intro he
    apply hx
    exact mem_iUnion₂.mpr ⟨x, he ▸ mem_univ x, mem_composant_self x⟩
  refine ⟨P, hTn.mono hTP, hPc, hPperfect,
    isTotallyDisconnected_of_composant_independent hPc.isClosed hPproper hPi',
    hTP, hPU, hPD, hPi', ?_, hPs', isGδ_compl_composantSaturation hPc⟩
  intro x hx
  rw [hBunion] at hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx.2
  exact hPB i ⟨hx.1, hi⟩

end TopologyByExample.Conj5Cantor
