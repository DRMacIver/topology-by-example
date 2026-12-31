/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LabelledAutomorphisms.Graph
public import TopologyByExample.Theorems.LabelledAutomorphisms.Category
public import TopologyByExample.Theorems.Consolidated.OcaTrivialPart02
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Tactic.Lemma

/-!
# The indexed sharp dichotomy and selector cover

In the covering alternative, allow ℵ₁ pieces at each finite level. A closed cover
of the auxiliary fibre still has a piece with interior by Martin's axiom. The
uncountable alternative is exactly the one in the usual sharp dichotomy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial.Labelled

open Set Filter Topology TopologicalSpace Cardinal FinalCore PN

private lemma interior_of_closed_cover {ι X : Type} [TopologicalSpace X]
    [SecondCountableTopology X] [BaireSpace X] [Nonempty X]
    (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (hi : #ι ≤ ℵ₁)
    (F : ι → Set X) (hc : ∀ i, IsClosed (F i)) (hu : (⋃ i, F i) = Set.univ) :
    ∃ i, (interior (F i)).Nonempty := by
  by_contra! h
  have hnd (i : ι) : IsNowhereDense (F i) :=
    (hc i).isNowhereDense_iff.mpr (h i)
  have hm := hMA.isMeagre_iUnion hi fun i ↦ (hnd i).isMeagre
  obtain ⟨x, hx⟩ := (dense_of_mem_residual hm).nonempty
  exact hx (hu ▸ mem_univ x)

/-- The sharp dichotomy with an ℵ₁ bound on each level of the cover. -/
theorem sharp (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (hl : LabelledCrossing)
    {X : Type} [TopologicalSpace X] [SecondCountableTopology X] [T0Space X]
    (V : ℕ → ℕ → Set (X × X))
    (ho : ∀ j k, IsOpen (V j k)) (hs : ∀ j k x y, (x, y) ∈ V j k → (y, x) ∈ V j k)
    (hi : ∀ j k x, (x, x) ∉ V j k) (hd : ∀ j, (⋃ k, V (j + 1) k) ⊆ ⋃ k, V j k) :
    (∃ (ι : Type) (_ : #ι ≤ ℵ₁) (C : ι × ℕ → Set X), (⋃ a, C a) = Set.univ ∧
      ∀ a, ∀ x ∈ C a, ∀ y ∈ C a, ∀ k, (x, y) ∉ V a.2 k) ∨
    (∃ (Z : Set (ℕ → Bool)) (f : (ℕ → Bool) → X) (ρ : List Bool → ℕ),
      ¬ Z.Countable ∧ InjOn f Z ∧ ∀ a ∈ Z, ∀ b ∈ Z, a ≠ b →
        (f a, f b) ∈ V (delta a b) (ρ (pref a (delta a b)))) := by
  rcases hl.cover_or_clique (isOpen_sharpGraph V ho) (sharpGraph_symm V hs)
      (sharpGraph_irrefl V) with ⟨ι, hι, C, hc, hf⟩ | ⟨H, hH, he⟩
  · refine Or.inl ⟨ι, hι, ocaSharp_cover_indexed
      (interior_of_closed_cover hMA hι) ho ?_ C hc hf⟩
    intro m n hmn
    induction hmn with
    | refl => exact fun _ _ k h ↦ ⟨k, h⟩
    | step _ ih =>
      intro x y k h
      obtain ⟨k', hk'⟩ := mem_iUnion.mp (hd _ (mem_iUnion.mpr ⟨k, h⟩))
      exact ih x y k' hk'
  · exact Or.inr (ocaSharp_homogeneous hi H hH he)

/-- If the second selector alternative is impossible, an indexed cover with
finite bounds on each piece follows. -/
theorem selector_cover (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (hl : LabelledCrossing)
    (F : Set ((ℕ → Set ℕ) × Set ℕ)) (h : ¬ SelAlt2 F) :
    ∃ (ι : Type) (_ : #ι ≤ ℵ₁), SelCover ι F := by
  rcases sharp hMA hl (selV F) (isOpen_selV F) (selV_symm F) (selV_irrefl F)
      (selV_antitone F) with ⟨ι, hι, C, hC, hf⟩ | ⟨Z, f, ρ, hZ, -, hv⟩
  · have his : #(ι × ℕ) ≤ ℵ₁ := by
      rw [mk_prod, lift_id, lift_id, mk_nat]
      exact Cardinal.mul_le_of_le (aleph0_le_aleph 1) hι (aleph0_le_aleph 1)
    refine ⟨ι × ℕ, his, fun a ↦ Subtype.val '' C a, fun p hp ↦ ?_,
      fun a ↦ ⟨selN a.2 - 1, ?_⟩⟩
    · obtain ⟨a, ha⟩ := mem_iUnion.mp (hC ▸ mem_univ (⟨p, hp⟩ : F))
      exact mem_iUnion.mpr ⟨a, ⟨p, hp⟩, ha, rfl⟩
    · rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ S hS
      by_contra hc
      obtain ⟨k, hk⟩ := (exists_selV_iff F (n := a.2)).mpr ⟨S, hS, by omega⟩
      exact hf a p hp q hq k hk
  · obtain ⟨𝒥, h𝒥⟩ := selector_tree f ρ hZ hv
    exact (h ⟨Z, fun z ↦ (f z).val, 𝒥, hZ, fun z _ ↦ (f z).property, h𝒥⟩).elim

end TopologyByExample.OpenProblems.Solutions.OcaTrivial.Labelled
