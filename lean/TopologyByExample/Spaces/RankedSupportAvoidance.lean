/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSupportTuples
import all TopologyByExample.Spaces.RankedSupports

/-!
# Avoiding finitely many sparse pieces

A countable set closed under the tuple choices at the ranks of its
own members accommodates every finite family of sparse pieces.
Only the bounds reached by some member of this set matter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.RankedSupports.Power

private def CoversBound (C : Set Label) (θ : OmegaOne) (P : Piece) : Prop :=
  P.bound ≤ θ ∨ ∀ b ∈ C, rank b < P.bound

private theorem cutoff (C : Set Label) {H : Set Piece} (hf : H.Finite) :
    ∃ θ ∈ insert ⊥ (rank '' C), ∀ P ∈ H, CoversBound C θ P := by
  induction H, hf using Set.Finite.induction_on with
  | empty => exact ⟨⊥, mem_insert _ _, fun _ h ↦ h.elim⟩
  | @insert P H _ _ ih =>
    obtain ⟨θ, hθ, he⟩ := ih
    by_cases h : CoversBound C θ P
    · exact ⟨θ, hθ, forall_mem_insert.mpr ⟨h, he⟩⟩
    have h' : ¬P.bound ≤ θ := fun hl ↦ h (Or.inl hl)
    have hex : ¬∀ b ∈ C, rank b < P.bound := fun hb ↦ h (Or.inr hb)
    push Not at hex
    obtain ⟨b, hb, hle⟩ := hex
    refine ⟨rank b, mem_insert_of_mem _ (mem_image_of_mem _ hb),
      forall_mem_insert.mpr ⟨Or.inl hle, fun Q hQ ↦ ?_⟩⟩
    exact (he Q hQ).imp_left fun ht ↦ ht.trans ((not_le.mp h').le.trans hle)

private theorem one_test {C : Set Label} {b : Label} {V : Label → Prop}
    (hb : b ∈ C) (hv : V b) {P : Piece} (hp : P.Good V) {θ : OmegaOne}
    (hc : CoversBound C θ P) :
    ∃ K : Set Label, K.Finite ∧ ∀ a ∈ P.carrier, EqOn (code a) (code b) K →
      min (rank a) θ = min (rank b) θ → a ∈ K := by
  by_cases h : rank b < P.bound
  · obtain ⟨K, hk, he⟩ := hp.2 _ h hv
    exact ⟨K, hk, fun a ha heq _ ↦ he a ha heq⟩
  have hl : P.bound ≤ θ := hc.resolve_right fun he ↦ h (he b hb)
  refine ⟨∅, finite_empty, fun a ha _ he ↦ ?_⟩
  have hlt := (min_le_left (rank a) θ).trans_lt (hp.1 a ha)
  rw [he] at hlt
  exact (hlt.not_ge (le_min (not_lt.mp h) hl)).elim

private theorem tests {C : Set Label} {b : Label} {V : Label → Prop}
    (hb : b ∈ C) (hv : V b) {H : Set Piece} (hf : H.Finite)
    (hg : ∀ P ∈ H, P.Good V) {θ : OmegaOne} (hc : ∀ P ∈ H, CoversBound C θ P) :
    ∃ K : Set Label, K.Finite ∧ ∀ a, EqOn (code a) (code b) K →
      min (rank a) θ = min (rank b) θ → ∀ P ∈ H, a ∈ P.carrier → a ∈ K := by
  choose! k hk he using fun P hP ↦ one_test hb hv (hg P hP) (hc P hP)
  refine ⟨⋃ P ∈ H, k P, hf.biUnion hk, fun a heq hr P hP ha ↦ ?_⟩
  exact mem_biUnion hP (he P hP _ ha (heq.mono (subset_biUnion_of_mem hP)) hr)

variable {m : ℕ} {V : Fin m → Label → Prop} {F : Set (Fin m → Label)}

/-- The same countable set of labels handles all simultaneous demands
to avoid finitely many sparse pieces, separately in each coordinate. -/
theorem avoid (hv : ∀ i, Rules (V i)) (hF : ∀ t ∈ F, ∀ i, V i (t i)) :
    ∃ C : Set Label, C.Countable ∧ ∀ t ∈ F, (∀ i, t i ∉ C) →
      ∀ H : Fin m → Set Piece, (∀ i, (H i).Finite) → (∀ i, ∀ P ∈ H i, P.Good (V i)) →
        ∃ u ∈ F, range u ⊆ C ∧ ∀ i, ∀ P ∈ H i, u i ∉ P.carrier := by
  choose M hm hw using at_cutoff hv hF
  let f (K : Set Label) := ⋃ θ ∈ insert ⊥ (rank '' K), M θ
  obtain ⟨C, hc, hs⟩ := countable_hull f fun K hk ↦
    ((hk.countable.image rank).insert ⊥).biUnion fun θ _ ↦ hm θ
  refine ⟨C, hc, fun t ht ht' H hf hg ↦ ?_⟩
  obtain ⟨θ, hθ, he⟩ := cutoff C (finite_iUnion hf)
  have hsub : M θ ⊆ C := by
    rcases hθ with h | ⟨a, ha, rfl⟩
    · exact fun _ hx ↦ hs ∅ finite_empty (empty_subset _) (mem_biUnion (Or.inl h) hx)
    exact fun _ hx ↦ hs {a} (finite_singleton _) (singleton_subset_iff.mpr ha)
      (mem_biUnion (mem_insert_of_mem _ (mem_image_of_mem _ (mem_singleton a))) hx)
  obtain ⟨b, hb, hV, happ⟩ := hw θ t ht fun i hi ↦ ht' i (hsub hi)
  choose k hk htest using fun i ↦ tests (hsub (hb (mem_range_self i))) (hV i)
    (hf i) (hg i) (fun P hp ↦ he P (mem_iUnion.mpr ⟨i, hp⟩))
  obtain ⟨u, hu, hum, hu'⟩ := happ _ (finite_iUnion hk)
  refine ⟨u, hu, hum.trans hsub, fun i P hP ha ↦ (hu' i).1 ?_⟩
  exact mem_iUnion.mpr ⟨i, htest i _ ((hu' i).2.1.mono (subset_iUnion k i))
    (hu' i).2.2 P hP ha⟩

end TopologyByExample.RankedSupports.Power
