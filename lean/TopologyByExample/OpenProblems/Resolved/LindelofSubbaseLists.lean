/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofSubbase

/-!
# Lindelöf subbases: amplification to finite sequences

A family on an infinite set `X` in which countably intersecting subfamilies have common points
gives a family on the finite sequences in `X` in which each countably intersecting subfamily
contains all the extensions of some sequence.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.LindelofSubbase

variable {X ι : Type}

/-- The sequences which properly extend `σ` by a first new entry in `C`. -/
def box (c : ι → Set X) (p : List X × ι) : Set (List X) :=
  {ρ | ∃ y ∈ c p.2, p.1 ++ [y] <+: ρ}

/-- The complement of a sequence is a finite union of boxes and a finite set. -/
theorem box_splits [Nontrivial X] {c : ι → Set X} (hc : Splits c) (σ : List X) :
    ∃ F : Set (List X × ι), F.Finite ∧ ∃ P : Set (List X), P.Finite ∧
      ∀ ρ, ρ ≠ σ ↔ ρ ∈ P ∨ ∃ p ∈ F, ρ ∈ box c p := by
  induction σ with
  | nil =>
    obtain ⟨a, b, hab⟩ := exists_pair_ne X
    obtain ⟨F, hF, h1⟩ := hc a
    obtain ⟨E, hE, h2⟩ := hc b
    refine ⟨Prod.mk [] '' (F ∪ E), (hF.union hE).image _, ∅, finite_empty, fun ρ ↦ ⟨fun h ↦ ?_, ?_⟩⟩
    · obtain ⟨y, ρ, rfl⟩ := List.exists_cons_of_ne_nil h
      have : ∃ i ∈ F ∪ E, y ∈ c i := by
        by_cases hy : y = a
        · obtain ⟨i, hi, h⟩ := (h2 y).mp (hy ▸ hab)
          exact ⟨i, .inr hi, h⟩
        · obtain ⟨i, hi, h⟩ := (h1 y).mp hy
          exact ⟨i, .inl hi, h⟩
      obtain ⟨i, hi, hy⟩ := this
      exact .inr ⟨_, ⟨i, hi, rfl⟩, y, hy, ρ, rfl⟩
    · rintro (h | ⟨_, ⟨i, _, rfl⟩, y, _, h⟩) rfl
      · exact h
      · simp at h
  | cons x σ ih =>
    obtain ⟨F, hF, h1⟩ := hc x
    obtain ⟨E, hE, P, hP, h2⟩ := ih
    refine ⟨Prod.mk [] '' F ∪ (fun p ↦ (x :: p.1, p.2)) '' E, (hF.image _).union (hE.image _),
      insert [] (List.cons x '' P), (hP.image _).insert _, fun ρ ↦ ⟨fun h ↦ ?_, ?_⟩⟩
    · rcases ρ with _ | ⟨y, ρ⟩
      · exact .inl (mem_insert _ _)
      by_cases hy : y = x
      · subst hy
        rcases (h2 ρ).mp fun he ↦ h (he ▸ rfl) with h | ⟨p, hp, z, hz, h⟩
        · exact .inl (mem_insert_of_mem _ ⟨ρ, h, rfl⟩)
        · exact .inr ⟨_, .inr ⟨p, hp, rfl⟩, z, hz, List.cons_prefix_cons.mpr ⟨rfl, h⟩⟩
      · obtain ⟨i, hi, h⟩ := (h1 y).mp hy
        exact .inr ⟨_, .inl ⟨i, hi, rfl⟩, y, h, ρ, rfl⟩
    · rintro ((rfl | ⟨ρ, h, rfl⟩) | ⟨_, ⟨i, hi, rfl⟩ | ⟨p, hp, rfl⟩, y, hy, h⟩) he
      · exact List.cons_ne_nil _ _ he.symm
      · exact (h2 ρ).mpr (.inl h) (List.cons.inj he).2
      · subst he
        exact (h1 y).mpr ⟨i, hi, hy⟩ (List.cons_prefix_cons.mp h).1
      · subst he
        exact (h2 σ).mpr (.inr ⟨p, hp, y, hy, (List.cons_prefix_cons.mp h).2⟩) rfl

/-- A countably intersecting family of boxes contains all extensions of some sequence. -/
theorem box_good {c : ι → Set X} (hc : Good c) {J : Set (List X × ι)}
    (hJ : ∀ K ⊆ J, K.Countable → ∃ ρ, ∀ p ∈ K, ρ ∈ box c p) :
    ∃ τ : List X, ∀ ρ, τ <+: ρ → ∀ p ∈ J, ρ ∈ box c p := by
  have hlen {ρ : List X} {p : List X × ι} (h : ρ ∈ box c p) : p.1.length < ρ.length := by
    obtain ⟨y, _, h⟩ := h
    simpa using h.length_le
  rcases J.eq_empty_or_nonempty with rfl | hne
  · exact ⟨[], fun _ _ _ h ↦ h.elim⟩
  obtain ⟨n, hn⟩ : ∃ n, ∀ p ∈ J, p.1.length ≤ n := by
    by_contra! h
    choose f hf hlt using h
    obtain ⟨ρ, hρ⟩ := hJ (range f) (range_subset_iff.mpr hf) (countable_range f)
    exact ((hlt ρ.length).trans (hlen (hρ _ (mem_range_self _)))).false
  obtain ⟨m, ⟨⟨σ, i₀⟩, hσ, hm⟩, hmax⟩ : ∃ m, (∃ p ∈ J, p.1.length = m) ∧
      ∀ p ∈ J, p.1.length ≤ m := by
    have hfin : {k | ∃ p ∈ J, p.1.length = k}.Finite :=
      (finite_Iic n).subset fun k ⟨p, hp, h⟩ ↦ h ▸ hn p hp
    obtain ⟨m, hm, h⟩ := hfin.exists_maximal (by obtain ⟨p, hp⟩ := hne; exact ⟨_, p, hp, rfl⟩)
    exact ⟨m, hm, fun p hp ↦ (le_total _ _).elim id fun h' ↦ h ⟨p, hp, rfl⟩ h'⟩
  obtain ⟨x, hx⟩ := hc {i | (σ, i) ∈ J} fun K hK hKc ↦ by
    obtain ⟨ρ, hρ⟩ := hJ (insert (σ, i₀) (Prod.mk σ '' K))
      (insert_subset hσ (image_subset_iff.mpr hK)) ((hKc.image _).insert _)
    obtain ⟨y, _, hy⟩ := hρ _ (mem_insert _ _)
    refine ⟨y, fun i hi ↦ ?_⟩
    obtain ⟨z, hz, h⟩ := hρ _ (mem_insert_of_mem _ ⟨i, hi, rfl⟩)
    have he := (List.prefix_of_prefix_length_le h hy (by simp)).eq_of_length (by simp)
    simp only [List.append_cancel_left_eq, List.cons.injEq, and_true] at he
    exact he ▸ hz
  refine ⟨σ ++ [x], fun ρ hρ p hp ↦ ?_⟩
  obtain ⟨π, hπ⟩ := hJ {(σ, i₀), p} (insert_subset hσ (singleton_subset_iff.mpr hp))
    ((countable_singleton _).insert _)
  obtain ⟨y, _, hy⟩ := hπ _ (mem_insert _ _)
  obtain ⟨z, hz, h⟩ := hπ p (mem_insert_of_mem _ rfl)
  have hs : σ <+: π := (List.prefix_append σ [y]).trans hy
  have hle : p.1.length ≤ σ.length := hm ▸ hmax p hp
  rcases hle.lt_or_eq with hlt | heq
  · exact ⟨z, hz, ((List.prefix_of_prefix_length_le h hs (by simpa using hlt)).trans
      (List.prefix_append σ [x])).trans hρ⟩
  · have he := (List.prefix_of_prefix_length_le ((List.prefix_append p.1 [z]).trans h) hs
      hle).eq_of_length heq
    obtain ⟨_, i⟩ := p
    cases he
    exact ⟨x, hx i hp, hρ⟩

end TopologyByExample.OpenProblems.Resolved.LindelofSubbase
