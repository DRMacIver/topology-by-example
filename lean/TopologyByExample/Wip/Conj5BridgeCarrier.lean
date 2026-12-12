/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5BridgeLift
public import TopologyByExample.Wip.Conj5BridgeLabels
public import TopologyByExample.Wip.Conj5BridgeWords
public import TopologyByExample.Wip.Conj5BridgeEdges
public import TopologyByExample.Wip.Conj5BridgeChanges

/-!
# Countably many disjoint dispersion sets over a marked space

Suppose any two nondegenerate connected subsets of a connected Polish
space have at least two common points on a closed discrete set. Use an open
presentation by a zero-dimensional space. A word is a sequence of names
for a single point. Match pairs of words differing in at most one letter
to one or the other endpoint, making each rule dense. Continuous binary
colourings respect all one-letter changes and hence are constant over
each point.

For every position the matches that change that letter disperse the space.
These exceptional sets are pairwise disjoint. The construction retains the
intersection condition and lifts all dispersion subsets of the marked set.
This is a version of the countable construction in the connectedness
study using one-letter changes in place of adjacent swaps.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.Conj5Bridge

/-- Over a shared closed discrete set there is a carrier with a countably
infinite family of pairwise disjoint dispersion sets. All these sets and
the lifts of all marked dispersion sets fit into one closed discrete set. -/
theorem exists_countable_family {Y : Type} [TopologicalSpace Y] [PolishSpace Y]
    [PreconnectedSpace Y] [Nontrivial Y] {T : Set Y} (ht : T.Countable)
    (hc : IsClosed T) (hd : IsDiscrete T) (hm : Shared T) :
    ∃ (W : Type) (_ : TopologicalSpace W), PolishSpace W ∧ Nontrivial W ∧
      PreconnectedSpace W ∧ ∃ (S : Set W) (D : ℕ → Set W),
        (S ∪ ⋃ i, D i).Countable ∧ IsClosed (S ∪ ⋃ i, D i) ∧ IsDiscrete (S ∪ ⋃ i, D i) ∧
        Disjoint S (⋃ i, D i) ∧ Pairwise (fun i j ↦ Disjoint (D i) (D j)) ∧ Shared S ∧
        (∀ i, IsTotallyDisconnected (D i)ᶜ) ∧
        ∃ g : Set Y → Set W, (∀ A, g A ⊆ S) ∧
          (∀ A B, Disjoint A B → Disjoint (g A) (g B)) ∧
          ∀ A, A ⊆ T → IsTotallyDisconnected Aᶜ → IsTotallyDisconnected (g A)ᶜ := by
  obtain ⟨Z, _, _, _, _, p, hpc, hpo, hps, hpt⟩ := exists_right T hc hd
  let R := {x : ℕ → Z // ∀ i, p (x i) = p (x 0)}
  let q : R → Y := fun x ↦ p (x.val 0)
  let L := {w : R × R // q w.1 = q w.2 ∧ ∃ i : ℕ, ∀ j, j ≠ i → w.1.val j = w.2.val j}
  let a : L → R := fun x ↦ x.val.1
  let b : L → R := fun x ↦ x.val.2
  obtain ⟨hR, hRz, hRn, hq, hqo, hqs⟩ := word_space hpc hpo hps
  obtain ⟨hL, hLz, hLn, hoa⟩ := @edge_space Z Y _ _ _ _ p hpc hpo hR hRz hRn
  have ha : Continuous a := continuous_fst.comp continuous_subtypeVal
  have hb : Continuous b := continuous_snd.comp continuous_subtypeVal
  have he : q ∘ a = q ∘ b := funext fun x ↦ x.property.1
  have ho : IsOpenMap (q ∘ a) := hqo.comp hoa
  have sa : Surjective a := fun x ↦ ⟨⟨(x, x), rfl, 0, fun _ _ ↦ rfl⟩, rfl⟩
  have all (g : R → Bool) (hg : Continuous g) (heq : ∀ x, g (a x) = g (b x)) :
      ∀ u v, q u = q v → g u = g v :=
    constant_on_words p g hg (fun x y h i hi ↦ heq ⟨(x, y), h, i, hi⟩)
  have hu (y) (hy : y ∈ T) : (q ⁻¹' {y}).Subsingleton ∧ ((q ∘ a) ⁻¹' {y}).Subsingleton := by
    have hr : (q ⁻¹' {y}).Subsingleton := fun x hx z hz ↦
      Subtype.ext (funext fun i ↦ hpt _ hy ((x.property i).trans hx) ((z.property i).trans hz))
    exact ⟨hr, fun x hx z hz ↦ Subtype.ext (Prod.ext (hr hx hz)
      (hr (x.property.1.symm.trans hx) (z.property.1.symm.trans hz)))⟩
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
  let ev (i : ℕ) (v : R) := v.val i
  let U (i : ℕ) := {k | ev i (a (l k)) ≠ ev i (r k)}
  have hp (i) : Disjoint P (U i) := by
    refine disjoint_left.mpr fun k hk h ↦ h (congrArg (ev i) ?_)
    exact (hu _ hk).1 rfl (hev k).symm
  have huv : Pairwise fun i j ↦ Disjoint (U i) (U j) := by
    intro i j hij
    refine disjoint_left.mpr fun k hi hj ↦ ?_
    rcases hcases k with h | h
    · exact hi (congrArg (ev i) h)
    obtain ⟨m, hm⟩ := (l k).property.2
    have aux (n) (hn : k ∈ U n) : n = m :=
      by_contra fun hne ↦ hn ((hm n hne).trans (congrArg (ev n) h))
    exact hij ((aux i hi).trans (aux j hj).symm)
  have inj : Injective J.port := J.hl.injective.comp iF
  have hport : IsClosed (range J.port) ∧ IsDiscrete (range J.port) := by
    change IsClosed (range (J.left ∘ F.mark)) ∧ IsDiscrete (range (J.left ∘ F.mark))
    rw [range_comp]
    exact ⟨J.hl.isClosedMap _ F.closed, F.discrete.image J.hl.isEmbedding.isInducing⟩
  let D (i : ℕ) := J.port '' U i
  let M := J.port '' P ∪ ⋃ i, D i
  have hM : M ⊆ range J.port :=
    union_subset (image_subset_range _ _) (iUnion_subset fun _ ↦ image_subset_range _ _)
  obtain ⟨V, hV, hv⟩ := isDiscrete_iff_forall_mem_exists_isClosed.mp hport.2 M hM
  obtain ⟨hshared, hdisp⟩ := shared_join F G J hm hq ha hi hev hs hu
  let g (A : Set Y) : Set W := J.port '' (P ∩ (q ∘ a ∘ l) ⁻¹' A)
  refine ⟨W, inferInstance, inferInstance, J.hl.injective.nontrivial, hw,
    J.port '' P, D, (countable_range J.port).mono hM,
    show IsClosed M by rw [← hv]; exact hV.inter hport.1, hport.2.mono hM,
    disjoint_iUnion_right.mpr (fun i ↦ disjoint_image_of_injective inj (hp i)),
    (fun _ _ h ↦ disjoint_image_of_injective inj (huv h)), hshared, ?_, ?_⟩
  · intro i
    have hc : Continuous (ev i) := (continuous_apply i).comp continuous_subtypeVal
    apply exceptions_disperse F G J (hc.comp ha) hc
    intro j k h
    apply hi
    exact (hev j).trans (((r j).property i).symm.trans
      ((congrArg p h).trans (((r k).property i).trans (hev k).symm)))
  · refine ⟨g, fun _ ↦ image_mono inter_subset_left, ?_, hdisp⟩
    intro A B hAB
    exact disjoint_image_of_injective inj (disjoint_left.mpr fun k hk hk' ↦
      disjoint_left.mp hAB hk.2 hk'.2)

end TopologyByExample.Conj5Bridge
