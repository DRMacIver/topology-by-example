/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendroidEnds

/-!
# Helly's property and common subarcs in dendroids

An arbitrary family of closed arc-convex sets in a dendroid has nonempty
intersection if every two meet. Dually, for disjoint subcontinua a single open
part of an arc belongs to every path between the subcontinua.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.Dendroids

variable {X : Type} [TopologicalSpace X] {A B C : Set X} {F : Set (Set X)}
  (hX : Dendroid X)

include hX

/-- Three pairwise intersecting arc-convex sets have a common point. -/
theorem triple (ha : ArcConvex A) (hb : ArcConvex B) (hc : ArcConvex C)
    (hab : (A ∩ B).Nonempty) (hbc : (B ∩ C).Nonempty) (hac : (A ∩ C).Nonempty) :
    ((A ∩ B) ∩ C).Nonempty := by
  obtain ⟨a, ha₁, ha₂⟩ := hab
  obtain ⟨b, hb₁, hb₂⟩ := hbc
  obtain ⟨c, hc₁, hc₂⟩ := hac
  obtain ⟨m, hm₁, hm₂, hm₃⟩ := exists_median hX a b c
  exact ⟨m, ⟨ha ha₁ hc₁ hm₃, hb ha₂ hb₁ hm₁⟩, hc hb₂ hc₂ hm₂⟩

/-- Finite Helly property for arc-convex sets, without closedness. -/
theorem finite_helly (hf : F.Finite) (hc : ∀ A ∈ F, ArcConvex A)
    (hi : ∀ A ∈ F, ∀ B ∈ F, (A ∩ B).Nonempty) : (⋂₀ F).Nonempty := by
  have aux (G : Set (Set X)) (hg : G.Finite) (hs : G ⊆ F)
      (T : Set X) (ht : ArcConvex T) (hn : T.Nonempty)
      (hiT : ∀ A ∈ G, (T ∩ A).Nonempty) : ∃ x ∈ T, ∀ A ∈ G, x ∈ A := by
    induction G, hg using Set.Finite.induction_on generalizing T with
    | empty =>
      obtain ⟨x, hx⟩ := hn
      exact ⟨x, hx, by simp⟩
    | @insert A G _ _ ih =>
      have ha : A ∈ F := hs (mem_insert A G)
      have hgf : G ⊆ F := (subset_insert A G).trans hs
      have ho (B) (hb : B ∈ G) : ((T ∩ A) ∩ B).Nonempty :=
        triple hX ht (hc A ha) (hc B (hgf hb)) (hiT A (mem_insert A G))
          (hi A ha B (hgf hb)) (hiT B (mem_insert_of_mem A hb))
      obtain ⟨x, ⟨hx, hxa⟩, hxg⟩ := ih hgf _ (ht.inter (hc A ha)) (hiT A (mem_insert A G)) ho
      exact ⟨x, hx, forall_mem_insert.mpr ⟨hxa, hxg⟩⟩
  have : Nontrivial X := hX.1.1.1
  obtain ⟨x, -, hx⟩ := aux F hf Subset.rfl univ (fun _ _ _ _ => subset_univ _)
    univ_nonempty fun A ha => (hi A ha A ha).mono (inter_subset_inter (subset_univ _) Subset.rfl)
  exact ⟨x, mem_sInter.mpr hx⟩

/-- A family of closed arc-convex sets meeting pairwise has a common point.
The intersection hypothesis includes pairs of identical sets. -/
theorem helly (hcl : ∀ A ∈ F, IsClosed A) (hc : ∀ A ∈ F, ArcConvex A)
    (hi : ∀ A ∈ F, ∀ B ∈ F, (A ∩ B).Nonempty) : (⋂₀ F).Nonempty := by
  have : CompactSpace X := hX.1.1.2.1
  exact CompactSpace.nonempty_sInter hcl fun _ h hf =>
    finite_helly hX hf (fun A ha => hc A (h ha))
      (fun A ha B hb => hi A (h ha) B (h hb))

/-- The part of a joining arc outside two arc-convex sets lies on
every arc joining them. -/
theorem common_part (ha : ArcConvex A) (hb : ArcConvex B) {a a' b b' : X}
    (h₁ : a ∈ A) (h₂ : b ∈ B) (h₃ : a' ∈ A) (h₄ : b' ∈ B) :
    hull a b \ (A ∪ B) ⊆ hull a' b' := by
  rintro x ⟨hx, hn⟩
  rcases triangle hX (b := a') hx with h | h
  · exact (hn (Or.inl (ha h₁ h₃ h))).elim
  rcases triangle hX (b := b') h with h | h
  · exact h
  exact (hn (Or.inr (hb h₄ h₂ h))).elim

/-- An arc from one of two disjoint closed sets to the other has a
point outside both sets. -/
theorem between_closed (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B)
    {a b : X} (h₁ : a ∈ A) (h₂ : b ∈ B) : (hull a b \ (A ∪ B)).Nonempty := by
  by_contra h
  have hsub : hull a b ⊆ A ∪ B := fun x hx => by_contra fun hn => h ⟨x, hx, hn⟩
  obtain ⟨x, -, hx, hy⟩ := isPreconnected_closed_iff.mp (isPreconnected_hull hX a b)
    A B ha hb hsub ⟨a, left_mem a b, h₁⟩ ⟨b, right_mem a b, h₂⟩
  exact Set.disjoint_left.mp hd hx hy

end TopologyByExample.Dendroids
