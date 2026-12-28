/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.MaximalIdealSubmaximal
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.QuasiRegular
import TopologyByExample.Theorems.DenseSplitting
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# A countable submaximal space of infinite covering dimension

Split the rationals into dense sets and refine by a maximal codense
ideal that contains all but one of these sets. Open sets containing
a set dense in the ordinary topology stay dense in the refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MaximalIdealRationals

open LocalRefinement

/-- The ordinary rational line is ω-resolvable. -/
theorem denseSets : ∃ D : ℕ → Set ℚ,
    (∀ n, Dense (D n)) ∧ Pairwise (fun i j ↦ Disjoint (D i) (D j)) := by
  have : TDSpace ℚ := tdSpace_of_t1Space
  have : CountablePiCharacter ℚ := CountablePiCharacter.of_first
  exact exists_disjoint_dense_sequence fun h ↦
    (hasIsolatedPoint_iff_not_perfectSpace.mp h) inferInstance

/-- A sequence of pairwise disjoint dense subsets of the usual rationals. -/
def D : ℕ → Set ℚ := denseSets.choose

/-- Each chosen set is dense in the usual rationals. -/
theorem dense (i : ℕ) : Dense (D i) := denseSets.choose_spec.1 i

private theorem disjoint {i j : ℕ} (h : i ≠ j) : Disjoint (D i) (D j) :=
  denseSets.choose_spec.2 h

/-- An ideal containing the complement of the first dense set. -/
def M : Order.Ideal (Set ℚ) := (exists_isMaxCodense_compl_mem (dense 0)).choose

private theorem maximal : IsMaxCodense M :=
  (exists_isMaxCodense_compl_mem (dense 0)).choose_spec.1

private theorem compl_mem : (D 0)ᶜ ∈ M :=
  (exists_isMaxCodense_compl_mem (dense 0)).choose_spec.2

/-- The rationals refined by the chosen ideal. -/
abbrev Space := LocalRefinement fun _ : ℚ ↦ M

/-- The underlying set is countable. -/
theorem countable : Countable Space := Function.Injective.countable toBase.injective

/-- The ordinary rational topology is a coarser metrizable topology. -/
theorem submetrizable : SubmetrizableSpace Space := LocalRefinement.submetrizable

/-- Maximality of the ideal gives submaximality of the refinement. -/
theorem submaximal : SubmaximalSpace Space := maximal.submaximal

private theorem closure_meets (i : ℕ) {W : Set Space} (ho : IsOpen W) (hne : W.Nonempty) :
    ∃ x ∈ closure W, toBase x ∈ D i := by
  obtain ⟨w, hw⟩ := hne
  obtain ⟨U, hu, hwu, E, he, hs⟩ := ho w hw
  obtain ⟨x, hx, hd⟩ := (dense i).inter_open_nonempty U hu ⟨_, hwu⟩
  refine ⟨toBase.symm x, mem_closure_iff.mpr ?_, hd⟩
  intro V hv hxv
  obtain ⟨O, hop, hxo, F, hf, ht⟩ := hv _ hxv
  obtain ⟨y, hy, hy'⟩ := maximal.codense _ (IdealRefinement.union_mem he hf)
    (U ∩ O) (hu.inter hop) ⟨x, hx, hxo⟩
  exact ⟨toBase.symm y, ht ⟨hy.2, fun h ↦ hy' (Or.inr h)⟩, hs ⟨hy.1, fun h ↦ hy' (Or.inl h)⟩⟩

/-- The first dense set is open, but every nonempty open set has closure meeting the second. -/
theorem not_quasiRegular : ¬ QuasiRegularSpace Space := by
  intro h
  have hc : IsClosed ((toBase : Space ≃ ℚ) ⁻¹' (D 0)ᶜ) := isClosed_of_mem fun _ _ ↦ compl_mem
  obtain ⟨x, hx⟩ := (dense 0).nonempty
  obtain ⟨W, ho, hn, hs⟩ := h _ hc.isOpen_compl ⟨toBase.symm x, not_not.mpr hx⟩
  obtain ⟨w, hw, he⟩ := closure_meets 1 ho hn
  exact disjoint_left.mp (disjoint (by decide : 1 ≠ 0)) he (not_not.mp (hs hw))

/-- The forced dense open sets in each finite shrinking have common intersection. -/
theorem not_finiteDimensional : ¬ FiniteDimensionalSpace Space := by
  classical
  intro hd
  obtain ⟨n, hn⟩ := hd.out
  let A (i : Fin (n + 2)) := D (i.val + 1)
  let B (i : Fin (n + 2)) := ⋃ j ≠ i, A j
  have hA {i j : Fin (n + 2)} (h : i ≠ j) : Disjoint (A i) (A j) :=
    disjoint (fun he ↦ h (Fin.ext (Nat.add_right_cancel he)))
  have hB (i : Fin (n + 2)) : B i ∈ M := by
    refine M.lower (show B i ⊆ (D 0)ᶜ from ?_) compl_mem
    intro z hz
    obtain ⟨j, -, hj⟩ := mem_iUnion₂.mp hz
    exact disjoint_left.mp (disjoint (Nat.succ_ne_zero j.val)) hj
  let U (i : Fin (n + 2)) : Set Space := (toBase ⁻¹' B i)ᶜ
  have ho : ∀ i, IsOpen (U i) := fun i ↦
    (isClosed_of_mem (J := fun _ : ℚ ↦ M) fun _ _ ↦ hB i).isOpen_compl
  have hc : (⋃ i, U i) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    by_cases h : ∃ i, toBase x ∈ A i
    · obtain ⟨i, hi⟩ := h
      refine ⟨i, fun hx ↦ ?_⟩
      obtain ⟨j, hj, he⟩ := mem_iUnion₂.mp (show toBase x ∈ B i from hx)
      exact disjoint_left.mp (hA hj) he hi
    refine ⟨0, fun hx ↦ ?_⟩
    obtain ⟨j, -, he⟩ := mem_iUnion₂.mp (show toBase x ∈ B 0 from hx)
    exact h ⟨j, he⟩
  obtain ⟨V, hop, hs, hc', hb⟩ := hn _ U ho hc
  have hmem (i) {x : Space} (hx : toBase x ∈ A i) : x ∈ V i := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hc'.symm ▸ mem_univ x : x ∈ ⋃ j, V j)
    have he : i = j := by
      by_contra hij
      exact hs j hj (mem_iUnion₂.mpr ⟨i, hij, hx⟩)
    exact he.symm ▸ hj
  have hdense (i) : Dense (V i) := by
    refine dense_iff_inter_open.mpr fun W hw hn ↦ ?_
    obtain ⟨x, hx, he⟩ := closure_meets (i.val + 1) hw hn
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx _ (hop i) (hmem i he)
    exact ⟨y, hy', hy⟩
  have aux (s : Finset (Fin (n + 2))) : ∀ W : Set Space, IsOpen W → W.Nonempty →
      ∃ x ∈ W, ∀ i ∈ s, x ∈ V i := by
    induction s using Finset.induction_on with
    | empty =>
      rintro W _ ⟨x, hx⟩
      exact ⟨x, hx, by simp⟩
    | @insert i s _ ih =>
      intro W hw hn
      obtain ⟨x, hx, hx'⟩ := ih _ (hw.inter (hop i)) ((hdense i).inter_open_nonempty W hw hn)
      exact ⟨x, hx.1, fun j hj ↦ (Finset.mem_insert.mp hj).elim (fun he ↦ he ▸ hx.2) (hx' j)⟩
  obtain ⟨x, -, hx⟩ := aux Finset.univ univ isOpen_univ univ_nonempty
  have he : {i | x ∈ V i} = univ := eq_univ_of_forall fun i ↦ hx i (Finset.mem_univ i)
  simpa [he] using hb x

end TopologyByExample.MaximalIdealRationals
