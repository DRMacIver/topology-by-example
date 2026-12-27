/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Bell.Branch

/-!
# Meeting dense sets by pairwise compatible conditions

A state assigns a condition to each dense set, all in a single centred set.
Each state admits a sequence of possible successors under which each individual
condition is eventually extended into the corresponding dense set. Diagonalizing
and discarding the initial failures separately in each coordinate gives pairwise
compatible choices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal Set Filter Order

namespace TopologyByExample.SetTheory.Bell

open CardinalCharacteristics

variable {P ι : Type} [Preorder P] [Nonempty P]

private theorem centres (hc : IsSigmaCentred P) :
    ∃ c : ℕ → Set P, (∀ n, (c n).Nonempty ∧ IsCentred (c n)) ∧ ∀ p, ∃ n, p ∈ c n := by
  obtain ⟨C, hC, hcent, hcover⟩ := hc
  let W := {s ∈ C | s.Nonempty}
  have cover (p : P) : ∃ s ∈ W, p ∈ s := by
    obtain ⟨s, hs, hp⟩ := mem_sUnion.1 (show p ∈ ⋃₀ C from hcover.symm ▸ mem_univ p)
    exact ⟨s, ⟨hs, p, hp⟩, hp⟩
  obtain ⟨s, hs, _⟩ := cover (Classical.arbitrary P)
  obtain ⟨c, hc⟩ := (hC.mono (show W ⊆ C from fun _ h ↦ h.1)).exists_eq_range ⟨s, hs⟩
  refine ⟨c, fun n ↦ ?_, fun p ↦ ?_⟩
  · have h : c n ∈ W := hc.symm ▸ mem_range_self n
    exact ⟨h.2, hcent _ h.1⟩
  · obtain ⟨s, hs, hp⟩ := cover p
    obtain ⟨n, rfl⟩ := show s ∈ range c from hc ▸ hs
    exact ⟨n, hp⟩

omit [Nonempty P] in
private theorem common (D : ι → Set P) (hd : ∀ i, IsUpperSet (D i) ∧ IsCofinal (D i))
    (F : Finset ι) (p : P) : ∃ q : P, p ≤ q ∧ ∀ i ∈ F, q ∈ D i := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨p, le_rfl, by simp⟩
  | @insert i F hi ih =>
    obtain ⟨q, hpq, hq⟩ := ih
    obtain ⟨r, hr, hqr⟩ := (hd i).2 q
    refine ⟨r, hpq.trans hqr, fun j hj ↦ ?_⟩
    rcases Finset.mem_insert.1 hj with rfl | hj
    · exact hr
    · exact (hd j).1 hqr (hq _ hj)

private abbrev State (ι P : Type) [Preorder P] :=
  {f : ι → P // ∃ c : Set P, IsCentred c ∧ ∀ i, f i ∈ c}

omit [Nonempty P] in
private theorem pair (s : State ι P) (i j : ι) : Compatible (s.val i) (s.val j) := by
  classical
  obtain ⟨_, hc, hf⟩ := s.property
  obtain ⟨r, hr⟩ := hc {s.val i, s.val j} (by
    intro x hx
    simp only [Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl <;> exact hf _)
  exact ⟨r, hr _ (by simp), hr _ (by simp)⟩

variable [Nonempty ι] (D : ι → Set P)

omit [Nonempty P] in
private theorem successors (hi : #ι < pseudoIntersectionNumber)
    (hd : ∀ i, IsUpperSet (D i) ∧ IsCofinal (D i))
    (c : ℕ → Set P) (hc : ∀ n, (c n).Nonempty ∧ IsCentred (c n))
    (cover : ∀ p, ∃ n, p ∈ c n) (s : State ι P) :
    ∃ u : ℕ → State ι P, ∀ i, ∀ᶠ n in atTop, s.val i ≤ (u n).val i ∧ (u n).val i ∈ D i := by
  classical
  let R (i : ι) (n : ℕ) := ∃ q ∈ c n, s.val i ≤ q ∧ q ∈ D i
  have hs (F : Finset ι) : ∃ n, ∀ i ∈ F, R i n := by
    obtain ⟨_, hcent, hall⟩ := s.property
    obtain ⟨p, hp⟩ := hcent (F.image s.val) (by
      intro x hx
      obtain ⟨i, _, rfl⟩ := Finset.mem_image.1 hx
      exact hall i)
    obtain ⟨q, hpq, hq⟩ := common D hd F p
    obtain ⟨n, hn⟩ := cover q
    exact ⟨n, fun i h ↦ ⟨q, hn, (hp _ (Finset.mem_image_of_mem _ h)).trans hpq, hq i h⟩⟩
  obtain ⟨g, hg⟩ := select_nat hi R hs
  have chooseOne (n : ℕ) (i : ι) :
      ∃ p ∈ c (g n), R i (g n) → s.val i ≤ p ∧ p ∈ D i := by
    by_cases h : R i (g n)
    · obtain ⟨q, hq, h⟩ := h
      exact ⟨q, hq, fun _ ↦ h⟩
    obtain ⟨q, hq⟩ := (hc (g n)).1
    exact ⟨q, hq, fun h' ↦ (h h').elim⟩
  choose u hu hR using chooseOne
  exact ⟨fun n ↦ ⟨u n, _, (hc (g n)).2, hu n⟩, fun i ↦ (hg i).mono fun n ↦ hR n i⟩

/-- Below `𝔭`, one can meet any indexed family of open dense sets in a σ-centred
preorder by a pairwise compatible family of conditions. -/
theorem compatible_choices (hi : #ι < pseudoIntersectionNumber) (h : IsSigmaCentred P)
    (hd : ∀ i, IsUpperSet (D i) ∧ IsCofinal (D i)) :
    ∃ f : ι → P, (∀ i, f i ∈ D i) ∧ ∀ i j, Compatible (f i) (f j) := by
  obtain ⟨c, hc, cover⟩ := centres h
  obtain ⟨p, hp⟩ := (hc 0).1
  let s₀ : State ι P := ⟨fun _ ↦ p, _, (hc 0).2, fun _ ↦ hp⟩
  choose step hs using successors D hi hd c hc cover
  obtain ⟨u, hu⟩ := branch (hi.trans_le pseudoIntersectionNumber_le_boundingNumber)
    s₀ step (fun i s t ↦ s.val i ≤ t.val i ∧ t.val i ∈ D i) (fun i s ↦ hs s i)
  choose N hN using fun i ↦ eventually_atTop.1 (hu i)
  let f (i : ι) := (u (N i + 1)).val i
  have hle (i : ι) (n : ℕ) (hn : N i + 1 ≤ n) : f i ≤ (u n).val i := by
    induction n, hn using Nat.le_induction with
    | base => exact le_rfl
    | succ n hn ih => exact ih.trans (hN i n (Nat.le_of_succ_le hn)).1
  refine ⟨f, fun i ↦ (hN i _ le_rfl).2, fun i j ↦ ?_⟩
  obtain ⟨r, hr, hr'⟩ := pair (u (max (N i + 1) (N j + 1))) i j
  exact ⟨r, (hle _ _ (le_max_left _ _)).trans hr, (hle _ _ (le_max_right _ _)).trans hr'⟩

end TopologyByExample.SetTheory.Bell
