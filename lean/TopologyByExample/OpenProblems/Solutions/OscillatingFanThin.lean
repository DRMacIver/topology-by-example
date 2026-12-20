/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.MarkerSpaceDim
public import TopologyByExample.Operators.Product
import TopologyByExample.Theorems.PolishSpacesAtlasBase

/-!
# Removing a product of exceptional sets

Suppose both factors split into two zero-dimensional parts, one part being
a countable union of closed sets. Discard the product of those exceptional
parts. What remains is again the union of two zero-dimensional sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.PolishSpaces TopologyByExample.MarkerSpace
open TopologyByExample.MarkerTree

namespace TopologyByExample.OpenProblems.Solutions.OscillatingFan

noncomputable section

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Both parts are zero-dimensional and the exceptional part is Fσ. -/
public structure Split (B : Set X) : Prop where
  good : IsGδ Bᶜ
  bad_zero : ZeroDimensionalSpace B
  good_zero : ZeroDimensionalSpace (Bᶜ : Set X)

private theorem prod_piece {B : Set X} {C : Set Y} {S : Set (X × Y)}
    {T : Set S} (h : ∀ t ∈ T, t.val ∈ B ×ˢ C) (hb : ZeroDimensionalSpace B)
    (hc : ZeroDimensionalSpace C) : ZeroDimensionalSpace T := by
  let g (t : T) : B × C :=
    (⟨t.val.val.1, (h t t.property).1⟩, ⟨t.val.val.2, (h t t.property).2⟩)
  apply zeroDimensionalSpace_of_isInducing (f := g)
  apply (IsInducing.subtypeVal.prodMap IsInducing.subtypeVal).of_comp_iff.mp
  exact IsInducing.subtypeVal.comp IsInducing.subtypeVal

private theorem fsum [SecondCountableTopology X] [RegularSpace X] [T1Space X]
    {B C : Set X} (hb : ZeroDimensionalSpace B) (hc : ZeroDimensionalSpace C)
    (hbg : IsGδ Bᶜ) (hcg : IsGδ Cᶜ) (hu : B ∪ C = univ) : ZeroDimensionalSpace X := by
  obtain ⟨F, hf, he⟩ := hbg.eq_iInter_nat
  obtain ⟨G, hg, hg'⟩ := hcg.eq_iInter_nat
  have hB (n) : (F n)ᶜ ⊆ B := compl_subset_comm.mp (by rw [he]; exact iInter_subset F n)
  have hC (n) : (G n)ᶜ ⊆ C := compl_subset_comm.mp (by rw [hg']; exact iInter_subset G n)
  obtain ⟨e, hes⟩ := exists_surjective_nat (Bool × ℕ)
  let D (i : Bool × ℕ) := if i.1 then (F i.2)ᶜ else (G i.2)ᶜ
  apply zeroDimensionalSpace_of_countable_isClosed_union (fun n ↦ D (e n))
  · intro n
    unfold D
    split <;> [exact (hf _).isClosed_compl; exact (hg _).isClosed_compl]
  · rw [hes.iUnion_comp D]
    apply eq_univ_of_forall
    intro x
    by_contra hn
    have h₁ : x ∈ Bᶜ := by
      rw [he]
      exact mem_iInter.mpr fun n ↦ by_contra fun h ↦ hn (mem_iUnion.mpr ⟨(true, n), h⟩)
    have h₂ : x ∈ Cᶜ := by
      rw [hg']
      exact mem_iInter.mpr fun n ↦ by_contra fun h ↦ hn (mem_iUnion.mpr ⟨(false, n), h⟩)
    exact (show x ∈ B ∪ C by rw [hu]; trivial).elim h₁ h₂
  · intro n
    by_cases h : (e n).1 = true
    · rw [show D (e n) = (F (e n).2)ᶜ from ite_eq_left h]
      exact zeroDimensionalSpace_of_isInducing (IsEmbedding.inclusion (hB _)).isInducing
    · rw [show D (e n) = (G (e n).2)ᶜ from ite_eq_right h]
      exact zeroDimensionalSpace_of_isInducing (IsEmbedding.inclusion (hC _)).isInducing

/-- A subspace avoiding the exceptional rectangle has a cover by two
zero-dimensional parts. -/
public theorem split_cover [MetrizableSpace X] [MetrizableSpace Y]
    [SecondCountableTopology X] [SecondCountableTopology Y] {B : Set X} {C : Set Y}
    (hb : Split B) (hc : Split C) {S : Set (X × Y)}
    (hs : ∀ x ∈ S, x.1 ∉ B ∨ x.2 ∉ C) :
    ∃ U V : Set S, U ∪ V = univ ∧ ZeroDimensionalSpace U ∧ ZeroDimensionalSpace V := by
  let U := {x : S | x.val.1 ∉ B ∧ x.val.2 ∉ C}
  let V := Uᶜ
  refine ⟨U, V, union_compl_self _, prod_piece (B := Bᶜ) (C := Cᶜ)
      (fun _ h ↦ h) hb.good_zero hc.good_zero, ?_⟩
  let F := {v : V | v.val.val.1 ∈ B}
  let G := {v : V | v.val.val.2 ∈ C}
  have ht {A : Set X} {D : Set Y} (T : Set V) (h : ∀ t ∈ T, t.val.val ∈ A ×ˢ D)
      (ha : ZeroDimensionalSpace A) (hd : ZeroDimensionalSpace D) : ZeroDimensionalSpace T := by
    let g (t : T) : A × D :=
      (⟨t.val.val.val.1, (h t t.property).1⟩, ⟨t.val.val.val.2, (h t t.property).2⟩)
    apply zeroDimensionalSpace_of_isInducing (f := g)
    apply (IsInducing.subtypeVal.prodMap IsInducing.subtypeVal).of_comp_iff.mp
    exact IsInducing.subtypeVal.comp (IsInducing.subtypeVal.comp IsInducing.subtypeVal)
  refine fsum (B := F) (C := G) ?_ ?_ ?_ ?_ ?_
  · exact ht F (fun t h ↦ ⟨h, (hs _ t.val.property).resolve_left (not_not.mpr h)⟩)
      hb.bad_zero hc.good_zero
  · exact ht G (fun t h ↦ ⟨(hs _ t.val.property).resolve_right (not_not.mpr h), h⟩)
      hb.good_zero hc.bad_zero
  · exact hb.good.preimage (continuous_subtypeVal.fst.comp continuous_subtypeVal)
  · exact hc.good.preimage (continuous_subtypeVal.snd.comp continuous_subtypeVal)
  · exact eq_univ_of_forall fun v ↦ by_contra fun h ↦ v.property
      ⟨fun h₁ ↦ h (Or.inl h₁), fun h₂ ↦ h (Or.inr h₂)⟩

private theorem empty_int {B : Set (W ℕ)} (hb : ZeroDimensionalSpace B) : Dense Bᶜ := by
  intro x
  apply mem_closure_iff.mpr
  intro U hu hx
  by_contra hn
  have hs : U ⊆ B := fun y hy ↦ by_contra fun h ↦ hn ⟨y, hy, h⟩
  have hz : ZeroDimensionalSpace U :=
    zeroDimensionalSpace_of_isInducing (IsEmbedding.inclusion hs).isInducing
  obtain ⟨ε, he, hε⟩ := Metric.isOpen_iff.mp hu x hx
  let A := (Subtype.val : U → W ℕ) ⁻¹' Metric.ball x (ε/2)
  have ha : IsOpen A := Metric.isOpen_ball.preimage continuous_subtypeVal
  obtain ⟨V, hv, hxv, hv'⟩ :=
    (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp hz).exists_subset_of_mem_open
      (a := ⟨x, hx⟩) (Metric.mem_ball_self (half_pos he)) ha
  let T := Subtype.val '' V
  have hlo : IsOpen T := hu.isOpenMap_subtypeVal _ hv.2
  have hle : T ⊆ Metric.closedBall x (ε/2) := by
    rintro _ ⟨v, h, rfl⟩
    exact Metric.ball_subset_closedBall (hv' h)
  have hlc : IsClosed T := by
    obtain ⟨C, hc, he⟩ := IsInducing.subtypeVal.isClosed_iff.mp hv.1
    have heq : T = C ∩ Metric.closedBall x (ε/2) := by
      ext v
      refine ⟨fun h ↦ ⟨?_, hle h⟩, fun ⟨hc', h⟩ ↦ ?_⟩
      · obtain ⟨z, hz, rfl⟩ := h
        exact show z ∈ Subtype.val ⁻¹' C by rwa [he]
      · have hvU := hε (Metric.closedBall_subset_ball (half_lt_self ‹0 < ε›) h)
        exact ⟨⟨v, hvU⟩, by rw [← he]; exact hc', rfl⟩
    rw [heq]
    exact hc.inter Metric.isClosed_closedBall
  obtain ⟨v, hv, hn⟩ := exists_norm_gt ℕ (U := T) ⟨hlc, hlo⟩
    ⟨x, ⟨x, hx⟩, hxv, rfl⟩ (‖x.val‖ + ε/2)
  have hdist : dist v.val x.val ≤ ε/2 := hle hv
  have h := abs_le.mp ((abs_norm_sub_norm_le v.val x.val).trans
    (by rw [← dist_eq_norm]))
  linarith

/-- The marked tree over the natural numbers admits an exceptional set with
dense complement. -/
public theorem tree_split : ∃ B : Set (W ℕ), Split B ∧ Dense Bᶜ := by
  let w := weightR ℕ
  let B := (Subtype.val : W ℕ → _) ⁻¹' w.bset
  have hb : ZeroDimensionalSpace B :=
    zeroDimensionalSpace_preimage (w.zeroDimensionalSpace_bset (isSeparable_carrierR ℕ))
      fun _ h ↦ h.2
  refine ⟨B, ⟨?_, hb, ?_⟩, empty_int hb⟩
  · let T (i : List ℕ × ℚ) : Set (W ℕ) := {x | (dataR ℕ).Passes x.val i.1 ∧
        w.rho i.1 x.val = (i.2 : ℝ)}
    have he : Bᶜ = ⋂ i, (T i)ᶜ := by
      ext x
      rw [mem_iInter]
      exact ⟨fun h i hi ↦ h ⟨mem_carrierR_of_discrete ℕ x, i.1, hi.1, i.2, hi.2⟩,
        fun h ⟨_, κ, hk, q, hq⟩ ↦ h (κ, q) ⟨hk, hq⟩⟩
    rw [he]
    exact IsGδ.iInter_of_isOpen fun i ↦
      (((isClosed_passes (D := dataR ℕ) i.1).inter (isClosed_eq (w.continuous_rho i.1)
        continuous_const)).preimage continuous_subtypeVal).isOpen_compl
  · rw [show Bᶜ = (Subtype.val : W ℕ → _) ⁻¹' w.aset by
      ext x
      exact ⟨fun h ↦ ⟨mem_carrierR_of_discrete ℕ x, h⟩, fun h ↦ h.2⟩]
    exact zeroDimensionalSpace_preimage w.zeroDimensionalSpace_aset fun _ h ↦ h.2

end

end TopologyByExample.OpenProblems.Solutions.OscillatingFan
