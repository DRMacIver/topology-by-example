/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OscillatingLindelof
public import TopologyByExample.Theorems.FunctionallyCountable
import TopologyByExample.Spaces.PairedMoore

/-!
# Bounded coordinates, the diagonal and continuous functions

Every Gδ relation containing the diagonal identifies the rows that agree
up to some countable ordinal. There are only countably many different
initial segments of that length, and every sufficiently late pair agrees
on the whole segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OscillatingPairs

variable {X : Type*} [TopologicalSpace X] [HereditarilyLindelofSpace X] {e : X → Space}

private theorem open_bound (he : IsEmbedding e) (U : Set (X × X)) (hu : IsOpen U)
    (hd : diagonal X ⊆ U) :
    ∃ d : Ω, ∀ x y : X, (∀ α ≤ d, (e x).val α = (e y).val α) → (x, y) ∈ U := by
  have rect (x : X) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ×ˢ V ⊆ U := by
    obtain ⟨V, W, hv, hx, hw, hy, h⟩ :=
      mem_nhds_prod_iff'.mp (hu.mem_nhds (hd (show (x, x) ∈ diagonal X from rfl)))
    exact ⟨V ∩ W, hv.inter hw, ⟨hx, hy⟩, fun _ hp ↦ h ⟨hp.1.1, hp.2.2⟩⟩
  choose V hv hx hs using rect
  choose W hw hW using fun x ↦ he.isOpen_iff.mp (hv x)
  choose F hF using fun x ↦ cylinder (y := e x) (hw x)
    (show x ∈ e ⁻¹' W x by rw [hW]; exact hx x)
  let A (x : X) := {y : X | ∀ α ∈ F x, (e y).val α = (e x).val α}
  have ha (x : X) : IsOpen (A x) := by
    have heq : A x = ⋂ α ∈ F x, {y : X | (e y).val α = (e x).val α} := by
      ext y
      simp only [A, mem_ofPred_eq, mem_iInter]
    rw [heq]
    exact isOpen_biInter_finset fun α _ ↦
      (isOpen_discrete ({(e x).val α} : Set ℕ)).preimage ((coord_continuous α).comp he.continuous)
  obtain ⟨T, ht, het⟩ := eq_open_union_countable A ha
  obtain ⟨d, hd'⟩ := OmegaOne.bddAbove_of_countable
    (ht.biUnion fun x _ ↦ (F x).finite_toSet.countable)
  refine ⟨d, fun x y hxy ↦ ?_⟩
  have hxt : x ∈ ⋃ x ∈ T, A x := het.symm ▸ mem_iUnion.mpr ⟨x, fun _ _ ↦ rfl⟩
  obtain ⟨a, hat, hxa⟩ := mem_iUnion₂.mp hxt
  apply hs a
  rw [← hW]
  exact ⟨hF a (e x) hxa, hF a (e y) fun α hα ↦
    (hxy α (hd' (mem_biUnion hat hα))).symm.trans (hxa α hα)⟩

/-- On any subspace, agreement through a fixed countable ordinal suffices for
membership in a given Gδ relation containing the diagonal. -/
theorem diagonal_bound_of_embedding (he : IsEmbedding e) {H : Set (X × X)}
    (hg : IsGδ H) (hs : diagonal X ⊆ H) :
    ∃ d : Ω, ∀ x y : X, (∀ α ≤ d, (e x).val α = (e y).val α) → (x, y) ∈ H := by
  obtain ⟨U, hu, heq⟩ := isGδ_iff_eq_iInter_nat.mp hg
  rw [heq] at hs ⊢
  choose d hd using fun n ↦ open_bound he _ (hu n) (hs.trans (iInter_subset U n))
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range d)
  exact ⟨b, fun x y hxy ↦ mem_iInter.mpr fun n ↦ hd n _ _ fun α hα ↦
    hxy _ (hα.trans (hb (mem_range_self n)))⟩

/-- Every Gδ containing the diagonal contains agreement on a bounded initial segment. -/
theorem diagonal_bound {H : Set (Space × Space)} (hg : IsGδ H) (hs : diagonal Space ⊆ H) :
    ∃ d : Ω, ∀ x y : Space, (∀ α ≤ d, x.val α = y.val α) → (x, y) ∈ H := by
  have : HereditarilyLindelofSpace Space := hereditarilyLindelof
  exact diagonal_bound_of_embedding .id hg hs

theorem no_gdelta_diagonal : ¬ IsGδ (diagonal Space) := by
  intro hg
  obtain ⟨b, hb⟩ := diagonal_bound hg Subset.rfl
  obtain ⟨a, ha⟩ := exists_gt b
  have e : point (a, false) = point (a, true) := hb _ _ fun α hα ↦ by
    have h := hα.trans_lt ha
    change row (a, false) α = row (a, true) α
    rw [row_before (p := (a, false)) h, row_before (p := (a, true)) h]
  exact Bool.false_ne_true (congrArg Prod.snd (injective_point e))

/-- There are only countably many initial segments of any fixed countable length. -/
theorem countable_initial (d : Ω) :
    (range (fun x : Space ↦ fun α : Iic d ↦ x.val α.val)).Countable := by
  let f (p : Ω × Bool) (α : Iic d) := row p α.val
  let g (s : Ω → ℕ) (α : Iic d) := colour (s α.val • rotation α.val)
  have hi := PairedMoore.countable_oscillations coherentFTO_coherentSeq lowerTraceAxioms d
  have hp := (OmegaOne.countable_Iic d).prod (countable_univ (α := Bool))
  refine ((hp.image f).union (hi.image g)).mono ?_
  rintro _ ⟨x, rfl⟩
  obtain ⟨p, rfl⟩ := surjective_point x
  rcases le_or_gt p.1 d with h | h
  · exact Or.inl (mem_image_of_mem f (show p ∈ Iic d ×ˢ (univ : Set Bool) from ⟨h, trivial⟩))
  refine Or.inr ⟨_, mem_range_self p.1, ?_⟩
  ext α
  change _ = row p α.val
  rw [row_before (α.property.trans_lt h)]
  simp only [g, PairedMoore.initial, ite_eq_left (show α.val ≤ d from α.property), count]

/-- Continuous maps on subspaces into spaces with a Gδ diagonal have countable range. -/
theorem countable_image (he : IsEmbedding e) {Y : Type*} [TopologicalSpace Y]
    (hg : IsGδ (diagonal Y)) (f : X → Y) (hf : Continuous f) : (range f).Countable := by
  rcases isEmpty_or_nonempty Y with hempty | hne
  · exact countable_univ.mono (subset_univ _)
  obtain ⟨d, hd⟩ := diagonal_bound_of_embedding he (hg.preimage (hf.prodMap hf)) (by
      rintro ⟨x, y⟩ (h : x = y)
      exact congrArg f h)
  have h : Function.FactorsThrough f (fun x : X ↦ fun α : Iic d ↦ (e x).val α.val) :=
    fun _ _ he ↦ hd _ _ fun α hα ↦ congrFun he ⟨α, hα⟩
  obtain ⟨g, hg⟩ := (Function.factorsThrough_iff _).mp h
  rw [hg]
  apply ((countable_initial d).image g).mono
  rintro _ ⟨x, rfl⟩
  exact ⟨_, mem_range_self (e x), rfl⟩

/-- A real-valued continuous function factors through one such countable projection. -/
theorem functionallyCountable : FunctionallyCountable Space := by
  have : HereditarilyLindelofSpace Space := hereditarilyLindelof
  exact countable_image .id isClosed_diagonal.isGδ

end TopologyByExample.OscillatingPairs
