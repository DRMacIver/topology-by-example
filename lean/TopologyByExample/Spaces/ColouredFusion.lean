/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColouredSupports

/-!
# Preserving selections while adding a support

The finite exceptional families allow us to thin the remaining points so
that they have the same membership pattern. We then need room for just one
more point to protect the entire tail of a new support.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Coloured

private theorem homogeneous (v : Options) {R : Set I} (hr : R.Infinite) :
    ∃ D ⊆ R, D.Infinite ∧ ∀ s ∈ v, D ⊆ s ∨ Disjoint D s := by
  classical
  induction v using Finset.induction_on generalizing R with
  | empty => exact ⟨R, Subset.rfl, hr, by simp⟩
  | @insert s v _ ih =>
    obtain ⟨D, hd, hi, hp⟩ := ih hr
    obtain ⟨E, he, hj, h⟩ : ∃ E ⊆ D, E.Infinite ∧ (E ⊆ s ∨ Disjoint E s) := by
      by_cases hs : (D ∩ s).Finite
      · exact ⟨D \ (D ∩ s), sdiff_subset, hi.sdiff hs, Or.inr
          (disjoint_left.mpr fun x hx hxs ↦ hx.2 ⟨hx.1, hxs⟩)⟩
      · exact ⟨D ∩ s, inter_subset_left, hs, Or.inl inter_subset_right⟩
    refine ⟨E, he.trans hd, hj, fun t ht ↦ ?_⟩
    rcases Finset.mem_insert.mp ht with rfl | ht
    · exact h
    exact (hp t ht).imp (fun h ↦ he.trans h) (fun h ↦ h.mono_left he)

private theorem diagonal {ι : Type} [Countable ι] (T : ι → Set I → Prop)
    (step : ∀ i (D : Finset I) (R : Set I), R.Infinite →
      ∃ E ⊆ R, E.Infinite ∧ ∀ A ⊆ (↑D : Set I) ∪ E, T i A)
    {B : Set I} (hb : B.Infinite) : ∃ A ⊆ B, A.Infinite ∧ ∀ i, T i A := by
  classical
  cases isEmpty_or_nonempty ι with
  | inl h => exact ⟨B, Subset.rfl, hb, fun i ↦ isEmptyElim i⟩
  | inr h =>
    obtain ⟨f, hf⟩ := exists_surjective_nat ι
    let State := Finset I × {R : Set I // R.Infinite}
    let pool (s : State) := (↑s.1 : Set I) ∪ s.2.val
    have next (n : ℕ) (s : State) : ∃ t : State,
        s.1 ⊆ t.1 ∧ s.1.card < t.1.card ∧ pool t ⊆ pool s ∧ ∀ A ⊆ pool t, T (f n) A := by
      obtain ⟨E, he, hi, ht⟩ := step (f n) s.1 s.2.val s.2.property
      obtain ⟨x, hx, hn⟩ := (hi.sdiff s.1.finite_toSet).nonempty
      let t : State := (insert x s.1, ⟨E, hi⟩)
      have hsub : pool t ⊆ (↑s.1 : Set I) ∪ E := by
        rw [show pool t = (↑(insert x s.1) : Set I) ∪ E from rfl, Finset.coe_insert]
        exact union_subset (insert_subset (Or.inr hx) subset_union_left) subset_union_right
      refine ⟨t, Finset.subset_insert _ _, ?_, hsub.trans (union_subset_union_right _ he),
        fun A hA ↦ ht A (hA.trans hsub)⟩
      change s.1.card < (insert x s.1).card
      rw [Finset.card_insert_of_notMem hn]
      exact Nat.lt_succ_self _
    choose g hg using next
    let s (n : ℕ) : State := Nat.rec (motive := fun _ ↦ State) (∅, ⟨B, hb⟩) g n
    have hmono : Monotone fun n ↦ (s n).1 :=
      monotone_nat_of_le_succ fun n ↦ (hg n (s n)).1
    have hanti : Antitone fun n ↦ pool (s n) :=
      antitone_nat_of_succ_le fun n ↦ (hg n (s n)).2.2.1
    have hcard : StrictMono fun n ↦ (s n).1.card :=
      strictMono_nat_of_lt_succ fun n ↦ (hg n (s n)).2.1
    let A := ⋂ n, pool (s n)
    have hpre (n : ℕ) : (↑(s n).1 : Set I) ⊆ A := by
      refine subset_iInter fun m ↦ ?_
      exact (Finset.coe_subset.mpr (hmono (le_max_left n m))).trans
        (subset_union_left.trans (hanti (le_max_right n m)))
    refine ⟨A, (iInter_subset _ 0).trans ?_, ?_, ?_⟩
    · exact union_subset (by simp [s]) Subset.rfl
    · intro hfin
      let n := hfin.toFinset.card
      have hl : (s (n + 1)).1 ⊆ hfin.toFinset := by
        intro x hx
        exact hfin.mem_toFinset.mpr (hpre (n + 1) hx)
      exact (Nat.lt_succ_self n).not_ge ((hcard.id_le _).trans (Finset.card_le_card hl))
    · intro i
      obtain ⟨n, rfl⟩ := hf i
      exact (hg n (s n)).2.2.2 A (iInter_subset _ (n + 1))

/-- Thin any infinite set to a new support preserving all the prescribed selections. -/
theorem thin {P : Set (ℕ → Options)} {H : Set (Set I)} {B : Set I} (hp : P.Countable)
    (hh : H.Countable) (hg : ∀ S ∈ P, Good S H) (hb : B.Infinite) :
    ∃ A ⊆ B, A.Infinite ∧ ∀ S ∈ P, Good S (insert A H) := by
  classical
  let G := {F : Set (Set I) | F.Finite ∧ F ⊆ H}
  let Task := P × G × ℕ × ℕ
  have : Countable P := hp.to_subtype
  have : Countable G := (countable_ofPred_finite_subset hh).to_subtype
  let T (q : Task) (A : Set I) :=
    ∃ m ≥ q.2.2.2, ∀ C : Finset I, C.card ≤ q.2.2.1 →
      Avoid (q.1.val m) (⋃₀ q.2.1.val ∪ A ∪ ↑C)
  have step (q : Task) (D : Finset I) (R : Set I) (hr : R.Infinite) :
      ∃ E ⊆ R, E.Infinite ∧ ∀ A ⊆ (↑D : Set I) ∪ E, T q A := by
    rcases q with ⟨⟨S, hs⟩, ⟨F, hf, hF⟩, k, N⟩
    obtain ⟨m, hm, hw⟩ := hg S hs hf.toFinset (by simpa) (k + D.card + 1) N
    rw [hf.coe_toFinset] at hw
    obtain ⟨E, he, hi, hconst⟩ := homogeneous (S m) hr
    obtain ⟨x, hx⟩ := hi.nonempty
    refine ⟨E, he, hi, fun A ha ↦ ⟨m, hm, fun C hc ↦ ?_⟩⟩
    have hsize : (insert x (C ∪ D)).card ≤ k + D.card + 1 :=
      (Finset.card_insert_le _ _).trans (Nat.add_le_add_right
        ((Finset.card_union_le _ _).trans (Nat.add_le_add_right hc _)) _)
    obtain ⟨s, hs', hd⟩ := hw _ hsize
    rw [Finset.coe_insert, Finset.coe_union] at hd
    have hdis : Disjoint E s := (hconst s hs').resolve_left fun h ↦
      disjoint_left.mp hd (Or.inr (mem_insert _ _)) (h hx)
    refine ⟨s, hs', disjoint_left.mpr fun y hy hys ↦ ?_⟩
    rcases hy with (hy | hy) | hy
    · exact disjoint_left.mp hd (Or.inl hy) hys
    · rcases ha hy with hy | hy
      · exact disjoint_left.mp hd (Or.inr (mem_insert_of_mem _ (Or.inr hy))) hys
      exact disjoint_left.mp hdis hy hys
    exact disjoint_left.mp hd (Or.inr (mem_insert_of_mem _ (Or.inl hy))) hys
  obtain ⟨A, ha, hi, hall⟩ := diagonal T step hb
  refine ⟨A, ha, hi, fun S hs F hf k N ↦ ?_⟩
  let G' := (↑F : Set (Set I)) ∩ H
  have hG : G' ∈ G := ⟨F.finite_toSet.subset inter_subset_left, inter_subset_right⟩
  obtain ⟨m, hm, hw⟩ := hall (⟨S, hs⟩, ⟨G', hG⟩, k, N)
  refine ⟨m, hm, fun C hc ↦ ?_⟩
  obtain ⟨s, hs', hd⟩ := hw C hc
  refine ⟨s, hs', hd.mono_left (union_subset_union_left _ ?_)⟩
  rintro x ⟨U, hu, hx⟩
  rcases hf hu with rfl | h
  · exact Or.inr hx
  exact Or.inl ⟨U, ⟨hu, h⟩, hx⟩

end TopologyByExample.Coloured
