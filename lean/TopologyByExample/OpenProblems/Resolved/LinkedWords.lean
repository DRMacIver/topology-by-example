/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Algebra.Group.Basic
public import TopologyByExample.OpenProblems.Resolved.LinkedPress

/-!
# Finite group words over compact covers

Starting with E, iterate L ↦ LL⁻¹E. Compactness is preserved at each
step. Moreover, an open set containing the words of level n over a
compact set K also contains the words over some open neighbourhood of K.

This lets us find a large set of indices B such that the words over
{xᵢ | i ∈ B} have a finite cover at each of the scales Vᵢ for i ∈ B.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology Cardinal Order

namespace TopologyByExample.OpenProblems.Resolved.WeakPrecaliber

/-- Each x lies in a compact K, with sets from a common small family
interpolating between x and any open neighbourhood of K. -/
def CompactNetwork (X : Type) [TopologicalSpace X] (κ : Cardinal.{0}) : Prop :=
  ∃ N : Set (Set X), #N < κ ∧ ∀ x : X, ∃ K : Set X, IsCompact K ∧ x ∈ K ∧
    ∀ U : Set X, IsOpen U → K ⊆ U → ∃ D ∈ N, x ∈ D ∧ D ⊆ U

variable {G : Type} [Group G]

/-- The word taking two earlier witnesses and the point at the new index. -/
def combine (p : (G × G) × G) : G := p.1.1 * p.1.2⁻¹ * p.2

/-- Words used to extend n-fold intersections to (n+1)-fold intersections. -/
def words : ℕ → Set G → Set G
  | 0, E => E
  | n + 1, E => combine '' ((words n E ×ˢ words n E) ×ˢ E)

theorem word_step {u v x : G} {n : ℕ} {E : Set G}
    (hu : u ∈ words n E) (hv : v ∈ words n E) (hx : x ∈ E) :
    u * v⁻¹ * x ∈ words (n + 1) E :=
  ⟨((u, v), x), ⟨⟨hu, hv⟩, hx⟩, rfl⟩

theorem subset_words (n : ℕ) (E : Set G) : E ⊆ words n E := by
  induction n with
  | zero => exact Subset.rfl
  | succ n ih =>
    intro x hx
    simpa using word_step (ih hx) (ih hx) hx

theorem words_mono (n : ℕ) {E F : Set G} (h : E ⊆ F) : words n E ⊆ words n F := by
  induction n with
  | zero => exact h
  | succ n ih =>
    exact image_mono (Set.prod_mono (Set.prod_mono ih ih) h)

variable [TopologicalSpace G] [IsTopologicalGroup G]

private theorem continuous_combine : Continuous (combine (G := G)) :=
  (continuous_fst.fst.mul continuous_fst.snd.inv).mul continuous_snd

private theorem compact_words (n : ℕ) {K : Set G} (h : IsCompact K) :
    IsCompact (words n K) := by
  induction n with
  | zero => exact h
  | succ n ih => exact ((ih.prod ih).prod h).image continuous_combine

private theorem tube (n : ℕ) {K : Set G} (hc : IsCompact K)
    (U : Set G) (ho : IsOpen U) (hu : words n K ⊆ U) :
    ∃ D : Set G, IsOpen D ∧ K ⊆ D ∧ words n D ⊆ U := by
  induction n generalizing U with
  | zero => exact ⟨U, ho, hu, Subset.rfl⟩
  | succ n ih =>
    have h := compact_words n hc
    obtain ⟨W, X, hw, hx, hW, hX, hsub⟩ :=
      generalized_tube_lemma (h.prod h) hc (ho.preimage continuous_combine)
        (image_subset_iff.mp hu)
    obtain ⟨A, B, ha, hb, hA, hB, hab⟩ := generalized_tube_lemma h h hw hW
    obtain ⟨D, hd, hD, hdw⟩ := ih _ (ha.inter hb) (subset_inter hA hB)
    have hm : words n (D ∩ X) ⊆ A ∩ B := (words_mono n inter_subset_left).trans hdw
    refine ⟨D ∩ X, hd.inter hx, subset_inter hD hX, image_subset_iff.mpr ?_⟩
    exact (Set.prod_mono ((Set.prod_mono (hm.trans inter_subset_left)
      (hm.trans inter_subset_right)).trans hab) inter_subset_right).trans hsub

/-- A finite open cover in which every piece is small for δ at scale V. -/
def SmallCover (δ : G × G → G) (V S : Set G) : Prop :=
  ∃ U : G → Set G, ∃ F : Finset G,
    (∀ i, IsOpen (U i) ∧ ∀ x ∈ U i, ∀ y ∈ U i, δ (x, y) ∈ V) ∧
    ∀ x ∈ S, ∃ i ∈ F, x ∈ U i

private theorem local_cover (δ : G × G → G) (hd : Continuous δ)
    (he : ∀ z, δ (z, z) = 1) (n : ℕ) {K V : Set G} (hc : IsCompact K)
    (hv : V ∈ 𝓝 (1 : G)) :
    ∃ D : Set G, IsOpen D ∧ K ⊆ D ∧ SmallCover δ V (words n D) := by
  have around (z : G) : ∃ D : Set G, IsOpen D ∧ z ∈ D ∧
      ∀ x ∈ D, ∀ y ∈ D, δ (x, y) ∈ V := by
    have h : δ ⁻¹' V ∈ 𝓝 (z, z) :=
      hd.continuousAt.preimage_mem_nhds (by rwa [he])
    obtain ⟨D, ho, hz, hsub⟩ := exists_nhds_square h
    exact ⟨D, ho, hz, fun x hx y hy => hsub (show (x, y) ∈ D ×ˢ D from ⟨hx, hy⟩)⟩
  choose U ho hu hd using around
  obtain ⟨F, hf⟩ := (compact_words n hc).elim_finite_subcover U ho
    (fun x _ => mem_iUnion.mpr ⟨x, hu x⟩)
  obtain ⟨D, hD, hk, hs⟩ := tube n hc _ (isOpen_biUnion fun i _ => ho i) hf
  refine ⟨D, hD, hk, U, F, fun i => ⟨ho i, hd i⟩, fun x hx => ?_⟩
  obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp (hs hx)
  exact ⟨i, hi, hu⟩

variable {I : Type} [LinearOrder I] [WellFoundedLT I] [IsRegularCardinalOrder I]

theorem many_covers (h : ℵ₀ < #I) (hn : CompactNetwork G #I)
    (δ : G × G → G) (hd : Continuous δ) (he : ∀ z, δ (z, z) = 1)
    (n : ℕ) (x : I → G) (V : I → Set G) (hv : ∀ i, V i ∈ 𝓝 (1 : G))
    {A : Set I} (ha : #A = #I) :
    ∃ B ⊆ A, #B = #I ∧ ∀ i ∈ B, SmallCover δ (V i) (words n (x '' B)) := by
  obtain ⟨N, hN, hnet⟩ := hn
  have hp (i : I) : ∃ D : N, x i ∈ D.val ∧ SmallCover δ (V i) (words n D.val) := by
    obtain ⟨K, hc, _, hK⟩ := hnet (x i)
    obtain ⟨W, ho, hw, U, F, hU, hF⟩ := local_cover δ hd he n hc (hv i)
    obtain ⟨D, hd, hx, hsub⟩ := hK W ho hw
    exact ⟨⟨D, hd⟩, hx, U, F, hU, fun y hy => hF y (words_mono n hsub hy)⟩
  obtain ⟨B, hB, hb, D, hD⟩ := thin h hN ha
    (fun i E => x i ∈ E.val ∧ SmallCover δ (V i) (words n E.val)) (fun i _ => hp i)
  have hs : x '' B ⊆ D.val := by
    rintro _ ⟨i, hi, rfl⟩
    exact (hD i hi).1
  refine ⟨B, hB, hb, fun i hi => ?_⟩
  obtain ⟨U, F, hU, hF⟩ := (hD i hi).2
  exact ⟨U, F, hU, fun y hy => hF y (words_mono n hs hy)⟩

theorem one_piece (h : ℵ₀ < #I) (hn : CompactNetwork G #I)
    (x : I → G) {V : Set G} (hv : V ∈ 𝓝 (1 : G)) {A : Set I} (ha : #A = #I) :
    ∃ B ⊆ A, #B = #I ∧ ∃ W : Set G, IsOpen W ∧ (∀ i ∈ B, x i ∈ W) ∧
      ∀ u ∈ W, ∀ v ∈ W, u⁻¹ * v ∈ V := by
  obtain ⟨B, hb, hB, hcov⟩ := many_covers h hn (fun p => p.1⁻¹ * p.2)
    (continuous_fst.inv.mul continuous_snd) (fun _ => inv_mul_cancel _) 0 x (fun _ => V)
    (fun _ => hv) ha
  obtain ⟨i, hi⟩ := (aleph0_le_mk_set.mp (hB.ge.trans' h.le)).nonempty
  obtain ⟨U, F, hU, hF⟩ := hcov i hi
  obtain ⟨T, ht, hT, j, hj⟩ := thin h ((lt_aleph0_of_finite (↥F)).trans h) hB
    (fun k j => x k ∈ U j.val) (by
      intro k hk
      obtain ⟨l, hl, hu⟩ := hF (x k) (show x k ∈ x '' B from mem_image_of_mem _ hk)
      exact ⟨⟨l, hl⟩, hu⟩)
  exact ⟨T, ht.trans hb, hT, U j, (hU j).1, hj, (hU j).2⟩

end TopologyByExample.OpenProblems.Resolved.WeakPrecaliber
