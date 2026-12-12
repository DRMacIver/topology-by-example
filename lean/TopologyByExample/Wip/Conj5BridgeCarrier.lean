/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5BridgeLift
public import TopologyByExample.Wip.Conj5BridgeLabels
public import TopologyByExample.Wip.Conj5BridgePresentation

/-!
# Making two disjoint dispersion sets over a marked space

Suppose that any two nondegenerate connected subsets of a connected Polish
space have at least two common points on a closed discrete set. Use an open
presentation by a zero-dimensional space. Over each point take all pairs
of names for it. Match labels using either entry of the pair, making each
rule dense and using distinct base points for all pairs of matched labels.

The resulting Polish space retains the intersection condition and has
two further disjoint closed discrete dispersion sets. Each dispersion set
contained in the original marked set lifts to a dispersion set among the
shared points. The intersection condition itself rules out dispersion points.
This is a two-coordinate variant of the carrier argument in the
connectedness study.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.Conj5Bridge

/-- The marked carrier construction. The last two sets disperse the space
and the first meets every pair of nondegenerate connected sets in at least
two points. All three sit in one closed discrete set. Dispersion subsets of the
original marked set lift to dispersion subsets of the first set. -/
theorem exists_three_sets {Y : Type} [TopologicalSpace Y] [PolishSpace Y]
    [PreconnectedSpace Y] [Nontrivial Y] {T : Set Y} (ht : T.Countable)
    (hc : IsClosed T) (hd : IsDiscrete T) (hm : Shared T) :
    ∃ (W : Type) (_ : TopologicalSpace W), PolishSpace W ∧ Nontrivial W ∧
      PreconnectedSpace W ∧ ∃ S D E : Set W, (S ∪ D ∪ E).Countable ∧
        IsClosed (S ∪ D ∪ E) ∧ IsDiscrete (S ∪ D ∪ E) ∧
        Disjoint S (D ∪ E) ∧ Disjoint D E ∧ Shared S ∧
        IsTotallyDisconnected Dᶜ ∧ IsTotallyDisconnected Eᶜ ∧
        ∃ g : Set Y → Set W, (∀ A, g A ⊆ S) ∧
          (∀ A B, Disjoint A B → Disjoint (g A) (g B)) ∧
          ∀ A, A ⊆ T → IsTotallyDisconnected Aᶜ → IsTotallyDisconnected (g A)ᶜ := by
  obtain ⟨L, R, _, _, _, _, _, _, _, _, q, a, b, hq, hqo, hqs, ha, hb,
    ho, he, all, hu⟩ := exists_presentation T hc hd
  have sa : Surjective a := fun r ↦ by
    obtain ⟨x, hx, _⟩ := all r r rfl
    exact ⟨x, hx⟩
  have : Nontrivial R := hqs.nontrivial
  have : Nontrivial L := sa.nontrivial
  obtain ⟨K, _, l, r, hi, hev, hs, hcases, h₁, h₂⟩ := exists_labels ht ho he (hqs.comp sa) hu
  have hl : DenseRange l := h₁.mono (image_subset_range _ _)
  have hr : DenseRange r := by
    have h : DenseRange (a ∘ (fun i : {k | a (l k) = r k} ↦ l i.val)) :=
      sa.denseRange.comp (by rwa [DenseRange, ← image_eq_range]) ha
    change Dense (range r)
    apply (show Dense (range (a ∘ (fun i : {k | a (l k) = r k} ↦ l i.val))) from h).mono
    rintro _ ⟨i, rfl⟩
    exact ⟨i.val, (show a (l i.val) = r i.val from i.property).symm⟩
  have il : Injective l := fun _ _ h ↦ hi (congrArg (q ∘ a) h)
  have ir : Injective r := fun i j h ↦ hi ((hev i).trans ((congrArg q h).trans (hev j).symm))
  obtain ⟨A, _, _, _, ⟨F⟩⟩ := exists_strip hl
  obtain ⟨B, _, _, _, ⟨G⟩⟩ := exists_strip hr
  have : Nonempty K := hl.nonempty
  have iF : Injective F.mark := fun i j h ↦ il
    ((F.at_mark i).symm.trans ((congrArg F.π h).trans (F.at_mark j)))
  have iG : Injective G.mark := fun i j h ↦ ir
    ((G.at_mark i).symm.trans ((congrArg G.π h).trans (G.at_mark j)))
  obtain ⟨W, _, _, ⟨J⟩⟩ := exists_join iF F.closed F.discrete iG G.closed G.discrete
  have : Nontrivial A := F.surj.nontrivial
  have hw := preconnected_join F G J (hqo.isQuotientMap hq hqs) ha hb all h₁ h₂
  let P := (q ∘ a ∘ l) ⁻¹' T
  let U := {k | a (l k) ≠ r k}
  let V := {k | b (l k) ≠ r k}
  have hp : Disjoint P (U ∪ V) := by
    refine disjoint_left.mpr fun k hk h ↦ ?_
    have hsub := (hu _ hk).1
    rcases h with h | h
    · exact h (hsub rfl (hev k).symm)
    exact h (hsub (congrFun he (l k)).symm (hev k).symm)
  have huv : Disjoint U V :=
    disjoint_left.mpr fun i hi hj ↦ (hcases i).elim hi hj
  have inj : Injective J.port := J.hl.injective.comp iF
  have hport : IsClosed (range J.port) ∧ IsDiscrete (range J.port) := by
    change IsClosed (range (J.left ∘ F.mark)) ∧ IsDiscrete (range (J.left ∘ F.mark))
    rw [range_comp]
    exact ⟨J.hl.isClosedMap _ F.closed, F.discrete.image J.hl.isEmbedding.isInducing⟩
  let M := J.port '' P ∪ J.port '' U ∪ J.port '' V
  have hM : M ⊆ range J.port := by
    simp only [M, ← image_union]
    exact image_subset_range _ _
  obtain ⟨Z, hZ, hz⟩ := isDiscrete_iff_forall_mem_exists_isClosed.mp hport.2 M hM
  obtain ⟨hshared, hdisp⟩ := shared_join F G J hm hq ha hi hev hs hu
  let g (A : Set Y) : Set W := J.port '' (P ∩ (q ∘ a ∘ l) ⁻¹' A)
  refine ⟨W, inferInstance, inferInstance, J.hl.injective.nontrivial, hw,
    J.port '' P, J.port '' U, J.port '' V, (countable_range J.port).mono hM,
    show IsClosed M by rw [← hz]; exact hZ.inter hport.1, hport.2.mono hM,
    ?_, disjoint_image_of_injective inj huv, hshared,
    exceptions_disperse F G J ha ir, exceptions_disperse F G J hb ir, ?_⟩
  · rw [← image_union]
    exact disjoint_image_of_injective inj hp
  · refine ⟨g, fun _ ↦ image_mono inter_subset_left, ?_, hdisp⟩
    intro A B hAB
    exact disjoint_image_of_injective inj (disjoint_left.mpr fun k hk hk' ↦
      disjoint_left.mp hAB hk.2 hk'.2)

end TopologyByExample.Conj5Bridge
