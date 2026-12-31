/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaDichotomy.Chains
import Mathlib.Data.Finset.Max

/-!
# Reflecting a finite pattern through simultaneous intersections

A predicate true of the points in the upper part of a condition can
be attained by successive choices from nonsmall sets. Replace the
points with choices in the lowest support that belong to every upper
label. A single sample meets all these labels together, since each
successive support records the previous intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.AlphaDichotomy

open SetTheory

universe u

namespace Setup.Chain

variable {X : Type u} {D : Setup X}

open Code

variable (p : D.Chain) (M : D.Support) {P : Set X → Prop}

/-- An upper support of maximum height in a nonempty finite collection. -/
theorem last_support {s : Finset D.Support} (hs : ↑s ⊆ p.val) (hne : s.Nonempty) :
    ∃ N ∈ s, ∀ L ∈ s, L ≠ N → L.ht < N.ht := by
  obtain ⟨N, hn, hh⟩ := s.exists_max_image Support.ht hne
  exact ⟨N, hn, fun L hl he ↦ lt_of_le_of_ne (hh L hl) fun h ↦ he (p.uniq (hs hl) (hs hn) h)⟩

/-- Removing the last point replaces it by a nonsmall set of possible choices. -/
theorem attained (hm : M ∈ p.val) (hp : rule P ∈ M.val)
    (s : Finset D.Support) (hs : ↑s ⊆ (p.high M).val)
    (n : ℕ) (ha : D.attain P n (Support.point '' (s : Set D.Support))) :
    ∃ m, D.attain P m ∅ := by
  classical
  induction s using Finset.strongInductionOn generalizing n with
  | _ s ih =>
    rcases s.eq_empty_or_nonempty with rfl | hne
    · exact ⟨n, by simpa using ha⟩
    obtain ⟨N, hn, hN⟩ := p.last_support (fun _ h ↦ (hs h).1) hne
    let t := s.erase N
    let w := Support.point '' (t : Set D.Support)
    have ht : (t : Set D.Support) ⊆ (s : Set D.Support) := fun _ h ↦ (Finset.mem_erase.mp h).2
    have hw : w ⊆ N.pts := by
      rintro _ ⟨L, hl, rfl⟩
      have he := (Finset.mem_erase.mp hl).1
      exact L.point_of_atoms
        (p.nested L (hs (ht hl)).1 N (hs hn).1 (hN L (ht hl) he))
    have he : insert N (t : Set D.Support) = (s : Set D.Support) := by
      change insert N (↑(s.erase N) : Set D.Support) = _
      rw [← Finset.coe_insert, Finset.insert_erase hn]
    have hx : N.point ∈ D.choices P n w := by
      change D.attain P n (insert N.point (Support.point '' (t : Set D.Support)))
      rwa [← Set.image_insert_eq, he]
    have hq := N.choices_mem (p.high_mem M hm (hs hn) hp) hw
      (t.finite_toSet.image _) n
    exact ih t (Finset.erase_ssubset hn) (ht.trans hs) (n + 1) (fun h ↦ N.avoid hq h hx)

/-- Intersect a sample with all the chosen sets, retaining an infinite
member that any still higher support will record. -/
theorem common (hm : M ∈ p.val) {A : Set X} (ht : A ∈ M.tests) (ha : ¬Small D.I A)
    (s : Finset D.Support) (hs : ↑s ⊆ (p.high M).val) :
    ∃ B ⊆ A ∩ M.pts, B ∈ D.I ∧ B.Infinite ∧
      (∀ N ∈ s, B ⊆ N.side) ∧
      ∀ L ∈ (p.high M).val, (∀ N ∈ s, N.ht < L.ht) → B ∈ L.tests := by
  classical
  induction s using Finset.strongInductionOn with
  | _ s ih =>
    rcases s.eq_empty_or_nonempty with rfl | hne
    · obtain ⟨ha', hi, he⟩ := D.sample_spec ha
      exact ⟨_, subset_inter ha' (M.sample_mem ht).2, hi, he, by simp,
        fun _ hl _ ↦ p.high_mem M hm hl (M.sample_mem ht).1⟩
    obtain ⟨N, hn, hN⟩ := p.last_support (fun _ h ↦ (hs h).1) hne
    let t := s.erase N
    have ht' : (t : Set D.Support) ⊆ (s : Set D.Support) := fun _ h ↦ (Finset.mem_erase.mp h).2
    obtain ⟨B, hb, hi, he, hu, hr⟩ := ih t (Finset.erase_ssubset hn) (ht'.trans hs)
    have hn' := hr N (hs hn) fun L hl ↦ hN L (ht' hl) (Finset.mem_erase.mp hl).1
    refine ⟨B ∩ N.side, inter_subset_left.trans hb, D.mono _ _ inter_subset_left hi,
      N.large_inter hn' hi he, ?_, ?_⟩
    · intro L hl
      by_cases h : L = N
      · exact h.symm ▸ inter_subset_right
      exact inter_subset_left.trans (hu L (Finset.mem_erase.mpr ⟨h, hl⟩))
    · intro L hl h
      exact L.inter_mem (hr L hl fun T hT ↦ h T (ht' hT))
        (N.side_of_atoms (p.nested N (hs hn).1 L hl.1 (h N hn)))

/-- Transfer a predicate on the points of the upper supports to a
pattern in the lowest support belonging to all the upper sets. -/
theorem transfer (hm : M ∈ p.val) (hp : rule P ∈ M.val)
    (ha : P (Support.point '' (p.high M).val)) :
    ∃ w : Set X, w.Finite ∧ w ⊆ M.pts ∧ P w ∧ ∀ N ∈ (p.high M).val, w ⊆ N.side := by
  let s := (p.high M).finite.toFinset
  have he : ↑s = (p.high M).val := (p.high M).finite.coe_toFinset
  have hh : D.attain P 0 (Support.point '' (s : Set D.Support)) := by
    rw [he]
    exact ha
  obtain ⟨n, hn⟩ := p.attained M hm hp s he.subset 0 hh
  suffices ∀ w : Set X, w.Finite → w ⊆ M.pts → (∀ N ∈ (p.high M).val, w ⊆ N.side) →
      D.attain P n w →
        ∃ v : Set X, v.Finite ∧ v ⊆ M.pts ∧ P v ∧ ∀ N ∈ (p.high M).val, v ⊆ N.side from
    this ∅ finite_empty (empty_subset _) (fun _ _ ↦ empty_subset _) hn
  clear hn
  induction n with
  | zero => exact fun w hf hw hu h ↦ ⟨w, hf, hw, h, hu⟩
  | succ n ih =>
    intro w hf hw hu h
    obtain ⟨B, hb, -, hi, hB, -⟩ :=
      p.common M hm (M.choices_mem hp hw hf n) h s he.subset
    obtain ⟨x, hx⟩ := hi.nonempty
    exact ih _ (hf.insert x) (insert_subset (hb hx).2 hw)
      (fun N hn ↦ insert_subset (hB N (he.symm.subset hn) hx) (hu N hn)) (hb hx).1

end Setup.Chain

end TopologyByExample.AlphaDichotomy
