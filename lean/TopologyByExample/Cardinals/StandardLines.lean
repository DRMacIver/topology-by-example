/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Operators
public import TopologyByExample.Cardinals.SparseTwin002
public import TopologyByExample.Cardinals.StandardLimits
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.KatetovSubspace
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LexicographicPlaneGroup
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.MichaelLineTimesIrrationals

/-!
# Cellular families in the Michael line and lexicographic orders

Open singletons at the irrational points of the Michael line give continuum
many disjoint open sets. In lexicographic squares and cubes, use open
intervals in individual vertical fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.Cardinals.Standard

/-- An indexed cellular family contributes its full size to the cellularity. -/
theorem mk_le_cellularity_of_pairwise {I X : Type} [TopologicalSpace X]
    (f : I → Set X) (ho : ∀ i, IsOpen (f i)) (hn : ∀ i, (f i).Nonempty)
    (hd : ∀ ⦃i j⦄, i ≠ j → Disjoint (f i) (f j)) : #I ≤ cellularity X := by
  have hi : Function.Injective f := by
    intro i j h
    by_contra hne
    obtain ⟨x, hx⟩ := hn i
    exact Set.disjoint_left.mp (hd hne) hx (h ▸ hx)
  rw [← mk_range_eq f hi]
  apply mk_le_cellularity
  · rintro _ ⟨i, rfl⟩
    exact ⟨ho i, hn i⟩
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
    exact hd (fun e ↦ h (congrArg f e))

/-- An open vertical interval over each point of the first factor. -/
theorem mk_le_cellularity_lex {A B : Type} [LinearOrder A] [LinearOrder B]
    [TopologicalSpace (A ×ₗ B)] [OrderTopology (A ×ₗ B)]
    {a b c : B} (hab : a < b) (hbc : b < c) : #A ≤ cellularity (A ×ₗ B) := by
  refine mk_le_cellularity_of_pairwise (fun x ↦ Ioo (toLex (x, a)) (toLex (x, c)))
    (fun _ ↦ isOpen_Ioo) (fun x ↦ ⟨toLex (x, b), Prod.Lex.toLex_lt_toLex.mpr (Or.inr ⟨rfl, hab⟩),
      Prod.Lex.toLex_lt_toLex.mpr (Or.inr ⟨rfl, hbc⟩)⟩) ?_
  intro x y h
  exact Set.disjoint_left.mpr fun z hz hz' ↦ h
    ((ProdLex.fst_eq_of_mem_Ioo hz).symm.trans (ProdLex.fst_eq_of_mem_Ioo hz'))

/-- Irrational points are isolated in the Michael line. -/
theorem cellularity_michaelLine : 𝔠 ≤ cellularity MichaelLine := by
  rw [← KatetovSubspace.mk_irrational]
  exact mk_le_cellularity_of_isolated
    (f := fun x : {r : ℝ | Irrational r} ↦ MichaelLine.toReal.symm x.val)
    (MichaelLine.toReal.symm.injective.comp Subtype.val_injective)
    (fun x ↦ MichaelLine.isOpen_singleton x.property)

/-- Pull the disjoint open singletons back along the first projection. -/
theorem cellularity_michaelLine_times_irrationals : 𝔠 ≤ cellularity (MichaelLine × (ℕ → ℕ)) :=
  cellularity_michaelLine.trans
    (cellularity_le_of_continuous_surjective continuous_fst Prod.fst_surjective)

/-- Vertical intervals witness cellularity continuum in the lexicographic square. -/
theorem cellularity_lexSquare : 𝔠 ≤ cellularity LexicographicSquare := by
  obtain ⟨b, h, h'⟩ := exists_between (show (0 : unitInterval) < 1 from zero_lt_one)
  rw [← mk_unitInterval]
  exact mk_le_cellularity_lex h h'

open LexicographicIntervalCantor in
/-- A middle point of the Cantor set suffices to make each vertical interval nonempty. -/
theorem cellularity_lexCantor : 𝔠 ≤ cellularity Space := by
  rw [← mk_unitInterval]
  exact mk_le_cellularity_lex (a := Cantor.botPt) (b := Cantor.thirdPt) (c := Cantor.topPt)
    (show (0 : ℝ) < 1 / 3 by norm_num) (show (1 / 3 : ℝ) < 1 by norm_num)

open LexicographicHilbertCube in
/-- Prescribing the first coordinate yields continuum many disjoint open intervals. -/
theorem cellularity_lexHilbert : 𝔠 ≤ cellularity LexicographicHilbertCube := by
  rw [← mk_unitInterval]
  refine mk_le_cellularity_of_pairwise
    (fun t ↦ Ioo (prefixPoint ⊥ 0 t 0) (prefixPoint ⊥ 0 t 1)) (fun _ ↦ isOpen_Ioo)
    (fun _ ↦ nonempty_Ioo.mpr (prefixPoint_tail_lt _ _ _ zero_lt_one)) ?_
  intro t u h
  exact Set.disjoint_left.mpr fun z hz hz' ↦ h
    ((coordinate_eq_of_mem_interval hz).symm.trans (coordinate_eq_of_mem_interval hz'))

open LexicographicPlane

private theorem mk_rDisc : #RDisc = 𝔠 :=
  (mk_congr (⟨RDisc.val, RDisc.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩ : RDisc ≃ ℝ)).trans mk_real

/-- The lexicographic plane has continuum many points. -/
theorem mk_lexPlane : #X = 𝔠 := by
  change #(RDisc × ℝ) = 𝔠
  simp only [mk_prod, lift_id, mk_rDisc, mk_real, continuum_mul_self]

/-- Each vertical fibre is open and homeomorphic to the ordinary real line. -/
theorem character_lexPlane : character X = ℵ₀ :=
  character_eq_aleph0_iff.mpr (inferInstanceAs (FirstCountableTopology (RDisc × ℝ)))

/-- The vertical lines form a cellular family. -/
theorem cellularity_lexPlane : 𝔠 ≤ cellularity X := by
  change 𝔠 ≤ cellularity (RDisc × ℝ)
  rw [← mk_rDisc]
  exact (mk_le_cellularity_of_isolated (f := id) Function.injective_id
    (fun _ ↦ isOpen_discrete _)).trans
    (cellularity_le_of_continuous_surjective continuous_fst Prod.fst_surjective)

/-- The row at height zero is closed and discrete. -/
theorem extent_lexPlane : 𝔠 ≤ extent X := by
  change 𝔠 ≤ extent (RDisc × ℝ)
  rw [← mk_rDisc]
  have he : IsClosedEmbedding (fun x : RDisc ↦ (x, (0 : ℝ))) :=
    ⟨isEmbedding_prodMkLeft _, (isClosedMap_prodMk_right _).isClosed_range⟩
  exact (mk_le_card _).trans ((card_le_extent_of_discrete _).trans
    (extent_le_of_isClosedEmbedding he))

assert_standard_axioms cellularity_michaelLine_times_irrationals
assert_standard_axioms cellularity_lexCantor
assert_standard_axioms extent_lexPlane

end TopologyByExample.Cardinals.Standard
