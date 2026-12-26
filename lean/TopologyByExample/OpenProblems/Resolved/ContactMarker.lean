/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ContactBase

/-!
# A marked ultrafilter

We take a free ultrafilter converging to a given point, containing all dense
open sets, and carrying the second colour 1 at the identity and 0 elsewhere.
Finite compatibility follows because basic opens prescribe only first colours.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.ContactRigid

variable {G X : Type} [Group G] [MulAction G X] {c : X → Color} {D : Set X}

private def pattern (c : X → Color) (t : Finset G) : Set X :=
  {x | (c x).2 = 1 ∧ ∀ g ∈ t, g ≠ 1 → (c (g • x)).2 = 0}

private theorem realize (r : Rich G c D) (t : Finset G) {U B : Set X}
    (hu : @IsOpen X (coarse G c) U) (hne : U.Nonempty) (hb : B ∈ cofinite) :
    (U ∩ B ∩ pattern c t).Nonempty := by
  classical
  obtain ⟨x, hx⟩ := hne
  obtain ⟨s, hs⟩ := coarse_open.mp hu x hx
  let f (g : G) : Color := ((c (g • x)).1, if g = 1 then 1 else 0)
  obtain ⟨y, _, hy, he⟩ := r (insert 1 (s ∪ t)) f _ (mem_cofinite.mp hb)
  refine ⟨y, ⟨hs fun g hg _ ↦ ?_, not_not.mp hy⟩, ?_, fun g hg hn ↦ ?_⟩
  · rw [he g (Finset.mem_insert_of_mem (Finset.mem_union_left _ hg))]
  · simpa [f] using congrArg Prod.snd (he 1 (Finset.mem_insert_self _ _))
  · rw [he g (Finset.mem_insert_of_mem (Finset.mem_union_right _ hg))]
    simp [f, hn]

private def baseFilter (G : Type) [Group G] [MulAction G X] (c : X → Color) (x : X)
    [TopologicalSpace X] : Filter X where
  sets := {s | ∃ (U D B : Set X) (t : Finset G), IsOpen U ∧ x ∈ U ∧
    IsOpen D ∧ Dense D ∧ B ∈ cofinite ∧ U ∩ D ∩ B ∩ pattern c t ⊆ s}
  univ_sets := ⟨univ, univ, univ, ∅, isOpen_univ, mem_univ x, isOpen_univ,
    dense_univ, univ_mem, subset_univ _⟩
  sets_of_superset := by
    rintro _ _ ⟨U, D, B, t, hu, hx, hd, hn, hb, h⟩ h'
    exact ⟨U, D, B, t, hu, hx, hd, hn, hb, h.trans h'⟩
  inter_sets := by
    classical
    rintro _ _ ⟨U, D, B, t, hu, hx, hd, hn, hb, h⟩ ⟨V, E, C, s, hv, hy, he, hm, hc, k⟩
    refine ⟨U ∩ V, D ∩ E, B ∩ C, t ∪ s, hu.inter hv, ⟨hx, hy⟩, hd.inter he,
      hn.inter_of_isOpen_left hm hd, inter_mem hb hc, ?_⟩
    rintro z ⟨⟨⟨⟨hz, hw⟩, hd', he'⟩, hb', hc'⟩, h1, h2⟩
    exact ⟨h ⟨⟨⟨hz, hd'⟩, hb'⟩, h1, fun g hg ↦ h2 g (Finset.mem_union_left _ hg)⟩,
      k ⟨⟨⟨hw, he'⟩, hc'⟩, h1, fun g hg ↦ h2 g (Finset.mem_union_right _ hg)⟩⟩

/-- A free ultrafilter with all the required marker and category properties. -/
public theorem marker (r : Rich G c D) (x : X) :
    letI := coarse G c
    ∃ p : Ultrafilter X, (p : Filter X) ≤ cofinite ∧ (p : Filter X) ≤ 𝓝 x ∧
      (∀ S ∈ p, IsClosed S → (interior S).Nonempty) ∧
      {y | (c y).2 = 1} ∈ p ∧
      ∀ g : G, g ≠ 1 → {y | (c (g • y)).2 = 0} ∈ p := by
  let := coarse G c
  let l := baseFilter G c x
  have : l.NeBot := by
    refine ⟨fun e ↦ ?_⟩
    have hh : (∅ : Set X) ∈ l := e.symm ▸ (show (∅ : Set X) ∈ (⊥ : Filter X) by simp)
    obtain ⟨U, D, B, t, hu, hx, hd, hn, hb, hs⟩ := hh
    obtain ⟨z, hz⟩ := realize r t (hu.inter hd) (hn.inter_open_nonempty U hu ⟨x, hx⟩) hb
    exact hs hz
  let p := Ultrafilter.of l
  have hp : (p : Filter X) ≤ l := Ultrafilter.of_le l
  have pat (t : Finset G) : pattern c t ∈ p :=
    hp (show pattern c t ∈ l from ⟨univ, univ, univ, t, isOpen_univ,
      mem_univ x, isOpen_univ, dense_univ, univ_mem, inter_subset_right⟩)
  refine ⟨p, hp.trans ?_, hp.trans ?_, ?_, mem_of_superset (pat ∅) (fun _ h ↦ h.1), ?_⟩
  · exact fun B hb ↦ ⟨univ, univ, B, ∅, isOpen_univ, mem_univ x, isOpen_univ,
      dense_univ, hb, fun _ h ↦ h.1.2⟩
  · rw [le_nhds_iff]
    exact fun U hx hu ↦ ⟨U, univ, univ, ∅, hu, hx, isOpen_univ, dense_univ,
      univ_mem, fun _ h ↦ h.1.1.1⟩
  · intro S hs hc
    by_contra hn
    have hd := interior_eq_empty_iff_dense_compl.mp (not_nonempty_iff_eq_empty.mp hn)
    exact Filter.compl_notMem hs (hp (show Sᶜ ∈ l from
      ⟨univ, Sᶜ, univ, ∅, isOpen_univ, mem_univ x, hc.isOpen_compl, hd, univ_mem,
        fun _ h ↦ h.1.1.2⟩))
  · exact fun g hg ↦ mem_of_superset (pat {g}) fun _ h ↦ h.2 g (Finset.mem_singleton_self g) hg

end TopologyByExample.OpenProblems.Resolved.ContactRigid
